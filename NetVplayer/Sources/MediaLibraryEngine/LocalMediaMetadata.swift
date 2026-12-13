import Foundation
import CryptoKit
import Models
import FileServiceEngine

public enum MediaFilenameParser {
    // Patterns are fixed by this parser, never derived from media filenames.
    private static let expressions = Expressions()
    private final class Expressions: @unchecked Sendable {
        private let lock = NSLock()
        private var values: [String: NSRegularExpression] = [:]
        func regex(_ pattern: String) -> NSRegularExpression? {
            lock.withLock {
                if let value = values[pattern] { return value }
                guard let value = try? NSRegularExpression(pattern: pattern) else { return nil }
                if values.count < 32 { values[pattern] = value }
                return value
            }
        }
    }
    private static func replacing(_ pattern: String, in value: String, with replacement: String = "") -> String {
        guard let regex = expressions.regex(pattern) else { return value }
        return regex.stringByReplacingMatches(in: value, range: NSRange(value.startIndex..., in: value), withTemplate: replacement)
    }

    public static func parse(path: String, libraryKind: MediaLibraryKind, numberedEpisodes: Bool = false,
                             rootTitle: String? = nil, libraryRoot: String = "/") -> MediaMetadata {
        let file = (path as NSString).lastPathComponent
        let rawStem = (file as NSString).deletingPathExtension
        let sourceStem = withoutTransferSuffix(rawStem)
        var stem = cleanTechnicalSuffix(sourceStem)
        let folder = seriesFolder(containing: FileServicePath.parent(path), libraryRoot: libraryRoot)
        let transferredTitle = transferredCollectionTitle(at: folder.path)
        let folderName = transferredTitle ?? (folder.path == "/" ? rootTitle ?? "" : (folder.path as NSString).lastPathComponent)
        let folderIdentity = titleAndYear(removingReleasePrefix(folderName))
        let usableFolder = folderIdentity.title.range(of: "\\p{L}", options: .regularExpression) != nil
            && !genericFolderNames.contains(normalizedTitle(folderIdentity.title))
        var season: Int?, number: Int?
        let fullEpisode = captures("(?i)(?:S(\\d{1,2})[ ._-]*E(\\d{1,3})(?!\\d)|(\\d{1,2})x(\\d{1,3})(?!\\d)|第(\\d{1,2})季[ ._-]*第(\\d{1,3})集)", stem)
        if let episode = fullEpisode {
            season = episode.values[0].flatMap(Int.init) ?? episode.values[2].flatMap(Int.init) ?? episode.values[4].flatMap(Int.init)
            number = episode.values[1].flatMap(Int.init) ?? episode.values[3].flatMap(Int.init) ?? episode.values[5].flatMap(Int.init)
            stem = String(stem.prefix(episode.offset))
        } else if libraryKind == .television || folder.season != nil || numberedEpisodes
                    || (libraryKind == .mixed && transferredTitle != nil && usableFolder && !isBareZero(stem)) {
            // Incomplete episode markers need TV context: movie sequels are not episodes.
            let shortEpisode = captures("(?i)(?:^|[ ._-])E(\\d{1,3})$", stem)
                ?? captures("[ ._]+-[ ._]*(\\d{1,3})$", stem)
                ?? numberedEpisode(in: stem)
            if let episode = shortEpisode {
                number = episode.values[0].flatMap(Int.init)
                stem = String(stem.prefix(episode.offset))
            }
        }
        let television = fullEpisode != nil || number != nil || libraryKind == .television
        if television { season = season ?? folder.season ?? 1 }
        stem = removingReleasePrefix(stem)
        // Preserve the localized title (including punctuation) while parsing the original title.
        let bilingual = captures("^\\[([^\\]]+)\\][ ._]*(.+)$", stem)
            ?? captures("^\\(([^)]+)\\)[ ._]*(.+)$", stem)
        var localizedTitle: String?
        if let bilingual, let localized = bilingual.values[0], let original = bilingual.values[1],
           localized.range(of: "\\p{Han}", options: .regularExpression) != nil,
           original.range(of: "[A-Za-z]", options: .regularExpression) != nil {
            localizedTitle = localized; stem = original
        }
        var parsed = titleAndYear(stem)
        let yearOnly = captures("^((?:19|20)[0-9]{2})$", parsed.title)?.values[0].flatMap(Int.init)
        let techOnly = captures(qualityFolderPattern, parsed.title) != nil
        if localizedTitle == nil, usableFolder,
           (television && (parsed.title.isEmpty || yearOnly != nil))
            || (transferredTitle != nil && (yearOnly != nil || techOnly || isBareZero(parsed.title))) {
            // A transfer collection can describe several editions of a show. Its named year is the
            // shared identity; a year in just one episode filename would split those editions.
            parsed = (folderIdentity.title, folderIdentity.year ?? (television && transferredTitle != nil ? nil : yearOnly))
        } else if !television, parsed.year == nil, parsed.title == folderIdentity.title {
            parsed.year = folderIdentity.year
        }
        stem = parsed.title
        let originalTitle = localizedTitle == nil || stem.isEmpty ? nil : stem
        if let localizedTitle { stem = localizedTitle }
        if stem.isEmpty { stem = sourceStem }
        if television {
            let base = MediaLibraryIdentity.showTitle(stem)
            if !base.isEmpty { stem = base }
        }
        return .init(title: stem, originalTitle: originalTitle, year: parsed.year, kind: television ? .television : .movies,
                     showTitle: television ? stem : nil, season: season, episode: number)
    }

    static func episodeNumber(in filename: String) -> Int? {
        let stem = withoutTransferSuffix((filename as NSString).deletingPathExtension)
        return numberedEpisode(in: cleanTechnicalSuffix(stem))?.values[0].flatMap(Int.init)
    }

    private static func numberedEpisode(in stem: String) -> (values: [String?], offset: Int)? {
        captures("(?i)^\\s*(?:E|第\\s*)?([0-9]{1,3})(?:\\s*[集话話])?(?:\\s*\\([0-9]+\\))?\\s*$", stem)
    }

    private static func isBareZero(_ stem: String) -> Bool {
        captures("^0{1,3}$", stem.trimmingCharacters(in: .whitespaces)) != nil
    }

    static func seriesFolder(containing directory: String, libraryRoot: String = "/") -> (path: String, season: Int?) {
        var folder = directory
        var season: Int?
        while folder != "/" {
            let name = (folder as NSString).lastPathComponent
            if let number = captures("(?i)^(?:season[ ._-]*|s|第\\s*)([0-9]{1,2})(?:\\s*季)?$", name)?.values[0].flatMap(Int.init) {
                season = season ?? number
            } else if captures(qualityFolderPattern, name) == nil {
                break
            }
            if folder == libraryRoot { break }
            folder = FileServicePath.parent(folder)
        }
        return (folder, season)
    }

    private static let resolutionPattern = "(?:[248]k|uhd|4320p|2160p|1440p|1080[pi]|720p|576[pi]|480[pi]|360p)"
    private static let qualityFolderPattern = "(?i)^\(resolutionPattern)(?:[ ._-]*(?:hdr(?:10\\+?|[ ._-]*vivid)?|dv|sdr|dolby[ ._-]*vision|[0-9]+fps))*$"
    private static let genericFolderNames: Set<String> = [
        "netvplayer", "null", "video", "videos", "movies", "tv", "tvshows", "shows", "series", "downloads",
        "电影", "剧集", "电视剧", "电视", "动漫", "视频", "下载", "分享"
    ]

    private static func withoutTransferSuffix(_ stem: String) -> String {
        replacing("(?i)__nv_[a-f0-9]{10}$", in: stem)
    }

    static func transferredCollectionTitle(at path: String) -> String? {
        guard (FileServicePath.parent(path) as NSString).lastPathComponent.caseInsensitiveCompare("NetVplayer") == .orderedSame else { return nil }
        let name = (path as NSString).lastPathComponent
        guard let collection = captures("^(.+)__[A-Za-z0-9_-]{8}$", name)?.values[0] else { return nil }
        let withoutCredit = replacing("(?i)\\s+-\\s+[\\p{L}\\p{N}]{1,20}(?:哥哥|资源|分享|发布|整理)$", in: collection)
        return replacing("(?i)\\s*[（(](?:臻彩|真彩|国内流媒体版|HDR(?:[ ._-]*Vivid)?|杜比视界|\(resolutionPattern))[）)]$", in: withoutCredit)
    }

    private static func resolutionLabel(in name: String) -> String? {
        captures("(?i)(?<![a-z0-9])(\(resolutionPattern))(?![a-z0-9])", name)?.values[0]?.lowercased()
    }

    public static func resolutionLabel(for path: String) -> String? {
        let name = (path as NSString).lastPathComponent
        let stem = withoutTransferSuffix((name as NSString).deletingPathExtension)
        let parent = (FileServicePath.parent(path) as NSString).lastPathComponent
        let tag = resolutionLabel(in: stem) ?? (captures(qualityFolderPattern, parent) != nil ? resolutionLabel(in: parent) : nil)
        guard let tag else { return nil }
        return tag.hasSuffix("k") || tag == "uhd" ? tag.uppercased() : tag
    }

    private static func cleanTechnicalSuffix(_ value: String) -> String {
        replacing("(?i)[ ._\\-\\[(]+(?:\(resolutionPattern)|bluray|blu[ ._-]?ray|web[ ._-]?(?:dl|rip)|hdtv|bdrip|brrip|remux|h264|h265|x264|x265|hevc|hdr10\\+?|hdr|dv|chs|cht)(?=$|[ ._\\-\\[\\]()\\p{Han}]|hdr|dv|hq|[0-9]+fps).*$", in: value)
    }
    private static func removingReleasePrefix(_ value: String) -> String {
        var value = value
        for _ in 0..<4 {
            guard let match = captures("^\\[([A-Z0-9._-]{2,32})\\][ ._]*(.+)$", value),
                  let tag = match.values[0], tag.range(of: "[A-Z]", options: .regularExpression) != nil,
                  let rest = match.values[1], rest.range(of: "[A-Za-z\\p{Han}]", options: .regularExpression) != nil else { break }
            value = rest
        }
        return value
    }
    private static func titleAndYear(_ value: String) -> (title: String, year: Int?) {
        var title = cleanTechnicalSuffix(value), year: Int?
        let separators = CharacterSet(charactersIn: " ._-()[]")
        if let regex = expressions.regex("(?<![\\p{L}\\p{N}])((?:19|20)\\d{2})(?![\\p{L}\\p{N}])") {
            // A leading number may be the title (1917 / 2001); prefer a trailing release year.
            for match in regex.matches(in: title, range: NSRange(title.startIndex..., in: title)).reversed() {
                guard let range = Range(match.range, in: title) else { continue }
                let prefix = String(title[..<range.lowerBound]).trimmingCharacters(in: separators)
                let suffix = String(title[range.upperBound...]).trimmingCharacters(in: separators)
                guard !prefix.isEmpty, suffix.isEmpty || suffix.range(of: "(?i)^(?:remastered|extended|unrated|proper|repack|limited|director.?s?[ ._-]*cut|\\{(?:tmdb|imdb)-)", options: .regularExpression) != nil else { continue }
                year = Int(title[range]); title = prefix; break
            }
        }
        title = title.replacingOccurrences(of: ".", with: " ").replacingOccurrences(of: "_", with: " ")
            .trimmingCharacters(in: .whitespacesAndNewlines.union(separators))
        return (title, year)
    }
    public static func normalizedTitle(_ title: String) -> String {
        title.replacingOccurrences(of: "(?<=[A-Za-z0-9])\\s*&\\s*(?=[A-Za-z0-9])", with: " and ", options: .regularExpression)
            .folding(options: [.caseInsensitive, .diacriticInsensitive], locale: Locale(identifier: "zh_CN"))
            .unicodeScalars.filter { CharacterSet.alphanumerics.contains($0) }.map(String.init).joined()
    }
    private static func captures(_ pattern: String, _ text: String) -> (values: [String?], offset: Int)? {
        guard let regex = expressions.regex(pattern), let match = regex.firstMatch(in: text, range: NSRange(text.startIndex..., in: text)),
              let full = Range(match.range, in: text) else { return nil }
        return ((1..<match.numberOfRanges).map { Range(match.range(at: $0), in: text).map { String(text[$0]) } }, text.distance(from: text.startIndex, to: full.lowerBound))
    }
}

public enum NFOMetadataParser {
    public static let maximumBytes = 1024 * 1024
    public static func parse(_ data: Data) throws -> MediaMetadata {
        guard data.count <= maximumBytes else { throw FileServiceError.protocolFailure("NFO 超过 1 MiB 上限") }
        guard let text = String(data: data, encoding: .utf8), !text.localizedCaseInsensitiveContains("<!DOCTYPE"),
              !text.localizedCaseInsensitiveContains("<!ENTITY") else { throw FileServiceError.protocolFailure("NFO 不允许外部实体或 DTD") }
        let delegate = NFODocument()
        let parser = XMLParser(data: data); parser.shouldResolveExternalEntities = false; parser.delegate = delegate
        guard parser.parse() else { throw FileServiceError.protocolFailure("NFO XML 无效") }
        var result = delegate.metadata
        if result.doubanID == nil, let range = text.range(of: "(?:movie\\.)?douban\\.com/subject/(\\d+)", options: .regularExpression) {
            result.doubanID = text[range].split(separator: "/").last.map(String.init)
        }
        return result
    }
}

private final class NFODocument: NSObject, XMLParserDelegate {
    var metadata = MediaMetadata()
    private var stack: [(String, [String: String], String)] = []
    private var ratingSource: String?
    private var actor: MediaCastMember?
    func parser(_ parser: XMLParser, didStartElement name: String, namespaceURI: String?, qualifiedName: String?, attributes: [String: String]) {
        stack.append((name, attributes, ""))
        if name == "movie" { metadata.kind = .movies }
        if name == "tvshow" || name == "episodedetails" { metadata.kind = .television }
        if name == "rating" { ratingSource = attributes["name"]?.lowercased() }
        if name == "actor" { actor = MediaCastMember(name: "") }
    }
    func parser(_ parser: XMLParser, foundCharacters string: String) { if !stack.isEmpty { stack[stack.count - 1].2 += string } }
    func parser(_ parser: XMLParser, foundCDATA CDATABlock: Data) { if let text = String(data: CDATABlock, encoding: .utf8), !stack.isEmpty { stack[stack.count - 1].2 += text } }
    func parser(_ parser: XMLParser, didEndElement name: String, namespaceURI: String?, qualifiedName: String?) {
        defer { if name == "rating" { ratingSource = nil } }
        guard let element = stack.popLast() else { return }
        let value = element.2.trimmingCharacters(in: .whitespacesAndNewlines)
        if name == "actor" {
            if let actor, !actor.name.isEmpty, (metadata.cast?.count ?? 0) < 40 {
                metadata.cast = (metadata.cast ?? []) + [actor]
            }
            actor = nil; return
        }
        guard !value.isEmpty else { return }
        if stack.contains(where: { $0.0 == "actor" }) {
            if name == "name" { actor?.name = value }
            if name == "role" { actor?.role = value }
            if name == "thumb" { actor?.portrait = Self.imageURL(value) }
            if name == "tmdbid" { actor?.tmdbID = value }
            return
        }
        if stack.contains(where: { $0.0 == "set" }), name == "name" {
            metadata.collection = .init(name: value); return
        }
        switch name {
        case "set": if metadata.collection == nil { metadata.collection = .init(name: value) }
        case "title": if metadata.title == nil { metadata.title = value }
        case "originaltitle": metadata.originalTitle = value
        case "tagline": metadata.tagline = value
        case "genre": metadata.genres = (metadata.genres ?? []) + [value]
        case "country": metadata.countries = (metadata.countries ?? []) + [value]
        case "studio": metadata.studios = (metadata.studios ?? []) + [value]
        case "director": metadata.directors = (metadata.directors ?? []) + [value]
        case "credits": metadata.writers = (metadata.writers ?? []) + [value]
        case "runtime": metadata.runtimeMinutes = Int(value).flatMap { $0 > 0 ? $0 : nil }
        case "premiered", "releasedate": metadata.releaseDate = value
        case "showtitle": metadata.showTitle = value
        case "year": metadata.year = Int(value)
        case "season": metadata.season = Int(value)
        case "episode": metadata.episode = Int(value)
        case "plot": metadata.plot = value
        case "tmdbid": metadata.tmdbID = value
        case "doubanid": metadata.doubanID = value
        case "uniqueid":
            if element.1["type"]?.lowercased() == "tmdb" { metadata.tmdbID = value }
            if element.1["type"]?.lowercased() == "douban" { metadata.doubanID = value }
        case "thumb":
            if stack.contains(where: { $0.0 == "fanart" }) { if metadata.fanart == nil { metadata.fanart = Self.imageURL(value) } }
            else if metadata.poster == nil { metadata.poster = Self.imageURL(value) }
        case "value":
            if ratingSource == "tmdb" { metadata.tmdbRating = Double(value) }
            if ratingSource == "douban" { metadata.doubanRating = Double(value) }
        default: break
        }
    }
    private static func imageURL(_ value: String) -> String? {
        guard let url = URL(string: value), ["https", "http"].contains(url.scheme ?? ""), url.user == nil, url.password == nil else { return nil }
        return value
    }
}

public actor MediaArtworkCache {
    public static let shared = MediaArtworkCache()
    private let directory: URL
    public init(directory: URL? = nil) {
        self.directory = directory ?? FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask)[0].appendingPathComponent("NetVplayer/LibraryArtwork")
    }
    public func importPoster(url: URL) throws -> String {
        let scope = url.startAccessingSecurityScopedResource(); defer { if scope { url.stopAccessingSecurityScopedResource() } }
        let handle = try FileHandle(forReadingFrom: url); defer { try? handle.close() }
        let data = try handle.read(upToCount: 4 * 1024 * 1024 + 1) ?? Data()
        guard !data.isEmpty, data.count <= 4 * 1024 * 1024 else { throw FileServiceError.protocolFailure("海报超过 4 MiB 上限") }
        let key = SHA256.hash(data: data).map { String(format: "%02x", $0) }.joined()
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        let target = directory.appendingPathComponent(key).appendingPathExtension(url.pathExtension)
        try data.write(to: target, options: .atomic); return target.absoluteString
    }
    public func cache(entry: FileEntry, reference: FileResourceReference, client: any FileServiceClient) async throws -> String {
        guard entry.size > 0, entry.size <= 4 * 1024 * 1024 else { throw FileServiceError.protocolFailure("图片超过 4 MiB 上限") }
        let material = reference.locator + "|" + String(entry.size) + "|" + String(entry.modifiedAt?.timeIntervalSince1970 ?? 0) + "|" + (entry.version ?? "")
        let key = SHA256.hash(data: Data(material.utf8)).map { String(format: "%02x", $0) }.joined()
        let target = directory.appendingPathComponent(key).appendingPathExtension((entry.name as NSString).pathExtension)
        if FileManager.default.fileExists(atPath: target.path) { return target.absoluteString }
        let data = try await client.read(path: entry.path, range: 0..<entry.size)
        try Task.checkCancellation()
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        try data.write(to: target, options: .atomic); return target.absoluteString
    }
}

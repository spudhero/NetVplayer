import Foundation
import Models

public enum MediaLibraryPresentation {
    public static func vod(record: MediaRecord, group: [MediaRecord]? = nil, site: Site) -> Vod {
        let metadata = record.metadata
        let television = metadata.kind == .television
        let title = television ? metadata.showTitle ?? metadata.title ?? record.entry.name : metadata.title ?? record.entry.name
        var remarks: [String] = []
        if let value = metadata.tmdbRating { remarks.append(String(format: "TMDB %.1f", value)) }
        if let value = metadata.doubanRating { remarks.append(String(format: "豆瓣 %.1f", value)) }
        if !record.candidates.isEmpty { remarks.append("待确认") }
        var vod = Vod(vodId: record.reference.locator, vodName: title, vodPic: metadata.poster ?? "",
            vodYear: metadata.year.map(String.init) ?? "", vodContent: metadata.plot ?? "",
            vodRemarks: remarks.joined(separator: " · "), typeName: television ? "剧集" : "电影",
            vodBackground: metadata.fanart ?? "", siteKey: site.key)
        let records = (group ?? [record]).sorted { lhs, rhs in
            if lhs.metadata.season != rhs.metadata.season { return (lhs.metadata.season ?? 0) < (rhs.metadata.season ?? 0) }
            if lhs.metadata.episode != rhs.metadata.episode { return (lhs.metadata.episode ?? 0) < (rhs.metadata.episode ?? 0) }
            let order = lhs.entry.name.localizedStandardCompare(rhs.entry.name)
            return order == .orderedSame ? lhs.reference.path < rhs.reference.path : order == .orderedAscending
        }
        if television {
            let seasons = Dictionary(grouping: records) { $0.metadata.season ?? 1 }
            let keys = seasons.keys.sorted()
            vod.vodPlayFrom = keys.map { "第 \($0) 季" }.joined(separator: "$$$")
            let episodes = keys.map { season in (seasons[season] ?? []).map { item in
                Episode(name: item.metadata.episode.map { "第 \($0) 集" } ?? item.entry.name,
                        url: item.reference.locator, season: season, number: item.metadata.episode)
            } }
            vod.episodeDetails = episodes.flatMap { $0 }
            vod.vodPlayUrl = episodes.map { season in
                season.map { safeEpisodeName($0.name) + "$" + $0.url }.joined(separator: "#")
            }.joined(separator: "$$$")
        } else {
            vod.vodPlayFrom = "播放文件"
            vod.vodPlayUrl = records.map { safeEpisodeName($0.entry.name) + "$" + $0.reference.locator }.joined(separator: "#")
            // Alternative encodes are versions of one film, not consecutive episodes.
            vod.episodeDetails = records.map { item in
                Episode(name: item.entry.name, url: item.reference.locator,
                        series: EpisodeSeries(id: item.reference.locator, name: item.entry.name))
            }
        }
        return vod
    }

    public static func distinctEpisodes(_ episodes: [Episode], preferring url: String?) -> [Episode] {
        var positions: [EpisodeNumber: Int] = [:]
        var result: [Episode] = []
        for episode in episodes {
            if let key = EpisodeNumber(episode), let position = positions[key] {
                if episode.url == url { result[position] = episode }
            } else {
                if let key = EpisodeNumber(episode) { positions[key] = result.count }
                result.append(episode)
            }
        }
        return result
    }

    public static func versions(of episode: Episode, in episodes: [Episode]) -> [Episode] {
        guard let key = EpisodeNumber(episode) else { return [episode] }
        return episodes.filter { EpisodeNumber($0) == key }
    }

    private struct EpisodeNumber: Hashable {
        let season: Int
        let number: Int

        init?(_ episode: Episode) {
            guard let number = episode.number else { return nil }
            self.season = episode.season ?? 1
            self.number = number
        }
    }

    private static func safeEpisodeName(_ name: String) -> String { name.replacingOccurrences(of: "$", with: "＄").replacingOccurrences(of: "#", with: "＃") }
}

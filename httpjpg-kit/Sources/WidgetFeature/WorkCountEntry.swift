import Foundation
import StoryblokCore
import WidgetKit

struct WorkCountEntry: TimelineEntry {
    let date: Date

    let total: Int

    let firstYear: Int?
    let latestYear: Int?

    let message: String?

    init(
        date: Date,
        total: Int,
        firstYear: Int? = nil,
        latestYear: Int? = nil,
        message: String? = nil
    ) {
        self.date = date
        self.total = total
        self.firstYear = firstYear
        self.latestYear = latestYear
        self.message = message
    }

    init(date: Date, collection: WorkCollection, calendar: Calendar = .current) {
        let works = collection.all
        let years = works
            .compactMap(\.date)
            .map { calendar.component(.year, from: $0) }

        self.init(
            date: date,
            total: works.count,
            firstYear: years.min(),
            latestYear: years.max()
        )
    }

    var stamp: String {
        String(format: "%03d", min(total, 999))
    }

    var span: String? {
        guard let firstYear else { return nil }
        guard let latestYear, latestYear != firstYear else { return "since \(firstYear)" }
        return "\(firstYear)–\(latestYear)"
    }

    static let placeholder = WorkCountEntry(
        date: Date(timeIntervalSince1970: 0),
        total: 36
    )

    static func failure(_ message: String) -> WorkCountEntry {
        WorkCountEntry(
            date: Date(timeIntervalSince1970: 0),
            total: 0,
            message: message
        )
    }
}

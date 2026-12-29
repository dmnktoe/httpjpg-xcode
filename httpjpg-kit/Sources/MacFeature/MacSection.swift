enum MacSection: String, CaseIterable, Identifiable, Hashable {
    case work
    case feed

    var id: String { rawValue }

    var title: String {
        switch self {
        case .work: "Work"
        case .feed: "Feed"
        }
    }

    var glyph: String {
        switch self {
        case .work: "ꗃ"
        case .feed: "◉"
        }
    }

    var shortcut: Character {
        switch self {
        case .work: "1"
        case .feed: "2"
        }
    }
}

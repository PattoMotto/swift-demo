enum Destination: Hashable, CaseIterable, Identifiable {
    case chart
    case concurrency

    var id: Int {
        return hashValue
    }

    var title: String {
        switch self {
        case .chart:
            "Chart"
        case .concurrency:
            "Concurrency"
        }
    }
}

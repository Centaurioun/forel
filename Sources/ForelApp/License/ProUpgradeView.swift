import ForelCore

/// Compatibility context for the existing shared editor. This local edition
/// has no purchase or activation presentation.
enum ProUpgradeContext: Identifiable {
    case folders, monthlyFiles, feature(ProFeature)
    var id: String {
        switch self {
        case .folders: "folders"
        case .monthlyFiles: "monthly-files"
        case .feature(let feature): feature.id
        }
    }
}

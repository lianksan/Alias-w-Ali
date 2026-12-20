import Foundation

/// Languages the game supports. Single source of truth for the UI, the words and the team names.
/// The case order is the order shown in the language list.
enum AppLanguage: String, CaseIterable {
    case en, ru, be, uk, pl

    /// UserDefaults key holding the raw value of the chosen language.
    static let storageKey = "SelectedLanguage"

    /// The language's own name, shown in the header and the language list.
    var displayName: String {
        switch self {
        case .en: return "English"
        case .ru: return "Русский"
        case .be: return "Беларуская"
        case .uk: return "Українська"
        case .pl: return "Polski"
        }
    }

    var locale: Locale { Locale(identifier: rawValue) }

    /// The stored language if it's supported, otherwise the first supported device language,
    /// otherwise English. Only reads.
    static func current(
        defaults: UserDefaults = .standard,
        preferredLanguages: [String] = Locale.preferredLanguages
    ) -> AppLanguage {
        if let stored = defaults.string(forKey: storageKey).flatMap(AppLanguage.init(rawValue:)) {
            return stored
        }
        return preferredLanguages.lazy.compactMap(AppLanguage.init(languageTag:)).first ?? .en
    }

    /// Finds the current language and stores it, so every reader sees the same value.
    /// Must run at launch, before the managers are created.
    @discardableResult
    static func resolve(
        defaults: UserDefaults = .standard,
        preferredLanguages: [String] = Locale.preferredLanguages
    ) -> AppLanguage {
        let language = current(defaults: defaults, preferredLanguages: preferredLanguages)
        // Every write posts UserDefaults.didChangeNotification, so skip the needless ones.
        if defaults.string(forKey: storageKey) != language.rawValue {
            defaults.set(language.rawValue, forKey: storageKey)
        }
        return language
    }

    /// Matches a tag such as "ru-RU" or "uk-UA" by its language code.
    private init?(languageTag: String) {
        guard let code = Locale(identifier: languageTag).language.languageCode?.identifier else { return nil }
        self.init(rawValue: code)
    }
}

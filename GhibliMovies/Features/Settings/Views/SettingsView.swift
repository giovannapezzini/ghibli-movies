import SwiftUI

struct SettingsView: View {
    @AppStorage(UserDefaultsKeys.appearanceTheme)
    private var appearanceTheme: AppearanceTheme = .system

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    Picker("Appearance", selection: $appearanceTheme) {
                        ForEach(AppearanceTheme.allCases) { option in
                            Text(option.rawValue.capitalized)
                        }
                    }
                } header: {
                    Text("Display")
                }
            }
            .scrollContentBackground(.hidden)
            .navigationTitle("Settings")
            .setBackgroundImage()
        }
    }
}

#Preview {
    SettingsView()
}


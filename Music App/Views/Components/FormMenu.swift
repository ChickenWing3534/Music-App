import SwiftUI

struct FormMenu: View {
    let title: String
    let value: String
    let options: [String]
    @Binding var selection: String

    var body: some View {
        Menu {
            ForEach(options, id: \.self) { option in
                Button(option) {
                    selection = option
                }
            }
        } label: {
            SettingMenuLabel(title: title, value: value)
        }
    }
}


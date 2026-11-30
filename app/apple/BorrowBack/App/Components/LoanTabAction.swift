import SwiftUI

struct LoanTabAction {
    let title: LocalizedStringKey
    let systemImage: String
    var inputLabels: [Text] = []
    var isPrimary = false
    let action: () -> Void

    func header(showsAction: Bool) -> some View {
        HStack(alignment: .center) {
            BorrowBackWordmark(animatesOnAppear: true)

            Spacer()

            if showsAction {
                Button(action: action) {
                    Image(systemName: systemImage)
                        .font(.headline.weight(.semibold))
                        .frame(width: 24, height: 24)
                }
                .buttonStyle(.glassProminent)
                .buttonBorderShape(.circle)
                .controlSize(.regular)
                .accessibilityLabel(Text(title))
                .accessibilityInputLabels(inputLabels, isEnabled: !inputLabels.isEmpty)
            }
        }
        .listRowInsets(.init(top: 20, leading: 20, bottom: 18, trailing: 20))
        .listRowSeparator(.hidden)
        .listRowBackground(Color.clear)
    }

    var toolbarItem: some ToolbarContent {
        ToolbarItem(placement: placement) {
            Button(title, systemImage: systemImage, action: action)
                .accessibilityInputLabels(inputLabels, isEnabled: !inputLabels.isEmpty)
        }
    }

    private var placement: ToolbarItemPlacement {
        if #available(iOS 27.1, *), isPrimary {
            return .topBarPinnedTrailing
        }
        return .topBarTrailing
    }
}

extension EnvironmentValues {
    var usesVerticalToolbar: Bool {
        if #available(iOS 27.1, *) {
            return toolbarVerticalEdge != nil
        }
        return false
    }
}

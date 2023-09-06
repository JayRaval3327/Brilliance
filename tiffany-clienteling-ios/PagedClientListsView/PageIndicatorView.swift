// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI
import MaisonKit

struct PageIndicatorView: View {

    private let total: Int
    @Binding private var currentIndex: Int

    init(total: Int, currentIndex: Binding<Int>) {
        self.total = total
        self._currentIndex = currentIndex
    }

    var body: some View {
        HStack {
            ForEach(0..<self.total, id: \.self) { index in
                StylableGroup(buildIndicatorStyle(for: index).description) {
                    Rectangle()
                        .fill(Color.clear)
                        .frame(width: 8, height: 8)
                        .style("background")
                        .animation(.easeInOut, value: self.currentIndex)
                        .onTapGesture {
                            withAnimation {
                                self.currentIndex = index
                            }
                        }
                }
            }
        }
    }

    // MARK: - Private Methods
    private func buildIndicatorStyle(for index: Int) -> StylistIdentifier {
        return StylistIdentifier.buildFullIdentifier(for: "page-indication", variant: index == currentIndex ? nil : "disabled")
    }
}

struct PageIndicatorView_Previews: PreviewProvider {
    static var previews: some View {
        PageIndicatorView(total: 5, currentIndex: .constant(2))
            .environmentObject(Stylist.create())
    }
}

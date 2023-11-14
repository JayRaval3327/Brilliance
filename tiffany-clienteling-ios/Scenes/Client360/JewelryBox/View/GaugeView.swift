// MH Private Clienteling
// 28/06/2022

import SwiftUI
import StylableSwiftUI
import MaisonKit

struct GaugeView: View {
    
    struct Value: Identifiable {
        let id = UUID()
        let value: Double // no restrictions on range
        let color: Color
        let title: String
        let subtitle: String
        
        init(value: Double, color: Color, title: String, subtitle: String) {
            self.value = value
            self.color = color
            self.title = title
            self.subtitle = subtitle
        }
        
        var category: CategoryDetailStatView.Data {
            return CategoryDetailStatView.Data(color: self.color, title: self.title, subtitle: self.subtitle, style: .leading)
        }
        
        var circularProgressValue: CircularProgressView.Value {
            return CircularProgressView.Value(value: self.value, color: self.color)
        }
    }
    
    struct Data {
        let title: String
        let value: String?
        let subtitle: String
        let categories: [Value]
        
        init(title: String, value: String?, subtitle: String, categories: [Value]) {
            self.title = title
            self.value = value
            self.subtitle = subtitle
            self.categories = categories.sorted(by: \.value)
        }
    }
    
    let data: Data
    let lineWidth: CGFloat
    let bottomPadding: CGFloat
    
    init(data: Data,
         lineWidth: CGFloat = 10,
         bottomPadding: CGFloat = 10) {
        self.data = data
        self.lineWidth = lineWidth
        self.bottomPadding = bottomPadding
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 3) {
            BodyStatView(text: data.value ?? "")
              
            TitleStatView(text: data.subtitle)
            HStack(alignment: .center) {
                CategoriesStatView(items: self.data.categories.map(\.category))
                CircularProgressView(style: .multiValue(self.data.categories.map(\.circularProgressValue)), data: .init(lineWidth: self.lineWidth))
                    .frame(width: 129, height: 129)
            }
           
            .padding(.bottom, self.bottomPadding)
        }
        .padding(.horizontal)
        .wrappedInStatView(variant: .circle)
        
    }
}

// MARK: - Connecting GaugeView to AnyStatItemDisplayView
struct GaugeDisplayView: StatItemDisplayView {
    private let data: GaugeView.Data
    var isSmallItem: Bool = false
    private let lineWidth: CGFloat
    
    init(data: GaugeView.Data, isSmallItem: Bool = false, lineWidth: CGFloat = 10) {
        self.data = data
        self.isSmallItem = isSmallItem
        self.lineWidth = lineWidth
    }
    
    func makeBody() -> some View {
        GaugeView(data: data, lineWidth: lineWidth)
    }
}

// MARK: - Previews
struct GaugeView_Previews: PreviewProvider {
    static var previews: some View {
        Group {
            GaugeView(data: .init(title: "Colors", value: "Total Colors", subtitle: "sadsa", categories: [
                .init(value: 133, color: .blue, title: "dfgdsffhdfghfgh", subtitle: "133"),
                .init(value: 435, color: .red, title: "fghgfdhdfghdfghdf", subtitle: "435"),
                .init(value: 240, color: .yellow, title: "fghdfghdfghdfghdfgh", subtitle: "240")
            ]))
        }
        .environmentObject(Stylist.create())
    }
}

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
    
    init(data: Data, lineWidth: CGFloat = 10) {
        self.data = data
        self.lineWidth = lineWidth
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 3) {
            BodyStatView(text: data.value ?? "")
            SubtitleStatView(text: data.subtitle)
            HStack(alignment: .center, spacing: 46) {
                CategoriesStatView(data: .init(categories: self.data.categories.map(\.category)))
                CircularProgressView(style: .multiValue(self.data.categories.map(\.circularProgressValue)), data: .init(lineWidth: self.lineWidth))
                    .frame(width: 150, height: 150)
                
            }
        }.wrappedInStatView(variant: .circle)
        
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
                .init(value: 133, color: .blue, title: "Blue", subtitle: "133"),
                .init(value: 435, color: .red, title: "Red", subtitle: "435"),
                .init(value: 240, color: .yellow, title: "Yellow", subtitle: "240")
            ]))
        }
        .environmentObject(Stylist.create())
    }
}
struct BodyStatView: View {

    var text: String

    var body: some View {
        Text(verbatim: self.text)
            .style("body")
            .minimumScaleFactor(0.8)
    }
}
struct TitleStatView: View {

    var text: String

    var body: some View {
        Text(verbatim: self.text)
            .style("title")
            .fixedSize(horizontal: false, vertical: true)
            .lineLimit(2)
            .frame(minHeight: 29, alignment: .top)
    }
}

struct SubtitleStatView: View {
    var text: String

    var body: some View {
        Text(verbatim: self.text)
            .style("subtitle")
            .minimumScaleFactor(0.8)
    }
}

struct CategoryDetailStatView: View {

    enum Style {
        case leading
        case trailing
    }
    
    struct Data {
        let color: Color
        let title: String
        let subtitle: String
        let style: Style
        
        init(color: Color, title: String, subtitle: String, style: Style) {
            self.color = color
            self.title = title
            self.subtitle = subtitle
            self.style = style
        }
    }

    let data: Data
    var body: some View {
        StylableGroup("stat-item") {
            switch data.style {
            case .leading:
                HStack(spacing: 5) {
                    Circle().frame(width: 7, height: 7)
                        .foregroundColor(self.data.color)
                    Text(self.data.subtitle)
                        .style("subtitle")
                        .bold()
                    Text(self.data.title)
                        .style("title")
                }
                Spacer()
            case .trailing:
                HStack(alignment: .bottom) {
                    HStack(spacing: 5) {
                        Circle().frame(width: 7, height: 7)
                            .foregroundColor(self.data.color)
                        Text(self.data.title)
                            .style("title")
                    }
                    Spacer()
                    Text(self.data.subtitle)
                        .style("subtitle")
                }
            }
         
        }
    }
}

/// A view to show an array of categories
struct CategoriesStatView: View {
    
    /// The object holding the data for the categories and how to display them.
    struct Data {
        /// The number of columns to create for displaying the categories. The default value for this is `1`.
        let numberOfColumns: Int
        /// An array of detail view data. Each element represents a category to display in the chart.
        let categories: [CategoryDetailStatView.Data]
        
        /// Creates a new `CategoriesStatView.Data`.
        /// - Parameters:
        ///   - numberOfColumns: The number of columns to create for displaying the categories. The default value for this is `1`.
        ///   - categories: An array of detail view data. Each element represents a category to display in the chart.
        init(numberOfColumns: Int = 1,
             categories: [CategoryDetailStatView.Data]) {
            self.numberOfColumns = numberOfColumns
            self.categories = categories
        }
    }

    private let data: Data

    /// Creates a new `CategoriesStatView`.
    /// - Parameter data: The object holding the data for the categories and how to display them.
    public init(data: Data) {
        self.data = data
    }

    private var itemsPerColumn: Int {
        return Int(ceil(
            Double(self.data.categories.count) / Double(self.data.numberOfColumns)
        ))
    }

    private func columnRange(for column: Int) -> Range<Int> {
        let start = column * self.itemsPerColumn
        let end = min(start + self.itemsPerColumn, self.data.categories.count)
        return start..<end
    }

    public var body: some View {
        HStack(alignment: .top, spacing: 25) {
            ForEach(0..<self.data.numberOfColumns, id: \.self) { column in
                VStack(spacing: 6) {
                    ForEach(self.columnRange(for: column), id: \.self) { index in
                        CategoryDetailStatView(data: self.data.categories[index])
                    }
                }
            }
        }
    }
}

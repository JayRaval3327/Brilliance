// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// The Form Group is the master component which contains all form elements. It can be used as a single form, or as a means to distinguish sections within a form.
/// It is made up of multiple Form Fields, the topmost of which may also be used as a title.
public struct FormGroup<Header: View, Content: View>: View {

    private let header: Header?
    private let content: Content

    /// Creates a new `FormGroup` with the given content
    /// - Parameter header:  the header to display in the top of form group
    /// - Parameter content: the view to display in the form group
    public init(@ViewBuilder header: () -> Header, @ViewBuilder content: () -> Content) {
        self.header = header()
        self.content = content()
    }

    public var body: some View {
        StylableGroup("form-group") {
            VStack(spacing: 0) {
                if let header {
                    header
                }
                self.content
            }
            .style("background")
        }
    }
}

public extension FormGroup where Header == Never {
    /// Creates a new `FormGroup` with the given content
    /// - Parameter content: the view to display in the form group
    init(@ViewBuilder content: () -> Content) {
        self.header = nil
        self.content = content()
    }
}

public extension FormGroup where Header == DefaultFormGroupHeader {
    /// Creates a new `FormGroup` with the given content
    /// - Parameter title:  the heading title to display in the top of form group
    /// - Parameter content: the view to display in the form group
    init(title: String?, @ViewBuilder content: () -> Content) {
        self.header = title.map { DefaultFormGroupHeader(title: $0) }
        self.content = content()
    }
}

/// Implements the default form group header
public struct DefaultFormGroupHeader: View {

    private let title: String

    init(title: String) {
        self.title = title
    }

    public var body: some View {
        FormField {
            FormTypeTitle(title: self.title)
                .padding(.horizontal, 10)
        }
    }
}

#if DEBUG
struct FormGroup_Previews: PreviewProvider {
    static var previews: some View {
        VStack {
            FormGroup {
                Text("Form group with no header")
            }
            FormGroup(title: "Title") {
                Text("Form group with a string title")
            }
            FormGroup {
                Text("Title")
            } content: {
                Text("Form group with a view header")
            }
        }
        .padding()
        .background(Color.red)
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif

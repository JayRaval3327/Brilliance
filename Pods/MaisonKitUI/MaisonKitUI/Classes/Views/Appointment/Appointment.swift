// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// A view to show an appointment row. This is usually used in a timeline-like scenario or as
/// an appointment record in a widget.
public struct Appointment: View {

    private let title: String
    private let bodyText: String?
    private let subtitle: String?
    private let tag: (any View)?

    /// Creates a new `Appointment`
    /// - Parameters:
    ///   - title: The text to show as the title of the appointment. Usually you will show the time of the appointment here.
    ///   - body: The text to show as the body of the appointment. Usually you will show the type of appointment (e.g. virtual or in-store) here.
    ///   - subtitle: The text to show as the subtitle of the appointment. Usually you will show the name of the client for the appoinment here.
    ///   - tag: A tag to display on the trailing edge of the appointment. 
    ///   Usually this will be used for the type of service the appointment will cater. For example "repair" or "service".
    public init(title: String, body: String? = nil, subtitle: String? = nil, tag: String? = nil) {
        self.init(title: title, body: body, subtitle: subtitle, trailingView: {
            tag.map { Tag(title: $0).tagStyle(.primary) }
        })
    }

    /// Creates a new `Appointment`
    /// - Parameters:
    ///   - title: The text to show as the title of the appointment. Usually you will show the time of the appointment here.
    ///   - body: The text to show as the body of the appointment. Usually you will show the type of appointment (e.g. virtual or in-store) here.
    ///   - subtitle: The text to show as the subtitle of the appointment. Usually you will show the name of the client for the appoinment here.
    ///   - tags: An array of tags to display on the trailing edge of the appointment.
    ///   Usually this will be used for the type of service the appointment will cater. For example "repair" or "service".
    public init(title: String, body: String? = nil, subtitle: String? = nil, tags: [String]) {
        self.init(title: title, body: body, subtitle: subtitle, trailingView: {
            HStack(spacing: 5) {
                ForEach(0..<tags.count, id: \.self) { index in
                    Tag(title: tags[index]).tagStyle(.primary)
                }
            }
        })
    }

    /// Creates a new `Appointment`
    /// - Parameters:
    ///   - title: The text to show as the title of the appointment. Usually you will show the time of the appointment here.
    ///   - body: The text to show as the body of the appointment. Usually you will show the type of appointment (e.g. virtual or in-store) here.
    ///   - subtitle: The text to show as the subtitle of the appointment. Usually you will show the name of the client for the appoinment here.
    ///   - trailingView: A
    ///   Usually this will be used for the type of service the appointment will cater. For example "repair" or "service".
    public init<Trailing: View>(title: String,
                                body: String? = nil,
                                subtitle: String? = nil,
                                @ViewBuilder trailingView: () -> Trailing) {
        self.title = title
        self.bodyText = body
        self.subtitle = subtitle
        self.tag = trailingView()
    }

    public var body: some View {
        StylableGroup("appointment") {
            VStack(alignment: .leading, spacing: 0) {
                HStack(alignment: .firstTextBaseline) {
                    Text.title(self.title)
                    Spacer()
                    if let tag {
                        tag.eraseToAnyView()
                    }
                }
                if let bodyText {
                    Spacer().frame(height: 7)
                    Text.body(bodyText)
                }
                if let subtitle {
                    Spacer().frame(height: 3)
                    Text.subtitle(subtitle)
                }
            }
            .padding(12)
            .style("background")
        }
    }
}

#if DEBUG
struct Appointment_Previews: PreviewProvider {
    static var previews: some View {
        VStack {
            Appointment(title: "Title", body: "Body", subtitle: "Subtitle", tag: "TAG")
            Appointment(title: "Title", body: "Body", subtitle: "Subtitle", tags: ["TAG", "Label"])
            Appointment(title: "Title", body: "Body", subtitle: "Subtitle", trailingView: {
                HStack(spacing: 5) {
                    Tag(title: "Hello").tagStyle(.primary)
                    Tag(title: "Hello").tagStyle(.secondary)
                    Tag(title: "Hello", variant: .highlighted).tagStyle(.primary)
                }
            })
            Appointment(title: "Title", body: "Body", subtitle: "Subtitle")
            Appointment(title: "Title", body: "Body")
            Appointment(title: "Title")
        }
        .padding()
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif

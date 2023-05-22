// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

public struct Notification: View {

    /// An `optional` icon to diplay in the notification
    private let leadingIcon: ImageSource?
    /// An `optional` image to give more context to the user
    private let presentationImage: ImageSource?
    /// The notification title
    private let title: String
    /// The notification subtitle
    private let subtitle: String?
    /// The notification complementary informations shown as `title: label`
    private let infos: [NotificationInfo]
    /// The notification received date
    private let date: String
    /// Whether the notification has read or not
    private let isRead: Bool
    /// Indicate wether or not the notification have an `action`
    private let hasAction: Bool

    /// Struct representing complementary Notification informations
    public struct NotificationInfo: Identifiable {
        public var id = UUID()
        let title: String
        let label: String

        /// Creates an instance of `NotificationInfo`
        /// - Parameters:
        ///   - title: The title shown first
        ///   - label: The label shown last
        public init(title: String, label: String) {
            self.title = title
            self.label = label
        }
    }

    /// Creates an instance of `Notification`
    /// - Parameters:
    ///   - leadingIcon: `optional`. The `leading` notification icon
    ///   - presentationImage: `optional`.  An complementary image to add context to the notification
    ///   - title: The notification title
    ///   - subtitle: `Optional`. The notification subtitle
    ///   - infos: The notification complementary informations shown as `title: label`
    ///   - date: The notification received date
    ///   - isRead: Whether the notification has read or not
    ///   - hasAction: Indicate wether or not the notification have an `action`
    public init(leadingIcon: ImageSource?,
                presentationImage: ImageSource? = nil,
                title: String,
                subtitle: String?,
                infos: [NotificationInfo],
                date: String,
                isRead: Bool,
                hasAction: Bool) {
        self.leadingIcon = leadingIcon
        self.presentationImage = presentationImage
        self.title = title
        self.subtitle = subtitle
        self.infos = infos
        self.date = date
        self.isRead = isRead
        self.hasAction = hasAction
    }

    public var body: some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(for: "notification",
                                                            variant: self.isRead ? nil : "unread")) {
            HStack(alignment: .top, spacing: 8) {
                if let leadingIcon {
                    MaisonKitImage(source: leadingIcon)
                        .frame(width: 20, height: 20)
                }
                if let presentationImage {
                    MaisonKitImage(source: presentationImage)
                        .frame(width: 50, height: 50)
                        .style("background")
                }
                VStack(alignment: .leading, spacing: 1) {
                    HStack(alignment: .top) {
                        Text(self.title)
                            .style("title")
                        Spacer()
                        HStack(spacing: 0) {
                            MaisonKitImage(source: .styledImage(identifier: "icon-bullet"))
                                .frame(width: self.isRead ? 0 : 20, height: 20)
                            MaisonKitImage(source: .styledImage(identifier: "icon-right"))
                                .frame(width: self.hasAction ? 20 : 0, height: 20)
                        }
                    }
                    if let subtitle {
                        Text(subtitle)
                            .style("subtitle")
                    }
                    HStack(alignment: .bottom, spacing: 0) {
                        VStack(alignment: .leading, spacing: 1) {
                            ForEach(self.infos) { item in
                                StylableGroup("info") {
                                    HStack(spacing: 2) {
                                        Text(item.title)
                                            .style("subtitle")
                                        Text(item.label)
                                            .style("title")
                                    }
                                }
                            }
                        }
                        .layoutPriority(1)
                        Spacer()
                        Text(self.date)
                            .style("body")
                    }
                }
            }
            .fixedSize(horizontal: false, vertical: true)
            .padding(10)
            .style("background")
        }
    }
}

#if DEBUG
struct Notification_Previews: PreviewProvider {
    static var previews: some View {
        Notification(
            leadingIcon: .system(name: "star"),
            presentationImage: .system(name: "star"),
            title: "my nice title time time time time time time time time",
            subtitle: "my cute subtitle",
            infos: [
                Notification.NotificationInfo(title: "hey", label: "oh"),
                Notification.NotificationInfo(title: "hey", label: "oh"),
                Notification.NotificationInfo(title: "hey", label: "oh")],
            date: "one second ago",
            isRead: false,
            hasAction: true)
            .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif

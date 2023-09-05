// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI

private extension Notification.Name {
    static let resetSwipeCell = Notification.Name("fr.lvmh.maisonkit.notification.swipe-cell-reset")
}

extension SwipeActionModifier {
    struct SwipeActionButtonData {

        fileprivate let id = UUID()
        let action: () -> Void
        let label: any View
        let variant: String?

        init<Label: View>(action: @escaping () -> Void, @ViewBuilder label: () -> Label, variant: String? = nil) {
            self.action = action
            self.label = label()
            self.variant = variant
        }
    }
}

struct SwipeActionModifier: ViewModifier {

    private enum Constants {
        static let minimumValue: CGFloat = 80
    }

    // Stores whether we are currently dragging or not
    // This is used to ignore the changes of the offset when the gesture has finished
    @State private var isDragging = false
    // A notification we observe to reset the state of a cell
    // This is used so when a different cell in this list is tapped or scrolled
    // we can clear the scroll offset for this cell
    @State private var resetNotice = NotificationCenter.default.publisher(for: .resetSwipeCell)
    // Used to disable the tapping of the cell when we are in editing mode e.g. when the action is shown
    @State private var isEditing: Bool = false
    // The amount we should offset the content to show the underlying button
    @State private var amountToTranslate: CGFloat = 0
    // Stores the amount that the cell has been dragged
    @GestureState private var dragOffset: CGSize = .zero

    private let buttonData: SwipeActionButtonData

    init(buttonData: SwipeActionButtonData) {
        self.buttonData = buttonData
    }

    private var swipeAnimation: Animation {
        return .spring(response: 0.4)
    }

    @ViewBuilder
    private var button: some View {
        HStack {
            Spacer()
            ZStack(alignment: .trailing) {
                StylableGroup(StylistIdentifier.buildFullIdentifier(for: "button-swipe",
                                                                    variant: self.buttonData.variant)) {
                    Color.clear
                        .style("background")
                    Button(action: {
                        self.buttonData.action()
                        self.amountToTranslate = 0
                    }, label: {
                        self.buttonData.label.frame(minWidth: Constants.minimumValue,
                                                    maxWidth: Constants.minimumValue,
                                                    maxHeight: .infinity)
                        .eraseToAnyView()
                    }).frame(maxHeight: .infinity)
                }
            }
        }.style("background")
    }

    func body(content: Content) -> some View {
        ZStack {
            self.button
                .padding(1)
            content
                .disabled(self.isEditing)
                .offset(x: self.amountToTranslate)
                .highPriorityGesture(self.dragGesture)
                .simultaneousGesture(self.tapGesture)
                .animation(self.swipeAnimation, value: self.amountToTranslate)
        }
        .onChange(of: self.dragOffset, perform: { newOffset in
            guard self.isDragging else { return }
            if newOffset.width > 0 {
                self.amountToTranslate = 0
            } else {
                self.amountToTranslate = newOffset.width
            }
        })
        .onReceive(self.resetNotice) { notice in
            // Check the notification and see if we need to reset/disable our cell
            let editingID = notice.object as? UUID
            // 1. if there is no cell id, we are not in edit mode and we should swipe back the cell
            if editingID == nil {
                self.isEditing = false
                self.amountToTranslate = 0
            } else {
                // 2. if there is a cell id, we are not in edit mode, so the cell should be disabled
                self.isEditing = true
                // 3. if there is a cell id but it's not the currecnt cell id, we should swipe back this cell
                if editingID != self.buttonData.id {
                    self.amountToTranslate = 0
                }
            }
        }
        .applyBackgroundIfNeeded()
    }
}

private extension View {
    @ViewBuilder
    func applyBackgroundIfNeeded() -> some View {
        // I have no idea why this happens, but when we use a LazyVStack (like we do in iOS 16)
        // the view does not update itself when the read/unread status is toggled.
        // Careful!
        if #available(iOS 16, *) {
            self.style("background")
        } else {
            self
        }
    }
}

private extension SwipeActionModifier {
    var dragGesture: some Gesture {
        DragGesture()
            // Update the drag offset when the gesture changes
            // We use `.updating` instead of doing it all on `onChanged` because of
            // https://stackoverflow.com/questions/64424719/swiftui-draggestures-onended-never-called-if-canceled-by-scrollview
            .updating(self.$dragOffset, body: { value, state, _ in
                state = value.translation
            })
            // Check to see if we are currently dragging or not. If we are not, then tell all other cells that this cell
            // is the one that is currently active and all other cells should reset
            .onChanged { _ in
                if !self.isDragging {
                    // Tell all other cells that this is the cell that is now active
                    NotificationCenter.default.post(name: .resetSwipeCell, object: self.buttonData.id)
                }
                self.isDragging = true
            }
            // When the drag gesture ends, check to see if we have translated more than the necessary amount to
            // consider this a "valid" swipe. If we have, keep the background button visible. If we haven't, reset the offset.
            .onEnded { value in
                self.isDragging = false
                guard value.translation.width < 0 else {
                    NotificationCenter.default.post(name: .resetSwipeCell, object: nil)
                    return
                }
                self.amountToTranslate = (abs(value.translation.width) > Constants.minimumValue) ? -Constants.minimumValue : 0
            }
    }

    var tapGesture: some Gesture {
        TapGesture().onEnded {
            NotificationCenter.default.post(name: .resetSwipeCell, object: nil)
        }
    }
}

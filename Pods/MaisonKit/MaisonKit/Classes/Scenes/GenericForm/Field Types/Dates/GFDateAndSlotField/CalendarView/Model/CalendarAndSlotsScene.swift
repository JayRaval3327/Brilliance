// Copyright © 2021 LVMH. All rights reserved.

import UIKit
import Combine

struct CalendarAndSlotsScene: Scene {

    private let selectedDateAndSlot: DateAndSlot?
    private let pageTitle: String
    private let getAvailableSlots: (Date) -> CalendarSlotsDisplayable
    private let shouldDisableDate: ((Date) -> Bool)?
    private let availableDateInterval: DateInterval
    private let onDismiss: (UIViewController) -> Void
    private let onDone: (DateAndSlot?, UIViewController) -> Void

    init(selectedDateAndSlot: DateAndSlot?,
         pageTitle: String,
         getAvailableSlots: @escaping (Date) -> CalendarSlotsDisplayable,
         shouldDisableDate: ((Date) -> Bool)?,
         availableDateInterval: DateInterval,
         onDismiss: @escaping (UIViewController) -> Void,
         onDone: @escaping (DateAndSlot?, UIViewController) -> Void) {
        self.selectedDateAndSlot = selectedDateAndSlot
        self.pageTitle = pageTitle
        self.getAvailableSlots = getAvailableSlots
        self.shouldDisableDate = shouldDisableDate
        self.availableDateInterval = availableDateInterval
        self.onDismiss = onDismiss
        self.onDone = onDone
    }

    func createViewController() -> CalendarAndSlotsViewController {
        return CalendarAndSlotsViewController()
    }

    func configure(controller: CalendarAndSlotsViewController,
                   using factory: SceneFactory) {
        let viewModel = CalendarAndSlotsViewModel(
            selectedDateAndSlot: self.selectedDateAndSlot,
            pageTitle: self.pageTitle,
            getAvailableSlots: self.getAvailableSlots,
            shouldDisableDate: self.shouldDisableDate,
            availableDateInterval: self.availableDateInterval,
            onDismiss: { [weak controller] in
                guard let controller else { return }
                self.onDismiss(controller)
            },
            onDone: { [weak controller] selectedValue in
                guard let controller else { return }
                self.onDone(selectedValue, controller)
            })
        controller.viewModel = viewModel
    }
}

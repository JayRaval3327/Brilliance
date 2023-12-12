//
//  OpportunitiesFilterViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-12-06.
//

import Combine
import MaisonKit

final class OpportunitiesFilterViewModel: GenericForm.ViewModel<AnyFormData> {
    
    private let router: OpportunitiesFilterRouter
    @Published private(set) var resultCount = 0
    private let onDone: (AnyFormData) -> Void
    private let onCancel: () -> Void?
    
    @Published var alertContext: AlertContext?
    
    private enum Labels {
        static let alertConfirmationResetButtonTitle = MKLocalizedString("opprtunity-filter.alert.reset-confirmation.button.title",
                                                                          comment: "Title for button when reseting filters")
        static let alertConfirmationResetTitle = MKLocalizedString("opprtunity-filter.alert.reset-confirmation.title",
                                                                    comment: "Title for the alert when reseting filters")
        static let alertConfirmationResetMessage = MKLocalizedString("opprtunity-filter.alert.reset-confirmation.message",
                                                                      comment: "Message for the alert when reseting filters")
    }
    
    init(router: OpportunitiesFilterRouter, 
         filterForm: DynamicFormDisplayable,
         resultCount: Int = 0,
         onDone: @escaping (AnyFormData?) -> Void,
         onCancel: @escaping () -> Void?) {
        self.router = router
        self.resultCount = resultCount
        self.onDone = onDone
        self.onCancel = onCancel
        super.init(page: filterForm.page,
                   data: CurrentValueSubject(filterForm.data),
                   rules: filterForm.rules,
                   isReadOnly: false, 
                   router: router)
    }
    
    func logViewAnalytics() {
        Analytics.log(OpportunitiesFilterViewedEvent())
    }
    
    func didTapResetFilters() {
        let secondaryButton = AlertContext.Button(
            title: Labels.alertConfirmationResetButtonTitle,
            style: .destructive { [weak self] in self?.onDone(.init(data: [:])) }
        )
        self.alertContext = AlertContext(
            title: Labels.alertConfirmationResetTitle,
            message: Labels.alertConfirmationResetMessage,
            secondaryButton: secondaryButton
        )
    }
    
    func didTapCancel() {
        self.onCancel()
    }
    
    func didTapDone() {
        self.onDone(self.data.value)
    }
}

//
//  JewelryBoxRouter.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 09/05/2023.
//

import Foundation
import MaisonKit

public protocol JewelryBoxRouter {
    /// Presents the product sort scene
    /// - Parameters:
    ///   - sortItems: a set of sort criteria that will be available for sorting
    ///   - selectedSortValue: _optional_ an initial sort value that should be selected. This value should be part of `sortItems`.
    ///   - onDone: a closure to invoke with the selected sort item, if any.
    func presentPurchaseSort(sortItems: [SortItem], selectedSortValue: SelectedSortValue?, onDone: @escaping (String?) -> Void)
    
    /// Presents the order details
    /// - Parameter orderID: order ID of the purchase
    func presentOrderDetails(orderID: String)
    
    func presentJewelryFilter(startDate: Date?, endDate: Date?, onDone: @escaping (Date?, Date?) -> Void)
}

final class DefaultJewelryBoxRouter: Router<JewelryBoxViewController>, JewelryBoxRouter {

    private enum Labels {
        static let sortTitle = MKLocalizedString("product-list.toolbar.sort.title",
                                                 comment: "The text to show for the sort button in product lists")
        static let sortDoneTitle = MKLocalizedString("product-list.sort.done.title",
                                                     comment: "The text to show for the sort done button in product lists")
    }

    func presentPurchaseSort(sortItems: [SortItem],
                             selectedSortValue: SelectedSortValue?,
                             onDone: @escaping (String?) -> Void) {
        let descriptor = ProductSortRouteDescriptor(selectedSort: selectedSortValue,
                                                    availableSortCriteria: sortItems,
                                                    title: Labels.sortTitle,
                                                    doneButtonTitle: Labels.sortDoneTitle,
                                                    shouldShowToolbar: false,
                                                    onDismiss: { controller in
                                                        controller.dismiss(animated: true, completion: nil)
                                                    }, onDone: { controller, selectedSortValue in
                                                        controller.dismiss(animated: true, completion: nil)
                                                        onDone(selectedSortValue)
                                                    })
        let scene = self.factory.retrieveScene(with: descriptor)
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller)
    }

    func presentOrderDetails(orderID: String) {
        let descriptor = TransactionDetailsRouteDescriptor(transactionId: orderID)
        let scene = self.factory.retrieveScene(with: descriptor)
        let controller = self.factory.createViewController(scene)
        self.push(controller)
    }
    
    func presentJewelryFilter(startDate: Date?, endDate: Date?, onDone: @escaping (Date?, Date?) -> Void) {
        let scene = JewelryBoxFilterScene(startDate: startDate, endDate: endDate) { startDate, endDate, controller in
            controller.dismiss(animated: true) {
                onDone(startDate, endDate)
            }
        } onCancel: { controller in
            controller.dismiss(animated: true)
        }

        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, detents: [.medium(), .large()], animated: true, completion: nil)
    }
}

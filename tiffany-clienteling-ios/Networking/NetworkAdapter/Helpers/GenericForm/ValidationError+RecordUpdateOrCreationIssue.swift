// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKit

extension GenericForm.ValidationError {
    init(from errors: [RecordUpdateOrCreationIssue]) {
        let fieldErrors = errors.filter { $0.field != nil }
        if fieldErrors.isEmpty {
            if let generalError = errors.first {
                self = .general(ErrorDisplayable(localizedDescription: MKLocalizedString(generalError.translationKey,
                                                                                         comment: "The error translation key")))
            } else {
                self = .general(ErrorDisplayable(localizedDescription: NetworkAdapter.NetworkLabels.generalServerError))
            }
        } else {
            self = .fields(fieldErrors.map {
                GenericForm.FieldError(fieldID: $0.field!,
                                       variant: $0.type == .warning ? .warning : .error,
                                       message: MKLocalizedString($0.translationKey, comment: "The error translation key"),
                                       blocksNextPage: $0.type == .error)
            })
        }
    }
}

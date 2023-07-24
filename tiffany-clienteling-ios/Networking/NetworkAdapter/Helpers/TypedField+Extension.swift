// Copyright © 2022 LVMH. All rights reserved.

import MaisonKit
import StylableSwiftUI
import MaisonKitUI

struct CurrencyFormatterFactory {
    let factory: ((String) -> NumberFormatter)
}

extension CurrencyFormatterFactory {
    static let short: CurrencyFormatterFactory = {
        return CurrencyFormatterFactory(factory: {
            return NumberFormatter.shortCurrencyFormatter(locale: .autoupdatingCurrent, currencyCode: $0)
        })
    }()
}

extension CurrencyFormatterFactory {
    static let `default`: CurrencyFormatterFactory = {
        return CurrencyFormatterFactory(factory: {
            return NumberFormatter.currencyFormatter(locale: .autoupdatingCurrent, currencyCode: $0)
        })
    }()
}

// MARK: - TypedField
extension TypedField {
    init(from typedValue: ITypedValue, dateFormatter: DateFormatter? = nil, currencyFormatter: CurrencyFormatterFactory? = nil, icon: StylistIdentifier? = nil) {
        let valueParser = MaisonKit.TypedValue(from: typedValue, dateFormatter: dateFormatter, currencyFormatter: currencyFormatter)
        self = .init(id: typedValue.apiName,
                     title: MKLocalizedString(typedValue.translationKey ?? "", comment: "The translation for this typed field's title"),
                     value: valueParser,
                     isCopyable: typedValue.isCopyable,
                     icon: icon)
    }
}

// MARK: - TypedValue
extension MaisonKit.TypedValue {
    
    private enum Labels {
        static let yesTextValue = MKLocalizedString("typed-value.bool.yes", comment: "The value to show to a yes")
        static let noTextValue = MKLocalizedString("typed-value.bool.no", comment: "The value to show to a no")

    }
    
    init(from typedValue: ITypedValue, dateFormatter: DateFormatter? = nil, currencyFormatter: CurrencyFormatterFactory? = nil) {
        switch typedValue {
        case .typedValueBoolean(let val):
            self = .text(lines: [val.value.map { "\($0 ? Labels.yesTextValue : Labels.noTextValue)" } ?? Localization.Strings.notAvailable])
        case .typedValueCurrency(let val):
            self = Self.parseCurrency(from: val, currencyFormatter: currencyFormatter)
        case .typedValueDatetime(let val):
            self = val.value.map { return .datetime($0.value, dateFormatter ?? .default) } ?? .text(lines: [Localization.Strings.notAvailable])
        case .typedValueMultiPicklist(let val):
            var value = val.value
            value = value?.replacingOccurrences(of: "field.emptyValue", with: Localization.Strings.notAvailable)
            self = .text(lines: [value ?? Localization.Strings.notAvailable])
        case .typedValueMultiText(let val):
            self = Self.parseMultiValueText(from: val)
        case .typedValueNumber(let val):
            self = .text(lines: [val.value.map { "\($0)" } ?? "N/A"])
        case .typedValuePicklist(let val):
            var value = val.picklistOptions?.first { $0.value == val.value }?.label
            value = value?.replacingOccurrences(of: "field.emptyValue", with: Localization.Strings.notAvailable)
            self = .text(lines: [value ?? Localization.Strings.notAvailable])
        case .typedValueText(let val):
            var value = val.value
            value = value?.replacingOccurrences(of: "field.emptyValue", with: Localization.Strings.notAvailable)
            self = .text(lines: [value ?? Localization.Strings.notAvailable])
        case .typedValueDate(let val):
            self = val.value.map { return .datetime($0.value, dateFormatter ?? .defaultUTC) } ?? .text(lines: [Localization.Strings.notAvailable])
        case .typedValueBirthdayDate(let val):
            // These values are either "yyyy-MM-dd" or "MM-dd"
            guard let components = val.value?.dateComponentsFromDateString,
                  let date = Calendar.autoupdatingCurrent.date(from: components) else {
                self = .text(lines: [Localization.Strings.notAvailable])
                return
            }
            let formatter: DateFormatter = (components.year == nil || components.year == ResourceFieldChange.defaultBirthdayYear) ? DateFormatter.dayAndMonthFormatter : DateFormatter.medium
            self = .datetime(date, formatter)
        case .typedValuePercentage(let val):
            if var value = val.value {
                value /= 100
                self = .text(lines: [NumberFormatter.percentage.string(from: value as NSNumber) ?? Localization.Strings.notAvailable])
            } else {
                self = .text(lines: [ Localization.Strings.notAvailable ])
            }
        }
    }

    private static func parseCurrency(from val: TypedValueCurrency, currencyFormatter: CurrencyFormatterFactory? = nil) -> MaisonKit.TypedValue {
        guard let amount = val.value else {
            return .text(lines: [Localization.Strings.notAvailable])
        }
        let currencyCode = val.currencyCode ?? "EUR"
        let divisor = val.currencyDivisor
        return .currency(CurrencyConvertable(fractionalUnitAmount: amount,
                                             numberOfFractionalUnitsInMonetaryUnit: divisor.map { Int($0) } ?? 1,
                                             currencyCode: currencyCode), currencyFormatter?.factory(currencyCode))
    }

    private static func parseMultiValueText(from val: TypedValueMultiText) -> MaisonKit.TypedValue {
        if var multiValue = val.value?.filter({ !$0.isEmpty }), !multiValue.isEmpty {
            multiValue = multiValue.map { $0.replacingOccurrences(of: "field.emptyValue", with: Localization.Strings.notAvailable) }
            return .text(lines: multiValue)
        } else {
            return .text(lines: [Localization.Strings.notAvailable])
        }
    }
}

import Foundation
import SwiftUI
import StylableSwiftUI

/*
 * THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
 * IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
 * YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
 */

// swiftlint:disable all
extension Stylist {
    static func create() -> Stylist {

        let stylist: Stylist = Stylist()

        stylist.addStyle(identifier: "@dark/accordion/body") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 15))
                .foregroundColor(Color(red: 0.69, green: 0.69, blue: 0.69, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/accordion/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 15))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/badge/background") {
            $0
                .background(Color(red: 0.99, green: 0, blue: 0, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 25))
        }
        stylist.addStyle(identifier: "@dark/banners/background") {
            $0
                .background(Color(red: 0.05, green: 0.21, blue: 0.3, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/banners/divider/background") {
            $0
                .background(Color(red: 0.05, green: 0.21, blue: 0.3, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/banners/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 15))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(-1)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/block-stats/background") {
            $0
                .background(Color(red: 0.18, green: 0.18, blue: 0.18, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 2))
        }
        stylist.addStyle(identifier: "@dark/block-stats/body") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.5)
                }
                .font(Font.custom("SantralW01-Regular", size: 36))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(-8)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/block-stats/subtitle") {
            $0
                .font(Font.custom("SFProDisplay-Medium", size: 13))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(-1)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/block-stats/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.1)
                }
                .font(Font.custom("SantralW01-Regular", size: 10))
                .foregroundColor(Color(red: 0.69, green: 0.69, blue: 0.69, opacity: 1))
                .lineSpacing(1)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "@dark/block-stats[circle-wide]/body") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.5)
                }
                .font(Font.custom("SantralW01-Regular", size: 34))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(-6)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/block-stats[circle-wide]/subtitle") {
            $0
                .font(Font.custom("SFProDisplay-Medium", size: 15))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(1)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/block-stats[circle3-wide]/body") {
            $0
                .font(Font.custom("SFProDisplay-Regular", size: 13))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/block-stats[circle3-wide]/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 13))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/block/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/block/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.24)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 12))
                .foregroundColor(Color(red: 0.69, green: 0.69, blue: 0.69, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "@dark/block/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SantralW01-SemiBold", size: 20))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/block[available-hide]/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 10))
                .foregroundColor(Color(red: 0.69, green: 0.69, blue: 0.69, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "@dark/block[available]/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 10))
                .foregroundColor(Color(red: 0.69, green: 0.69, blue: 0.69, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "@dark/block[available]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1333333333333333)
                }
                .font(Font.custom("SantralW01-Regular", size: 20))
                .foregroundColor(Color(red: 0.55, green: 0.82, blue: 0.02, opacity: 1))
                .lineSpacing(5)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/block[out-of-stock-hide]/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 10))
                .foregroundColor(Color(red: 0.69, green: 0.69, blue: 0.69, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "@dark/block[out-of-stock]/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 10))
                .foregroundColor(Color(red: 0.69, green: 0.69, blue: 0.69, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "@dark/block[out-of-stock]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1333333333333333)
                }
                .font(Font.custom("SantralW01-Regular", size: 20))
                .foregroundColor(Color(red: 0.96, green: 0.03, blue: 0.03, opacity: 1))
                .lineSpacing(5)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/body") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 14))
                .foregroundColor(Color(red: 0.65, green: 0.65, blue: 0.65, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/button-action-row/background") {
            $0
                .background(Color(red: 0.18, green: 0.18, blue: 0.18, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/button-action-row/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 14))
                .foregroundColor(Color(red: 0.69, green: 0.69, blue: 0.69, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/button-action-row/tag-secondary/background") {
            $0
                .background(Color(red: 0.18, green: 0.18, blue: 0.18, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0, green: 0.64, blue: 1, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "@dark/button-action-row/tag-secondary/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 10))
                .foregroundColor(Color(red: 0, green: 0.64, blue: 1, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "@dark/button-action-row/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1764705882352941)
                }
                .font(Font.custom("SantralW01-Regular", size: 15))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/button-alert/background") {
            $0
                .background(Color(red: 0.24, green: 0.02, blue: 0.02, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/button-alert/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 0.97, green: 0, blue: 0, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "@dark/button-filters-avatar/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 1).overlay(Image("853732577995ec08625706620b0235b0184b90e8", bundle: nil).resizable().aspectRatio(contentMode: .fill)))
        }
        stylist.addStyle(identifier: "@dark/button-filters-avatar/subtitle") {
            $0
                .font(Font.custom("SantralW01-Light", size: 28))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(7)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/button-filters-avatar/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 0.69, green: 0.69, blue: 0.69, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/button-filters-avatar[selected]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 0, green: 0.64, blue: 1, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/button-filters-multi/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0.18, green: 0.18, blue: 0.18, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "@dark/button-filters-multi/title") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 12))
                .foregroundColor(Color(red: 0.69, green: 0.69, blue: 0.69, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/button-filters-multi[selected]/background") {
            $0
                .background(Color(red: 0, green: 0.64, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/button-filters/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0.18, green: 0.18, blue: 0.18, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "@dark/button-filters/title") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 12))
                .foregroundColor(Color(red: 0.69, green: 0.69, blue: 0.69, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/button-filters[selected]/background") {
            $0
                .background(Color(red: 0, green: 0.64, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/button-icon-center/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 12))
                .foregroundColor(Color(red: 0, green: 0.64, blue: 1, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "@dark/button-icon-center[disabled]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 12))
                .foregroundColor(Color(red: 0.4, green: 0.4, blue: 0.4, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "@dark/button-icon-left/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 17))
                .foregroundColor(Color(red: 0, green: 0.64, blue: 1, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/button-icon-right/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 17))
                .foregroundColor(Color(red: 0, green: 0.64, blue: 1, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.trailing)
                .frame(alignment: .trailing)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/button-icon-right[disabled]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 17))
                .foregroundColor(Color(red: 0.43, green: 0.43, blue: 0.43, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.trailing)
                .frame(alignment: .trailing)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/button-icon-right[highlighted]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 17))
                .foregroundColor(Color(red: 0, green: 0.64, blue: 1, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.trailing)
                .frame(alignment: .trailing)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/button-primary/background") {
            $0
                .background(Color(red: 0, green: 0.64, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/button-primary[disabled]/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0.18, green: 0.18, blue: 0.18, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "@dark/button-primary[disabled]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 0.4, green: 0.4, blue: 0.4, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "@dark/button-primary[highlighted]/background") {
            $0
                .background(Color(red: 0.18, green: 0.29, blue: 0.45, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/button-secondary/background") {
            $0
                .background(Color(red: 0.18, green: 0.18, blue: 0.18, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/button-secondary/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 0, green: 0.64, blue: 1, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "@dark/button-secondary[disabled]/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0.18, green: 0.18, blue: 0.18, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "@dark/button-secondary[disabled]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 0.4, green: 0.4, blue: 0.4, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "@dark/button-secondary[highlighted]/background") {
            $0
                .background(Color(red: 0, green: 0.64, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/button-secondary[highlighted]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "@dark/button-tabbar/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 13))
                .foregroundColor(Color(red: 0.13, green: 0.61, blue: 1, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/button-tabbar[disabled]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 13))
                .foregroundColor(Color(red: 0.82, green: 0.82, blue: 0.82, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/button-tabs/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/button-tabs/divider/background") {
            $0
                .background(Color(red: 0.18, green: 0.18, blue: 0.18, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/button-tabs/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 10))
                .foregroundColor(Color(red: 0.69, green: 0.69, blue: 0.69, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "@dark/button-tabs/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1333333333333333)
                }
                .font(Font.custom("SantralW01-Regular", size: 20))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(5)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/button-tabs[selected]/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/button-tabs[selected]/divider/background") {
            $0
                .background(Color(red: 0, green: 0.64, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/button-tabs[selected]/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 10))
                .foregroundColor(Color(red: 0, green: 0.64, blue: 1, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "@dark/button-tabs[selected]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1333333333333333)
                }
                .font(Font.custom("SantralW01-Regular", size: 20))
                .foregroundColor(Color(red: 0, green: 0.64, blue: 1, opacity: 1))
                .lineSpacing(5)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/button-tertiary/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0.24, green: 0.24, blue: 0.24, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "@dark/button-tertiary/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 12))
                .foregroundColor(Color(red: 0, green: 0.64, blue: 1, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "@dark/button-tertiary[highlighted]/background") {
            $0
                .background(Color(red: 0.16, green: 0.16, blue: 0.16, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0.23, green: 0.23, blue: 0.23, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "@dark/button-tertiary[highlighted]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 12))
                .foregroundColor(Color(red: 0.57, green: 0.84, blue: 0.03, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "@dark/button-toolbar/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/button-toolbar/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 0, green: 0.64, blue: 1, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "@dark/calendar-day/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 25))
        }
        stylist.addStyle(identifier: "@dark/calendar-day/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 16))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "@dark/calendar-day[disabled]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 16))
                .foregroundColor(Color(red: 0.44, green: 0.44, blue: 0.44, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "@dark/calendar-day[selected]/background") {
            $0
                .background(Color(red: 0, green: 0.64, blue: 1, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 25))
        }
        stylist.addStyle(identifier: "@dark/calendar/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/calendar/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 13))
                .foregroundColor(Color(red: 0.69, green: 0.69, blue: 0.69, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "@dark/calendar/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 15))
                .foregroundColor(Color(red: 0, green: 0.64, blue: 1, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "@dark/carousel/heading/divider/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/client-row/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 18))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(-1)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/clients[profile]/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/clients[profile]/block/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0.18, green: 0.18, blue: 0.18, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "@dark/date/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/date/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 10))
                .foregroundColor(Color(red: 0.69, green: 0.69, blue: 0.69, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "@dark/date/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 22))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(6)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/divider/background") {
            $0
                .background(Color(red: 0.18, green: 0.18, blue: 0.18, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/divider/overlay") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/divider/title") {
            $0
                .styleText { text in
                    text
                        .tracking(1.2)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 11))
                .foregroundColor(Color(red: 0.69, green: 0.69, blue: 0.69, opacity: 1))
                .lineSpacing(-3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "@dark/fab/background") {
            $0
                .background(LinearGradient(gradient: Gradient(stops:[.init(color: Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 0), location: 0),.init(color: Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 1), location: 1)]), startPoint: UnitPoint(x: 0.5, y: 0), endPoint: UnitPoint(x: 0.5, y: 0.55)))
        }
        stylist.addStyle(identifier: "@dark/fab/divider/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 0))
        }
        stylist.addStyle(identifier: "@dark/filters/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/graph-item/background") {
            $0
                .background(Color(red: 0.28, green: 0.28, blue: 0.28, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 25))
        }
        stylist.addStyle(identifier: "@dark/heading/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 19))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(-2)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/image/background") {
            $0
                .background(Color(red: 0.2, green: 0.2, blue: 0.2, opacity: 1).overlay(Image("d1dfb56cf342436cb051370564838256ff90c98b", bundle: nil).resizable().aspectRatio(contentMode: .fit)))
        }
        stylist.addStyle(identifier: "@dark/image[highlighted]/background") {
            $0
                .background(Color(red: 0.2, green: 0.2, blue: 0.2, opacity: 1).overlay(Image("d1dfb56cf342436cb051370564838256ff90c98b", bundle: nil).resizable().aspectRatio(contentMode: .fit)))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0, green: 0.64, blue: 1, opacity: 1), style: StrokeStyle(lineWidth: 2, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "@dark/image[icon-highlighted]/background") {
            $0
                .background(Color(red: 0.2, green: 0.2, blue: 0.2, opacity: 1).overlay(Image("d1dfb56cf342436cb051370564838256ff90c98b", bundle: nil).resizable().aspectRatio(contentMode: .fit)))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0, green: 0.64, blue: 1, opacity: 1), style: StrokeStyle(lineWidth: 2, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "@dark/image[loading]/background") {
            $0
                .background(Color(red: 0.2, green: 0.2, blue: 0.2, opacity: 1).overlay(Image("30bf39b5b9c4a0f9ce5ddc6c6f33f21810aed7ac", bundle: nil).resizable().aspectRatio(contentMode: .fit)))
        }
        stylist.addStyle(identifier: "@dark/indicator/background") {
            $0
                .background(Color(red: 0.55, green: 0.82, blue: 0.02, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 25))
        }
        stylist.addStyle(identifier: "@dark/info/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 15))
                .foregroundColor(Color(red: 0.69, green: 0.69, blue: 0.69, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/info/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 15))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/info[label-highlighted]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Semibold", size: 15))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/input/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/input/body") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 15))
                .foregroundColor(Color(red: 0.69, green: 0.69, blue: 0.69, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/input/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 0.69, green: 0.69, blue: 0.69, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/input/tag-status/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/input/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 17))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(5)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/input[blurred]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1764705882352941)
                }
                .font(Font.custom("SantralW01-Regular", size: 15))
                .foregroundColor(Color(red: 0.43, green: 0.43, blue: 0.43, opacity: 1))
                .lineSpacing(7)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/input[disabled]/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 0.69, green: 0.69, blue: 0.69, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/input[disabled]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1764705882352941)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 15))
                .foregroundColor(Color(red: 0.65, green: 0.67, blue: 0.74, opacity: 1))
                .lineSpacing(7)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/input[error]/divider/background") {
            $0
                .background(Color(red: 0.97, green: 0, blue: 0, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/input[error]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 17))
                .foregroundColor(Color(red: 0.97, green: 0, blue: 0, opacity: 1))
                .lineSpacing(5)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/input[radio-box]/body") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 15))
                .foregroundColor(Color(red: 0.69, green: 0.69, blue: 0.69, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.trailing)
                .frame(alignment: .trailing)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/list-row/body") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 16))
                .foregroundColor(Color(red: 0.55, green: 0.55, blue: 0.55, opacity: 1))
                .lineSpacing(1)
                .multilineTextAlignment(.trailing)
                .frame(alignment: .trailing)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/list-row/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 18))
                .foregroundColor(Color(red: 0.74, green: 0.74, blue: 0.74, opacity: 1))
                .lineSpacing(-1)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/list-row[double-edit]/body") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 16))
                .foregroundColor(Color(red: 0.55, green: 0.55, blue: 0.55, opacity: 1))
                .lineSpacing(1)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/list-row[highlighted]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 18))
                .foregroundColor(Color(red: 0.99, green: 0, blue: 0, opacity: 1))
                .lineSpacing(-1)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/list-row[stacked]/body") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 16))
                .foregroundColor(Color(red: 0.55, green: 0.55, blue: 0.55, opacity: 1))
                .lineSpacing(1)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/login/background") {
            $0
                .background(Image("b5a859b5a4a68d962e6427f9fce2a2f579a28f17", bundle: nil))
        }
        stylist.addStyle(identifier: "@dark/login/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 0.69, green: 0.69, blue: 0.69, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/login/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 18))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/login[keycloak]/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/login[keycloak]/overlay") {
            $0
                .background(Image("b5a859b5a4a68d962e6427f9fce2a2f579a28f17", bundle: nil))
        }
        stylist.addStyle(identifier: "@dark/message-view/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/message-view/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 15))
                .foregroundColor(Color(red: 0.69, green: 0.69, blue: 0.69, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/message-view/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 16))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(6)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/modal/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/modal/button-icon-left/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 17))
                .foregroundColor(Color(red: 0, green: 0.64, blue: 1, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/modal/button-icon-right/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 17))
                .foregroundColor(Color(red: 0, green: 0.64, blue: 1, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.trailing)
                .frame(alignment: .trailing)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/modal/button-icon-right[disabled]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 17))
                .foregroundColor(Color(red: 0.43, green: 0.43, blue: 0.43, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.trailing)
                .frame(alignment: .trailing)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/modal/heading/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/modal/navbar/background") {
            $0
                .background(Color(red: 0.22, green: 0.22, blue: 0.22, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/modal/navbar/divider/background") {
            $0
                .background(Color(red: 0.22, green: 0.22, blue: 0.22, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/modal/navbar/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 18))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/modal/search[highlighted]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 16))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/modal/searchbar/background") {
            $0
                .background(Color(red: 0.22, green: 0.22, blue: 0.22, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/modal/searchbar/divider/background") {
            $0
                .background(Color(red: 0.22, green: 0.22, blue: 0.22, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/modal/searchbar/search/background") {
            $0
                .background(Color(red: 0.14, green: 0.14, blue: 0.14, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/navbar-profile/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/navbar-profile/block/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/navbar-profile/block/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.1)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 10))
                .foregroundColor(Color(red: 0.46, green: 0.46, blue: 0.46, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "@dark/navbar-profile/button-tertiary/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/navbar-profile/divider/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/navbar/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/navbar/divider/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/note-instructions/background") {
            $0
                .background(Color(red: 0.18, green: 0.18, blue: 0.18, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/note-instructions/body") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 14))
                .foregroundColor(Color(red: 0.69, green: 0.69, blue: 0.69, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/note-instructions/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 0.69, green: 0.69, blue: 0.69, opacity: 1))
                .lineSpacing(8)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/note-instructions/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 16))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(6)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/note/body") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 15))
                .foregroundColor(Color(red: 0.69, green: 0.69, blue: 0.69, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/note/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 15))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/note[alert]/body") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 15))
                .foregroundColor(Color(red: 0.96, green: 0.03, blue: 0.03, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/note[alert]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 0.96, green: 0.03, blue: 0.03, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "@dark/notification/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0.24, green: 0.24, blue: 0.24, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
                .shadow(color: Color(red: 0, green: 0, blue: 0, opacity: 0.2), radius: 20, x: 0, y: 10)
        }
        stylist.addStyle(identifier: "@dark/notification/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.15)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 16))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/overlay") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 0.6))
        }
        stylist.addStyle(identifier: "@dark/product/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/product/body") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 15))
                .foregroundColor(Color(red: 0.69, green: 0.69, blue: 0.69, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/product/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 10))
                .foregroundColor(Color(red: 0.69, green: 0.69, blue: 0.69, opacity: 1))
                .lineSpacing(1)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "@dark/product/tag-secondary/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 12))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(-2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "@dark/product/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 17))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(1)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/product[info]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2666666666666667)
                }
                .font(Font.custom("SantralW01-Regular", size: 24))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/product[row]/background") {
            $0
                .background(Color(red: 0.18, green: 0.18, blue: 0.18, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/products[curator]/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/products[pay-by-link]/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/products[pay-by-link]/client-row/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/products[pay-by-link]/list-row/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/products[pay-by-link]/list/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/pulldown-item/background") {
            $0
                .background(Color(red: 0.18, green: 0.18, blue: 0.18, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/pulldown-item/divider/background") {
            $0
                .background(Color(red: 0.32, green: 0.32, blue: 0.32, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/pulldown-item/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2125)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 17))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/pulldown-item[disabled]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2125)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 17))
                .foregroundColor(Color(red: 0.4, green: 0.4, blue: 0.4, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/pulldown/background") {
            $0
                .background(Color(red: 0.18, green: 0.18, blue: 0.18, opacity: 1))
                .blur(radius: 0)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .shadow(color: Color(red: 0, green: 0, blue: 0, opacity: 0.2), radius: 20, x: 0, y: 10)
        }
        stylist.addStyle(identifier: "@dark/search/background") {
            $0
                .background(Color(red: 0.19, green: 0.19, blue: 0.19, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/search/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 16))
                .foregroundColor(Color(red: 0.71, green: 0.71, blue: 0.71, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/search[highlighted]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 16))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/searchbar/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/searchbar/divider/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/stat-item/background") {
            $0
                .background(Color(red: 0.18, green: 0.18, blue: 0.18, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/stat-item/subtitle") {
            $0
                .font(Font.custom("SFProDisplay-Regular", size: 12))
                .foregroundColor(Color(red: 0.69, green: 0.69, blue: 0.69, opacity: 1))
                .lineSpacing(-2)
                .multilineTextAlignment(.trailing)
                .frame(alignment: .trailing)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/stat-item/title") {
            $0
                .font(Font.custom("SFProDisplay-Medium", size: 13))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(-3)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/stepper/background") {
            $0
                .background(Color(red: 0.2, green: 0.2, blue: 0.2, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 8))
        }
        stylist.addStyle(identifier: "@dark/stepper/line") {
            $0
                .overlay(Rectangle().strokeBorder(Color(red: 0.32, green: 0.32, blue: 0.32, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 1))))
        }
        stylist.addStyle(identifier: "@dark/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 0.65, green: 0.65, blue: 0.65, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/tabbar/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/tabbar/divider/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/tag-primary-icon/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/tag-primary/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/tag-primary/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 11))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(-1)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "@dark/tag-secondary/background") {
            $0
                .background(Color(red: 0.34, green: 0.34, blue: 0.34, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/tag-secondary/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 11))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(-1)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "@dark/tag-status/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 0.95))
        }
        stylist.addStyle(identifier: "@dark/tag-status/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 11))
                .foregroundColor(Color(red: 0.69, green: 0.69, blue: 0.69, opacity: 1))
                .lineSpacing(-1)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "@dark/tag-status[expired]/indicator/background") {
            $0
                .background(Color(red: 0.69, green: 0.69, blue: 0.69, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 25))
        }
        stylist.addStyle(identifier: "@dark/tile/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 17))
                .foregroundColor(Color(red: 0.74, green: 0.74, blue: 0.74, opacity: 1))
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/timeline-heading/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 0))
        }
        stylist.addStyle(identifier: "@dark/timeline-heading/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 12))
                .foregroundColor(Color(red: 0.69, green: 0.69, blue: 0.69, opacity: 1))
                .lineSpacing(5)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "@dark/timeline-row/background") {
            $0
                .background(Color(red: 0.18, green: 0.18, blue: 0.18, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/timeline-row/info[label]/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 13))
                .foregroundColor(Color(red: 0.65, green: 0.65, blue: 0.65, opacity: 1))
                .lineSpacing(1)
                .multilineTextAlignment(.trailing)
                .frame(alignment: .trailing)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/timeline-row/line") {
            $0
                .overlay(Rectangle().strokeBorder(Color(red: 0.46, green: 0.46, blue: 0.46, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 1), lineJoin: CGLineJoin(rawValue: 1))))
        }
        stylist.addStyle(identifier: "@dark/timeline-row/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 13))
                .foregroundColor(Color(red: 0.65, green: 0.65, blue: 0.65, opacity: 1))
                .lineSpacing(1)
                .multilineTextAlignment(.trailing)
                .frame(alignment: .trailing)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/timeline-row/tag-primary/background") {
            $0
                .background(Color(red: 0.46, green: 0.46, blue: 0.46, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/timeline-row/tag-status/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 0.95))
        }
        stylist.addStyle(identifier: "@dark/timeline-row/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 17))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/timeline-row[future]/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0.43, green: 0.43, blue: 0.43, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0), dash: [5, 5])))
        }
        stylist.addStyle(identifier: "@dark/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 18))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(-1)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "@dark/toast/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0.69, green: 0.69, blue: 0.69, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
                .shadow(color: Color(red: 0, green: 0, blue: 0, opacity: 0.2), radius: 20, x: 0, y: 10)
        }
        stylist.addStyle(identifier: "@dark/toast/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.15)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 16))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/toast[fail]/background") {
            $0
                .background(Color(red: 0.16, green: 0.07, blue: 0.07, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0.96, green: 0.03, blue: 0.03, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
                .shadow(color: Color(red: 0, green: 0, blue: 0, opacity: 0.2), radius: 20, x: 0, y: 10)
        }
        stylist.addStyle(identifier: "@dark/toast[fail]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.15)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 16))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/toast[success]/background") {
            $0
                .background(Color(red: 0.12, green: 0.15, blue: 0.06, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0.55, green: 0.82, blue: 0.02, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
                .shadow(color: Color(red: 0, green: 0, blue: 0, opacity: 0.2), radius: 20, x: 0, y: 10)
        }
        stylist.addStyle(identifier: "@dark/toast[success]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.15)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 16))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/toolbar/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/toolbar/button-icon-left/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 17))
                .foregroundColor(Color(red: 0, green: 0.64, blue: 1, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/toolbar/button-icon-right/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 17))
                .foregroundColor(Color(red: 0.69, green: 0.69, blue: 0.69, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.trailing)
                .frame(alignment: .trailing)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/toolbar/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 14))
                .foregroundColor(Color(red: 0.56, green: 0.57, blue: 0.64, opacity: 1))
                .lineSpacing(-3)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "@dark/toolbar[search]/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/toolbar[tabs]/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/transaction-details/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/transaction-details/body") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2133333333333333)
                }
                .font(Font.custom("SantralW01-Regular", size: 16))
                .foregroundColor(Color(red: 0.69, green: 0.69, blue: 0.69, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/transaction-details/divider/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/transaction-details/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 12))
                .foregroundColor(Color(red: 0.69, green: 0.69, blue: 0.69, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "@dark/transaction-details/tag-status/background") {
            $0
                .background(Color(red: 0.07, green: 0.07, blue: 0.07, opacity: 1))
        }
        stylist.addStyle(identifier: "@dark/transaction-details/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 28))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(7)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "@dark/widget/background") {
            $0
                .background(Color(red: 0.18, green: 0.18, blue: 0.18, opacity: 1))
        }
        stylist.addStyle(identifier: "accordion/body") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Book", size: 13))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(6)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "accordion/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SterlingSSm-Roman", size: 15))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "activity-block/background") {
            $0
                .background(Color(red: 0.98, green: 0.98, blue: 0.97, opacity: 1))
        }
        stylist.addStyle(identifier: "activity-block/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.18)
                }
                .font(Font.custom("Santral-SemiBold", size: 10))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(10)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "activity-stats/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Book", size: 11))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(9)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "activity-stats/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-SemiBold", size: 20))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(6)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "alert/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 4))
                .shadow(color: Color(red: 0, green: 0, blue: 0, opacity: 0.2), radius: 20, x: 0, y: 10)
        }
        stylist.addStyle(identifier: "alert/list-row/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 4))
        }
        stylist.addStyle(identifier: "alert/list-row/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SterlingSSm-Roman", size: 14))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "alert/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Book", size: 14))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "alert/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SterlingSSm-Roman", size: 16))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(6)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "appointment-card/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0.88, green: 0.88, blue: 0.88, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "appointment-card/body") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.1625)
                }
                .font(Font.custom("Santral-Book", size: 13))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(7)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "appointment-card/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-SemiBold", size: 14))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(6)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "appointment-card/tag-primary/background") {
            $0
                .background(Color(red: 0.92, green: 0.9, blue: 0.87, opacity: 1))
        }
        stylist.addStyle(identifier: "appointment-card/tag-primary/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Book", size: 10))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(3)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "appointment-card/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-SemiBold", size: 16))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(8)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "appointment/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0.88, green: 0.88, blue: 0.88, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "appointment/body") {
            $0
                .styleText { text in
                    text
                        .tracking(0.16)
                }
                .font(Font.custom("Santral-Medium", size: 13))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(7)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "appointment/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2153846153846154)
                }
                .font(Font.custom("Santral-SemiBold", size: 14))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "appointment/tag-primary/background") {
            $0
                .background(Color(red: 0.92, green: 0.9, blue: 0.87, opacity: 1))
        }
        stylist.addStyle(identifier: "appointment/tag-primary/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Book", size: 10))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(3)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "appointment/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-SemiBold", size: 15))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(9)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "badge/background") {
            $0
                .background(Color(red: 0.18, green: 0.73, blue: 0.74, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 25))
        }
        stylist.addStyle(identifier: "badge/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.4545454545454544)
                }
                .font(Font.custom("SantralW01-Regular", size: 10))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(-3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "banners-customized/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "banners-customized/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.167142857142857)
                }
                .font(Font.custom("SantralW01-Light", size: 13))
                .foregroundColor(Color(red: 0.52, green: 0.52, blue: 0.52, opacity: 1))
                .lineSpacing(2)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "banners-customized/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.167142857142857)
                }
                .font(Font.custom("SantralW01-Regular", size: 13))
                .foregroundColor(Color(red: 0.52, green: 0.52, blue: 0.52, opacity: 1))
                .lineSpacing(2)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "banners/background") {
            $0
                .background(Color(red: 0.98, green: 0.98, blue: 0.98, opacity: 1))
        }
        stylist.addStyle(identifier: "banners/divider/background") {
            $0
                .background(Color(red: 0.98, green: 0.98, blue: 0.98, opacity: 1))
        }
        stylist.addStyle(identifier: "banners/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.08666666666666667)
                }
                .font(Font.custom("SantralW01-Regular", size: 13))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "banners[alert]/background") {
            $0
                .background(Color(red: 1, green: 0.92, blue: 0.92, opacity: 1))
        }
        stylist.addStyle(identifier: "banners[alert]/divider[full]/background") {
            $0
                .background(Color(red: 1, green: 0.92, blue: 0.92, opacity: 1))
        }
        stylist.addStyle(identifier: "banners[alert]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.08666666666666667)
                }
                .font(Font.custom("SantralW01-Regular", size: 13))
                .foregroundColor(Color(red: 0.93, green: 0, blue: 0, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "bio/filters/background") {
            $0
                .background(Color(red: 0.95, green: 0.95, blue: 0.95, opacity: 1))
        }
        stylist.addStyle(identifier: "block-stats/background") {
            $0
                .background(Color(red: 0.98, green: 0.98, blue: 0.97, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 2))
        }
        stylist.addStyle(identifier: "block-stats/body") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SterlingSSm-Roman", size: 36))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(-8)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "block-stats/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Book", size: 13))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(-1)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "block-stats/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Regular", size: 10))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(1)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "block-stats[circle-wide]/body") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.5)
                }
                .font(Font.custom("AvenirNext-Regular", size: 34))
                .foregroundColor(Color(red: 0.12, green: 0.14, blue: 0.23, opacity: 1))
                .lineSpacing(-6)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "block-stats[circle-wide]/subtitle") {
            $0
                .font(Font.custom("SFProDisplay-Medium", size: 15))
                .foregroundColor(Color(red: 0.12, green: 0.14, blue: 0.23, opacity: 1))
                .lineSpacing(1)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "block-stats[circle3-wide]/body") {
            $0
                .font(Font.custom("SFProDisplay-Regular", size: 13))
                .foregroundColor(Color(red: 0.12, green: 0.14, blue: 0.23, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "block-stats[circle3-wide]/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 13))
                .foregroundColor(Color(red: 0.12, green: 0.14, blue: 0.23, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "block-stock/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "block-stock[selected]/background") {
            $0
                .background(Color(red: 0.95, green: 0.95, blue: 0.95, opacity: 1))
        }
        stylist.addStyle(identifier: "block/availability/available/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.5)
                }
                .font(Font.custom("Santral-Medium", size: 10))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 0.6))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "block/availability/available/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1333333333333333)
                }
                .font(Font.custom("SterlingSSm-Roman", size: 20))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(11)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "block/availability/out-of-stock/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.5)
                }
                .font(Font.custom("Santral-Medium", size: 10))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 0.6))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "block/availability/out-of-stock/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1333333333333333)
                }
                .font(Font.custom("SterlingSSm-Roman", size: 20))
                .foregroundColor(Color(red: 0.73, green: 0.05, blue: 0.05, opacity: 1))
                .lineSpacing(11)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "block/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0.8, green: 0.8, blue: 0.8, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "block/body") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.1)
                }
                .font(Font.custom("AvenirNext-DemiBold", size: 14))
                .foregroundColor(Color(red: 0.39, green: 0.4, blue: 0.46, opacity: 1))
                .lineSpacing(8)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "block/subtitle") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 10))
                .foregroundColor(Color(red: 0.46, green: 0.46, blue: 0.46, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "block/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-SemiBold", size: 20))
                .foregroundColor(Color(red: 0.13, green: 0.15, blue: 0.23, opacity: 1))
                .lineSpacing(6)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "block[available-hide]/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 10))
                .foregroundColor(Color(red: 0.39, green: 0.4, blue: 0.46, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "block[available]/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 10))
                .foregroundColor(Color(red: 0.39, green: 0.4, blue: 0.46, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "block[available]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1333333333333333)
                }
                .font(Font.custom("SantralW01-Regular", size: 20))
                .foregroundColor(Color(red: 0, green: 0.61, blue: 0.68, opacity: 1))
                .lineSpacing(5)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "block[in-stock]/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "block[out-of-stock-hide]/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 10))
                .foregroundColor(Color(red: 0.39, green: 0.4, blue: 0.46, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "block[out-of-stock]/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "block[out-of-stock]/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 10))
                .foregroundColor(Color(red: 0.39, green: 0.4, blue: 0.46, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "block[out-of-stock]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1333333333333333)
                }
                .font(Font.custom("SantralW01-Regular", size: 20))
                .foregroundColor(Color(red: 0.93, green: 0, blue: 0, opacity: 1))
                .lineSpacing(5)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "body") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 0.7))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "box-purchase-thumbnail/image/background") {
            $0
                .background(Color(red: 0.95, green: 0.96, blue: 0.98, opacity: 1).overlay(Image("d1dfb56cf342436cb051370564838256ff90c98b", bundle: nil).resizable().aspectRatio(contentMode: .fit)))
        }
        stylist.addStyle(identifier: "box-purchase-thumbnail/title") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 16))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(1)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-action-row/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0, green: 0, blue: 0, opacity: 0.24), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "button-action-row/block/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .shadow(color: Color(red: 0.91, green: 0.91, blue: 0.92, opacity: 1), radius: 0, x: 1, y: 0)
        }
        stylist.addStyle(identifier: "button-action-row/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.1846153846153847)
                }
                .font(Font.custom("Santral-Book", size: 12))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-action-row/tag-secondary/background") {
            $0
                .background(Color(red: 0.95, green: 0.95, blue: 0.95, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0.67, green: 0.69, blue: 0.75, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "button-action-row/tag-secondary/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("Santral-Book", size: 10))
                .foregroundColor(Color(red: 0.65, green: 0.66, blue: 0.7, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "button-action-row/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SterlingSSm-Roman", size: 15))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-action-row[disabled]/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1).overlay(Color(red: 0, green: 0, blue: 0, opacity: 0.06)))
        }
        stylist.addStyle(identifier: "button-action-row[disabled]/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.1857142857142857)
                }
                .font(Font.custom("Santral-Book", size: 13))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 0.6))
                .lineSpacing(3)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-action-row[disabled]/tag-secondary/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("Santral-Book", size: 10))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 0.6))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "button-action-row[disabled]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-SemiBold", size: 15))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 0.6))
                .lineSpacing(3)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-action-row[highlighted]/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0, green: 0, blue: 0, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "button-alert/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 0))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0.73, green: 0.05, blue: 0.05, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "button-alert/title") {
            $0
                .styleText { text in
                    text
                        .tracking(1)
                }
                .font(Font.custom("Santral-SemiBold", size: 11))
                .foregroundColor(Color(red: 0.73, green: 0.05, blue: 0.05, opacity: 1))
                .lineSpacing(5)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "button-badge/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 10))
                .foregroundColor(Color(red: 0.39, green: 0.4, blue: 0.46, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "button-badge/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("AvenirNext-DemiBold", size: 20))
                .foregroundColor(Color(red: 0.13, green: 0.15, blue: 0.23, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-badge[selected]/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 10))
                .foregroundColor(Color(red: 0.24, green: 0.4, blue: 0.81, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "button-badge[selected]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("AvenirNext-DemiBold", size: 20))
                .foregroundColor(Color(red: 0.24, green: 0.4, blue: 0.81, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-filters-avatar/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 1).overlay(Image("5c953cc19e315c165d7ba22a7547d815284a5ccb", bundle: nil).resizable().aspectRatio(contentMode: .fill)))
        }
        stylist.addStyle(identifier: "button-filters-avatar/badge/title") {
            $0
                .font(Font.custom("AvenirNext-Medium", size: 12))
                .foregroundColor(Color(red: 0.4, green: 0.42, blue: 0.51, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-filters-avatar/subtitle") {
            $0
                .font(Font.custom("SterlingSSm-Roman", size: 28))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(7)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-filters-avatar/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-filters-avatar[disabled]/badge/title") {
            $0
                .font(Font.custom("AvenirNext-Medium", size: 12))
                .foregroundColor(Color(red: 0.65, green: 0.66, blue: 0.69, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-filters-avatar[disabled]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("AvenirNext-Regular", size: 14))
                .foregroundColor(Color(red: 0.65, green: 0.66, blue: 0.69, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-filters-avatar[selected]/badge/title") {
            $0
                .font(Font.custom("AvenirNext-Medium", size: 12))
                .foregroundColor(Color(red: 0.24, green: 0.4, blue: 0.81, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-filters-avatar[selected]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-filters-multi/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0.91, green: 0.91, blue: 0.92, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "button-filters-multi/title") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 12))
                .foregroundColor(Color(red: 0.12, green: 0.14, blue: 0.23, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-filters-multi[disabled]/title") {
            $0
                .font(Font.custom("AvenirNext-Medium", size: 12))
                .foregroundColor(Color(red: 0.65, green: 0.66, blue: 0.69, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-filters-multi[selected]/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 1))
        }
        stylist.addStyle(identifier: "button-filters-multi[selected]/title") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 12))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-filters/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0.91, green: 0.91, blue: 0.92, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "button-filters/badge/title") {
            $0
                .font(Font.custom("AvenirNext-Medium", size: 12))
                .foregroundColor(Color(red: 0.4, green: 0.42, blue: 0.51, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-filters/info/title") {
            $0
                .font(Font.custom("AvenirNext-Medium", size: 12))
                .foregroundColor(Color(red: 0.12, green: 0.14, blue: 0.23, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-filters/title") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 0.12, green: 0.14, blue: 0.23, opacity: 1))
                .lineSpacing(1)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-filters[disabled]/badge/title") {
            $0
                .font(Font.custom("AvenirNext-Medium", size: 12))
                .foregroundColor(Color(red: 0.65, green: 0.66, blue: 0.69, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-filters[disabled]/info/title") {
            $0
                .font(Font.custom("AvenirNext-Medium", size: 12))
                .foregroundColor(Color(red: 0.65, green: 0.66, blue: 0.69, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-filters[disabled]/title") {
            $0
                .font(Font.custom("AvenirNext-Medium", size: 12))
                .foregroundColor(Color(red: 0.65, green: 0.66, blue: 0.69, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-filters[selected]/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 1))
        }
        stylist.addStyle(identifier: "button-filters[selected]/badge/title") {
            $0
                .font(Font.custom("AvenirNext-Medium", size: 12))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-filters[selected]/info/title") {
            $0
                .font(Font.custom("AvenirNext-Medium", size: 12))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-filters[selected]/title") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(1)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-icon-center/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 0))
        }
        stylist.addStyle(identifier: "button-icon-center/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("Santral-Book", size: 12))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "button-icon-center[disabled]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("Santral-Medium", size: 12))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 0.4))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "button-icon-left/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 0))
        }
        stylist.addStyle(identifier: "button-icon-left/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Book", size: 14))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(6)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-icon-right/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 0))
        }
        stylist.addStyle(identifier: "button-icon-right/badge/background") {
            $0
                .background(Color(red: 0.51, green: 0.85, blue: 0.82, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 25))
        }
        stylist.addStyle(identifier: "button-icon-right/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Book", size: 14))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(6)
                .multilineTextAlignment(.trailing)
                .frame(alignment: .trailing)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-icon-right[disabled]/title") {
            $0
                .font(Font.custom("Santral-Book", size: 14))
                .foregroundColor(Color(red: 0.52, green: 0.52, blue: 0.52, opacity: 1))
                .lineSpacing(6)
                .multilineTextAlignment(.trailing)
                .frame(alignment: .trailing)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-label/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0, green: 0, blue: 0, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "button-label/title") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 15))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(-1)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-label[disabled]/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1).overlay(Color(red: 0.98, green: 0.98, blue: 0.98, opacity: 1)))
        }
        stylist.addStyle(identifier: "button-label[disabled]/title") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 15))
                .foregroundColor(Color(red: 0.52, green: 0.52, blue: 0.52, opacity: 1))
                .lineSpacing(-1)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-label[focused]/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 1))
        }
        stylist.addStyle(identifier: "button-label[focused]/title") {
            $0
                .font(Font.custom("SantralW01-SemiBold", size: 15))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(-1)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-label[highlighted]/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1).overlay(Color(red: 0, green: 0, blue: 0, opacity: 1)))
        }
        stylist.addStyle(identifier: "button-label[highlighted]/title") {
            $0
                .font(Font.custom("SantralW01-SemiBold", size: 15))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(-1)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-primary/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 1))
        }
        stylist.addStyle(identifier: "button-primary/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.8)
                }
                .font(Font.custom("SantralW01-SemiBold", size: 11))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(5)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "button-primary[disabled]/background") {
            $0
                .background(Color(red: 0.98, green: 0.98, blue: 0.98, opacity: 1))
        }
        stylist.addStyle(identifier: "button-primary[disabled]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1714285714285714)
                }
                .font(Font.custom("SantralW01-SemiBold", size: 12))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 0.6))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "button-primary[highlighted]/background") {
            $0
                .background(Color(red: 0.47, green: 0.94, blue: 0.9, opacity: 1))
        }
        stylist.addStyle(identifier: "button-secondary/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0, green: 0, blue: 0, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "button-secondary/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.8)
                }
                .font(Font.custom("SantralW01-Regular", size: 11))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "button-secondary[disabled]/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1).overlay(Color(red: 0.9, green: 0.95, blue: 0.94, opacity: 0.3)))
        }
        stylist.addStyle(identifier: "button-secondary[disabled]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.8)
                }
                .font(Font.custom("SantralW01-Regular", size: 11))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 0.4))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "button-secondary[highlighted]/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 0.1))
        }
        stylist.addStyle(identifier: "button-secondary[highlighted]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.8)
                }
                .font(Font.custom("SantralW01-SemiBold", size: 11))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "button-swipe/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 1))
        }
        stylist.addStyle(identifier: "button-swipe[alert]/background") {
            $0
                .background(Color(red: 0.73, green: 0.05, blue: 0.05, opacity: 1))
        }
        stylist.addStyle(identifier: "button-tabbar/badge/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 25))
        }
        stylist.addStyle(identifier: "button-tabbar/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Book", size: 11))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(9)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-tabbar[disabled]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Book", size: 11))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 0.4))
                .lineSpacing(9)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-tabs/background") {
            $0
                .background(Color(red: 0.98, green: 0.98, blue: 0.97, opacity: 1))
        }
        stylist.addStyle(identifier: "button-tabs/divider/background") {
            $0
                .background(Color(red: 0.91, green: 0.91, blue: 0.92, opacity: 1))
        }
        stylist.addStyle(identifier: "button-tabs/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.5)
                }
                .font(Font.custom("SantralW01-Regular", size: 10))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "button-tabs/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.09333333333333331)
                }
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 0.12, green: 0.14, blue: 0.23, opacity: 1))
                .lineSpacing(11)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-tabs[selected]/background") {
            $0
                .background(Color(red: 0.98, green: 0.98, blue: 0.97, opacity: 1))
        }
        stylist.addStyle(identifier: "button-tabs[selected]/divider/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 1))
        }
        stylist.addStyle(identifier: "button-tabs[selected]/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.5)
                }
                .font(Font.custom("SantralW01-Regular", size: 10))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "button-tabs[selected]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.5)
                }
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(11)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-tabswitch/background") {
            $0
                .background(Color(red: 0.96, green: 0.95, blue: 0.95, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 4))
        }
        stylist.addStyle(identifier: "button-tabswitch/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Book", size: 14))
                .foregroundColor(Color(red: 0.04, green: 0.08, blue: 0.2, opacity: 1))
                .lineSpacing(1)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-tabswitch[selected]/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 4))
        }
        stylist.addStyle(identifier: "button-tabswitch[selected]/badge/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.4545454545454545)
                }
                .font(Font.custom("AvenirNext-Medium", size: 10))
                .foregroundColor(Color(red: 0.04, green: 0.08, blue: 0.2, opacity: 1))
                .lineSpacing(-2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "button-tabswitch[selected]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Book", size: 14))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(1)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-tertiary/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 0))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0, green: 0, blue: 0, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "button-tertiary/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-tertiary[disabled]/background") {
            $0
                .background(Color(red: 0.98, green: 0.98, blue: 0.98, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0, green: 0, blue: 0, opacity: 0.08), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "button-tertiary[disabled]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 12))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 0.08))
                .lineSpacing(2)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "button-tertiary[highlighted]/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 0.1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0, green: 0, blue: 0, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "button-tertiary[highlighted]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2166666666666667)
                }
                .font(Font.custom("SantralW01-SemiBold", size: 13))
                .foregroundColor(Color(red: 0.18, green: 0.73, blue: 0.74, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-tertiary[selected]/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 1))
        }
        stylist.addStyle(identifier: "button-tertiary[selected]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2166666666666667)
                }
                .font(Font.custom("SantralW01-SemiBold", size: 13))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "button-toolbar/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "button-toolbar/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Regular", size: 13))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "calendar-day/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 25))
        }
        stylist.addStyle(identifier: "calendar-day/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 16))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "calendar-day[disabled]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 16))
                .foregroundColor(Color(red: 0.52, green: 0.52, blue: 0.52, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "calendar-day[highlighted]/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 0.12))
                .clipShape(RoundedRectangle(cornerRadius: 25))
        }
        stylist.addStyle(identifier: "calendar-day[highlighted]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 16))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "calendar-day[selected]/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 25))
        }
        stylist.addStyle(identifier: "calendar-day[selected]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Semibold", size: 16))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "calendar/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "calendar/button-tertiary/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 0))
        }
        stylist.addStyle(identifier: "calendar/button-tertiary[highlighted]/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 0))
        }
        stylist.addStyle(identifier: "calendar/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 13))
                .foregroundColor(Color(red: 0.56, green: 0.57, blue: 0.64, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "calendar/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 15))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "camera-view/background") {
            $0
                .background(Color(red: 0.96, green: 0.94, blue: 0.92, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0, green: 0, blue: 0, opacity: 0.12), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "card[list]/body") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Book", size: 13))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(-3)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "card[list]/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-SemiBold", size: 14))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(6)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "card[list]/tag-primary/background") {
            $0
                .background(Color(red: 0.92, green: 0.9, blue: 0.87, opacity: 1))
        }
        stylist.addStyle(identifier: "card[list]/tag-primary/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.18)
                }
                .font(Font.custom("Santral-Book", size: 10))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(3)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "card[list]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-SemiBold", size: 16))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(8)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "carousel/heading/divider/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "carousel[large]/tile/subtitle") {
            $0
                .font(Font.custom("Santral-Book", size: 14))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(6)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "client-row-custom/info/subtitle") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 0.52, green: 0.52, blue: 0.52, opacity: 1))
                .lineSpacing(3)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "client-row-custom/info/title") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(3)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "client-row-custom/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 17))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "client-row-custom[highlighted]/info/subtitle") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 0.52, green: 0.52, blue: 0.52, opacity: 1))
                .lineSpacing(3)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "client-row-custom[highlighted]/info/title") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(3)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "client-row-custom[highlighted]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 17))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "client-row/info/subtitle") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 0.52, green: 0.52, blue: 0.52, opacity: 1))
                .lineSpacing(3)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "client-row/info/title") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(3)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "client-row/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 17))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "clients/create/collapsable/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 0))
        }
        stylist.addStyle(identifier: "clients/create/message-view/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 0))
        }
        stylist.addStyle(identifier: "clients/create/modal/background") {
            $0
                .background(Color(red: 0.98, green: 0.98, blue: 0.97, opacity: 1))
        }
        stylist.addStyle(identifier: "clients/edit/background") {
            $0
                .background(Color(red: 0.98, green: 0.98, blue: 0.97, opacity: 1))
        }
        stylist.addStyle(identifier: "clients/edit/message-view/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 0))
        }
        stylist.addStyle(identifier: "clients/edit/modal/background") {
            $0
                .background(Color(red: 0.98, green: 0.98, blue: 0.97, opacity: 1))
        }
        stylist.addStyle(identifier: "clients/profile/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "clients/profile/heading[featured]/divider/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 0))
        }
        stylist.addStyle(identifier: "clients/profile/navbar/background") {
            $0
                .background(Color(red: 0.96, green: 0.94, blue: 0.92, opacity: 1))
        }
        stylist.addStyle(identifier: "clients/profile/navbar/divider/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 0.12))
        }
        stylist.addStyle(identifier: "clients[featured]/button-icon-left/title") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 16))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "clients[featured]/navbar/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SterlingSSm-Roman", size: 18))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "clients[featured]/status-bar/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "clients[mylist]/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "clients[mylist]/button-icon-right/title") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 16))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "clients[mylist]/create/modal/background") {
            $0
                .background(Color(red: 0.98, green: 0.98, blue: 0.97, opacity: 1))
        }
        stylist.addStyle(identifier: "clients[mylist]/navbar/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SterlingSSm-Roman", size: 18))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "clients[profile]/block/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0.8, green: 0.8, blue: 0.8, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "clients[profile]/navbar/background") {
            $0
                .background(Color(red: 0.98, green: 0.98, blue: 0.97, opacity: 1))
        }
        stylist.addStyle(identifier: "clients[search]/status-bar/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 1))
        }
        stylist.addStyle(identifier: "collapsable/body") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Book", size: 13))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(6)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "collapsable/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SterlingSSm-Roman", size: 15))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "contactable/background") {
            $0
                .background(Color(red: 0.42, green: 0.6, blue: 0.04, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 25))
        }
        stylist.addStyle(identifier: "contactable[disabled]/background") {
            $0
                .background(Color(red: 0.93, green: 0, blue: 0, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 25))
        }
        stylist.addStyle(identifier: "curations/accordion/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Book", size: 19))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(-2)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "curations/collapsable/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Book", size: 19))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(-2)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "curations/navbar/divider/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 0.12))
        }
        stylist.addStyle(identifier: "dashboard/button-filters[selected]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 13))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "dashboard/subheading/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1866666666666667)
                }
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(5)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "date/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "date/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 10))
                .foregroundColor(Color(red: 0.39, green: 0.4, blue: 0.46, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "date/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 22))
                .foregroundColor(Color(red: 0.12, green: 0.14, blue: 0.23, opacity: 1))
                .lineSpacing(6)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "divider/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 0.12))
        }
        stylist.addStyle(identifier: "divider/overlay") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "divider/title") {
            $0
                .styleText { text in
                    text
                        .tracking(1.2)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 11))
                .foregroundColor(Color(red: 0.32, green: 0.34, blue: 0.44, opacity: 1))
                .lineSpacing(-3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "divider[large]/background") {
            $0
                .background(Color(red: 0.95, green: 0.96, blue: 0.97, opacity: 1))
        }
        stylist.addStyle(identifier: "event-header/block/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 0))
        }
        stylist.addStyle(identifier: "event-header/block/subtitle") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 11))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "event-header/block/title") {
            $0
                .font(Font.custom("SantralW01-SemiBold", size: 15))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(1)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "event-header/subtitle") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "event-header/title") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 18))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "event/block/background") {
            $0
                .background(Color(red: 0.85, green: 0.85, blue: 0.85, opacity: 0))
        }
        stylist.addStyle(identifier: "event/header/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1).overlay(Image("d1dfb56cf342436cb051370564838256ff90c98b", bundle: nil).resizable().aspectRatio(contentMode: .fill)))
        }
        stylist.addStyle(identifier: "event/header/overlay") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 0.2).overlay(LinearGradient(gradient: Gradient(stops:[.init(color: Color(red: 0, green: 0, blue: 0, opacity: 1), location: 0),.init(color: Color(red: 0, green: 0, blue: 0, opacity: 0), location: 1)]), startPoint: UnitPoint(x: 0.5, y: 1), endPoint: UnitPoint(x: 0.5, y: 0))))
        }
        stylist.addStyle(identifier: "expandable/body") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Book", size: 13))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 0.8))
                .lineSpacing(6)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "expandable/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.16)
                }
                .font(Font.custom("Santral-Book", size: 12.5))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(6.5)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "fab/background") {
            $0
                .background(LinearGradient(gradient: Gradient(stops:[.init(color: Color(red: 1, green: 1, blue: 1, opacity: 0), location: 0),.init(color: Color(red: 1, green: 1, blue: 1, opacity: 1), location: 1)]), startPoint: UnitPoint(x: 0.5, y: 0), endPoint: UnitPoint(x: 0.5, y: 0.55)))
        }
        stylist.addStyle(identifier: "fab/divider/background") {
            $0
                .background(Color(red: 0.95, green: 0.95, blue: 0.95, opacity: 0))
        }
        stylist.addStyle(identifier: "fab/info/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1466666666666667)
                }
                .font(Font.custom("SterlingSSm-Roman", size: 11))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(6)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "filters/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "filters/button-filters[selected]/title") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 12))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-field-message/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Book", size: 12))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 0.75))
                .lineSpacing(2)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-field/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 0))
        }
        stylist.addStyle(identifier: "form-field/badge/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 0))
                .clipShape(RoundedRectangle(cornerRadius: 25))
        }
        stylist.addStyle(identifier: "form-field/badge/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("AvenirNext-Medium", size: 12))
                .foregroundColor(Color(red: 0.4, green: 0.42, blue: 0.51, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-field/button-tertiary/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 0))
        }
        stylist.addStyle(identifier: "form-field/button-tertiary/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2166666666666667)
                }
                .font(Font.custom("SantralW01-SemiBold", size: 13))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-field/form-field-title/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SterlingSSm-Roman", size: 14))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-field/image/background") {
            $0
                .background(Color(red: 0.9, green: 0.93, blue: 0.95, opacity: 1).overlay(Image("d1dfb56cf342436cb051370564838256ff90c98b", bundle: nil).resizable().aspectRatio(contentMode: .fill)))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 1, green: 1, blue: 1, opacity: 1), style: StrokeStyle(lineWidth: 2, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0.91, green: 0.91, blue: 0.92, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "form-field/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SterlingSSm-Roman", size: 12.5))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(4.5)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-field/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Regular", size: 15))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(5)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-field[disabled]/badge/title") {
            $0
                .font(Font.custom("Santral-Book", size: 12))
                .foregroundColor(Color(red: 0.82, green: 0.84, blue: 0.87, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-field[disabled]/button-tertiary/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2166666666666667)
                }
                .font(Font.custom("Santral-SemiBold", size: 13))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 0.6))
                .lineSpacing(4)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-field[disabled]/form-field-message/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("Santral-Book", size: 12))
                .foregroundColor(Color(red: 0.82, green: 0.84, blue: 0.87, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-field[disabled]/form-field-title/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SterlingSSm-Roman", size: 14))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 0.5))
                .lineSpacing(3)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-field[disabled]/form-type-button/info/title") {
            $0
                .font(Font.custom("Santral-Book", size: 12))
                .foregroundColor(Color(red: 0.65, green: 0.66, blue: 0.69, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-field[disabled]/form-type-button/title") {
            $0
                .font(Font.custom("AvenirNext-Medium", size: 12))
                .foregroundColor(Color(red: 0.65, green: 0.66, blue: 0.69, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-field[disabled]/form-type-picklist/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1764705882352941)
                }
                .font(Font.custom("SantralW01-Regular", size: 15))
                .foregroundColor(Color(red: 0.65, green: 0.66, blue: 0.69, opacity: 1))
                .lineSpacing(7)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-field[disabled]/form-type-signature/body") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("Santral-Regular", size: 14))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 0.6))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-field[disabled]/form-type-signature/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.1785714285714286)
                }
                .font(Font.custom("SterlingSSm-Roman", size: 12.5))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 0.6))
                .lineSpacing(4.5)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-field[disabled]/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("Santral-Book", size: 14))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 0.5))
                .lineSpacing(3)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-field[disabled]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 0.5))
                .lineSpacing(8)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-field[error]/background") {
            $0
                .background(Color(red: 0.97, green: 0.95, blue: 0.95, opacity: 1))
        }
        stylist.addStyle(identifier: "form-field[error]/divider/background") {
            $0
                .background(Color(red: 0.93, green: 0, blue: 0, opacity: 1))
        }
        stylist.addStyle(identifier: "form-field[error]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Book", size: 14))
                .foregroundColor(Color(red: 0.9, green: 0.03, blue: 0.22, opacity: 1))
                .lineSpacing(6)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-field[placeholder]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Regular", size: 15))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 0.6))
                .lineSpacing(5)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-field[warning]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1882352941176471)
                }
                .font(Font.custom("SantralW01-Regular", size: 16))
                .foregroundColor(Color(red: 0.88, green: 0.57, blue: 0, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-group/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 8))
        }
        stylist.addStyle(identifier: "form-type-button/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0.91, green: 0.91, blue: 0.92, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "form-type-button/badge/title") {
            $0
                .font(Font.custom("SantralW01-Light", size: 12))
                .foregroundColor(Color(red: 0.12, green: 0.14, blue: 0.23, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-type-button/info/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 12))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-type-button/title") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 12))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-type-button[disabled]/background") {
            $0
                .background(Color(red: 0.91, green: 0.91, blue: 0.92, opacity: 1).overlay(Color(red: 1, green: 1, blue: 1, opacity: 0.5)))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0.91, green: 0.91, blue: 0.92, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "form-type-button[disabled]/badge/title") {
            $0
                .font(Font.custom("SantralW01-Light", size: 12))
                .foregroundColor(Color(red: 0.52, green: 0.52, blue: 0.52, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-type-button[disabled]/info/title") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 12))
                .foregroundColor(Color(red: 0.52, green: 0.52, blue: 0.52, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-type-button[selected-disabled]/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 1))
        }
        stylist.addStyle(identifier: "form-type-button[selected-disabled]/info/title ") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 12))
                .foregroundColor(Color(red: 0.52, green: 0.52, blue: 0.52, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-type-button[selected-disabled]/title") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 12))
                .foregroundColor(Color(red: 0.52, green: 0.52, blue: 0.52, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-type-button[selected]/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 1))
        }
        stylist.addStyle(identifier: "form-type-button[selected]/badge/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("AvenirNext-Medium", size: 12))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-type-button[selected]/info/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 12))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-type-button[selected]/title") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 12))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-type-calendar-week/button-tertiary[highlighted]/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "form-type-calendar-week/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 13))
                .foregroundColor(Color(red: 0.56, green: 0.57, blue: 0.64, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "form-type-calendar-week/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 15))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "form-type-calendar/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 13))
                .foregroundColor(Color(red: 0.56, green: 0.57, blue: 0.64, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "form-type-calendar/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("AvenirNext-Medium", size: 15))
                .foregroundColor(Color(red: 0.24, green: 0.4, blue: 0.81, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "form-type-client[disabled]/info-label/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("AvenirNext-Medium", size: 14))
                .foregroundColor(Color(red: 0.65, green: 0.66, blue: 0.69, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-type-client[disabled]/info-label/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("AvenirNext-Medium", size: 14))
                .foregroundColor(Color(red: 0.65, green: 0.66, blue: 0.69, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-type-client[disabled]/info/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("AvenirNext-Medium", size: 14))
                .foregroundColor(Color(red: 0.65, green: 0.66, blue: 0.69, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-type-client[disabled]/info/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("AvenirNext-Medium", size: 14))
                .foregroundColor(Color(red: 0.65, green: 0.66, blue: 0.69, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-type-client[disabled]/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 15))
                .foregroundColor(Color(red: 0.82, green: 0.84, blue: 0.87, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-type-client[disabled]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1764705882352941)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 15))
                .foregroundColor(Color(red: 0.82, green: 0.84, blue: 0.87, opacity: 1))
                .lineSpacing(5)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-type-image-sm/background") {
            $0
                .background(Color(red: 0.91, green: 0.93, blue: 0.95, opacity: 1).overlay(Image("5c953cc19e315c165d7ba22a7547d815284a5ccb", bundle: nil).resizable().aspectRatio(contentMode: .fill)))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 1, green: 1, blue: 1, opacity: 1), style: StrokeStyle(lineWidth: 2, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0.91, green: 0.91, blue: 0.92, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "form-type-image-sm/overlay") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 0))
        }
        stylist.addStyle(identifier: "form-type-image-sm/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 15))
                .foregroundColor(Color(red: 0.13, green: 0.15, blue: 0.23, opacity: 1))
                .lineSpacing(5)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "form-type-image-sm[disabled]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 15))
                .foregroundColor(Color(red: 0.57, green: 0.57, blue: 0.57, opacity: 1))
                .lineSpacing(5)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "form-type-image/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1).overlay(Image("5c953cc19e315c165d7ba22a7547d815284a5ccb", bundle: nil).resizable().aspectRatio(contentMode: .fill)))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 1, green: 1, blue: 1, opacity: 1), style: StrokeStyle(lineWidth: 2, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0, green: 0, blue: 0, opacity: 0.24), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "form-type-image/info/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.1857142857142857)
                }
                .font(Font.custom("Santral-Book", size: 13))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(1)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-type-image/overlay") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 0))
        }
        stylist.addStyle(identifier: "form-type-image/title") {
            $0
                .font(Font.custom("Santral-Book", size: 28))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(10)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-type-image[disabled]/badge/title") {
            $0
                .font(Font.custom("Santral-Book", size: 12))
                .foregroundColor(Color(red: 0.82, green: 0.84, blue: 0.87, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-type-image[disabled]/info/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Book", size: 14))
                .foregroundColor(Color(red: 0.65, green: 0.66, blue: 0.69, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-type-image[selected]/badge/title") {
            $0
                .font(Font.custom("Santral-Book", size: 12))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-type-image[selected]/info/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Medium", size: 14))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-type-picklist/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1764705882352941)
                }
                .font(Font.custom("SantralW01-Regular", size: 15))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(7)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-type-profile-photo/title") {
            $0
                .font(Font.custom("AvenirNext-Regular", size: 36))
                .foregroundColor(Color(red: 0.12, green: 0.14, blue: 0.23, opacity: 1))
                .lineSpacing(13)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-type-select-inline[disabled]/badge/title") {
            $0
                .font(Font.custom("AvenirNext-Medium", size: 12))
                .foregroundColor(Color(red: 0.82, green: 0.84, blue: 0.87, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-type-select-inline[disabled]/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 15))
                .foregroundColor(Color(red: 0.82, green: 0.84, blue: 0.87, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-type-select-inline[disabled]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 17))
                .foregroundColor(Color(red: 0.82, green: 0.84, blue: 0.87, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-type-select-stacked[disabled]/badge/title") {
            $0
                .font(Font.custom("AvenirNext-Medium", size: 12))
                .foregroundColor(Color(red: 0.82, green: 0.84, blue: 0.87, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-type-select-stacked[disabled]/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 15))
                .foregroundColor(Color(red: 0.82, green: 0.84, blue: 0.87, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-type-select-stacked[disabled]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1764705882352941)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 15))
                .foregroundColor(Color(red: 0.82, green: 0.84, blue: 0.87, opacity: 1))
                .lineSpacing(5)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-type-select[disabled]/badge/title") {
            $0
                .font(Font.custom("AvenirNext-Medium", size: 12))
                .foregroundColor(Color(red: 0.82, green: 0.84, blue: 0.87, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-type-select[disabled]/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 15))
                .foregroundColor(Color(red: 0.82, green: 0.84, blue: 0.87, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-type-select[disabled]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1764705882352941)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 15))
                .foregroundColor(Color(red: 0.82, green: 0.84, blue: 0.87, opacity: 1))
                .lineSpacing(5)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-type-title/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1789473684210526)
                }
                .font(Font.custom("SterlingSSm-Roman", size: 17))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "form-type-toggle/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1764705882352941)
                }
                .font(Font.custom("SantralW01-Regular", size: 15))
                .foregroundColor(Color(red: 0.46, green: 0.46, blue: 0.46, opacity: 1))
                .lineSpacing(7)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "graph-item/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 25))
        }
        stylist.addStyle(identifier: "graph-item[accent]/background") {
            $0
                .background(Color(red: 0, green: 0.61, blue: 0.68, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 25))
        }
        stylist.addStyle(identifier: "graph-item[eight]/background") {
            $0
                .background(Color(red: 0.25, green: 0.8, blue: 0.85, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 25))
        }
        stylist.addStyle(identifier: "graph-item[five]/background") {
            $0
                .background(Color(red: 0, green: 0.65, blue: 0.62, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 25))
        }
        stylist.addStyle(identifier: "graph-item[four]/background") {
            $0
                .background(Color(red: 1, green: 0.76, blue: 0.75, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 25))
        }
        stylist.addStyle(identifier: "graph-item[nine]/background") {
            $0
                .background(Color(red: 0.64, green: 0.91, blue: 0.69, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 25))
        }
        stylist.addStyle(identifier: "graph-item[one]/background") {
            $0
                .background(Color(red: 0.85, green: 0.65, blue: 0.89, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 25))
        }
        stylist.addStyle(identifier: "graph-item[seven]/background") {
            $0
                .background(Color(red: 0.78, green: 0.7, blue: 0.87, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 25))
        }
        stylist.addStyle(identifier: "graph-item[six]/background") {
            $0
                .background(Color(red: 1, green: 0.85, blue: 0.73, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 25))
        }
        stylist.addStyle(identifier: "graph-item[ten]/background") {
            $0
                .background(Color(red: 0.74, green: 0.97, blue: 0.57, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 25))
        }
        stylist.addStyle(identifier: "graph-item[three]/background") {
            $0
                .background(Color(red: 1, green: 0.84, blue: 0, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 25))
        }
        stylist.addStyle(identifier: "graph-item[two]/background") {
            $0
                .background(Color(red: 0.53, green: 0.81, blue: 0.92, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 25))
        }
        stylist.addStyle(identifier: "graph/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 5))
        }
        stylist.addStyle(identifier: "heading-feature/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 0))
        }
        stylist.addStyle(identifier: "heading-feature/divider/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 0))
        }
        stylist.addStyle(identifier: "heading-feature/info/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Book", size: 12))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(5)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "heading-feature/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.1666666666666667)
                }
                .font(Font.custom("SterlingSSm-Roman", size: 20))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(1)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "heading/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 14))
                .foregroundColor(Color(red: 0.65, green: 0.66, blue: 0.69, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "heading/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SterlingSSm-Roman", size: 18))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(-1)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "heading[action-right]/button-tertiary/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0, green: 0, blue: 0, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "heading[action-right]/button-tertiary/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.18)
                }
                .font(Font.custom("Santral-SemiBold", size: 10))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(10)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "heading[action-right]/divider/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "heading[error]/divider/background") {
            $0
                .background(Color(red: 0.93, green: 0, blue: 0, opacity: 1))
        }
        stylist.addStyle(identifier: "heading[error]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 19))
                .foregroundColor(Color(red: 0.93, green: 0, blue: 0, opacity: 1))
                .lineSpacing(-2)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "heading[feature]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SterlingSSm-Roman", size: 22))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(-3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "home-indicator/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 1))
        }
        stylist.addStyle(identifier: "home/news/image/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1).overlay(Image("d1dfb56cf342436cb051370564838256ff90c98b", bundle: nil).resizable().aspectRatio(contentMode: .fill)))
        }
        stylist.addStyle(identifier: "home/news/subtitle") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 13))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(8)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "home/news/title") {
            $0
                .font(Font.custom("SantralW01-SemiBold", size: 15))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(7)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "homepage/navbar/background") {
            $0
                .background(Color(red: 0.98, green: 0.98, blue: 0.97, opacity: 1))
        }
        stylist.addStyle(identifier: "homepage/navbar/large-title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SterlingSSm-Roman", size: 32))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(8)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "image/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1).overlay(Image("d1dfb56cf342436cb051370564838256ff90c98b", bundle: nil).resizable().aspectRatio(contentMode: .fill)))
        }
        stylist.addStyle(identifier: "image/line") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 1))
        }
        stylist.addStyle(identifier: "image/status-bar/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "image/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SterlingSSm-Roman", size: 18))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(6)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "image[disabled]/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1).overlay(Image("d1dfb56cf342436cb051370564838256ff90c98b", bundle: nil).resizable().aspectRatio(contentMode: .fit)))
        }
        stylist.addStyle(identifier: "image[highlighted]/background") {
            $0
                .background(Color(red: 0.9, green: 0.95, blue: 0.94, opacity: 1).overlay(Image("d1dfb56cf342436cb051370564838256ff90c98b", bundle: nil).resizable().aspectRatio(contentMode: .fit)))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0, green: 0, blue: 0, opacity: 1), style: StrokeStyle(lineWidth: 2, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "image[icon-highlighted]/background") {
            $0
                .background(Color(red: 0.9, green: 0.95, blue: 0.94, opacity: 1).overlay(Image("d1dfb56cf342436cb051370564838256ff90c98b", bundle: nil).resizable().aspectRatio(contentMode: .fit)))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0.51, green: 0.85, blue: 0.82, opacity: 1), style: StrokeStyle(lineWidth: 2, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "image[loading]/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1).overlay(Color(red: 0.94, green: 0.94, blue: 0.94, opacity: 1)).overlay(Image("c80a0f85526b77a2b51e37b4a5724b134ab2762c", bundle: nil).resizable().aspectRatio(contentMode: .fill)))
        }
        stylist.addStyle(identifier: "image[placeholder]/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1).overlay(Image("d1dfb56cf342436cb051370564838256ff90c98b", bundle: nil).resizable().aspectRatio(contentMode: .fill)).overlay(Color(red: 1, green: 1, blue: 1, opacity: 0.5)))
        }
        stylist.addStyle(identifier: "indicator/background") {
            $0
                .background(Color(red: 0, green: 0.61, blue: 0.68, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 25))
        }
        stylist.addStyle(identifier: "info-label/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 0))
        }
        stylist.addStyle(identifier: "info-label/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1866666666666667)
                }
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 0.52, green: 0.52, blue: 0.52, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "info-label/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Book", size: 12))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(5)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "info-label[error]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Medium", size: 12))
                .foregroundColor(Color(red: 0.9, green: 0.03, blue: 0.22, opacity: 1))
                .lineSpacing(5)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "info/background") {
            $0
                .background(Color(red: 0.95, green: 0.95, blue: 0.95, opacity: 0))
        }
        stylist.addStyle(identifier: "info/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1866666666666667)
                }
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 0.52, green: 0.52, blue: 0.52, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "info/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.16)
                }
                .font(Font.custom("SantralW01-Regular", size: 12))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(5)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "info[label-highlighted]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Semibold", size: 15))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "input/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "input/body") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 15))
                .foregroundColor(Color(red: 0.65, green: 0.66, blue: 0.7, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "input/carousel/overlay") {
            $0
                .overlay(RoundedRectangle(cornerRadius: 15).strokeBorder(Color(red: 1, green: 1, blue: 1, opacity: 1), style: StrokeStyle(lineWidth: 2, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
                .clipShape(RoundedRectangle(cornerRadius: 15))
        }
        stylist.addStyle(identifier: "input/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1785714285714285)
                }
                .font(Font.custom("SantralW01-Regular", size: 12.5))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(4.5)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "input/tag-status/background") {
            $0
                .background(Color(red: 0.96, green: 0.94, blue: 0.92, opacity: 0.95))
        }
        stylist.addStyle(identifier: "input/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1764705882352941)
                }
                .font(Font.custom("SantralW01-Regular", size: 15))
                .foregroundColor(Color(red: 0.46, green: 0.46, blue: 0.46, opacity: 1))
                .lineSpacing(7)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "input[blurred]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1764705882352941)
                }
                .font(Font.custom("SantralW01-Regular", size: 15))
                .foregroundColor(Color(red: 0.65, green: 0.66, blue: 0.7, opacity: 1))
                .lineSpacing(7)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "input[disabled]/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 0.65, green: 0.66, blue: 0.7, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "input[disabled]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1764705882352942)
                }
                .font(Font.custom("SantralW01-Regular", size: 15))
                .foregroundColor(Color(red: 0.65, green: 0.66, blue: 0.7, opacity: 1))
                .lineSpacing(7)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "input[error]/divider/background") {
            $0
                .background(Color(red: 0.93, green: 0, blue: 0, opacity: 1))
        }
        stylist.addStyle(identifier: "input[error]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1764705882352941)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 15))
                .foregroundColor(Color(red: 0.93, green: 0, blue: 0, opacity: 1))
                .lineSpacing(7)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "input[radio-box]/body") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 15))
                .foregroundColor(Color(red: 0.65, green: 0.66, blue: 0.7, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.trailing)
                .frame(alignment: .trailing)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "input[tag]/tag-secondary/background") {
            $0
        }
        stylist.addStyle(identifier: "input[tag]/tag-secondary/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Bold", size: 11))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(-1)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "jewelry-box-carousel/divider/background") {
            $0
        }
        stylist.addStyle(identifier: "jewelry-box-tile/background") {
            $0
        }
        stylist.addStyle(identifier: "jewelry-box-tile/image/background") {
            $0
                .background(Color(red: 0.98, green: 0.98, blue: 0.97, opacity: 1))
        }
        stylist.addStyle(identifier: "jewelry-box-tile/image/icon/background") {
            $0
                .background(Color(red: 0.98, green: 0.98, blue: 0.97, opacity: 1).overlay(Image("d1dfb56cf342436cb051370564838256ff90c98b", bundle: nil).resizable().aspectRatio(contentMode: .fit)))
        }
        stylist.addStyle(identifier: "jewelry-box-tile/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 0.52, green: 0.52, blue: 0.52, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "jewelry-box-tile/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1764705882352941)
                }
                .font(Font.custom("SantralW01-Bold", size: 15))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "jewelry-box/block-stats/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 2).strokeBorder(Color(red: 0.93, green: 0.93, blue: 0.93, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
                .clipShape(RoundedRectangle(cornerRadius: 2))
                .shadow(color: Color(red: 0, green: 0, blue: 0, opacity: 0.06), radius: 4, x: 0, y: 0)
        }
        stylist.addStyle(identifier: "jewelry-box/block-stats/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1894736842105263)
                }
                .font(Font.custom("SantralW01-SemiBold", size: 18))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(-1)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "jewelry-box/stat-item/background") {
            $0
        }
        stylist.addStyle(identifier: "jewelry-box/stat-item/subtitle") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 13))
                .foregroundColor(Color(red: 0.21, green: 0.21, blue: 0.21, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "jewelry-box/stat-item/title") {
            $0
                .font(Font.custom("SantralW01-SemiBold", size: 13))
                .foregroundColor(Color(red: 0.21, green: 0.21, blue: 0.21, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.trailing)
                .frame(alignment: .trailing)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "line") {
            $0
                .overlay(Rectangle().strokeBorder(Color(red: 0.56, green: 0.57, blue: 0.64, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 2), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "list-row/body") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2125)
                }
                .font(Font.custom("SantralW01-Regular", size: 17))
                .foregroundColor(Color(red: 0.52, green: 0.52, blue: 0.52, opacity: 1))
                .lineSpacing(5)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "list-row/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("Santral-Book", size: 16))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(1)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "list-row[double-edit]/body") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 16))
                .foregroundColor(Color(red: 0.65, green: 0.66, blue: 0.7, opacity: 1))
                .lineSpacing(1)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "list-row[highlighted]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1777777777777778)
                }
                .font(Font.custom("SantralW01-Regular", size: 16))
                .foregroundColor(Color(red: 0.73, green: 0.05, blue: 0.05, opacity: 1))
                .lineSpacing(1)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "list-row[stacked]/body") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Book", size: 12))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 0.6))
                .lineSpacing(10)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "list-row[task]/body") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Book", size: 16))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(6)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "list-row[task]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SterlingSSm-Roman", size: 16))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(9)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "list/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "login/background") {
            $0
                .background(Image("a5d794a6e2e68323cfdf384f3f803d1371179103", bundle: nil).resizable().aspectRatio(contentMode: .fill))
        }
        stylist.addStyle(identifier: "login/home-indicator/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 1))
        }
        stylist.addStyle(identifier: "login/status-bar/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 1))
        }
        stylist.addStyle(identifier: "login/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "login/subtitle 2") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "login/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1888888888888889)
                }
                .font(Font.custom("SantralW01-Regular", size: 17))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "login/title 2") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1888888888888889)
                }
                .font(Font.custom("SantralW01-Regular", size: 17))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "login[keycloak]/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "login[keycloak]/overlay") {
            $0
                .background(Image("f05d87b1d1ab0c7cac15909deb2df866c168cca5", bundle: nil).resizable().aspectRatio(contentMode: .fill))
        }
        stylist.addStyle(identifier: "message-view/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "message-view/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Book", size: 15))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "message-view/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SterlingSSm-Roman", size: 24))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(-2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "modal/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "modal/banner/background") {
            $0
                .background(Color(red: 0.9, green: 0.95, blue: 0.94, opacity: 1))
        }
        stylist.addStyle(identifier: "modal/banner/divider/background") {
            $0
                .background(Color(red: 0.9, green: 0.95, blue: 0.94, opacity: 1))
        }
        stylist.addStyle(identifier: "modal/button-icon-left/title") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 16))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "modal/button-icon-right/title") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 16))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.trailing)
                .frame(alignment: .trailing)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "modal/button-icon-right[disabled]/title") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 16))
                .foregroundColor(Color(red: 0.65, green: 0.66, blue: 0.7, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.trailing)
                .frame(alignment: .trailing)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "modal/heading/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "modal/navbar/background") {
            $0
                .background(Color(red: 0.98, green: 0.98, blue: 0.97, opacity: 1))
        }
        stylist.addStyle(identifier: "modal/navbar/button-icon-left/title") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 16))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(4)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "modal/navbar/button-icon-right/title") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 16))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.trailing)
                .frame(alignment: .trailing)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "modal/navbar/divider/background") {
            $0
                .background(Color(red: 0.96, green: 0.94, blue: 0.92, opacity: 1))
        }
        stylist.addStyle(identifier: "modal/navbar/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SterlingText-Roman", size: 18))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "modal/search/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "modal/search[highlighted]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 16))
                .foregroundColor(Color(red: 0.12, green: 0.14, blue: 0.23, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "modal/searchbar/background") {
            $0
                .background(Color(red: 0.98, green: 0.98, blue: 0.97, opacity: 1))
        }
        stylist.addStyle(identifier: "modal/searchbar/divider/background") {
            $0
                .background(Color(red: 0.96, green: 0.95, blue: 0.95, opacity: 1))
        }
        stylist.addStyle(identifier: "modal/searchbar/search/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "modal/status-bar/background") {
            $0
                .background(Color(red: 0.85, green: 0.85, blue: 0.85, opacity: 1))
        }
        stylist.addStyle(identifier: "modal/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Book", size: 12))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(5)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "modal/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SterlingSSm-Roman", size: 18))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(11)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "navbar-customized/background") {
            $0
                .background(Image("853732577995ec08625706620b0235b0184b90e8", bundle: nil).resizable().aspectRatio(contentMode: .fill))
        }
        stylist.addStyle(identifier: "navbar-customized/button-icon-left/title") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 16))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "navbar-customized/overlay") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 0.3).overlay(LinearGradient(gradient: Gradient(stops:[.init(color: Color(red: 0, green: 0, blue: 0, opacity: 0.5), location: 0),.init(color: Color(red: 0, green: 0, blue: 0, opacity: 0), location: 1)]), startPoint: UnitPoint(x: 0.5, y: 0), endPoint: UnitPoint(x: 0.5, y: 1))))
        }
        stylist.addStyle(identifier: "navbar-customized/search/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 0.2))
        }
        stylist.addStyle(identifier: "navbar-customized/search/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 16))
                .foregroundColor(Color(red: 0.94, green: 0.94, blue: 0.94, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "navbar-customized/search[highlighted]/title") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 16))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(3)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "navbar-customized/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SterlingSSm-Roman", size: 18))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "navbar-list/background") {
            $0
                .background(Color(red: 0.9, green: 0.95, blue: 0.94, opacity: 1))
        }
        stylist.addStyle(identifier: "navbar-list/body") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .shadow(color: Color(red: 0, green: 0, blue: 0, opacity: 1), radius: 15, x: 0, y: 0)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "navbar-list/button-icon-left/title") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 16))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "navbar-list/divider/background") {
            $0
                .background(Color(red: 0.9, green: 0.95, blue: 0.94, opacity: 1))
        }
        stylist.addStyle(identifier: "navbar-list/overlay") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 0.50098).overlay(LinearGradient(gradient: Gradient(stops:[.init(color: Color(red: 0, green: 0, blue: 0, opacity: 0.5), location: 0),.init(color: Color(red: 0, green: 0, blue: 0, opacity: 0), location: 1)]), startPoint: UnitPoint(x: 0.5, y: 0), endPoint: UnitPoint(x: 0.5, y: 0.5))))
        }
        stylist.addStyle(identifier: "navbar-list/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 16))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .shadow(color: Color(red: 0, green: 0, blue: 0, opacity: 1), radius: 15, x: 0, y: 0)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "navbar-list/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 18))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .shadow(color: Color(red: 0, green: 0, blue: 0, opacity: 1), radius: 15, x: 0, y: 0)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "navbar-list[short]/overlay") {
            $0
                .background(Color(red: 0.9, green: 0.95, blue: 0.94, opacity: 1).overlay(LinearGradient(gradient: Gradient(stops:[.init(color: Color(red: 0, green: 0, blue: 0, opacity: 0.5), location: 0),.init(color: Color(red: 0, green: 0, blue: 0, opacity: 0), location: 1)]), startPoint: UnitPoint(x: 0.5, y: 0), endPoint: UnitPoint(x: 0.5, y: 0.5))))
                .blur(radius: 10)
        }
        stylist.addStyle(identifier: "navbar-profile/background") {
            $0
                .background(Color(red: 0.98, green: 0.98, blue: 0.97, opacity: 1))
        }
        stylist.addStyle(identifier: "navbar-profile/block/background") {
            $0
                .background(Color(red: 0.98, green: 0.98, blue: 0.97, opacity: 1))
        }
        stylist.addStyle(identifier: "navbar-profile/block/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.1)
                }
                .font(Font.custom("SantralW01-Regular", size: 10))
                .foregroundColor(Color(red: 0.46, green: 0.46, blue: 0.46, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "navbar-profile/block/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1)
                }
                .font(Font.custom("SantralW01-Regular", size: 15))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "navbar-profile/body") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 18))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "navbar-profile/button-tertiary/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 0))
        }
        stylist.addStyle(identifier: "navbar-profile/button-tertiary/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SantralW01-SemiBold", size: 14))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(6)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "navbar-profile/divider/background") {
            $0
                .background(Color(red: 0.98, green: 0.98, blue: 0.97, opacity: 1))
        }
        stylist.addStyle(identifier: "navbar-profile/info/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SterlingSSm-Roman", size: 20))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(8)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "navbar-profile/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2571428571428571)
                }
                .font(Font.custom("SantralW01-Regular", size: 18))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "navbar-profile/tag-primary/background") {
            $0
                .background(Color(red: 0.51, green: 0.85, blue: 0.82, opacity: 1))
        }
        stylist.addStyle(identifier: "navbar-profile/tag-primary/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 11))
                .foregroundColor(Color(red: 0.04, green: 0.08, blue: 0.2, opacity: 1))
                .lineSpacing(-1)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "navbar-profile/tag-secondary/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0, green: 0, blue: 0, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "navbar-profile/tag-secondary/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Medium", size: 11))
                .foregroundColor(Color(red: 0.46, green: 0.46, blue: 0.46, opacity: 1))
                .lineSpacing(-1)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "navbar-profile/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1888888888888889)
                }
                .font(Font.custom("SantralW01-Regular", size: 17))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "navbar/background") {
            $0
                .background(Color(red: 0.96, green: 0.94, blue: 0.92, opacity: 1))
        }
        stylist.addStyle(identifier: "navbar/divider/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 0.12))
        }
        stylist.addStyle(identifier: "navbar/large/background") {
            $0
                .background(Color(red: 0.98, green: 0.98, blue: 0.97, opacity: 1))
        }
        stylist.addStyle(identifier: "navbar/large/search/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "navbar/large/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SterlingSSm-Roman", size: 32))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(8)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "navbar/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 13))
                .foregroundColor(Color(red: 0.56, green: 0.57, blue: 0.64, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "navbar/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SterlingSSm-Roman", size: 18))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "navbar[image-search]/button-icon-right/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1882352941176471)
                }
                .font(Font.custom("SantralW01-Regular", size: 16))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.trailing)
                .frame(alignment: .trailing)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "navbar[image-search]/searchbar/background") {
            $0
        }
        stylist.addStyle(identifier: "navbar[image-search]/searchbar/search/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 0.2))
        }
        stylist.addStyle(identifier: "navbar[image-search]/searchbar/search/title") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 16))
                .foregroundColor(Color(red: 0.94, green: 0.94, blue: 0.94, opacity: 1))
                .lineSpacing(3)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "navbar[image-search]/searchbar/search[highlighted]/title") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 16))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(3)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "navbar[image]/button-icon-right/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1882352941176471)
                }
                .font(Font.custom("SantralW01-Regular", size: 16))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.trailing)
                .frame(alignment: .trailing)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "navbar[image]/searchbar/search/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 0.2))
        }
        stylist.addStyle(identifier: "navbar[image]/searchbar/search/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 16))
                .foregroundColor(Color(red: 0.94, green: 0.94, blue: 0.94, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "navbar[image]/searchbar/search[highlighted]/title") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 16))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(3)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "navbar[large]/background") {
            $0
                .background(Color(red: 0.98, green: 0.98, blue: 0.97, opacity: 1))
        }
        stylist.addStyle(identifier: "navbar[large]/searchbar/background") {
            $0
                .background(Color(red: 0.98, green: 0.98, blue: 0.97, opacity: 1))
        }
        stylist.addStyle(identifier: "navbar[large]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SterlingSSm-Roman", size: 32))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(8)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "note-instructions/background") {
            $0
                .background(Color(red: 0.96, green: 0.94, blue: 0.92, opacity: 1))
        }
        stylist.addStyle(identifier: "note-instructions/body") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("Santral-Book", size: 14))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "note-instructions/note-info/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 0))
        }
        stylist.addStyle(identifier: "note-instructions/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.21)
                }
                .font(Font.custom("Santral-Book", size: 15))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(7)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "note-instructions/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SterlingSSm-Roman", size: 14))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(8)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "note/body") {
            $0
                .styleText { text in
                    text
                        .tracking(0.16)
                }
                .font(Font.custom("Santral-Book", size: 12))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(10)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "note/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SterlingSSm-Roman", size: 15))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(5)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "note[alert]/body") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 15))
                .foregroundColor(Color(red: 0.93, green: 0, blue: 0, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "note[alert]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 0.93, green: 0, blue: 0, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "notification/background") {
            $0
                .background(Color(red: 0.98, green: 0.98, blue: 0.97, opacity: 1))
        }
        stylist.addStyle(identifier: "notification/body") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.1833333333333333)
                }
                .font(Font.custom("Santral-Book", size: 11))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 0.6))
                .lineSpacing(6)
                .multilineTextAlignment(.trailing)
                .frame(alignment: .trailing)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "notification/info-label/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.007692000000000003)
                }
                .font(Font.custom("Santral-Book", size: 12.5))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 0.6))
                .lineSpacing(1.5)
                .multilineTextAlignment(.trailing)
                .frame(alignment: .trailing)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "notification/info-label/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.007692000000000003)
                }
                .font(Font.custom("Santral-Book", size: 12.5))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 0.6))
                .lineSpacing(1.5)
                .multilineTextAlignment(.trailing)
                .frame(alignment: .trailing)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "notification/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Book", size: 12))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(5)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "notification/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SterlingSSm-Roman", size: 14))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "notification[read]/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0, green: 0, blue: 0, opacity: 0.12), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "opportunities/modal/background") {
            $0
                .background(Color(red: 0.98, green: 0.98, blue: 0.97, opacity: 1))
        }
        stylist.addStyle(identifier: "opportunity-card/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 4).strokeBorder(Color(red: 0, green: 0, blue: 0, opacity: 0.16), style: StrokeStyle(lineWidth: 0.3, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
                .clipShape(RoundedRectangle(cornerRadius: 4))
        }
        stylist.addStyle(identifier: "opportunity-card/divider") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 0.06))
        }
        stylist.addStyle(identifier: "opportunity-card/info/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Book", size: 12))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(5)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "opportunity-card/overlay") {
            $0
                .background(Color(red: 0.98, green: 0.98, blue: 0.97, opacity: 1))
        }
        stylist.addStyle(identifier: "opportunity-card/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Book", size: 12))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(5)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "opportunity-card/tag-primary/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Regular", size: 13))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(5)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "opportunity-card/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SterlingSSm-Roman", size: 16))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(9)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "overlay") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 0.35))
        }
        stylist.addStyle(identifier: "page-indication/background") {
            $0
                .background(Color(red: 0, green: 0.61, blue: 0.68, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 25))
        }
        stylist.addStyle(identifier: "page-indication[disabled]/background") {
            $0
                .background(Color(red: 0.85, green: 0.85, blue: 0.85, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 25))
        }
        stylist.addStyle(identifier: "product/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "product/body") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 15))
                .foregroundColor(Color(red: 0.39, green: 0.4, blue: 0.46, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "product/button-tertiary/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 0))
        }
        stylist.addStyle(identifier: "product/info-label/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 0))
        }
        stylist.addStyle(identifier: "product/info-label/subtitle") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 13))
                .foregroundColor(Color(red: 0.52, green: 0.52, blue: 0.52, opacity: 1))
                .lineSpacing(4)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "product/info-label/title") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 13))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(4)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "product/info/subtitle") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 13))
                .foregroundColor(Color(red: 0.52, green: 0.52, blue: 0.52, opacity: 1))
                .lineSpacing(4)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "product/info/title") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 13))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(4)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "product/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Book", size: 10))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 0.6))
                .lineSpacing(1)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "product/tag-primary/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 0).overlay(Color(red: 0.51, green: 0.85, blue: 0.82, opacity: 0)))
        }
        stylist.addStyle(identifier: "product/tag-primary/title") {
            $0
                .font(Font.custom("Santral-SemiBold", size: 14))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(-4)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "product/tag-primary[highlighted]/title") {
            $0
                .font(Font.custom("SantralW01-Bold", size: 14))
                .foregroundColor(Color(red: 0.18, green: 0.73, blue: 0.74, opacity: 1))
                .lineSpacing(-4)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "product/tag-secondary/background") {
            $0
        }
        stylist.addStyle(identifier: "product/tag-secondary/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2333333333333333)
                }
                .font(Font.custom("SantralW01-SemiBold", size: 14))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(-4)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "product/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SterlingSSm-Roman", size: 17))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(7)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "product[grid-row]/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "product[grid]/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "product[group]/background") {
            $0
                .background(Color(red: 0.98, green: 0.98, blue: 0.97, opacity: 1))
        }
        stylist.addStyle(identifier: "product[group]/button-tertiary/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0, green: 0, blue: 0, opacity: 0.12), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "product[info]/button-tertiary/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                        .underline(true)
                }
                .font(Font.custom("Santral-Book", size: 10.5))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(5.5)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "product[info]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SterlingText-Roman", size: 23))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "product[list]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SterlingSSm-Roman", size: 16))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(9)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "product[row]/background") {
            $0
                .background(Color(red: 0.98, green: 0.98, blue: 0.97, opacity: 1))
        }
        stylist.addStyle(identifier: "product[row]/button-tertiary/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 0))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0, green: 0, blue: 0, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "product[row]/divider/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 0))
        }
        stylist.addStyle(identifier: "products/button-filters[selected]/title") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 12))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "products/filters/modal/background") {
            $0
                .background(Color(red: 0.98, green: 0.98, blue: 0.97, opacity: 1))
        }
        stylist.addStyle(identifier: "products/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 10))
                .foregroundColor(Color(red: 0.56, green: 0.57, blue: 0.64, opacity: 1))
                .lineSpacing(1)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "products/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 18))
                .foregroundColor(Color(red: 0.32, green: 0.34, blue: 0.44, opacity: 1))
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "products[check-stock]/button-action-row/background") {
            $0
                .background(Color(red: 0.98, green: 0.98, blue: 0.97, opacity: 1))
        }
        stylist.addStyle(identifier: "pulldown-item/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 0))
        }
        stylist.addStyle(identifier: "pulldown-item/divider/background") {
            $0
                .background(Color(red: 0.91, green: 0.91, blue: 0.91, opacity: 1))
        }
        stylist.addStyle(identifier: "pulldown-item/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2125)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 17))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "pulldown-item[disabled]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2125)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 17))
                .foregroundColor(Color(red: 0.65, green: 0.67, blue: 0.74, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "pulldown/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .shadow(color: Color(red: 0, green: 0, blue: 0, opacity: 0.2), radius: 20, x: 0, y: 10)
        }
        stylist.addStyle(identifier: "search/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "search/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Book", size: 16))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 0.4))
                .lineSpacing(4)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "search[highlighted]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Book", size: 16))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(4)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "searchbar/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 0))
        }
        stylist.addStyle(identifier: "searchbar/divider/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 0))
        }
        stylist.addStyle(identifier: "stat-item/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 0))
        }
        stylist.addStyle(identifier: "stat-item/New Layer Style") {
            $0
                .background(Color(red: 0.85, green: 0.85, blue: 0.85, opacity: 1))
        }
        stylist.addStyle(identifier: "stat-item/subtitle") {
            $0
                .font(Font.custom("SFProDisplay-Regular", size: 12))
                .foregroundColor(Color(red: 0.32, green: 0.34, blue: 0.44, opacity: 1))
                .lineSpacing(-2)
                .multilineTextAlignment(.trailing)
                .frame(alignment: .trailing)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "stat-item/title") {
            $0
                .font(Font.custom("SFProDisplay-Medium", size: 13))
                .foregroundColor(Color(red: 0.09, green: 0.18, blue: 0.31, opacity: 1))
                .lineSpacing(-3)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "status-bar/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 1))
        }
        stylist.addStyle(identifier: "stepper/background") {
            $0
                .background(Color(red: 0.96, green: 0.94, blue: 0.92, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 8))
        }
        stylist.addStyle(identifier: "stepper/line") {
            $0
                .overlay(Rectangle().strokeBorder(Color(red: 0, green: 0, blue: 0, opacity: 0.4), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 1), lineJoin: CGLineJoin(rawValue: 1))))
        }
        stylist.addStyle(identifier: "subheading/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "subheading/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 15))
                .foregroundColor(Color(red: 0.56, green: 0.58, blue: 0.64, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "subheading[error]/divider/background") {
            $0
                .background(Color(red: 0.93, green: 0, blue: 0, opacity: 1))
        }
        stylist.addStyle(identifier: "subheading[error]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 15))
                .foregroundColor(Color(red: 0.93, green: 0, blue: 0, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 0.39, green: 0.4, blue: 0.46, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "tabbar/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "tabbar/divider/background") {
            $0
                .background(Color(red: 0.88, green: 0.88, blue: 0.88, opacity: 1))
        }
        stylist.addStyle(identifier: "tabswitch/background") {
            $0
                .background(Color(red: 0.96, green: 0.95, blue: 0.95, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 8))
        }
        stylist.addStyle(identifier: "tag-primary-icon/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 1))
        }
        stylist.addStyle(identifier: "tag-primary/background") {
            $0
                .background(Color(red: 0.12, green: 0.14, blue: 0.23, opacity: 0))
        }
        stylist.addStyle(identifier: "tag-primary/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2545454545454546)
                }
                .font(Font.custom("SFProDisplay-Bold", size: 14))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(-5)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "tag-secondary/background") {
            $0
                .background(Color(red: 0.96, green: 0.94, blue: 0.92, opacity: 1))
        }
        stylist.addStyle(identifier: "tag-secondary/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1818181818181818)
                }
                .font(Font.custom("Santral-Book", size: 10))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "tag-secondary[add]/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0, green: 0, blue: 0, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "tag-secondary[add]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("Santral-Book", size: 11))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(-1)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "tag-secondary[alert]/background") {
            $0
                .background(Color(red: 1, green: 0.93, blue: 0.93, opacity: 1))
        }
        stylist.addStyle(identifier: "tag-secondary[alert]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("Santral-Book", size: 11))
                .foregroundColor(Color(red: 0.82, green: 0.04, blue: 0.04, opacity: 1))
                .lineSpacing(-1)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "tag-secondary[appointments]/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 1, green: 0.51, blue: 0.51, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "tag-secondary[appointments]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("Santral-Book", size: 11))
                .foregroundColor(Color(red: 0.91, green: 0.27, blue: 0.27, opacity: 1))
                .lineSpacing(-1)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "tag-secondary[consultation]/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0.27, green: 0.7, blue: 0.03, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "tag-secondary[consultation]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("Santral-Book", size: 11))
                .foregroundColor(Color(red: 0.27, green: 0.7, blue: 0.03, opacity: 1))
                .lineSpacing(-1)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "tag-secondary[delete]/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0.9, green: 0.03, blue: 0.22, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "tag-secondary[delete]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("Santral-Book", size: 11))
                .foregroundColor(Color(red: 0.9, green: 0.03, blue: 0.22, opacity: 1))
                .lineSpacing(-1)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "tag-secondary[important]/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0.89, green: 0.7, blue: 0.02, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "tag-secondary[important]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("Santral-Book", size: 11))
                .foregroundColor(Color(red: 0.77, green: 0.6, blue: 0, opacity: 1))
                .lineSpacing(-1)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "tag-secondary[newsletter]/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0.75, green: 0.03, blue: 0.78, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "tag-secondary[newsletter]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("Santral-Book", size: 11))
                .foregroundColor(Color(red: 0.75, green: 0.03, blue: 0.78, opacity: 1))
                .lineSpacing(-1)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "tag-secondary[outreaches]/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0.16, green: 0.37, blue: 0.89, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "tag-secondary[outreaches]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("Santral-Book", size: 11))
                .foregroundColor(Color(red: 0.16, green: 0.37, blue: 0.89, opacity: 1))
                .lineSpacing(-1)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "tag-secondary[transactions]/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0.82, green: 0.04, blue: 0.04, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "tag-secondary[transactions]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("Santral-Book", size: 11))
                .foregroundColor(Color(red: 0.82, green: 0.04, blue: 0.04, opacity: 1))
                .lineSpacing(-1)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "tag-secondary[update]/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0, green: 0.61, blue: 0.68, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "tag-secondary[update]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("Santral-Book", size: 11))
                .foregroundColor(Color(red: 0, green: 0.61, blue: 0.68, opacity: 1))
                .lineSpacing(-1)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "tag-status/background") {
            $0
                .background(Color(red: 0.96, green: 0.94, blue: 0.92, opacity: 1))
        }
        stylist.addStyle(identifier: "tag-status/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.15)
                }
                .font(Font.custom("SantralW01-Regular", size: 11))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(-1)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "tag-status[expired]/indicator/background") {
            $0
                .background(Color(red: 0.22, green: 0.22, blue: 0.22, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 25))
        }
        stylist.addStyle(identifier: "tag-status[on-demand]/indicator/background") {
            $0
                .background(Color(red: 0.99, green: 0.77, blue: 0.12, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 25))
        }
        stylist.addStyle(identifier: "tag-status[out-of-stock]/indicator/background") {
            $0
                .background(Color(red: 0.79, green: 0, blue: 0, opacity: 1))
                .clipShape(RoundedRectangle(cornerRadius: 25))
        }
        stylist.addStyle(identifier: "tile/info/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("Santral-Book", size: 14))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "tile/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1714285714285715)
                }
                .font(Font.custom("Santral-Book", size: 12))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 0.6))
                .lineSpacing(5)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "tile/tag-primary/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 0.5))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0.76, green: 0.76, blue: 0.76, opacity: 0.5), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "tile/tag-primary/title") {
            $0
                .font(Font.custom("SantralW01-SemiBold", size: 11))
                .foregroundColor(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "tile/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Book", size: 16))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "tile[disabled]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1764705882352941)
                }
                .font(Font.custom("SantralW01-Regular", size: 15))
                .foregroundColor(Color(red: 0.52, green: 0.52, blue: 0.52, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "timeline-actions/title") {
            $0
                .font(Font.custom("SantralW01-Regular", size: 13))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(2)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "timeline-date/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "timeline-heading/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-SemiBold", size: 12))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(5)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "timeline-row/background") {
            $0
                .background(Color(red: 0.98, green: 0.98, blue: 0.97, opacity: 1))
        }
        stylist.addStyle(identifier: "timeline-row/info/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Book", size: 13))
                .foregroundColor(Color(red: 0.4, green: 0.4, blue: 0.4, opacity: 1))
                .lineSpacing(7)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "timeline-row/info/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1846153846153847)
                }
                .font(Font.custom("SantralW01-Regular", size: 12))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(5)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "timeline-row/info[label]/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 13))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 0.6))
                .lineSpacing(1)
                .multilineTextAlignment(.trailing)
                .frame(alignment: .trailing)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "timeline-row/line") {
            $0
                .overlay(Rectangle().strokeBorder(Color(red: 0, green: 0, blue: 0, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 1), lineJoin: CGLineJoin(rawValue: 1))))
        }
        stylist.addStyle(identifier: "timeline-row/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1692307692307693)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 11))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.trailing)
                .frame(alignment: .trailing)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "timeline-row/tag-status/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "timeline-row/timeline-date/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1692307692307693)
                }
                .font(Font.custom("SFProDisplay-Regular", size: 11))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "timeline-row/timeline-date/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1764705882352941)
                }
                .font(Font.custom("SantralW01-Bold", size: 15))
                .foregroundColor(Color(red: 0.12, green: 0.14, blue: 0.23, opacity: 1))
                .lineSpacing(5)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "timeline-row/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-SemiBold", size: 16))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(8)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "timeline-row[future]/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0.8, green: 0.8, blue: 0.8, opacity: 1), style: StrokeStyle(lineWidth: 0.6, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("SterlingSSm-Roman", size: 16))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(9)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "toast/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0.56, green: 0.58, blue: 0.64, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
                .shadow(color: Color(red: 0, green: 0, blue: 0, opacity: 0.2), radius: 20, x: 0, y: 10)
        }
        stylist.addStyle(identifier: "toast/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.15)
                }
                .font(Font.custom("SantralW01-Regular", size: 16))
                .foregroundColor(Color(red: 0.32, green: 0.34, blue: 0.44, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "toast[fail]/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0.93, green: 0, blue: 0, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
                .shadow(color: Color(red: 0, green: 0, blue: 0, opacity: 0.2), radius: 20, x: 0, y: 10)
        }
        stylist.addStyle(identifier: "toast[fail]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.15)
                }
                .font(Font.custom("SantralW01-Regular", size: 16))
                .foregroundColor(Color(red: 0.93, green: 0, blue: 0, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "toast[success]/background") {
            $0
                .background(Color(red: 0.96, green: 0.94, blue: 0.92, opacity: 1))
                .shadow(color: Color(red: 0, green: 0, blue: 0, opacity: 0.2), radius: 20, x: 0, y: 10)
        }
        stylist.addStyle(identifier: "toast[success]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.15)
                }
                .font(Font.custom("SantralW01-Regular", size: 16))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "toggle/background") {
            $0
                .background(Color(red: 0, green: 0, blue: 0, opacity: 1))
        }
        stylist.addStyle(identifier: "toggle[off]/background") {
            $0
                .background(Color(red: 0.94, green: 0.94, blue: 0.93, opacity: 1))
        }
        stylist.addStyle(identifier: "toolbar/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "toolbar/button-icon-left/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Medium", size: 17))
                .foregroundColor(Color(red: 0, green: 0.61, blue: 0.68, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "toolbar/button-icon-right/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Medium", size: 17))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 0.6))
                .lineSpacing(3)
                .multilineTextAlignment(.trailing)
                .frame(alignment: .trailing)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "toolbar/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SterlingText-Roman", size: 14))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(-3)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "toolbar[search]/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "toolbar[tabs]/background") {
            $0
                .background(Color(red: 0.98, green: 0.98, blue: 0.97, opacity: 1))
        }
        stylist.addStyle(identifier: "totals/info-label/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.1866666666666667)
                }
                .font(Font.custom("SantralW01-Regular", size: 14))
                .foregroundColor(Color(red: 0.52, green: 0.52, blue: 0.52, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.leading)
                .frame(alignment: .leading)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "totals/info-label/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.16)
                }
                .font(Font.custom("SantralW01-Regular", size: 12))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(5)
                .multilineTextAlignment(.trailing)
                .frame(alignment: .trailing)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "totals/info/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 15))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.trailing)
                .frame(alignment: .trailing)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "totals/info[label-highlighted]/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Bold", size: 15))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(2)
                .multilineTextAlignment(.trailing)
                .frame(alignment: .trailing)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "transaction-details/body") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2133333333333333)
                }
                .font(Font.custom("AvenirNext-Regular", size: 16))
                .foregroundColor(Color(red: 0.32, green: 0.34, blue: 0.44, opacity: 1))
                .lineSpacing(6)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "transaction-details/divider/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "transaction-details/subtitle") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 12))
                .foregroundColor(Color(red: 0.56, green: 0.57, blue: 0.64, opacity: 1))
                .lineSpacing(3)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.uppercase)
        }
        stylist.addStyle(identifier: "transaction-details/tag-status/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 0.95))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0.91, green: 0.91, blue: 0.92, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "transaction-details/title") {
            $0
                .styleText { text in
                    text
                        .tracking(0.2)
                }
                .font(Font.custom("SantralW01-Regular", size: 28))
                .foregroundColor(Color(red: 0.03, green: 0.08, blue: 0.22, opacity: 1))
                .lineSpacing(7)
                .multilineTextAlignment(.center)
                .frame(alignment: .center)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "tray/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0.88, green: 0.88, blue: 0.88, opacity: 1), style: StrokeStyle(lineWidth: 1, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "tray/divider/background") {
            $0
                .background(Color(red: 1, green: 1, blue: 1, opacity: 1))
        }
        stylist.addStyle(identifier: "tray/image/background") {
            $0
                .background(Color(red: 0.98, green: 0.98, blue: 0.97, opacity: 1).overlay(Image("d1dfb56cf342436cb051370564838256ff90c98b", bundle: nil).resizable().aspectRatio(contentMode: .fill)))
                .overlay(RoundedRectangle(cornerRadius: 0).strokeBorder(Color(red: 0.98, green: 0.95, blue: 0.93, opacity: 1), style: StrokeStyle(lineWidth: 2, lineCap: CGLineCap(rawValue: 0), lineJoin: CGLineJoin(rawValue: 0))))
        }
        stylist.addStyle(identifier: "tray/title") {
            $0
                .styleText { text in
                    text
                        .tracking(-0.2)
                }
                .font(Font.custom("Santral-Book", size: 11))
                .foregroundColor(Color(red: 0, green: 0, blue: 0, opacity: 1))
                .lineSpacing(5)
                .withTextCase(.none)
        }
        stylist.addStyle(identifier: "widget/background") {
            $0
                .background(Color(red: 0.95, green: 0.95, blue: 0.95, opacity: 1))
        }
        return stylist
    }
}

extension UIKitStyleContainer {
    static func create(with stylist: Stylist) -> UIKitStyleContainer {
        let container: UIKitStyleContainer = UIKitStyleContainer(stylist: stylist)
                container.addProperty(identifier: "@dark/accordion/body") {
                    return [
                            .textColor(UIColor(red: 0.6941176470588235, green: 0.6941176470588235, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 15)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/accordion/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 15)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/badge/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9921568627450981, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/banners/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.05098039215686273, green: 0.2117647058823529, blue: 0.3019607843137255, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/banners/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.05098039215686273, green: 0.2117647058823529, blue: 0.3019607843137255, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/banners/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 15)!),
                            .textCase(.none),
                            .kerning(0.1)
                    ]
                }
                container.addProperty(identifier: "@dark/block-stats/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.1764705882352941, green: 0.1764705882352941, blue: 0.1764705882352941, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/block-stats/body") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 36)!),
                            .textCase(.none),
                            .kerning(-0.5)
                    ]
                }
                container.addProperty(identifier: "@dark/block-stats/subtitle") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 13)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "@dark/block-stats/title") {
                    return [
                            .textColor(UIColor(red: 0.6941176470588235, green: 0.6941176470588235, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 10)!),
                            .textCase(.uppercase),
                            .kerning(-0.1)
                    ]
                }
                container.addProperty(identifier: "@dark/block-stats[circle-wide]/body") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 34)!),
                            .textCase(.none),
                            .kerning(-0.5)
                    ]
                }
                container.addProperty(identifier: "@dark/block-stats[circle-wide]/subtitle") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 15)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "@dark/block-stats[circle3-wide]/body") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 13)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "@dark/block-stats[circle3-wide]/subtitle") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 13)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/block/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/block/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.6941176470588235, green: 0.6941176470588235, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 12)!),
                            .textCase(.uppercase),
                            .kerning(-0.24)
                    ]
                }
                container.addProperty(identifier: "@dark/block/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-SemiBold", size: 20)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/block[available-hide]/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.6941176470588235, green: 0.6941176470588235, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 10)!),
                            .textCase(.uppercase),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/block[available]/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.6941176470588235, green: 0.6941176470588235, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 10)!),
                            .textCase(.uppercase),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/block[available]/title") {
                    return [
                            .textColor(UIColor(red: 0.5529411764705883, green: 0.8196078431372549, blue: 0.01568627450980392, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 20)!),
                            .textCase(.none),
                            .kerning(0.1333333333333333)
                    ]
                }
                container.addProperty(identifier: "@dark/block[out-of-stock-hide]/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.6941176470588235, green: 0.6941176470588235, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 10)!),
                            .textCase(.uppercase),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/block[out-of-stock]/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.6941176470588235, green: 0.6941176470588235, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 10)!),
                            .textCase(.uppercase),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/block[out-of-stock]/title") {
                    return [
                            .textColor(UIColor(red: 0.9568627450980391, green: 0.02745098039215686, blue: 0.02745098039215686, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 20)!),
                            .textCase(.none),
                            .kerning(0.1333333333333333)
                    ]
                }
                container.addProperty(identifier: "@dark/body") {
                    return [
                            .textColor(UIColor(red: 0.6470588235294118, green: 0.6470588235294118, blue: 0.6470588235294118, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 14)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/button-action-row/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.1764705882352941, green: 0.1764705882352941, blue: 0.1764705882352941, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/button-action-row/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.6941176470588235, green: 0.6941176470588235, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 14)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/button-action-row/tag-secondary/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.1764705882352941, green: 0.1764705882352941, blue: 0.1764705882352941, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/button-action-row/tag-secondary/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0.6431372549019607, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 10)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/button-action-row/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 15)!),
                            .textCase(.none),
                            .kerning(0.1764705882352941)
                    ]
                }
                container.addProperty(identifier: "@dark/button-alert/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.2434612771739131, green: 0.02089461875745625, blue: 0.02089461875745625, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/button-alert/title") {
                    return [
                            .textColor(UIColor(red: 0.9686274509803922, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/button-filters-avatar/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/button-filters-avatar/subtitle") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Light", size: 28)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "@dark/button-filters-avatar/title") {
                    return [
                            .textColor(UIColor(red: 0.6941176470588235, green: 0.6941176470588235, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/button-filters-avatar[selected]/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0.6431372549019607, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/button-filters-multi/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/button-filters-multi/title") {
                    return [
                            .textColor(UIColor(red: 0.6941176470588235, green: 0.6941176470588235, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 12)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "@dark/button-filters-multi[selected]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0.6431372549019607, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/button-filters/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/button-filters/title") {
                    return [
                            .textColor(UIColor(red: 0.6941176470588235, green: 0.6941176470588235, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 12)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "@dark/button-filters[selected]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0.6431372549019607, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/button-icon-center/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0.6431372549019607, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 12)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/button-icon-center[disabled]/title") {
                    return [
                            .textColor(UIColor(red: 0.4, green: 0.4, blue: 0.4, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 12)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/button-icon-left/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0.6431372549019607, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 17)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/button-icon-right/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0.6431372549019607, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 17)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/button-icon-right[disabled]/title") {
                    return [
                            .textColor(UIColor(red: 0.4262907608695652, green: 0.4262907608695652, blue: 0.4262907608695652, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 17)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/button-icon-right[highlighted]/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0.6431372549019607, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 17)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/button-primary/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0.6431372549019607, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/button-primary[disabled]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/button-primary[disabled]/title") {
                    return [
                            .textColor(UIColor(red: 0.4, green: 0.4, blue: 0.4, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/button-primary[highlighted]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.1842100475819636, green: 0.2926845576689321, blue: 0.448143115942029, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/button-secondary/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.1764705882352941, green: 0.1764705882352941, blue: 0.1764705882352941, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/button-secondary/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0.6431372549019607, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/button-secondary[disabled]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/button-secondary[disabled]/title") {
                    return [
                            .textColor(UIColor(red: 0.3999660326086957, green: 0.3999660326086957, blue: 0.3999660326086957, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/button-secondary[highlighted]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0.6431372549019607, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/button-secondary[highlighted]/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/button-tabbar/title") {
                    return [
                            .textColor(UIColor(red: 0.1294117647058823, green: 0.6078431372549019, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 13)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/button-tabbar[disabled]/title") {
                    return [
                            .textColor(UIColor(red: 0.8196078431372549, green: 0.8196078431372549, blue: 0.8196078431372549, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 13)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/button-tabs/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/button-tabs/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.1843137254901961, green: 0.1843137254901961, blue: 0.1843137254901961, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/button-tabs/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.6941176470588235, green: 0.6941176470588235, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 10)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/button-tabs/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 20)!),
                            .textCase(.none),
                            .kerning(0.1333333333333333)
                    ]
                }
                container.addProperty(identifier: "@dark/button-tabs[selected]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/button-tabs[selected]/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0.6431372549019607, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/button-tabs[selected]/subtitle") {
                    return [
                            .textColor(UIColor(red: 0, green: 0.6431372549019607, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 10)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/button-tabs[selected]/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0.6431372549019607, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 20)!),
                            .textCase(.none),
                            .kerning(0.1333333333333333)
                    ]
                }
                container.addProperty(identifier: "@dark/button-tertiary/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.0714730525362319, green: 0.0714730525362319, blue: 0.0714730525362319, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/button-tertiary/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0.6431372549019607, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 12)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/button-tertiary[highlighted]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.1647984601449275, green: 0.1647984601449275, blue: 0.1647984601449275, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/button-tertiary[highlighted]/title") {
                    return [
                            .textColor(UIColor(red: 0.5692814628859073, green: 0.841400588768116, blue: 0.02504321112149005, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 12)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/button-toolbar/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/button-toolbar/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0.6431372549019607, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/calendar-day/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/calendar-day/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 16)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/calendar-day[disabled]/title") {
                    return [
                            .textColor(UIColor(red: 0.4431372549019608, green: 0.4431372549019608, blue: 0.4431372549019608, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 16)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/calendar-day[selected]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0.6431372549019607, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/calendar/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/calendar/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.6941176470588235, green: 0.6941176470588235, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 13)!),
                            .textCase(.uppercase),
                            .kerning(0.1)
                    ]
                }
                container.addProperty(identifier: "@dark/calendar/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0.6431372549019607, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 15)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/carousel/heading/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/client-row/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 18)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/clients[profile]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/clients[profile]/block/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/date/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/date/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.6941176470588235, green: 0.6941176470588235, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 10)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/date/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 22)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.1843137254901961, green: 0.1843137254901961, blue: 0.1843137254901961, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/divider/overlay") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/divider/title") {
                    return [
                            .textColor(UIColor(red: 0.6941176470588235, green: 0.6941176470588235, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 11)!),
                            .textCase(.uppercase),
                            .kerning(1.2)
                    ]
                }
                container.addProperty(identifier: "@dark/fab/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 0))
                    ]
                }
                container.addProperty(identifier: "@dark/filters/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/graph-item/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.2837692481884058, green: 0.2837692481884058, blue: 0.2837692481884058, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/heading/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 19)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/image/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.203921568627451, green: 0.203921568627451, blue: 0.203921568627451, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/image[highlighted]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.203921568627451, green: 0.203921568627451, blue: 0.203921568627451, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/image[icon-highlighted]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.203921568627451, green: 0.203921568627451, blue: 0.203921568627451, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/image[loading]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.2019644474637681, green: 0.2019644474637681, blue: 0.2019644474637681, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/indicator/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.5529411764705883, green: 0.8196078431372549, blue: 0.01568627450980392, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/info/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.6941176470588235, green: 0.6941176470588235, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 15)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/info/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 15)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/info[label-highlighted]/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Semibold", size: 15)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/input/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/input/body") {
                    return [
                            .textColor(UIColor(red: 0.6941176470588235, green: 0.6941176470588235, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 15)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/input/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.6941176470588235, green: 0.6941176470588235, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/input/tag-status/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/input/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 17)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/input[blurred]/title") {
                    return [
                            .textColor(UIColor(red: 0.4274509803921568, green: 0.4274509803921568, blue: 0.4274509803921568, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 15)!),
                            .textCase(.none),
                            .kerning(0.1764705882352941)
                    ]
                }
                container.addProperty(identifier: "@dark/input[disabled]/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.6941176470588235, green: 0.6941176470588235, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/input[disabled]/title") {
                    return [
                            .textColor(UIColor(red: 0.6451665204757091, green: 0.6704461349535847, blue: 0.7370923913043478, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 15)!),
                            .textCase(.none),
                            .kerning(0.1764705882352941)
                    ]
                }
                container.addProperty(identifier: "@dark/input[error]/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9686274509803922, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/input[error]/title") {
                    return [
                            .textColor(UIColor(red: 0.9686274509803922, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 17)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/input[radio-box]/body") {
                    return [
                            .textColor(UIColor(red: 0.6941176470588235, green: 0.6941176470588235, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 15)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/list-row/body") {
                    return [
                            .textColor(UIColor(red: 0.5490196078431373, green: 0.5490196078431373, blue: 0.5490196078431373, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 16)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/list-row/title") {
                    return [
                            .textColor(UIColor(red: 0.7354789402173914, green: 0.7354789402173914, blue: 0.7354789402173914, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 18)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/list-row[double-edit]/body") {
                    return [
                            .textColor(UIColor(red: 0.5490196078431373, green: 0.5490196078431373, blue: 0.5490196078431373, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 16)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/list-row[highlighted]/title") {
                    return [
                            .textColor(UIColor(red: 0.9921568627450981, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 18)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/list-row[stacked]/body") {
                    return [
                            .textColor(UIColor(red: 0.5490196078431373, green: 0.5490196078431373, blue: 0.5490196078431373, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 16)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/login/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.6941176470588235, green: 0.6941176470588235, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/login/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 18)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/login[keycloak]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/message-view/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/message-view/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.6941176470588235, green: 0.6941176470588235, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 15)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/message-view/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 16)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/modal/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/modal/button-icon-left/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0.6431372549019607, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 17)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/modal/button-icon-right/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0.6431372549019607, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 17)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/modal/button-icon-right[disabled]/title") {
                    return [
                            .textColor(UIColor(red: 0.4274509803921568, green: 0.4274509803921568, blue: 0.4274509803921568, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 17)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/modal/heading/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/modal/navbar/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.2184103260869565, green: 0.2184103260869565, blue: 0.2184103260869565, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/modal/navbar/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.2196078431372549, green: 0.2196078431372549, blue: 0.2196078431372549, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/modal/navbar/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 18)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/modal/search[highlighted]/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 16)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/modal/searchbar/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.2196078431372549, green: 0.2196078431372549, blue: 0.2196078431372549, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/modal/searchbar/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.2196078431372549, green: 0.2196078431372549, blue: 0.2196078431372549, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/modal/searchbar/search/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.1383605072463768, green: 0.1383605072463768, blue: 0.1383605072463768, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/navbar-profile/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/navbar-profile/block/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/navbar-profile/block/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.4627450980392157, green: 0.4627450980392157, blue: 0.4627450980392157, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 10)!),
                            .textCase(.uppercase),
                            .kerning(-0.1)
                    ]
                }
                container.addProperty(identifier: "@dark/navbar-profile/button-tertiary/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/navbar-profile/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/navbar/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/navbar/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/note-instructions/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.1764705882352941, green: 0.1764705882352941, blue: 0.1764705882352941, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/note-instructions/body") {
                    return [
                            .textColor(UIColor(red: 0.6941176470588235, green: 0.6941176470588235, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 14)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/note-instructions/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.6941176470588235, green: 0.6941176470588235, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/note-instructions/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 16)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/note/body") {
                    return [
                            .textColor(UIColor(red: 0.6941176470588235, green: 0.6941176470588235, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 15)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/note/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 15)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/note[alert]/body") {
                    return [
                            .textColor(UIColor(red: 0.9568627450980391, green: 0.02745098039215686, blue: 0.02745098039215686, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 15)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/note[alert]/title") {
                    return [
                            .textColor(UIColor(red: 0.9568627450980391, green: 0.02745098039215686, blue: 0.02745098039215686, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/notification/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/notification/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 16)!),
                            .textCase(.none),
                            .kerning(0.15)
                    ]
                }
                container.addProperty(identifier: "@dark/overlay") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.6))
                    ]
                }
                container.addProperty(identifier: "@dark/product/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/product/body") {
                    return [
                            .textColor(UIColor(red: 0.6941176470588235, green: 0.6941176470588235, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 15)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/product/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.6941176470588235, green: 0.6941176470588235, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 10)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/product/tag-secondary/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 12)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/product/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 17)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/product[info]/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 24)!),
                            .textCase(.none),
                            .kerning(0.2666666666666667)
                    ]
                }
                container.addProperty(identifier: "@dark/product[row]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.1759227807971014, green: 0.1759227807971014, blue: 0.1759227807971014, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/products[curator]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/products[pay-by-link]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/products[pay-by-link]/client-row/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/products[pay-by-link]/list-row/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/products[pay-by-link]/list/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/pulldown-item/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.1764705882352941, green: 0.1764705882352941, blue: 0.1764705882352941, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/pulldown-item/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.3230015851449275, green: 0.3230015851449275, blue: 0.3230015851449275, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/pulldown-item/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 17)!),
                            .textCase(.none),
                            .kerning(0.2125)
                    ]
                }
                container.addProperty(identifier: "@dark/pulldown-item[disabled]/title") {
                    return [
                            .textColor(UIColor(red: 0.4, green: 0.4, blue: 0.4, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 17)!),
                            .textCase(.none),
                            .kerning(0.2125)
                    ]
                }
                container.addProperty(identifier: "@dark/pulldown/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.1764705882352941, green: 0.1764705882352941, blue: 0.1764705882352941, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/search/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.192156862745098, green: 0.192156862745098, blue: 0.192156862745098, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/search/title") {
                    return [
                            .textColor(UIColor(red: 0.7058823529411764, green: 0.7058823529411764, blue: 0.7058823529411764, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 16)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/search[highlighted]/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 16)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/searchbar/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/searchbar/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/stat-item/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.1764705882352941, green: 0.1764705882352941, blue: 0.1764705882352941, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/stat-item/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.6941176470588235, green: 0.6941176470588235, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 12)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "@dark/stat-item/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 13)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "@dark/stepper/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.203921568627451, green: 0.203921568627451, blue: 0.203921568627451, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.6463994565217391, green: 0.6463994565217391, blue: 0.6463994565217391, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/tabbar/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/tabbar/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/tag-primary-icon/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/tag-primary/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/tag-primary/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 11)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/tag-secondary/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.3393342391304348, green: 0.3393342391304348, blue: 0.3393342391304348, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/tag-secondary/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 11)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/tag-status/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 0.95))
                    ]
                }
                container.addProperty(identifier: "@dark/tag-status/title") {
                    return [
                            .textColor(UIColor(red: 0.6941176470588235, green: 0.6941176470588235, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 11)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/tag-status[expired]/indicator/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.6941176470588235, green: 0.6941176470588235, blue: 0.6941176470588235, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/tile/title") {
                    return [
                            .textColor(UIColor(red: 0.7372549019607844, green: 0.7372549019607844, blue: 0.7372549019607844, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 17)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/timeline-heading/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 0))
                    ]
                }
                container.addProperty(identifier: "@dark/timeline-heading/title") {
                    return [
                            .textColor(UIColor(red: 0.6941176470588235, green: 0.6941176470588235, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 12)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/timeline-row/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.1759227807971014, green: 0.1759227807971014, blue: 0.1759227807971014, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/timeline-row/info[label]/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.6470588235294118, green: 0.6470588235294118, blue: 0.6470588235294118, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 13)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/timeline-row/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.6470588235294118, green: 0.6470588235294118, blue: 0.6470588235294118, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 13)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/timeline-row/tag-primary/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.4627450980392157, green: 0.4627450980392157, blue: 0.4627450980392157, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/timeline-row/tag-status/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 0.95))
                    ]
                }
                container.addProperty(identifier: "@dark/timeline-row/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 17)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/timeline-row[future]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 18)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/toast/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/toast/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 16)!),
                            .textCase(.none),
                            .kerning(0.15)
                    ]
                }
                container.addProperty(identifier: "@dark/toast[fail]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.1568627450980392, green: 0.06666666666666668, blue: 0.06666666666666668, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/toast[fail]/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 16)!),
                            .textCase(.none),
                            .kerning(0.15)
                    ]
                }
                container.addProperty(identifier: "@dark/toast[success]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.1176470588235294, green: 0.1450980392156863, blue: 0.06274509803921567, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/toast[success]/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 16)!),
                            .textCase(.none),
                            .kerning(0.15)
                    ]
                }
                container.addProperty(identifier: "@dark/toolbar/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/toolbar/button-icon-left/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0.6431372549019607, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 17)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/toolbar/button-icon-right/title") {
                    return [
                            .textColor(UIColor(red: 0.6941176470588235, green: 0.6941176470588235, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 17)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/toolbar/title") {
                    return [
                            .textColor(UIColor(red: 0.5637555248790429, green: 0.5747846262623333, blue: 0.6351902173913043, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 14)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/toolbar[search]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/toolbar[tabs]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/transaction-details/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/transaction-details/body") {
                    return [
                            .textColor(UIColor(red: 0.6941176470588235, green: 0.6941176470588235, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 16)!),
                            .textCase(.none),
                            .kerning(0.2133333333333333)
                    ]
                }
                container.addProperty(identifier: "@dark/transaction-details/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/transaction-details/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.6941176470588235, green: 0.6941176470588235, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 12)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/transaction-details/tag-status/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.07058823529411765, green: 0.07058823529411765, blue: 0.07058823529411765, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "@dark/transaction-details/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 28)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "@dark/widget/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.1764705882352941, green: 0.1764705882352941, blue: 0.1764705882352941, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "accordion/body") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 13)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "accordion/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SterlingSSm-Roman", size: 15)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "activity-block/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.984313725490196, green: 0.9764705882352941, blue: 0.9686274509803922, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "activity-block/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-SemiBold", size: 10)!),
                            .textCase(.uppercase),
                            .kerning(-0.18)
                    ]
                }
                container.addProperty(identifier: "activity-stats/subtitle") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 11)!),
                            .textCase(.uppercase),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "activity-stats/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-SemiBold", size: 20)!),
                            .textCase(.uppercase),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "alert/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "alert/list-row/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "alert/list-row/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SterlingSSm-Roman", size: 14)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "alert/subtitle") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 14)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "alert/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SterlingSSm-Roman", size: 16)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "appointment-card/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "appointment-card/body") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 13)!),
                            .textCase(.none),
                            .kerning(-0.1625)
                    ]
                }
                container.addProperty(identifier: "appointment-card/subtitle") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-SemiBold", size: 14)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "appointment-card/tag-primary/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9215686274509803, green: 0.9019607843137255, blue: 0.8745098039215686, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "appointment-card/tag-primary/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 10)!),
                            .textCase(.uppercase),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "appointment-card/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-SemiBold", size: 16)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "appointment/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "appointment/body") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Medium", size: 13)!),
                            .textCase(.none),
                            .kerning(0.16)
                    ]
                }
                container.addProperty(identifier: "appointment/subtitle") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-SemiBold", size: 14)!),
                            .textCase(.none),
                            .kerning(0.2153846153846154)
                    ]
                }
                container.addProperty(identifier: "appointment/tag-primary/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9215686274509803, green: 0.9019607843137255, blue: 0.8745098039215686, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "appointment/tag-primary/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 10)!),
                            .textCase(.uppercase),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "appointment/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-SemiBold", size: 15)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "badge/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.1764705882352941, green: 0.7333333333333333, blue: 0.7372549019607844, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "badge/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 10)!),
                            .textCase(.uppercase),
                            .kerning(-0.4545454545454544)
                    ]
                }
                container.addProperty(identifier: "banners-customized/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "banners-customized/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.5176470588235293, green: 0.5176470588235293, blue: 0.5176470588235293, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Light", size: 13)!),
                            .textCase(.none),
                            .kerning(0.167142857142857)
                    ]
                }
                container.addProperty(identifier: "banners-customized/title") {
                    return [
                            .textColor(UIColor(red: 0.5176470588235293, green: 0.5176470588235293, blue: 0.5176470588235293, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 13)!),
                            .textCase(.none),
                            .kerning(0.167142857142857)
                    ]
                }
                container.addProperty(identifier: "banners/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9764705882352941, green: 0.9764705882352941, blue: 0.9764705882352941, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "banners/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9764705882352941, green: 0.9764705882352941, blue: 0.9764705882352941, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "banners/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 13)!),
                            .textCase(.none),
                            .kerning(0.08666666666666667)
                    ]
                }
                container.addProperty(identifier: "banners[alert]/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 0.9176470588235294, blue: 0.9176470588235294, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "banners[alert]/divider[full]/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 0.9176470588235294, blue: 0.9176470588235294, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "banners[alert]/title") {
                    return [
                            .textColor(UIColor(red: 0.9333333333333333, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 13)!),
                            .textCase(.none),
                            .kerning(0.08666666666666667)
                    ]
                }
                container.addProperty(identifier: "bio/filters/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9529411764705882, green: 0.9529411764705882, blue: 0.9529411764705882, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "block-stats/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.984313725490196, green: 0.9764705882352941, blue: 0.9686274509803922, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "block-stats/body") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SterlingSSm-Roman", size: 36)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "block-stats/subtitle") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 13)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "block-stats/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Regular", size: 10)!),
                            .textCase(.uppercase),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "block-stats[circle-wide]/body") {
                    return [
                            .textColor(UIColor(red: 0.1235505566000938, green: 0.1434680819511414, blue: 0.2327242195606232, alpha: 1)),
                            .font(UIFont(name: "AvenirNext-Regular", size: 34)!),
                            .textCase(.none),
                            .kerning(-0.5)
                    ]
                }
                container.addProperty(identifier: "block-stats[circle-wide]/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.1235505566000938, green: 0.1434680819511414, blue: 0.2327242195606232, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 15)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "block-stats[circle3-wide]/body") {
                    return [
                            .textColor(UIColor(red: 0.1235505566000938, green: 0.1434680819511414, blue: 0.2327242195606232, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 13)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "block-stats[circle3-wide]/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.1235505566000938, green: 0.1434680819511414, blue: 0.2327242195606232, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 13)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "block-stock/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "block-stock[selected]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9529411764705882, green: 0.9529411764705882, blue: 0.9529411764705882, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "block/availability/available/subtitle") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.6)),
                            .font(UIFont(name: "Santral-Medium", size: 10)!),
                            .textCase(.uppercase),
                            .kerning(-0.5)
                    ]
                }
                container.addProperty(identifier: "block/availability/available/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SterlingSSm-Roman", size: 20)!),
                            .textCase(.none),
                            .kerning(0.1333333333333333)
                    ]
                }
                container.addProperty(identifier: "block/availability/out-of-stock/subtitle") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.6)),
                            .font(UIFont(name: "Santral-Medium", size: 10)!),
                            .textCase(.uppercase),
                            .kerning(-0.5)
                    ]
                }
                container.addProperty(identifier: "block/availability/out-of-stock/title") {
                    return [
                            .textColor(UIColor(red: 0.7333333333333333, green: 0.04705882352941176, blue: 0.04705882352941176, alpha: 1)),
                            .font(UIFont(name: "SterlingSSm-Roman", size: 20)!),
                            .textCase(.none),
                            .kerning(0.1333333333333333)
                    ]
                }
                container.addProperty(identifier: "block/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "block/body") {
                    return [
                            .textColor(UIColor(red: 0.3882352941176471, green: 0.4, blue: 0.4627450980392157, alpha: 1)),
                            .font(UIFont(name: "AvenirNext-DemiBold", size: 14)!),
                            .textCase(.none),
                            .kerning(-0.1)
                    ]
                }
                container.addProperty(identifier: "block/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.4627450980392157, green: 0.4627450980392157, blue: 0.4627450980392157, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 10)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "block/title") {
                    return [
                            .textColor(UIColor(red: 0.1254901960784314, green: 0.1450980392156863, blue: 0.2313725490196079, alpha: 1)),
                            .font(UIFont(name: "Santral-SemiBold", size: 20)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "block[available-hide]/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.387256532907486, green: 0.399604320526123, blue: 0.4638417959213257, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 10)!),
                            .textCase(.uppercase),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "block[available]/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.387256532907486, green: 0.399604320526123, blue: 0.4638417959213257, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 10)!),
                            .textCase(.uppercase),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "block[available]/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0.611764705882353, blue: 0.6784313725490196, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 20)!),
                            .textCase(.none),
                            .kerning(0.1333333333333333)
                    ]
                }
                container.addProperty(identifier: "block[in-stock]/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "block[out-of-stock-hide]/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.387256532907486, green: 0.399604320526123, blue: 0.4638417959213257, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 10)!),
                            .textCase(.uppercase),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "block[out-of-stock]/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "block[out-of-stock]/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.387256532907486, green: 0.399604320526123, blue: 0.4638417959213257, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 10)!),
                            .textCase(.uppercase),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "block[out-of-stock]/title") {
                    return [
                            .textColor(UIColor(red: 0.9333333333333333, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 20)!),
                            .textCase(.none),
                            .kerning(0.1333333333333333)
                    ]
                }
                container.addProperty(identifier: "body") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.7)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "box-purchase-thumbnail/image/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9529411764705882, green: 0.9647058823529412, blue: 0.9764705882352941, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "box-purchase-thumbnail/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 16)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "button-action-row/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "button-action-row/block/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "button-action-row/subtitle") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 12)!),
                            .textCase(.none),
                            .kerning(-0.1846153846153847)
                    ]
                }
                container.addProperty(identifier: "button-action-row/tag-secondary/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9529411764705882, green: 0.9529411764705882, blue: 0.9529411764705882, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "button-action-row/tag-secondary/title") {
                    return [
                            .textColor(UIColor(red: 0.6510528922080994, green: 0.6585400104522705, blue: 0.6951061487197876, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 10)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "button-action-row/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SterlingSSm-Roman", size: 15)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "button-action-row[disabled]/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.06))
                    ]
                }
                container.addProperty(identifier: "button-action-row[disabled]/subtitle") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.6)),
                            .font(UIFont(name: "Santral-Book", size: 13)!),
                            .textCase(.none),
                            .kerning(-0.1857142857142857)
                    ]
                }
                container.addProperty(identifier: "button-action-row[disabled]/tag-secondary/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.6)),
                            .font(UIFont(name: "Santral-Book", size: 10)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "button-action-row[disabled]/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.6)),
                            .font(UIFont(name: "Santral-SemiBold", size: 15)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "button-action-row[highlighted]/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "button-alert/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 0))
                    ]
                }
                container.addProperty(identifier: "button-alert/title") {
                    return [
                            .textColor(UIColor(red: 0.7333333333333333, green: 0.04705882352941176, blue: 0.04705882352941176, alpha: 1)),
                            .font(UIFont(name: "Santral-SemiBold", size: 11)!),
                            .textCase(.uppercase),
                            .kerning(1)
                    ]
                }
                container.addProperty(identifier: "button-badge/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.387256532907486, green: 0.399604320526123, blue: 0.4638417959213257, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 10)!),
                            .textCase(.uppercase),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "button-badge/title") {
                    return [
                            .textColor(UIColor(red: 0.1254901960784314, green: 0.1450980392156863, blue: 0.2313725490196079, alpha: 1)),
                            .font(UIFont(name: "AvenirNext-DemiBold", size: 20)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "button-badge[selected]/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.2416911423206329, green: 0.3955334424972533, blue: 0.8134821057319641, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 10)!),
                            .textCase(.uppercase),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "button-badge[selected]/title") {
                    return [
                            .textColor(UIColor(red: 0.2416911423206329, green: 0.3955334424972533, blue: 0.8134821057319641, alpha: 1)),
                            .font(UIFont(name: "AvenirNext-DemiBold", size: 20)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "button-filters-avatar/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "button-filters-avatar/badge/title") {
                    return [
                            .textColor(UIColor(red: 0.4036762020452235, green: 0.4231074743449539, blue: 0.5086050724637681, alpha: 1)),
                            .font(UIFont(name: "AvenirNext-Medium", size: 12)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "button-filters-avatar/subtitle") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SterlingSSm-Roman", size: 28)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "button-filters-avatar/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "button-filters-avatar[disabled]/badge/title") {
                    return [
                            .textColor(UIColor(red: 0.6509803921568628, green: 0.6588235294117647, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "AvenirNext-Medium", size: 12)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "button-filters-avatar[disabled]/title") {
                    return [
                            .textColor(UIColor(red: 0.6509803921568628, green: 0.6588235294117647, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "AvenirNext-Regular", size: 14)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "button-filters-avatar[selected]/badge/title") {
                    return [
                            .textColor(UIColor(red: 0.2416911423206329, green: 0.3955334424972533, blue: 0.8134821057319641, alpha: 1)),
                            .font(UIFont(name: "AvenirNext-Medium", size: 12)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "button-filters-avatar[selected]/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "button-filters-multi/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "button-filters-multi/title") {
                    return [
                            .textColor(UIColor(red: 0.1235505566000938, green: 0.1434680819511414, blue: 0.2327242195606232, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 12)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "button-filters-multi[disabled]/title") {
                    return [
                            .textColor(UIColor(red: 0.6509803921568628, green: 0.6588235294117647, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "AvenirNext-Medium", size: 12)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "button-filters-multi[selected]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "button-filters-multi[selected]/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 12)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "button-filters/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "button-filters/badge/title") {
                    return [
                            .textColor(UIColor(red: 0.4036762020452235, green: 0.4231074743449539, blue: 0.5086050724637681, alpha: 1)),
                            .font(UIFont(name: "AvenirNext-Medium", size: 12)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "button-filters/info/title") {
                    return [
                            .textColor(UIColor(red: 0.1235505566000938, green: 0.1434680819511414, blue: 0.2327242195606232, alpha: 1)),
                            .font(UIFont(name: "AvenirNext-Medium", size: 12)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "button-filters/title") {
                    return [
                            .textColor(UIColor(red: 0.1235505566000938, green: 0.1434680819511414, blue: 0.2327242195606232, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "button-filters[disabled]/badge/title") {
                    return [
                            .textColor(UIColor(red: 0.6509803921568628, green: 0.6588235294117647, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "AvenirNext-Medium", size: 12)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "button-filters[disabled]/info/title") {
                    return [
                            .textColor(UIColor(red: 0.6509803921568628, green: 0.6588235294117647, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "AvenirNext-Medium", size: 12)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "button-filters[disabled]/title") {
                    return [
                            .textColor(UIColor(red: 0.6509803921568628, green: 0.6588235294117647, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "AvenirNext-Medium", size: 12)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "button-filters[selected]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "button-filters[selected]/badge/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "AvenirNext-Medium", size: 12)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "button-filters[selected]/info/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "AvenirNext-Medium", size: 12)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "button-filters[selected]/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "button-icon-center/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 0))
                    ]
                }
                container.addProperty(identifier: "button-icon-center/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 12)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "button-icon-center[disabled]/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.4)),
                            .font(UIFont(name: "Santral-Medium", size: 12)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "button-icon-left/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 0))
                    ]
                }
                container.addProperty(identifier: "button-icon-left/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 14)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "button-icon-right/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 0))
                    ]
                }
                container.addProperty(identifier: "button-icon-right/badge/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.5058823529411764, green: 0.8470588235294118, blue: 0.8156862745098039, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "button-icon-right/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 14)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "button-icon-right[disabled]/title") {
                    return [
                            .textColor(UIColor(red: 0.5176470588235293, green: 0.5176470588235293, blue: 0.5176470588235293, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 14)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "button-label/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "button-label/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 15)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "button-label[disabled]/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .backgroundColor(UIColor(red: 0.9803921568627451, green: 0.9803921568627451, blue: 0.9803921568627451, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "button-label[disabled]/title") {
                    return [
                            .textColor(UIColor(red: 0.5176470588235293, green: 0.5176470588235293, blue: 0.5176470588235293, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 15)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "button-label[focused]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "button-label[focused]/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-SemiBold", size: 15)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "button-label[highlighted]/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "button-label[highlighted]/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-SemiBold", size: 15)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "button-primary/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "button-primary/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-SemiBold", size: 11)!),
                            .textCase(.uppercase),
                            .kerning(0.8)
                    ]
                }
                container.addProperty(identifier: "button-primary[disabled]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9803921568627451, green: 0.9803921568627451, blue: 0.9803921568627451, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "button-primary[disabled]/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.6)),
                            .font(UIFont(name: "SantralW01-SemiBold", size: 12)!),
                            .textCase(.uppercase),
                            .kerning(0.1714285714285714)
                    ]
                }
                container.addProperty(identifier: "button-primary[highlighted]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.4740790259685534, green: 0.9391531460527061, blue: 0.8963877097231289, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "button-secondary/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "button-secondary/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 11)!),
                            .textCase(.uppercase),
                            .kerning(0.8)
                    ]
                }
                container.addProperty(identifier: "button-secondary[disabled]/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .backgroundColor(UIColor(red: 0.9019607843137255, green: 0.9490196078431372, blue: 0.9411764705882353, alpha: 0.3))
                    ]
                }
                container.addProperty(identifier: "button-secondary[disabled]/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.4)),
                            .font(UIFont(name: "SantralW01-Regular", size: 11)!),
                            .textCase(.uppercase),
                            .kerning(0.8)
                    ]
                }
                container.addProperty(identifier: "button-secondary[highlighted]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.1))
                    ]
                }
                container.addProperty(identifier: "button-secondary[highlighted]/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-SemiBold", size: 11)!),
                            .textCase(.uppercase),
                            .kerning(0.8)
                    ]
                }
                container.addProperty(identifier: "button-swipe/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "button-swipe[alert]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.7333333333333333, green: 0.04705882352941176, blue: 0.04705882352941176, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "button-tabbar/badge/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "button-tabbar/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 11)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "button-tabbar[disabled]/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.4)),
                            .font(UIFont(name: "Santral-Book", size: 11)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "button-tabs/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.984313725490196, green: 0.9764705882352941, blue: 0.9686274509803922, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "button-tabs/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9137254901960784, green: 0.9137254901960784, blue: 0.9215686274509803, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "button-tabs/subtitle") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 10)!),
                            .textCase(.uppercase),
                            .kerning(-0.5)
                    ]
                }
                container.addProperty(identifier: "button-tabs/title") {
                    return [
                            .textColor(UIColor(red: 0.1235505566000938, green: 0.1434680819511414, blue: 0.2327242195606232, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.none),
                            .kerning(0.09333333333333331)
                    ]
                }
                container.addProperty(identifier: "button-tabs[selected]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.984313725490196, green: 0.9764705882352941, blue: 0.9686274509803922, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "button-tabs[selected]/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "button-tabs[selected]/subtitle") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 10)!),
                            .textCase(.uppercase),
                            .kerning(-0.5)
                    ]
                }
                container.addProperty(identifier: "button-tabs[selected]/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.none),
                            .kerning(-0.5)
                    ]
                }
                container.addProperty(identifier: "button-tabswitch/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9568627450980391, green: 0.9529411764705882, blue: 0.9529411764705882, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "button-tabswitch/title") {
                    return [
                            .textColor(UIColor(red: 0.0392156862745098, green: 0.0823529411764706, blue: 0.196078431372549, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 14)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "button-tabswitch[selected]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "button-tabswitch[selected]/badge/title") {
                    return [
                            .textColor(UIColor(red: 0.0392156862745098, green: 0.08235294117647059, blue: 0.196078431372549, alpha: 1)),
                            .font(UIFont(name: "AvenirNext-Medium", size: 10)!),
                            .textCase(.uppercase),
                            .kerning(-0.4545454545454545)
                    ]
                }
                container.addProperty(identifier: "button-tabswitch[selected]/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 14)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "button-tertiary/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 0))
                    ]
                }
                container.addProperty(identifier: "button-tertiary/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "button-tertiary[disabled]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9803921568627451, green: 0.9803921568627451, blue: 0.9803921568627451, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "button-tertiary[disabled]/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.08)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 12)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "button-tertiary[highlighted]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.1))
                    ]
                }
                container.addProperty(identifier: "button-tertiary[highlighted]/title") {
                    return [
                            .textColor(UIColor(red: 0.1764705882352941, green: 0.7333333333333333, blue: 0.7372549019607844, alpha: 1)),
                            .font(UIFont(name: "SantralW01-SemiBold", size: 13)!),
                            .textCase(.none),
                            .kerning(0.2166666666666667)
                    ]
                }
                container.addProperty(identifier: "button-tertiary[selected]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "button-tertiary[selected]/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-SemiBold", size: 13)!),
                            .textCase(.none),
                            .kerning(0.2166666666666667)
                    ]
                }
                container.addProperty(identifier: "button-toolbar/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "button-toolbar/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Regular", size: 13)!),
                            .textCase(.uppercase),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "calendar-day/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "calendar-day/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 16)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "calendar-day[disabled]/title") {
                    return [
                            .textColor(UIColor(red: 0.5176470588235293, green: 0.5176470588235293, blue: 0.5176470588235293, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 16)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "calendar-day[highlighted]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.12))
                    ]
                }
                container.addProperty(identifier: "calendar-day[highlighted]/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 16)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "calendar-day[selected]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "calendar-day[selected]/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Semibold", size: 16)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "calendar/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "calendar/button-tertiary/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 0))
                    ]
                }
                container.addProperty(identifier: "calendar/button-tertiary[highlighted]/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 0))
                    ]
                }
                container.addProperty(identifier: "calendar/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.5637555248790429, green: 0.5747846262623333, blue: 0.6351902173913043, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 13)!),
                            .textCase(.uppercase),
                            .kerning(0.1)
                    ]
                }
                container.addProperty(identifier: "calendar/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 15)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "camera-view/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9568627450980391, green: 0.9411764705882353, blue: 0.9176470588235294, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "card[list]/body") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 13)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "card[list]/subtitle") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-SemiBold", size: 14)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "card[list]/tag-primary/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9215686274509803, green: 0.9019607843137255, blue: 0.8745098039215686, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "card[list]/tag-primary/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 10)!),
                            .textCase(.uppercase),
                            .kerning(0.18)
                    ]
                }
                container.addProperty(identifier: "card[list]/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-SemiBold", size: 16)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "carousel/heading/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "carousel[large]/tile/subtitle") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 14)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "client-row-custom/info/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.5176470588235293, green: 0.5176470588235293, blue: 0.5176470588235293, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "client-row-custom/info/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "client-row-custom/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 17)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "client-row-custom[highlighted]/info/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.5176470588235293, green: 0.5176470588235293, blue: 0.5176470588235293, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "client-row-custom[highlighted]/info/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "client-row-custom[highlighted]/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 17)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "client-row/info/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.5176470588235293, green: 0.5176470588235293, blue: 0.5176470588235293, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "client-row/info/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "client-row/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 17)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "clients/create/collapsable/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 0))
                    ]
                }
                container.addProperty(identifier: "clients/create/message-view/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 0))
                    ]
                }
                container.addProperty(identifier: "clients/create/modal/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.984313725490196, green: 0.9764705882352941, blue: 0.9686274509803922, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "clients/edit/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.984313725490196, green: 0.9764705882352941, blue: 0.9686274509803922, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "clients/edit/message-view/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 0))
                    ]
                }
                container.addProperty(identifier: "clients/edit/modal/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.984313725490196, green: 0.9764705882352941, blue: 0.9686274509803922, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "clients/profile/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "clients/profile/heading[featured]/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 0))
                    ]
                }
                container.addProperty(identifier: "clients/profile/navbar/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9568627450980391, green: 0.9411764705882353, blue: 0.9176470588235294, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "clients/profile/navbar/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.12))
                    ]
                }
                container.addProperty(identifier: "clients[featured]/button-icon-left/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 16)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "clients[featured]/navbar/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SterlingSSm-Roman", size: 18)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "clients[featured]/status-bar/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "clients[mylist]/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "clients[mylist]/button-icon-right/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 16)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "clients[mylist]/create/modal/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.984313725490196, green: 0.9764705882352941, blue: 0.9686274509803922, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "clients[mylist]/navbar/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SterlingSSm-Roman", size: 18)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "clients[profile]/block/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "clients[profile]/navbar/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.984313725490196, green: 0.9764705882352941, blue: 0.9686274509803922, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "clients[search]/status-bar/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "collapsable/body") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 13)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "collapsable/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SterlingSSm-Roman", size: 15)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "contactable/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.4156862745098039, green: 0.6039215686274509, blue: 0.04313725490196076, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "contactable[disabled]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9333333333333333, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "curations/accordion/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 19)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "curations/collapsable/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 19)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "curations/navbar/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.12))
                    ]
                }
                container.addProperty(identifier: "dashboard/button-filters[selected]/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 13)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "dashboard/subheading/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.none),
                            .kerning(0.1866666666666667)
                    ]
                }
                container.addProperty(identifier: "date/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "date/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.387256532907486, green: 0.399604320526123, blue: 0.4638417959213257, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 10)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "date/title") {
                    return [
                            .textColor(UIColor(red: 0.1235505566000938, green: 0.1434680819511414, blue: 0.2327242195606232, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 22)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.12))
                    ]
                }
                container.addProperty(identifier: "divider/overlay") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "divider/title") {
                    return [
                            .textColor(UIColor(red: 0.3176470588235294, green: 0.3372549019607843, blue: 0.4352941176470588, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 11)!),
                            .textCase(.uppercase),
                            .kerning(1.2)
                    ]
                }
                container.addProperty(identifier: "divider[large]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9529411764705882, green: 0.9568627450980391, blue: 0.9686274509803922, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "event-header/block/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0))
                    ]
                }
                container.addProperty(identifier: "event-header/block/subtitle") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 11)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "event-header/block/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-SemiBold", size: 15)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "event-header/subtitle") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "event-header/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 18)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "event/block/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.847, green: 0.847, blue: 0.847, alpha: 0))
                    ]
                }
                container.addProperty(identifier: "event/header/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "event/header/overlay") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.2))
                    ]
                }
                container.addProperty(identifier: "expandable/body") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.8)),
                            .font(UIFont(name: "Santral-Book", size: 13)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "expandable/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 12.5)!),
                            .textCase(.none),
                            .kerning(-0.16)
                    ]
                }
                container.addProperty(identifier: "fab/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9529411764705882, green: 0.9529411764705882, blue: 0.9529411764705882, alpha: 0))
                    ]
                }
                container.addProperty(identifier: "fab/info/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SterlingSSm-Roman", size: 11)!),
                            .textCase(.none),
                            .kerning(0.1466666666666667)
                    ]
                }
                container.addProperty(identifier: "filters/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "filters/button-filters[selected]/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 12)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "form-field-message/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.75)),
                            .font(UIFont(name: "Santral-Book", size: 12)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "form-field/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 0))
                    ]
                }
                container.addProperty(identifier: "form-field/badge/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 0))
                    ]
                }
                container.addProperty(identifier: "form-field/badge/title") {
                    return [
                            .textColor(UIColor(red: 0.4036762020452235, green: 0.4231074743449539, blue: 0.5086050724637681, alpha: 1)),
                            .font(UIFont(name: "AvenirNext-Medium", size: 12)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "form-field/button-tertiary/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 0))
                    ]
                }
                container.addProperty(identifier: "form-field/button-tertiary/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-SemiBold", size: 13)!),
                            .textCase(.none),
                            .kerning(0.2166666666666667)
                    ]
                }
                container.addProperty(identifier: "form-field/form-field-title/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SterlingSSm-Roman", size: 14)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "form-field/image/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9040878684245136, green: 0.9260447267847206, blue: 0.9480015851449275, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "form-field/subtitle") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SterlingSSm-Roman", size: 12.5)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "form-field/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Regular", size: 15)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "form-field[disabled]/badge/title") {
                    return [
                            .textColor(UIColor(red: 0.8196078431372549, green: 0.8352941176470589, blue: 0.8705882352941177, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 12)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "form-field[disabled]/button-tertiary/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.6)),
                            .font(UIFont(name: "Santral-SemiBold", size: 13)!),
                            .textCase(.none),
                            .kerning(0.2166666666666667)
                    ]
                }
                container.addProperty(identifier: "form-field[disabled]/form-field-message/title") {
                    return [
                            .textColor(UIColor(red: 0.8196078431372549, green: 0.8352941176470589, blue: 0.8705882352941177, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 12)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "form-field[disabled]/form-field-title/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.5)),
                            .font(UIFont(name: "SterlingSSm-Roman", size: 14)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "form-field[disabled]/form-type-button/info/title") {
                    return [
                            .textColor(UIColor(red: 0.6509803921568628, green: 0.6588235294117647, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 12)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "form-field[disabled]/form-type-button/title") {
                    return [
                            .textColor(UIColor(red: 0.6509803921568628, green: 0.6588235294117647, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "AvenirNext-Medium", size: 12)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "form-field[disabled]/form-type-picklist/title") {
                    return [
                            .textColor(UIColor(red: 0.6509803921568628, green: 0.6588235294117647, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 15)!),
                            .textCase(.none),
                            .kerning(0.1764705882352941)
                    ]
                }
                container.addProperty(identifier: "form-field[disabled]/form-type-signature/body") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.6)),
                            .font(UIFont(name: "Santral-Regular", size: 14)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "form-field[disabled]/form-type-signature/subtitle") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.6)),
                            .font(UIFont(name: "SterlingSSm-Roman", size: 12.5)!),
                            .textCase(.none),
                            .kerning(-0.1785714285714286)
                    ]
                }
                container.addProperty(identifier: "form-field[disabled]/subtitle") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.5)),
                            .font(UIFont(name: "Santral-Book", size: 14)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "form-field[disabled]/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.5)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "form-field[error]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9684361815452576, green: 0.9456694722175598, blue: 0.9490963816642761, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "form-field[error]/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9333333333333333, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "form-field[error]/title") {
                    return [
                            .textColor(UIColor(red: 0.8980392156862745, green: 0.02745098039215686, blue: 0.2235294117647059, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 14)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "form-field[placeholder]/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.6)),
                            .font(UIFont(name: "Santral-Regular", size: 15)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "form-field[warning]/title") {
                    return [
                            .textColor(UIColor(red: 0.8784313725490196, green: 0.5686274509803921, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 16)!),
                            .textCase(.none),
                            .kerning(0.1882352941176471)
                    ]
                }
                container.addProperty(identifier: "form-group/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "form-type-button/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "form-type-button/badge/title") {
                    return [
                            .textColor(UIColor(red: 0.1235505566000938, green: 0.1434680819511414, blue: 0.2327242195606232, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Light", size: 12)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "form-type-button/info/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 12)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "form-type-button/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 12)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "form-type-button[disabled]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9137254901960784, green: 0.9137254901960784, blue: 0.9215686274509803, alpha: 1)),
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 0.5))
                    ]
                }
                container.addProperty(identifier: "form-type-button[disabled]/badge/title") {
                    return [
                            .textColor(UIColor(red: 0.5176470588235293, green: 0.5176470588235293, blue: 0.5176470588235293, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Light", size: 12)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "form-type-button[disabled]/info/title") {
                    return [
                            .textColor(UIColor(red: 0.5176470588235293, green: 0.5176470588235293, blue: 0.5176470588235293, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 12)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "form-type-button[selected-disabled]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "form-type-button[selected-disabled]/info/title ") {
                    return [
                            .textColor(UIColor(red: 0.5176470588235293, green: 0.5176470588235293, blue: 0.5176470588235293, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 12)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "form-type-button[selected-disabled]/title") {
                    return [
                            .textColor(UIColor(red: 0.5176470588235293, green: 0.5176470588235293, blue: 0.5176470588235293, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 12)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "form-type-button[selected]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "form-type-button[selected]/badge/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "AvenirNext-Medium", size: 12)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "form-type-button[selected]/info/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 12)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "form-type-button[selected]/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 12)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "form-type-calendar-week/button-tertiary[highlighted]/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "form-type-calendar-week/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.5637555248790429, green: 0.5747846262623333, blue: 0.6351902173913043, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 13)!),
                            .textCase(.uppercase),
                            .kerning(0.1)
                    ]
                }
                container.addProperty(identifier: "form-type-calendar-week/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 15)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "form-type-calendar/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.5637555248790429, green: 0.5747846262623333, blue: 0.6351902173913043, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 13)!),
                            .textCase(.uppercase),
                            .kerning(0.1)
                    ]
                }
                container.addProperty(identifier: "form-type-calendar/title") {
                    return [
                            .textColor(UIColor(red: 0.2416911423206329, green: 0.3955334424972533, blue: 0.8134821057319641, alpha: 1)),
                            .font(UIFont(name: "AvenirNext-Medium", size: 15)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "form-type-client[disabled]/info-label/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.6509803921568628, green: 0.6588235294117647, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "AvenirNext-Medium", size: 14)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "form-type-client[disabled]/info-label/title") {
                    return [
                            .textColor(UIColor(red: 0.6509803921568628, green: 0.6588235294117647, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "AvenirNext-Medium", size: 14)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "form-type-client[disabled]/info/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.6509803921568628, green: 0.6588235294117647, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "AvenirNext-Medium", size: 14)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "form-type-client[disabled]/info/title") {
                    return [
                            .textColor(UIColor(red: 0.6509803921568628, green: 0.6588235294117647, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "AvenirNext-Medium", size: 14)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "form-type-client[disabled]/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.8196078431372549, green: 0.8352941176470589, blue: 0.8705882352941177, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 15)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "form-type-client[disabled]/title") {
                    return [
                            .textColor(UIColor(red: 0.8196078431372549, green: 0.8352941176470589, blue: 0.8705882352941177, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 15)!),
                            .textCase(.none),
                            .kerning(0.1764705882352941)
                    ]
                }
                container.addProperty(identifier: "form-type-image-sm/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9058823529411765, green: 0.9254901960784314, blue: 0.9490196078431372, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "form-type-image-sm/overlay") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 0))
                    ]
                }
                container.addProperty(identifier: "form-type-image-sm/title") {
                    return [
                            .textColor(UIColor(red: 0.1254901960784314, green: 0.1450980392156863, blue: 0.2313725490196079, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 15)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "form-type-image-sm[disabled]/title") {
                    return [
                            .textColor(UIColor(red: 0.5657552083333334, green: 0.5657552083333334, blue: 0.5657552083333334, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 15)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "form-type-image/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "form-type-image/info/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 13)!),
                            .textCase(.none),
                            .kerning(-0.1857142857142857)
                    ]
                }
                container.addProperty(identifier: "form-type-image/overlay") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 0))
                    ]
                }
                container.addProperty(identifier: "form-type-image/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 28)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "form-type-image[disabled]/badge/title") {
                    return [
                            .textColor(UIColor(red: 0.8196078431372549, green: 0.8352941176470589, blue: 0.8705882352941177, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 12)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "form-type-image[disabled]/info/title") {
                    return [
                            .textColor(UIColor(red: 0.6509803921568628, green: 0.6588235294117647, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 14)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "form-type-image[selected]/badge/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 12)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "form-type-image[selected]/info/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Medium", size: 14)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "form-type-picklist/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 15)!),
                            .textCase(.none),
                            .kerning(0.1764705882352941)
                    ]
                }
                container.addProperty(identifier: "form-type-profile-photo/title") {
                    return [
                            .textColor(UIColor(red: 0.1235505566000938, green: 0.1434680819511414, blue: 0.2327242195606232, alpha: 1)),
                            .font(UIFont(name: "AvenirNext-Regular", size: 36)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "form-type-select-inline[disabled]/badge/title") {
                    return [
                            .textColor(UIColor(red: 0.8196078431372549, green: 0.8352941176470589, blue: 0.8705882352941177, alpha: 1)),
                            .font(UIFont(name: "AvenirNext-Medium", size: 12)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "form-type-select-inline[disabled]/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.8196078431372549, green: 0.8352941176470589, blue: 0.8705882352941177, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 15)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "form-type-select-inline[disabled]/title") {
                    return [
                            .textColor(UIColor(red: 0.8196078431372549, green: 0.8352941176470589, blue: 0.8705882352941177, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 17)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "form-type-select-stacked[disabled]/badge/title") {
                    return [
                            .textColor(UIColor(red: 0.8196078431372549, green: 0.8352941176470589, blue: 0.8705882352941177, alpha: 1)),
                            .font(UIFont(name: "AvenirNext-Medium", size: 12)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "form-type-select-stacked[disabled]/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.8196078431372549, green: 0.8352941176470589, blue: 0.8705882352941177, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 15)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "form-type-select-stacked[disabled]/title") {
                    return [
                            .textColor(UIColor(red: 0.8196078431372549, green: 0.8352941176470589, blue: 0.8705882352941177, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 15)!),
                            .textCase(.none),
                            .kerning(0.1764705882352941)
                    ]
                }
                container.addProperty(identifier: "form-type-select[disabled]/badge/title") {
                    return [
                            .textColor(UIColor(red: 0.8196078431372549, green: 0.8352941176470589, blue: 0.8705882352941177, alpha: 1)),
                            .font(UIFont(name: "AvenirNext-Medium", size: 12)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "form-type-select[disabled]/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.8196078431372549, green: 0.8352941176470589, blue: 0.8705882352941177, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 15)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "form-type-select[disabled]/title") {
                    return [
                            .textColor(UIColor(red: 0.8196078431372549, green: 0.8352941176470589, blue: 0.8705882352941177, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 15)!),
                            .textCase(.none),
                            .kerning(0.1764705882352941)
                    ]
                }
                container.addProperty(identifier: "form-type-title/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SterlingSSm-Roman", size: 17)!),
                            .textCase(.none),
                            .kerning(0.1789473684210526)
                    ]
                }
                container.addProperty(identifier: "form-type-toggle/title") {
                    return [
                            .textColor(UIColor(red: 0.4627450980392157, green: 0.4627450980392157, blue: 0.4627450980392157, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 15)!),
                            .textCase(.none),
                            .kerning(0.1764705882352941)
                    ]
                }
                container.addProperty(identifier: "graph-item/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "graph-item[accent]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0.611764705882353, blue: 0.6784313725490196, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "graph-item[eight]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.2458627820014954, green: 0.7959352731704709, blue: 0.8451260924339294, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "graph-item[five]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0.6549019607843137, blue: 0.615686274509804, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "graph-item[four]/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 0.7647058823529411, blue: 0.7529411764705882, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "graph-item[nine]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.6352941176470588, green: 0.9098039215686274, blue: 0.6941176470588235, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "graph-item[one]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.8509803921568627, green: 0.6509803921568628, blue: 0.8901960784313725, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "graph-item[seven]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.7843137254901961, green: 0.6980392156862745, blue: 0.8705882352941177, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "graph-item[six]/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 0.8549019607843137, blue: 0.7254901960784313, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "graph-item[ten]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.7386041359169911, green: 0.9660892210144928, blue: 0.5682401309884787, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "graph-item[three]/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 0.8431372549019608, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "graph-item[two]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.5294117647058824, green: 0.807843137254902, blue: 0.9215686274509803, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "graph/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "heading-feature/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 0))
                    ]
                }
                container.addProperty(identifier: "heading-feature/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 0))
                    ]
                }
                container.addProperty(identifier: "heading-feature/info/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 12)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "heading-feature/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SterlingSSm-Roman", size: 20)!),
                            .textCase(.none),
                            .kerning(-0.1666666666666667)
                    ]
                }
                container.addProperty(identifier: "heading/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.6509803921568628, green: 0.6588235294117647, blue: 0.6941176470588235, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 14)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "heading/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SterlingSSm-Roman", size: 18)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "heading[action-right]/button-tertiary/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "heading[action-right]/button-tertiary/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-SemiBold", size: 10)!),
                            .textCase(.uppercase),
                            .kerning(0.18)
                    ]
                }
                container.addProperty(identifier: "heading[action-right]/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "heading[error]/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9333333333333333, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "heading[error]/title") {
                    return [
                            .textColor(UIColor(red: 0.9333333333333333, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 19)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "heading[feature]/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SterlingSSm-Roman", size: 22)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "home-indicator/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "home/news/image/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "home/news/subtitle") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 13)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "home/news/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-SemiBold", size: 15)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "homepage/navbar/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.984313725490196, green: 0.9764705882352941, blue: 0.9686274509803922, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "homepage/navbar/large-title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SterlingSSm-Roman", size: 32)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "image/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "image/line") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "image/status-bar/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "image/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SterlingSSm-Roman", size: 18)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "image[disabled]/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "image[highlighted]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9019607843137255, green: 0.9490196078431372, blue: 0.9411764705882353, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "image[icon-highlighted]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9019607843137255, green: 0.9490196078431372, blue: 0.9411764705882353, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "image[loading]/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .backgroundColor(UIColor(red: 0.9411764705882353, green: 0.9411764705882353, blue: 0.9411764705882353, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "image[placeholder]/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 0.5))
                    ]
                }
                container.addProperty(identifier: "indicator/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0.611764705882353, blue: 0.6784313725490196, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "info-label/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 0))
                    ]
                }
                container.addProperty(identifier: "info-label/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.5176470588235293, green: 0.5176470588235293, blue: 0.5176470588235293, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.none),
                            .kerning(0.1866666666666667)
                    ]
                }
                container.addProperty(identifier: "info-label/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 12)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "info-label[error]/title") {
                    return [
                            .textColor(UIColor(red: 0.8980392156862745, green: 0.02745098039215686, blue: 0.2235294117647059, alpha: 1)),
                            .font(UIFont(name: "Santral-Medium", size: 12)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "info/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9529411764705882, green: 0.9529411764705882, blue: 0.9529411764705882, alpha: 0))
                    ]
                }
                container.addProperty(identifier: "info/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.5176470588235293, green: 0.5176470588235293, blue: 0.5176470588235293, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.none),
                            .kerning(0.1866666666666667)
                    ]
                }
                container.addProperty(identifier: "info/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 12)!),
                            .textCase(.none),
                            .kerning(0.16)
                    ]
                }
                container.addProperty(identifier: "info[label-highlighted]/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Semibold", size: 15)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "input/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "input/body") {
                    return [
                            .textColor(UIColor(red: 0.6510528922080994, green: 0.6585400104522705, blue: 0.6951061487197876, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 15)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "input/subtitle") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 12.5)!),
                            .textCase(.none),
                            .kerning(0.1785714285714285)
                    ]
                }
                container.addProperty(identifier: "input/tag-status/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9568627450980391, green: 0.9411764705882353, blue: 0.9176470588235294, alpha: 0.95))
                    ]
                }
                container.addProperty(identifier: "input/title") {
                    return [
                            .textColor(UIColor(red: 0.4627450980392157, green: 0.4627450980392157, blue: 0.4627450980392157, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 15)!),
                            .textCase(.none),
                            .kerning(0.1764705882352941)
                    ]
                }
                container.addProperty(identifier: "input[blurred]/title") {
                    return [
                            .textColor(UIColor(red: 0.6510528922080994, green: 0.6585400104522705, blue: 0.6951061487197876, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 15)!),
                            .textCase(.none),
                            .kerning(0.1764705882352941)
                    ]
                }
                container.addProperty(identifier: "input[disabled]/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.6510528922080994, green: 0.6585400104522705, blue: 0.6951061487197876, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "input[disabled]/title") {
                    return [
                            .textColor(UIColor(red: 0.6510528922080994, green: 0.6585400104522705, blue: 0.6951061487197876, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 15)!),
                            .textCase(.none),
                            .kerning(0.1764705882352942)
                    ]
                }
                container.addProperty(identifier: "input[error]/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9333333333333333, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "input[error]/title") {
                    return [
                            .textColor(UIColor(red: 0.9333333333333333, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 15)!),
                            .textCase(.none),
                            .kerning(0.1764705882352941)
                    ]
                }
                container.addProperty(identifier: "input[radio-box]/body") {
                    return [
                            .textColor(UIColor(red: 0.6510528922080994, green: 0.6585400104522705, blue: 0.6951061487197876, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 15)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "input[tag]/tag-secondary/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Bold", size: 11)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "jewelry-box-tile/image/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.984313725490196, green: 0.9764705882352941, blue: 0.9686274509803922, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "jewelry-box-tile/image/icon/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.984313725490196, green: 0.9764705882352941, blue: 0.9686274509803922, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "jewelry-box-tile/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.5176470588235293, green: 0.5176470588235293, blue: 0.5176470588235293, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "jewelry-box-tile/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Bold", size: 15)!),
                            .textCase(.none),
                            .kerning(0.1764705882352941)
                    ]
                }
                container.addProperty(identifier: "jewelry-box/block-stats/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "jewelry-box/block-stats/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-SemiBold", size: 18)!),
                            .textCase(.none),
                            .kerning(0.1894736842105263)
                    ]
                }
                container.addProperty(identifier: "jewelry-box/stat-item/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.2078431372549019, green: 0.2078431372549019, blue: 0.2078431372549019, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 13)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "jewelry-box/stat-item/title") {
                    return [
                            .textColor(UIColor(red: 0.2078431372549019, green: 0.2078431372549019, blue: 0.2078431372549019, alpha: 1)),
                            .font(UIFont(name: "SantralW01-SemiBold", size: 13)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "list-row/body") {
                    return [
                            .textColor(UIColor(red: 0.5176470588235293, green: 0.5176470588235293, blue: 0.5176470588235293, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 17)!),
                            .textCase(.none),
                            .kerning(0.2125)
                    ]
                }
                container.addProperty(identifier: "list-row/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 16)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "list-row[double-edit]/body") {
                    return [
                            .textColor(UIColor(red: 0.6510528922080994, green: 0.6585400104522705, blue: 0.6951061487197876, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 16)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "list-row[highlighted]/title") {
                    return [
                            .textColor(UIColor(red: 0.7333333333333333, green: 0.04705882352941176, blue: 0.04705882352941176, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 16)!),
                            .textCase(.none),
                            .kerning(0.1777777777777778)
                    ]
                }
                container.addProperty(identifier: "list-row[stacked]/body") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.6)),
                            .font(UIFont(name: "Santral-Book", size: 12)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "list-row[task]/body") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 16)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "list-row[task]/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SterlingSSm-Roman", size: 16)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "list/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "login/home-indicator/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "login/status-bar/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "login/subtitle") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "login/subtitle 2") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "login/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 17)!),
                            .textCase(.none),
                            .kerning(0.1888888888888889)
                    ]
                }
                container.addProperty(identifier: "login/title 2") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 17)!),
                            .textCase(.none),
                            .kerning(0.1888888888888889)
                    ]
                }
                container.addProperty(identifier: "login[keycloak]/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "message-view/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "message-view/subtitle") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 15)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "message-view/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SterlingSSm-Roman", size: 24)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "modal/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "modal/banner/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9019607843137255, green: 0.9490196078431372, blue: 0.9411764705882353, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "modal/banner/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9019607843137255, green: 0.9490196078431372, blue: 0.9411764705882353, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "modal/button-icon-left/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 16)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "modal/button-icon-right/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 16)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "modal/button-icon-right[disabled]/title") {
                    return [
                            .textColor(UIColor(red: 0.6510528922080994, green: 0.6585400104522705, blue: 0.6951061487197876, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 16)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "modal/heading/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "modal/navbar/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.984313725490196, green: 0.9764705882352941, blue: 0.9686274509803922, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "modal/navbar/button-icon-left/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 16)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "modal/navbar/button-icon-right/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 16)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "modal/navbar/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9568627450980391, green: 0.9411764705882353, blue: 0.9176470588235294, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "modal/navbar/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SterlingText-Roman", size: 18)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "modal/search/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "modal/search[highlighted]/title") {
                    return [
                            .textColor(UIColor(red: 0.1235505566000938, green: 0.1434680819511414, blue: 0.2327242195606232, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 16)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "modal/searchbar/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.984313725490196, green: 0.9764705882352941, blue: 0.9686274509803922, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "modal/searchbar/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9568627450980391, green: 0.9529411764705882, blue: 0.9529411764705882, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "modal/searchbar/search/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "modal/status-bar/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.847, green: 0.847, blue: 0.847, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "modal/subtitle") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 12)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "modal/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SterlingSSm-Roman", size: 18)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "navbar-customized/button-icon-left/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 16)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "navbar-customized/overlay") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.3))
                    ]
                }
                container.addProperty(identifier: "navbar-customized/search/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 0.2))
                    ]
                }
                container.addProperty(identifier: "navbar-customized/search/title") {
                    return [
                            .textColor(UIColor(red: 0.9411764705882353, green: 0.9411764705882353, blue: 0.9411764705882353, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 16)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "navbar-customized/search[highlighted]/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 16)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "navbar-customized/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SterlingSSm-Roman", size: 18)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "navbar-list/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9019607843137255, green: 0.9490196078431372, blue: 0.9411764705882353, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "navbar-list/body") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "navbar-list/button-icon-left/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 16)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "navbar-list/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9019607843137255, green: 0.9490196078431372, blue: 0.9411764705882353, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "navbar-list/overlay") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.50098))
                    ]
                }
                container.addProperty(identifier: "navbar-list/subtitle") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 16)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "navbar-list/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 18)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "navbar-list[short]/overlay") {
                    return [
                            .backgroundColor(UIColor(red: 0.9019607843137255, green: 0.9490196078431372, blue: 0.9411764705882353, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "navbar-profile/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.984313725490196, green: 0.9764705882352941, blue: 0.9686274509803922, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "navbar-profile/block/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.984313725490196, green: 0.9764705882352941, blue: 0.9686274509803922, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "navbar-profile/block/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.4627450980392157, green: 0.4627450980392157, blue: 0.4627450980392157, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 10)!),
                            .textCase(.none),
                            .kerning(-0.1)
                    ]
                }
                container.addProperty(identifier: "navbar-profile/block/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 15)!),
                            .textCase(.none),
                            .kerning(0.1)
                    ]
                }
                container.addProperty(identifier: "navbar-profile/body") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 18)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "navbar-profile/button-tertiary/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 0))
                    ]
                }
                container.addProperty(identifier: "navbar-profile/button-tertiary/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-SemiBold", size: 14)!),
                            .textCase(.uppercase),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "navbar-profile/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.984313725490196, green: 0.9764705882352941, blue: 0.9686274509803922, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "navbar-profile/info/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SterlingSSm-Roman", size: 20)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "navbar-profile/subtitle") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 18)!),
                            .textCase(.none),
                            .kerning(0.2571428571428571)
                    ]
                }
                container.addProperty(identifier: "navbar-profile/tag-primary/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.5076087713241577, green: 0.8478183150291443, blue: 0.8165708184242249, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "navbar-profile/tag-primary/title") {
                    return [
                            .textColor(UIColor(red: 0.0392156862745098, green: 0.08235294117647061, blue: 0.196078431372549, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 11)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "navbar-profile/tag-secondary/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "navbar-profile/tag-secondary/title") {
                    return [
                            .textColor(UIColor(red: 0.4627450980392157, green: 0.4627450980392157, blue: 0.4627450980392157, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 11)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "navbar-profile/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 17)!),
                            .textCase(.none),
                            .kerning(0.1888888888888889)
                    ]
                }
                container.addProperty(identifier: "navbar/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9568627450980391, green: 0.9411764705882353, blue: 0.9176470588235294, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "navbar/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.12))
                    ]
                }
                container.addProperty(identifier: "navbar/large/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.984313725490196, green: 0.9764705882352941, blue: 0.9686274509803922, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "navbar/large/search/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "navbar/large/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SterlingSSm-Roman", size: 32)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "navbar/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.5637555248790429, green: 0.5747846262623333, blue: 0.6351902173913043, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 13)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "navbar/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SterlingSSm-Roman", size: 18)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "navbar[image-search]/button-icon-right/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 16)!),
                            .textCase(.none),
                            .kerning(0.1882352941176471)
                    ]
                }
                container.addProperty(identifier: "navbar[image-search]/searchbar/search/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 0.2))
                    ]
                }
                container.addProperty(identifier: "navbar[image-search]/searchbar/search/title") {
                    return [
                            .textColor(UIColor(red: 0.9411764705882353, green: 0.9411764705882353, blue: 0.9411764705882353, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 16)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "navbar[image-search]/searchbar/search[highlighted]/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 16)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "navbar[image]/button-icon-right/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 16)!),
                            .textCase(.none),
                            .kerning(0.1882352941176471)
                    ]
                }
                container.addProperty(identifier: "navbar[image]/searchbar/search/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 0.2))
                    ]
                }
                container.addProperty(identifier: "navbar[image]/searchbar/search/title") {
                    return [
                            .textColor(UIColor(red: 0.9411764705882353, green: 0.9411764705882353, blue: 0.9411764705882353, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 16)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "navbar[image]/searchbar/search[highlighted]/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 16)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "navbar[large]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.984313725490196, green: 0.9764705882352941, blue: 0.9686274509803922, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "navbar[large]/searchbar/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.984313725490196, green: 0.9764705882352941, blue: 0.9686274509803922, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "navbar[large]/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SterlingSSm-Roman", size: 32)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "note-instructions/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9568627450980391, green: 0.9411764705882353, blue: 0.9176470588235294, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "note-instructions/body") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 14)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "note-instructions/note-info/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 0))
                    ]
                }
                container.addProperty(identifier: "note-instructions/subtitle") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 15)!),
                            .textCase(.none),
                            .kerning(-0.21)
                    ]
                }
                container.addProperty(identifier: "note-instructions/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SterlingSSm-Roman", size: 14)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "note/body") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 12)!),
                            .textCase(.none),
                            .kerning(0.16)
                    ]
                }
                container.addProperty(identifier: "note/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SterlingSSm-Roman", size: 15)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "note[alert]/body") {
                    return [
                            .textColor(UIColor(red: 0.9333333333333333, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 15)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "note[alert]/title") {
                    return [
                            .textColor(UIColor(red: 0.9333333333333333, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "notification/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.984313725490196, green: 0.9764705882352941, blue: 0.9686274509803922, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "notification/body") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.6)),
                            .font(UIFont(name: "Santral-Book", size: 11)!),
                            .textCase(.none),
                            .kerning(-0.1833333333333333)
                    ]
                }
                container.addProperty(identifier: "notification/info-label/subtitle") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.6)),
                            .font(UIFont(name: "Santral-Book", size: 12.5)!),
                            .textCase(.none),
                            .kerning(-0.007692000000000003)
                    ]
                }
                container.addProperty(identifier: "notification/info-label/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.6)),
                            .font(UIFont(name: "Santral-Book", size: 12.5)!),
                            .textCase(.none),
                            .kerning(-0.007692000000000003)
                    ]
                }
                container.addProperty(identifier: "notification/subtitle") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 12)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "notification/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SterlingSSm-Roman", size: 14)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "notification[read]/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "opportunities/modal/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.984313725490196, green: 0.9764705882352941, blue: 0.9686274509803922, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "opportunity-card/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "opportunity-card/divider") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.06))
                    ]
                }
                container.addProperty(identifier: "opportunity-card/info/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 12)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "opportunity-card/overlay") {
                    return [
                            .backgroundColor(UIColor(red: 0.984313725490196, green: 0.9764705882352941, blue: 0.9686274509803922, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "opportunity-card/subtitle") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 12)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "opportunity-card/tag-primary/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Regular", size: 13)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "opportunity-card/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SterlingSSm-Roman", size: 16)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "overlay") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.35))
                    ]
                }
                container.addProperty(identifier: "page-indication/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0.611764705882353, blue: 0.6784313725490196, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "page-indication[disabled]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.847, green: 0.847, blue: 0.847, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "product/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "product/body") {
                    return [
                            .textColor(UIColor(red: 0.387256532907486, green: 0.399604320526123, blue: 0.4638417959213257, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 15)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "product/button-tertiary/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 0))
                    ]
                }
                container.addProperty(identifier: "product/info-label/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 0))
                    ]
                }
                container.addProperty(identifier: "product/info-label/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.5176470588235293, green: 0.5176470588235293, blue: 0.5176470588235293, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 13)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "product/info-label/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 13)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "product/info/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.5176470588235293, green: 0.5176470588235293, blue: 0.5176470588235293, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 13)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "product/info/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 13)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "product/subtitle") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.6)),
                            .font(UIFont(name: "Santral-Book", size: 10)!),
                            .textCase(.uppercase),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "product/tag-primary/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 0)),
                            .backgroundColor(UIColor(red: 0.5058823529411764, green: 0.8470588235294118, blue: 0.8156862745098039, alpha: 0))
                    ]
                }
                container.addProperty(identifier: "product/tag-primary/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-SemiBold", size: 14)!),
                            .textCase(.uppercase)
                    ]
                }
                container.addProperty(identifier: "product/tag-primary[highlighted]/title") {
                    return [
                            .textColor(UIColor(red: 0.1764705882352942, green: 0.7333333333333334, blue: 0.7372549019607844, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Bold", size: 14)!),
                            .textCase(.uppercase)
                    ]
                }
                container.addProperty(identifier: "product/tag-secondary/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-SemiBold", size: 14)!),
                            .textCase(.uppercase),
                            .kerning(0.2333333333333333)
                    ]
                }
                container.addProperty(identifier: "product/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SterlingSSm-Roman", size: 17)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "product[grid-row]/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "product[grid]/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "product[group]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.984313725490196, green: 0.9764705882352941, blue: 0.9686274509803922, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "product[group]/button-tertiary/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "product[info]/button-tertiary/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 10.5)!),
                            .textCase(.uppercase),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "product[info]/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SterlingText-Roman", size: 23)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "product[list]/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SterlingSSm-Roman", size: 16)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "product[row]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.984313725490196, green: 0.9764705882352941, blue: 0.9686274509803922, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "product[row]/button-tertiary/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 0))
                    ]
                }
                container.addProperty(identifier: "product[row]/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 0))
                    ]
                }
                container.addProperty(identifier: "products/button-filters[selected]/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 12)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "products/filters/modal/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.984313725490196, green: 0.9764705882352941, blue: 0.9686274509803922, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "products/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.5637555248790429, green: 0.5747846262623333, blue: 0.6351902173913043, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 10)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "products/title") {
                    return [
                            .textColor(UIColor(red: 0.3158311964556201, green: 0.3359064695705046, blue: 0.4362828351449275, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 18)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "products[check-stock]/button-action-row/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.984313725490196, green: 0.9764705882352941, blue: 0.9686274509803922, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "pulldown-item/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 0))
                    ]
                }
                container.addProperty(identifier: "pulldown-item/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9077244400978088, green: 0.907855212688446, blue: 0.9145901799201965, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "pulldown-item/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 17)!),
                            .textCase(.none),
                            .kerning(0.2125)
                    ]
                }
                container.addProperty(identifier: "pulldown-item[disabled]/title") {
                    return [
                            .textColor(UIColor(red: 0.6451665204757091, green: 0.6704461349535847, blue: 0.7370923913043478, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 17)!),
                            .textCase(.none),
                            .kerning(0.2125)
                    ]
                }
                container.addProperty(identifier: "pulldown/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "search/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "search/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.4)),
                            .font(UIFont(name: "Santral-Book", size: 16)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "search[highlighted]/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 16)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "searchbar/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 0))
                    ]
                }
                container.addProperty(identifier: "searchbar/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0))
                    ]
                }
                container.addProperty(identifier: "stat-item/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 0))
                    ]
                }
                container.addProperty(identifier: "stat-item/New Layer Style") {
                    return [
                            .backgroundColor(UIColor(red: 0.847, green: 0.847, blue: 0.847, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "stat-item/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.3158311964556201, green: 0.3359064695705046, blue: 0.4362828351449275, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 12)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "stat-item/title") {
                    return [
                            .textColor(UIColor(red: 0.0862284079194069, green: 0.1764871180057525, blue: 0.3058399856090546, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Medium", size: 13)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "status-bar/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "stepper/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9568627450980391, green: 0.9411764705882353, blue: 0.9176470588235294, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "subheading/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "subheading/title") {
                    return [
                            .textColor(UIColor(red: 0.5647058823529412, green: 0.5764705882352941, blue: 0.6352941176470588, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 15)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "subheading[error]/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9333333333333333, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "subheading[error]/title") {
                    return [
                            .textColor(UIColor(red: 0.9333333333333333, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 15)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "subtitle") {
                    return [
                            .textColor(UIColor(red: 0.387256532907486, green: 0.399604320526123, blue: 0.4638417959213257, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "tabbar/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "tabbar/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.8784313725490196, green: 0.8784313725490196, blue: 0.8784313725490196, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "tabswitch/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9568627450980391, green: 0.9529411764705882, blue: 0.9529411764705882, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "tag-primary-icon/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "tag-primary/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.1235505566000938, green: 0.1434680819511414, blue: 0.2327242195606232, alpha: 0))
                    ]
                }
                container.addProperty(identifier: "tag-primary/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Bold", size: 14)!),
                            .textCase(.uppercase),
                            .kerning(0.2545454545454546)
                    ]
                }
                container.addProperty(identifier: "tag-secondary/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9568627450980391, green: 0.9411764705882353, blue: 0.9176470588235294, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "tag-secondary/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 10)!),
                            .textCase(.none),
                            .kerning(0.1818181818181818)
                    ]
                }
                container.addProperty(identifier: "tag-secondary[add]/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "tag-secondary[add]/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 11)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "tag-secondary[alert]/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 0.9294117647058824, blue: 0.9294117647058824, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "tag-secondary[alert]/title") {
                    return [
                            .textColor(UIColor(red: 0.8169157608695652, green: 0.0360635435957508, blue: 0.0360635435957508, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 11)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "tag-secondary[appointments]/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "tag-secondary[appointments]/title") {
                    return [
                            .textColor(UIColor(red: 0.9138360507246377, green: 0.2727229463881341, blue: 0.2727229463881341, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 11)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "tag-secondary[consultation]/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "tag-secondary[consultation]/title") {
                    return [
                            .textColor(UIColor(red: 0.2729257804227005, green: 0.6959918478260869, blue: 0.03436261120830849, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 11)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "tag-secondary[delete]/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "tag-secondary[delete]/title") {
                    return [
                            .textColor(UIColor(red: 0.8980392156862745, green: 0.02745098039215686, blue: 0.2235294117647059, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 11)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "tag-secondary[important]/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "tag-secondary[important]/title") {
                    return [
                            .textColor(UIColor(red: 0.7735790307971014, green: 0.5994698570164838, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 11)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "tag-secondary[newsletter]/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "tag-secondary[newsletter]/title") {
                    return [
                            .textColor(UIColor(red: 0.7487076436673799, green: 0.03147800029779632, blue: 0.782608695652174, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 11)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "tag-secondary[outreaches]/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "tag-secondary[outreaches]/title") {
                    return [
                            .textColor(UIColor(red: 0.1586224422993804, green: 0.371509796754635, blue: 0.8871716485507246, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 11)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "tag-secondary[transactions]/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "tag-secondary[transactions]/title") {
                    return [
                            .textColor(UIColor(red: 0.8169157608695652, green: 0.0360635435957508, blue: 0.0360635435957508, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 11)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "tag-secondary[update]/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "tag-secondary[update]/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0.611764705882353, blue: 0.6784313725490196, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 11)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "tag-status/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9568627450980391, green: 0.9411764705882353, blue: 0.9176470588235294, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "tag-status/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 11)!),
                            .textCase(.none),
                            .kerning(-0.15)
                    ]
                }
                container.addProperty(identifier: "tag-status[expired]/indicator/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.2172780797101449, green: 0.2172780797101449, blue: 0.2172780797101449, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "tag-status[on-demand]/indicator/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9940557065217391, green: 0.7661099119382088, blue: 0.123916014330511, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "tag-status[out-of-stock]/indicator/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.7932518115942029, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "tile/info/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 14)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "tile/subtitle") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.6)),
                            .font(UIFont(name: "Santral-Book", size: 12)!),
                            .textCase(.none),
                            .kerning(0.1714285714285715)
                    ]
                }
                container.addProperty(identifier: "tile/tag-primary/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.5))
                    ]
                }
                container.addProperty(identifier: "tile/tag-primary/title") {
                    return [
                            .textColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1)),
                            .font(UIFont(name: "SantralW01-SemiBold", size: 11)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "tile/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 16)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "tile[disabled]/title") {
                    return [
                            .textColor(UIColor(red: 0.5176470588235293, green: 0.5176470588235293, blue: 0.5176470588235293, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 15)!),
                            .textCase(.none),
                            .kerning(0.1764705882352941)
                    ]
                }
                container.addProperty(identifier: "timeline-actions/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 13)!),
                            .textCase(.none)
                    ]
                }
                container.addProperty(identifier: "timeline-date/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "timeline-heading/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-SemiBold", size: 12)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "timeline-row/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.984313725490196, green: 0.9764705882352941, blue: 0.9686274509803922, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "timeline-row/info/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.4, green: 0.4, blue: 0.4, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 13)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "timeline-row/info/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 12)!),
                            .textCase(.none),
                            .kerning(0.1846153846153847)
                    ]
                }
                container.addProperty(identifier: "timeline-row/info[label]/subtitle") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.6)),
                            .font(UIFont(name: "SantralW01-Regular", size: 13)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "timeline-row/subtitle") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 11)!),
                            .textCase(.none),
                            .kerning(0.1692307692307693)
                    ]
                }
                container.addProperty(identifier: "timeline-row/tag-status/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "timeline-row/timeline-date/subtitle") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SFProDisplay-Regular", size: 11)!),
                            .textCase(.uppercase),
                            .kerning(0.1692307692307693)
                    ]
                }
                container.addProperty(identifier: "timeline-row/timeline-date/title") {
                    return [
                            .textColor(UIColor(red: 0.1235505566000938, green: 0.1434680819511414, blue: 0.2327242195606232, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Bold", size: 15)!),
                            .textCase(.none),
                            .kerning(0.1764705882352941)
                    ]
                }
                container.addProperty(identifier: "timeline-row/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-SemiBold", size: 16)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "timeline-row[future]/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SterlingSSm-Roman", size: 16)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "toast/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "toast/title") {
                    return [
                            .textColor(UIColor(red: 0.3158311964556201, green: 0.3359064695705046, blue: 0.4362828351449275, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 16)!),
                            .textCase(.none),
                            .kerning(0.15)
                    ]
                }
                container.addProperty(identifier: "toast[fail]/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "toast[fail]/title") {
                    return [
                            .textColor(UIColor(red: 0.9333333333333333, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 16)!),
                            .textCase(.none),
                            .kerning(0.15)
                    ]
                }
                container.addProperty(identifier: "toast[success]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9568627450980391, green: 0.9411764705882353, blue: 0.9176470588235294, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "toast[success]/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 16)!),
                            .textCase(.none),
                            .kerning(0.15)
                    ]
                }
                container.addProperty(identifier: "toggle/background") {
                    return [
                            .backgroundColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "toggle[off]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9411764705882353, green: 0.9372549019607843, blue: 0.9294117647058824, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "toolbar/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "toolbar/button-icon-left/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0.611764705882353, blue: 0.6784313725490196, alpha: 1)),
                            .font(UIFont(name: "Santral-Medium", size: 17)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "toolbar/button-icon-right/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 0.6)),
                            .font(UIFont(name: "Santral-Medium", size: 17)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "toolbar/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SterlingText-Roman", size: 14)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "toolbar[search]/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "toolbar[tabs]/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.984313725490196, green: 0.9764705882352941, blue: 0.9686274509803922, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "totals/info-label/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.5176470588235293, green: 0.5176470588235293, blue: 0.5176470588235293, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 14)!),
                            .textCase(.none),
                            .kerning(0.1866666666666667)
                    ]
                }
                container.addProperty(identifier: "totals/info-label/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 12)!),
                            .textCase(.none),
                            .kerning(0.16)
                    ]
                }
                container.addProperty(identifier: "totals/info/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 15)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "totals/info[label-highlighted]/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Bold", size: 15)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "transaction-details/body") {
                    return [
                            .textColor(UIColor(red: 0.3158311964556201, green: 0.3359064695705046, blue: 0.4362828351449275, alpha: 1)),
                            .font(UIFont(name: "AvenirNext-Regular", size: 16)!),
                            .textCase(.none),
                            .kerning(0.2133333333333333)
                    ]
                }
                container.addProperty(identifier: "transaction-details/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "transaction-details/subtitle") {
                    return [
                            .textColor(UIColor(red: 0.5637555248790429, green: 0.5747846262623333, blue: 0.6351902173913043, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 12)!),
                            .textCase(.uppercase),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "transaction-details/tag-status/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 0.95))
                    ]
                }
                container.addProperty(identifier: "transaction-details/title") {
                    return [
                            .textColor(UIColor(red: 0.03164410591125488, green: 0.0821874663233757, blue: 0.2236494719982147, alpha: 1)),
                            .font(UIFont(name: "SantralW01-Regular", size: 28)!),
                            .textCase(.none),
                            .kerning(0.2)
                    ]
                }
                container.addProperty(identifier: "tray/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "tray/divider/background") {
                    return [
                            .backgroundColor(UIColor(red: 1, green: 1, blue: 1, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "tray/image/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.984313725490196, green: 0.9764705882352941, blue: 0.9686274509803922, alpha: 1))
                    ]
                }
                container.addProperty(identifier: "tray/title") {
                    return [
                            .textColor(UIColor(red: 0, green: 0, blue: 0, alpha: 1)),
                            .font(UIFont(name: "Santral-Book", size: 11)!),
                            .textCase(.none),
                            .kerning(-0.2)
                    ]
                }
                container.addProperty(identifier: "widget/background") {
                    return [
                            .backgroundColor(UIColor(red: 0.9529411764705882, green: 0.9529411764705882, blue: 0.9529411764705882, alpha: 1))
                    ]
                }

        return container
    }
}

/// Casing support to enable casing in iOS 14 only.
extension TextCase {
    @available(iOS 14, *)
    var toSwiftUICase: Text.Case? {
        switch self {
        case .uppercase:
            return .uppercase
        case .lowercase:
            return .lowercase
        case .none:
            return nil
        }
    }
}

extension View {
    // Is there a better name for this?
    @ViewBuilder
    func withTextCase(_ casing: TextCase) -> some View {
        if #available(iOS 14, *) {
            self.textCase(casing.toSwiftUICase)
        } else {
            self
        }
    }
}

// Adds support for rounding a specific corner

struct RoundedCorners: Shape {
    var tl: CGFloat = 0.0
    var tr: CGFloat = 0.0
    var bl: CGFloat = 0.0
    var br: CGFloat = 0.0

    func path(in rect: CGRect) -> Path {
        var path = Path()

        let w = rect.size.width
        let h = rect.size.height

        // Make sure we do not exceed the size of the rectangle
        let tr = min(min(self.tr, h/2), w/2)
        let tl = min(min(self.tl, h/2), w/2)
        let bl = min(min(self.bl, h/2), w/2)
        let br = min(min(self.br, h/2), w/2)

        path.move(to: CGPoint(x: w / 2.0, y: 0))
        path.addLine(to: CGPoint(x: w - tr, y: 0))
        path.addArc(center: CGPoint(x: w - tr, y: tr), radius: tr,
                    startAngle: Angle(degrees: -90), endAngle: Angle(degrees: 0), clockwise: false)

        path.addLine(to: CGPoint(x: w, y: h - br))
        path.addArc(center: CGPoint(x: w - br, y: h - br), radius: br,
                    startAngle: Angle(degrees: 0), endAngle: Angle(degrees: 90), clockwise: false)

        path.addLine(to: CGPoint(x: bl, y: h))
        path.addArc(center: CGPoint(x: bl, y: h - bl), radius: bl,
                    startAngle: Angle(degrees: 90), endAngle: Angle(degrees: 180), clockwise: false)

        path.addLine(to: CGPoint(x: 0, y: tl))
        path.addArc(center: CGPoint(x: tl, y: tl), radius: tl,
                    startAngle: Angle(degrees: 180), endAngle: Angle(degrees: 270), clockwise: false)
        path.closeSubpath()

        return path
    }
}

// Add support for themes
extension Theme {
    static let dark = Theme(name: "dark")
}

public extension StrokeStyle {
    init(lineWidth: CGFloat? = nil,
         lineCap: CGLineCap? = nil,
         lineJoin: CGLineJoin? = nil,
         miterLimit: CGFloat? = nil,
         dash: [CGFloat]? = nil,
         dashPhase: CGFloat? = nil) {
        self.init(lineWidth: lineWidth ?? 1, 
                  lineCap: lineCap ?? .butt,
                  lineJoin: lineJoin ?? .miter,
                  miterLimit: miterLimit ?? 10,
                  dash: dash ?? [],
                  dashPhase: dashPhase ?? 0)
    }
}

// swiftlint:enable all
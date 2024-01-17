// Copyright © 2023 LVMH. All rights reserved.

import Foundation

typealias HandleOutreachResult = (OutreachResult) -> Void

struct OutreachFlowItemHandler {
    let phoneLine: PhoneLine

    init(phoneLine: PhoneLine = UIApplication.shared) {
        self.phoneLine = phoneLine
    }

    func handle(flowItem: OutreachFlowItem,
                handleOutreachResult: @escaping HandleOutreachResult,
                presentTemplateSelection: @escaping ( @escaping HandleOutreachResult) -> Void) {
        switch flowItem.type {
        case .call:
            guard let recipient = flowItem.recipient else { return }
            self.phoneLine.call(potentialNumber: recipient) { result in
                let outreachResult = OutreachResult(
                    outreachType: .call,
                    clientId: flowItem.clientID,
                    resultStatus: result
                )
                handleOutreachResult(outreachResult)
            }
        case .facetime:
            guard let recipient = flowItem.recipient else { return }
            self.phoneLine.faceTime(potentialNumber: recipient) { result in
                let outreachResult = OutreachResult(
                    outreachType: .facetime,
                    clientId: flowItem.clientID,
                    resultStatus: result
                )
                handleOutreachResult(outreachResult)
            }
        default:
            presentTemplateSelection(handleOutreachResult)
        }
    }
}

// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import Combine

extension Publisher {
    func onFinished(_ perform: @escaping () -> Void) -> Publishers.HandleEvents<Self> {
        return self.handleEvents(receiveCompletion: { completion in
            switch completion {
            case .finished:
                perform()
            case .failure:
                break
            }
        })
    }
}

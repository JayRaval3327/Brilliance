// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import AVKit

struct VideoAspectRatio: EnvironmentKey {
    static var defaultValue: AVLayerVideoGravity = .resizeAspectFill
}

extension EnvironmentValues {
    var videoAspectRatio: AVLayerVideoGravity {
        get {
            return self[VideoAspectRatio.self]
        }
        set {
            self[VideoAspectRatio.self] = newValue
        }
    }
}

protocol VideoAspectRatioSupporting: View { }

extension VideoAspectRatioSupporting {

    @ViewBuilder
    func videoAspectRatio(_ aspect: AVLayerVideoGravity) -> some View {
        self.environment(\.videoAspectRatio, aspect)
    }
}

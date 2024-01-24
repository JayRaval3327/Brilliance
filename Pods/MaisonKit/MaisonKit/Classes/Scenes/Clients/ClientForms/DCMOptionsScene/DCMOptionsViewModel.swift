// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import Combine
import Biodag

final class DCMOptionsViewModel: FormWizardViewModel<AnyFormData> {

    @Inject private var adapter: CreateClientAdapter

    init(onCancel: @escaping () -> Void, onDone: @escaping (AnyFormData) -> Void) {
        super.init(data: AnyFormData(data: [:]))
        self.onSubmit = onDone
        self.onCloseTap = onCancel
    }

    func fetchDCMOptions() {
        self.structure = .loading(nil)
        Task {
            do {
                for try await result in self.adapter.getCreateClientOptionsFormWizard().values {
                    await MainActor.run {
                        switch result {
                        case .failure(let error):
                            self.structure = .failed(ErrorDisplayable(error))
                        case .success(let clientForm):
                            self.structure = .found(clientForm.structure)
                            self.data = CurrentValueSubject(clientForm.data)
                        }
                    }
                }
            } catch {
                await MainActor.run {
                    self.structure = .failed(ErrorDisplayable(error))
                }
            }
        }
    }
}

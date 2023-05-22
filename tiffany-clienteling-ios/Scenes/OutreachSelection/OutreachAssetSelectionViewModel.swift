// 
//  OutreachAssetSelectionViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 22/05/2023.
//

import Combine
import MaisonKit
import Biodag

final class OutreachAssetSelectionViewModel: ObservableObject {

    @Inject private var adapter: CustomOutreachAdapter
    private let onDone: ([URL]) -> Void
    
    @Published var assetsToggledOff: Bool = false
    @Published private(set) var images: ResultState<[ImageSource], ErrorDisplayable> = .waiting
    @Published var selectedAssets: [URL] = []
    
    init(onDone: @escaping ([URL]) -> Void) {
        self.onDone = onDone
        self.listenToChanges()
    }
    
    private func listenToChanges() {
        self.$assetsToggledOff
            .compactMap { isOff in
                guard isOff else { return nil }
                return []
            }
            .assign(to: &self.$selectedAssets)
        
        self.$selectedAssets
            .compactMap { assets in
                if !assets.isEmpty {
                    return false
                }
                return nil
            }
            .assign(to: &self.$assetsToggledOff)
    }

    func fetchImages() {
        self.adapter.getAssetLibrary()
            .mapErrorToResult { .failure(ErrorDisplayable($0)) }
            .map(ResultState.fromResult)
            .assign(to: &self.$images)
            
    }
    
    func didSelect(source: ImageSource) {
        guard let url = source.url else { return }
        if let index = self.selectedAssets.firstIndex(of: url) {
            self.selectedAssets.remove(at: index)
        } else {
            self.selectedAssets.append(url)
        }
    }
    
    
    func didTapNext() {
        self.onDone(self.selectedAssets)
    }
    
}

extension ResultState {
    static func fromResult(result: Result<T, E>) -> ResultState<T, E> {
        switch result {
        case .failure(let error):
            return .failed(error)
        case .success(let value):
            return .found(value)
        }
    }
}

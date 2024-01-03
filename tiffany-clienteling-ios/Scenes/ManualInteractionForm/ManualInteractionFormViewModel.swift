// 
//  ManualInteractionFormViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 02/01/2024.
//

import Combine
import MaisonKit
import Biodag

final class ManualInteractionFormViewModel: GenericForm.ViewModel<ManualInteractionFormData> {
    @Inject private var adapter: OfflineInteractionAdapter
    @Published private var reasonOptions: ResultState<FieldOptions<SelectionListItem>, ErrorDisplayable> = .waiting
    @Published private var channelOptions: ResultState<FieldOptions<SelectionListItem>, ErrorDisplayable> = .waiting
    @Published private var advisorOptions: ResultState<FieldOptions<SelectedAvatar>, ErrorDisplayable> = .waiting
    
    private var cancellables = Set<AnyCancellable>()
    private let router: GenericFormRouter
    private let clientID: String
    private let onDone: (_ didCreate: Bool) -> Void
    init(clientID: String, router: GenericFormRouter, onDone: @escaping (_ didCreate: Bool) -> Void) {
        self.router = router
        self.clientID = clientID
        self.onDone = onDone
        let data = ManualInteractionFormData()
        super.init(page: data.getPage(),
                   data: CurrentValueSubject(data),
                   router: router)
        self.observeFieldsToReload()
        self.observeAdvisorsPublisher()
        self.observeReasonOptionsPublisher()
        self.observeChannelPublisher()
    }
    
    func onAppear() {
        self.loadingFields = [ ManualInteractionFormData.FieldID.advisor,
                               ManualInteractionFormData.FieldID.reason,
                               ManualInteractionFormData.FieldID.channel ]
    }
    
    func didTapClose() {
        self.onDone(false)
    }
    
    func createInteraction() {
        self.onDone(true)
    }
    
    private func observeFieldsToReload() {
        self.$loadingFields
            .receive(on: DispatchQueue.main)
            .filter { !$0.isEmpty }
            .sink { [weak self] fieldsToLoad in
                if fieldsToLoad.contains(ManualInteractionFormData.FieldID.reason) {
                    self?.fetchReasonOptions()
                }
                if fieldsToLoad.contains(ManualInteractionFormData.FieldID.advisor) {
                    self?.fetchAdvisorOptions()
                }
                if fieldsToLoad.contains(ManualInteractionFormData.FieldID.channel) {
                    self?.fetchChannelOptions()
                }
            }
            .store(in: &self.cancellables)
    }
    
    private func fetchAdvisorOptions() {
        self.advisorOptions = .loading(nil)
        self.adapter.getAvailableAdvisors()
            .tryMap { items in
                if items.value?.options.isEmpty == true {
                    throw ErrorDisplayable.emptyResult
                }
                return items
            }
            .map(ResultState.fromResult)
            .catch { error in
                return Just(.failed(ErrorDisplayable(error)))
            }
            .assign(to: &self.$advisorOptions)
    }
    
    func observeAdvisorsPublisher() {
        self.$advisorOptions.sink { [weak self] options in
            guard let self else { return }
            if let defaultSelection = options.value?.defaultSelection {
                self.data.value.advisor = defaultSelection
            }
            self.setFieldStatus(for: ManualInteractionFormData.FieldID.advisor,
                                by: options.map { $0.options },
                                replaceField: self.data.value.getAdvisorField)
        }
        .store(in: &self.cancellables)
    }
    func observeChannelPublisher() {
        self.$channelOptions.sink { [weak self] options in
            guard let self else { return }
            if let defaultSelection = options.value?.defaultSelection {
                self.data.value.channel = defaultSelection
            }
            self.setFieldStatus(for: ManualInteractionFormData.FieldID.channel,
                                by: options.map { $0.options },
                                replaceField: self.data.value.getChannelField)
        }
        .store(in: &self.cancellables)
    }
    func observeReasonOptionsPublisher() {
        self.$reasonOptions.sink { [weak self] options in
            guard let self else { return }
            self.data.value.reason = options.value?.defaultSelection
            self.setFieldStatus(for: ManualInteractionFormData.FieldID.reason,
                                by: options.map { $0.options },
                                replaceField: self.data.value.getReasonField)
        }
        .store(in: &self.cancellables)
    }
    
    private func fetchReasonOptions() {
        self.reasonOptions = .loading(nil)
        self.adapter.getAvailableReasons()
            .tryMap { items in
                if items.value?.options.isEmpty == true {
                    throw ErrorDisplayable.emptyResult
                }
                return items
            }
            .map(ResultState.fromResult)
            .catch { error in
                return Just(.failed(ErrorDisplayable(error)))
            }
            .assign(to: &self.$reasonOptions)
    }
    
    private func fetchChannelOptions() {
        self.reasonOptions = .loading(nil)
        self.adapter.getChannels(clientID: self.clientID)
            .tryMap { items in
                if items.value?.options.isEmpty == true {
                    throw ErrorDisplayable.emptyResult
                }
                return items
            }
            .map(ResultState.fromResult)
            .catch { error in
                return Just(.failed(ErrorDisplayable(error)))
            }
            .assign(to: &self.$channelOptions)
    }
    private func setFieldStatus<Options>(for fieldID: FieldID,
                                         by optionsResult: ResultState<Options, ErrorDisplayable>,
                                         replaceField: @escaping (Options) -> GenericForm.Field<ManualInteractionFormData>) {
        guard var newPage = self.page.value else { return }
        switch optionsResult {
        case .waiting:
            // have a disable rule if needed
            self.loadingFields.remove(fieldID)
            self.errors = self.errors.filter { $0.fieldID != fieldID }
        case .loading:
            // already have the loading field
            self.errors = self.errors.filter { $0.fieldID != fieldID }
        case .found(let options):
            self.loadingFields.remove(fieldID)
            self.errors = self.errors.filter { $0.fieldID != fieldID }
            newPage.replaceField(withID: fieldID, with: replaceField(options))
            self.page = .found(newPage)
        case .failed:
            self.loadingFields.remove(fieldID)
            self.errors = self.errors.filter { $0.fieldID != fieldID }
            self.setLoadingError(for: fieldID)
        }
    }
}

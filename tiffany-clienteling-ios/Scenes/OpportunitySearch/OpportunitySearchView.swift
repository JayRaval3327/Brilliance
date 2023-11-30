// 
//  OpportunitySearchView.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 28/11/2023.
//

import SwiftUI
import MaisonKitUI
import StylableSwiftUI
import MaisonKit

struct OpportunitySearchView: View {

    @ObservedObject private var viewModel: OpportunitySearchViewModel

    private enum Labels {
        static let recentlySearchedTitle = MKLocalizedString("search.recently-searched.title", comment: "The title in the recently searched view")
        static let recentlySearchedHelpBody = MKLocalizedString("clients.search.recently-searched.help.body", comment: "The help text body in the recently searched clients view")
    }
    
    init(viewModel: OpportunitySearchViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        ResultStateViewBuilder(result: self.viewModel.opportunities)
            .setLoadingView {
                self.buildOpportunityList(opportunities: $0 ?? .loading)
            }.setWaitingView {
                self.buildWaitingView()
            }.setEmptyView {
                AuxiliaryView(viewModel: .emptyDataModel(title: "No results"))
            }.buildContent { opportunities in
                self.buildOpportunityList(opportunities: opportunities)
            }
            .frame(maxHeight: .infinity, alignment: .top)
        
    }
    
    private func buildOpportunityList(opportunities: [OpportunityDisplayable]) -> some View {
        MKList {
            ForEach(opportunities, content: self.buildOpportunityItem)
        }
    }
    
    private func buildWaitingView() -> some View {
        Note(title: Labels.recentlySearchedTitle,
             subtitle: Labels.recentlySearchedHelpBody)
        .padding(.horizontal)
    }
    
    @ViewBuilder
    private func buildOpportunityItem(opportunity: OpportunityDisplayable) -> some View {
        Button {
            self.viewModel.didTapOpportunity(opportunity.id)
        } label: {
            OpportunityItemView(clientOpportunity: opportunity)
                .contentShape(Rectangle())
                .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}
import Combine
import Biodag
struct OpportunitySearchView_Previews: PreviewProvider {
    static var previews: some View {
        Preview()
    }
    
    struct Preview: View {
        @StateObject var viewModel = OpportunitySearchViewModel(router: PreviewRouter())
        var body: some View {
            NavigationStack {
                OpportunitySearchView(viewModel: self.viewModel)
                    .environmentObject(Stylist.create())
                    .onAppear { self.viewModel.listenToSearchText() }
                    .searchable(text: self.$viewModel.searchText)
                    .inject {
                        Module { PreviewAdapter() as OpportunitiesAdapter }
                    }
            }
        }
    }
    
    struct PreviewRouter: OpportunitySearchRouter {
        func presentOpportunityDetails(opportunityID: OpportunityDisplayable.ID) {}
    }
    class PreviewAdapter: OpportunitiesAdapter {
        func fetchClientOpportunities(for clientID: String?) -> OpportunitiesResultPublisher {
            fatalError()
        }
        
        func getOpprtunityForm(clientID: String?, opportunityId: String?) -> AnyPublisher<Result<MaisonKit.AnyFormWizardDisplayable, MaisonKit.ErrorDisplayable>, Error> {
            fatalError()
        }
        
        func upsertOpportunity(clientID: String?, opportunityId: String?, data: MaisonKit.AnyFormData) -> Future<String, MaisonKit.ErrorDisplayable> {
            fatalError()
        }
        
        func searchProduct(sku: String, opportunityID: String) -> AnyPublisher<Result<ProductOpportunityDisplayable, MaisonKit.ErrorDisplayable>, Error> {
            fatalError()
        }
        
        func upsertProductsToOpportunity(opportunityID: String, products: [ProductAddDisplayable]) -> Future<String, MaisonKit.ErrorDisplayable> {
            fatalError()
        }
        
        func fetchOpportunityProducts(opportunityID: String) -> AnyPublisher<Result<[ProductOpportunityDisplayable], MaisonKit.ErrorDisplayable>, Error> {
            fatalError()
        }
        
        func deleteOpportunity(opportunityID: String, clientID: String?) -> Future<Void, MaisonKit.ErrorDisplayable> {
            fatalError()
        }
        
        func updateOpportunities(clientID: String?) {
            fatalError()
        }
        
        func searchOpportunities(searchText: String) -> OpportunitiesResultPublisher {
            return Just(.success(.loading))
                .delay(for: .seconds(1), scheduler: DispatchQueue.main)
                .setFailureType(to: Error.self)
                .eraseToAnyPublisher()
        }
    }
}
    

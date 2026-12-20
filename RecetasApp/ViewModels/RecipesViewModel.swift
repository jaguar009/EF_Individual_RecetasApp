import Foundation
import Observation

// P01: estados de la pantalla principal
enum LoadState {
    case loading
    case loaded([Recipe])
    case failed(String)
}

@MainActor
@Observable
final class RecipesViewModel {
    var state: LoadState = .loading
    var query = "chicken"

    private var requestID = UUID()
    private let service = RecipeAPIService()

    func loadRecipes() async {
        let id = UUID()
        requestID = id
        state = .loading
        let text = query.trimmingCharacters(in: .whitespaces)
        do {
            let items = try await service.searchRecipes(query: text.isEmpty ? "chicken" : text)
            guard requestID == id, !Task.isCancelled else { return }
            state = .loaded(items)
        } catch {
            guard requestID == id, !Task.isCancelled else { return }
            state = .failed(error.localizedDescription)
        }
    }
}


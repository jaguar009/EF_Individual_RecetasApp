import Foundation
import Observation
import FirebaseFirestore

@MainActor
@Observable
final class FavoritesViewModel {
    private(set) var items: [FavoriteRecipe] = []
    private(set) var ready = false
    private(set) var failed = false
    var showSaveError = false
    private var pending: Set<String> = []
    private let service = FavoritesService()
    private var listener: ListenerRegistration?

    func contains(_ recipe: Recipe) -> Bool {
        items.contains { $0.recipeId == recipe.id }
    }

    func isSaving(_ recipe: Recipe) -> Bool {
        pending.contains(recipe.id)
    }

    func add(_ recipe: Recipe) {
        guard ready, !contains(recipe), pending.insert(recipe.id).inserted else { return }
        do {
            try service.add(FavoriteRecipe(recipe: recipe)) { [weak self] error in
                Task { @MainActor in
                    self?.pending.remove(recipe.id)
                    if error != nil { self?.showSaveError = true }
                }
            }
        } catch {
            pending.remove(recipe.id)
            showSaveError = true
        }
    }

    func startListening() {
        guard listener == nil else { return }
        failed = false
        listener = service.listen { [weak self] items in
            Task { @MainActor in
                self?.items = items
                self?.ready = true
            }
        } onError: { [weak self] _ in
            Task { @MainActor in
                self?.stopListening()
                self?.failed = true
            }
        }
    }

    func stopListening() {
        listener?.remove()
        listener = nil
        ready = false
    }
}

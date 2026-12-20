import SwiftUI

struct ContentView: View {
    @State private var favorites = FavoritesViewModel()

    var body: some View {
        TabView {
            RecipesView()
                .tabItem { Label("Recetas", systemImage: "fork.knife") }
            FavoritesView()
                .tabItem { Label("Mis favoritas", systemImage: "heart.fill") }
        }
        .environment(favorites)
        .onAppear { favorites.startListening() }
        .onDisappear { favorites.stopListening() }
        .alert("No se pudo guardar", isPresented: $favorites.showSaveError) {
            Button("Aceptar", role: .cancel) {}
        } message: {
            Text("Revisa tu conexión y los permisos de Firestore e inténtalo nuevamente.")
        }
    }
}

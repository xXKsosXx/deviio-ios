import Foundation

@MainActor
class HomeViewModel: ObservableObject {
    @Published var documentCount: Int = 0
    @Published var clientCount: Int = 0
    @Published var isLoading = false

    func loadDashboard() async {
        isLoading = true
        do {
            let docs: [Document] = try await supabase
                .from("documents")
                .select()
                .execute()
                .value
            documentCount = docs.count

            let clients: [Client] = try await supabase
                .from("clients")
                .select()
                .execute()
                .value
            clientCount = clients.count
        } catch {
            print("Dashboard load error: \(error)")
        }
        isLoading = false
    }
}

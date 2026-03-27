import SwiftUI

struct HomeView: View {
    @EnvironmentObject var authViewModel: AuthViewModel

    var body: some View {
        TabView {
            DashboardTab()
                .tabItem {
                    Label("Accueil", systemImage: "house")
                }

            DocumentsTab()
                .tabItem {
                    Label("Documents", systemImage: "doc.text")
                }

            ClientsTab()
                .tabItem {
                    Label("Clients", systemImage: "person.2")
                }

            SettingsTab()
                .tabItem {
                    Label("Reglages", systemImage: "gear")
                }
        }
        .tint(.deviioBlue)
    }
}

// MARK: - Dashboard Tab

struct DashboardTab: View {
    @StateObject private var viewModel = HomeViewModel()

    var body: some View {
        NavigationStack {
            ZStack {
                Color.deviioBackground
                    .ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 16) {
                        // Stats cards
                        HStack(spacing: 12) {
                            StatCard(
                                title: "Documents",
                                value: "\(viewModel.documentCount)",
                                icon: "doc.text.fill",
                                color: .deviioBlue
                            )
                            StatCard(
                                title: "Clients",
                                value: "\(viewModel.clientCount)",
                                icon: "person.2.fill",
                                color: .deviioOrange
                            )
                        }
                        .padding(.horizontal)
                    }
                    .padding(.top)
                }
            }
            .navigationTitle("Deviio")
            .task {
                await viewModel.loadDashboard()
            }
        }
    }
}

struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(color)

            Text(value)
                .font(.title)
                .fontWeight(.bold)

            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.deviioSurface)
        .cornerRadius(DeviioTheme.cornerRadius)
    }
}

// MARK: - Documents Tab

struct DocumentsTab: View {
    var body: some View {
        NavigationStack {
            ZStack {
                Color.deviioBackground.ignoresSafeArea()
                Text("Documents - A venir")
                    .foregroundColor(.secondary)
            }
            .navigationTitle("Documents")
        }
    }
}

// MARK: - Clients Tab

struct ClientsTab: View {
    var body: some View {
        NavigationStack {
            ZStack {
                Color.deviioBackground.ignoresSafeArea()
                Text("Clients - A venir")
                    .foregroundColor(.secondary)
            }
            .navigationTitle("Clients")
        }
    }
}

// MARK: - Settings Tab

struct SettingsTab: View {
    @EnvironmentObject var authViewModel: AuthViewModel

    var body: some View {
        NavigationStack {
            ZStack {
                Color.deviioBackground.ignoresSafeArea()

                List {
                    Section("Compte") {
                        Button(role: .destructive) {
                            Task { await authViewModel.signOut() }
                        } label: {
                            Label("Se deconnecter", systemImage: "rectangle.portrait.and.arrow.right")
                        }
                    }

                    Section("A propos") {
                        HStack {
                            Text("Version")
                            Spacer()
                            Text("1.0.0")
                                .foregroundColor(.secondary)
                        }
                    }
                }
                .scrollContentBackground(.hidden)
            }
            .navigationTitle("Reglages")
        }
    }
}

#Preview {
    HomeView()
        .environmentObject(AuthViewModel())
}

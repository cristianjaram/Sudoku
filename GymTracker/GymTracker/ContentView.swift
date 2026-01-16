import SwiftUI

struct ContentView: View {
    @EnvironmentObject var viewModel: WorkoutViewModel
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            WorkoutListView()
                .tabItem {
                    Label("Entrenamientos", systemImage: "list.bullet")
                }
                .tag(0)

            StatisticsView()
                .tabItem {
                    Label("Estadísticas", systemImage: "chart.bar.fill")
                }
                .tag(1)
        }
    }
}

struct StatisticsView: View {
    @EnvironmentObject var viewModel: WorkoutViewModel

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    StatsCard(
                        title: "Total de Entrenamientos",
                        value: "\(viewModel.workouts.count)",
                        icon: "figure.strengthtraining.traditional"
                    )

                    StatsCard(
                        title: "Ejercicios Únicos",
                        value: "\(uniqueExercisesCount)",
                        icon: "dumbbell.fill"
                    )

                    StatsCard(
                        title: "Esta Semana",
                        value: "\(workoutsThisWeek)",
                        icon: "calendar"
                    )
                }
                .padding()
            }
            .navigationTitle("Estadísticas")
        }
    }

    private var uniqueExercisesCount: Int {
        let allExercises = viewModel.workouts.flatMap { $0.exercises }
        let uniqueNames = Set(allExercises.map { $0.name })
        return uniqueNames.count
    }

    private var workoutsThisWeek: Int {
        let calendar = Calendar.current
        let weekAgo = calendar.date(byAdding: .day, value: -7, to: Date())!
        return viewModel.workouts.filter { $0.date >= weekAgo }.count
    }
}

struct StatsCard: View {
    let title: String
    let value: String
    let icon: String

    var body: some View {
        HStack {
            Image(systemName: icon)
                .font(.system(size: 40))
                .foregroundColor(.blue)
                .frame(width: 60)

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                Text(value)
                    .font(.title)
                    .fontWeight(.bold)
            }

            Spacer()
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

#Preview {
    ContentView()
        .environmentObject(WorkoutViewModel())
}

import SwiftUI

struct WorkoutDetailView: View {
    let workout: Workout
    @State private var showingShareSheet = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                workoutHeader

                statsSection

                exercisesSection

                if !workout.notes.isEmpty {
                    notesSection
                }
            }
            .padding()
        }
        .navigationTitle(workout.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: { showingShareSheet = true }) {
                    Image(systemName: "square.and.arrow.up")
                }
            }
        }
        .sheet(isPresented: $showingShareSheet) {
            ShareSheet(workout: workout)
        }
    }

    private var workoutHeader: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(workout.dayFormatted.capitalized)
                .font(.title2)
                .fontWeight(.bold)

            HStack(spacing: 16) {
                Label(workout.durationFormatted, systemImage: "clock")
                Label("\(workout.totalExercises) ejercicios", systemImage: "figure.strengthtraining.traditional")
            }
            .font(.subheadline)
            .foregroundColor(.secondary)
        }
    }

    private var statsSection: some View {
        VStack(spacing: 12) {
            HStack(spacing: 12) {
                StatBox(
                    title: "Ejercicios",
                    value: "\(workout.totalExercises)",
                    icon: "figure.strengthtraining.traditional"
                )

                StatBox(
                    title: "Series",
                    value: "\(workout.totalSets)",
                    icon: "repeat"
                )
            }

            HStack(spacing: 12) {
                StatBox(
                    title: "Volumen",
                    value: String(format: "%.0f kg", workout.totalVolume),
                    icon: "scalemass"
                )

                StatBox(
                    title: "Duración",
                    value: workout.durationFormatted,
                    icon: "clock"
                )
            }
        }
    }

    private var exercisesSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Ejercicios")
                .font(.title3)
                .fontWeight(.bold)

            ForEach(workout.exercises) { exercise in
                ExerciseDetailCard(exercise: exercise)
            }
        }
    }

    private var notesSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Notas")
                .font(.title3)
                .fontWeight(.bold)

            Text(workout.notes)
                .font(.body)
                .foregroundColor(.secondary)
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color(.systemGray6))
                .cornerRadius(12)
        }
    }
}

struct StatBox: View {
    let title: String
    let value: String
    let icon: String

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.blue)

            Text(value)
                .font(.title3)
                .fontWeight(.bold)

            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

struct ExerciseDetailCard: View {
    let exercise: Exercise

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(exercise.name)
                        .font(.headline)

                    Label(exercise.muscleGroup.rawValue, systemImage: exercise.muscleGroup.icon)
                        .font(.caption)
                        .foregroundColor(.blue)
                }

                Spacer()

                VStack(alignment: .trailing, spacing: 4) {
                    Text("\(exercise.totalSets) series")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    Text(String(format: "%.0f kg", exercise.totalVolume))
                        .font(.caption)
                        .fontWeight(.semibold)
                }
            }

            Divider()

            ForEach(Array(exercise.sets.enumerated()), id: \.element.id) { index, set in
                HStack {
                    Text("\(index + 1)")
                        .font(.caption)
                        .fontWeight(.semibold)
                        .frame(width: 24, height: 24)
                        .background(Color.blue.opacity(0.1))
                        .foregroundColor(.blue)
                        .clipShape(Circle())

                    Text("\(set.reps) reps")
                        .font(.subheadline)

                    Text("×")
                        .foregroundColor(.secondary)

                    Text(set.displayWeight)
                        .font(.subheadline)

                    Spacer()

                    Text("\(set.restTime)s")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    if set.isCompleted {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(.green)
                    }
                }
            }

            if !exercise.notes.isEmpty {
                Text(exercise.notes)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .italic()
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

struct ShareSheet: View {
    let workout: Workout
    @Environment(\.dismiss) var dismiss

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text(shareText)
                        .font(.body)
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(12)

                    Button(action: copyToClipboard) {
                        Label("Copiar al Portapapeles", systemImage: "doc.on.doc")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                    }
                }
                .padding()
            }
            .navigationTitle("Compartir Entrenamiento")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Cerrar") {
                        dismiss()
                    }
                }
            }
        }
    }

    private var shareText: String {
        var text = "💪 \(workout.name)\n"
        text += "📅 \(workout.dayFormatted)\n"
        text += "⏱ Duración: \(workout.durationFormatted)\n\n"

        for (index, exercise) in workout.exercises.enumerated() {
            text += "\(index + 1). \(exercise.name) (\(exercise.muscleGroup.rawValue))\n"
            for (setIndex, set) in exercise.sets.enumerated() {
                text += "   Serie \(setIndex + 1): \(set.reps) reps × \(set.displayWeight)\n"
            }
            text += "\n"
        }

        text += "📊 Total: \(workout.totalSets) series | "
        text += String(format: "%.0f kg volumen", workout.totalVolume)

        return text
    }

    private func copyToClipboard() {
        UIPasteboard.general.string = shareText
        dismiss()
    }
}

#Preview {
    NavigationView {
        WorkoutDetailView(workout: Workout(
            name: "Día de Pecho",
            exercises: [
                Exercise(
                    name: "Press Banca",
                    muscleGroup: .pecho,
                    sets: [
                        WorkoutSet(reps: 10, weight: 60, isCompleted: true),
                        WorkoutSet(reps: 8, weight: 70, isCompleted: true),
                        WorkoutSet(reps: 6, weight: 80, isCompleted: true)
                    ]
                )
            ]
        ))
    }
}

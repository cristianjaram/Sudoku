import SwiftUI

struct ExerciseFormView: View {
    @EnvironmentObject var viewModel: WorkoutViewModel
    @Binding var isPresented: Bool

    @State private var exerciseName = ""
    @State private var selectedMuscleGroup: MuscleGroup = .pecho
    @State private var sets: [WorkoutSet] = [WorkoutSet()]
    @State private var notes = ""

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Información del Ejercicio")) {
                    TextField("Nombre del ejercicio", text: $exerciseName)

                    Picker("Grupo Muscular", selection: $selectedMuscleGroup) {
                        ForEach(MuscleGroup.allCases) { group in
                            Label(group.rawValue, systemImage: group.icon)
                                .tag(group)
                        }
                    }
                }

                Section(header: HStack {
                    Text("Series")
                    Spacer()
                    Button(action: addSet) {
                        Image(systemName: "plus.circle.fill")
                    }
                }) {
                    ForEach(Array(sets.enumerated()), id: \.element.id) { index, set in
                        SetRowView(
                            setNumber: index + 1,
                            set: $sets[index],
                            onDelete: { deleteSet(at: index) }
                        )
                    }
                }

                Section(header: Text("Notas")) {
                    TextEditor(text: $notes)
                        .frame(height: 100)
                }
            }
            .navigationTitle("Nuevo Ejercicio")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancelar") {
                        isPresented = false
                    }
                }

                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Guardar") {
                        saveExercise()
                    }
                    .disabled(exerciseName.isEmpty)
                }
            }
        }
    }

    private func addSet() {
        let newSet = WorkoutSet(
            reps: sets.last?.reps ?? 10,
            weight: sets.last?.weight ?? 0,
            restTime: sets.last?.restTime ?? 60
        )
        sets.append(newSet)
    }

    private func deleteSet(at index: Int) {
        guard sets.count > 1 else { return }
        sets.remove(at: index)
    }

    private func saveExercise() {
        let exercise = Exercise(
            name: exerciseName,
            muscleGroup: selectedMuscleGroup,
            sets: sets,
            notes: notes
        )
        viewModel.addExerciseToCurrentWorkout(exercise)
        isPresented = false
    }
}

struct SetRowView: View {
    let setNumber: Int
    @Binding var set: WorkoutSet
    let onDelete: () -> Void

    var body: some View {
        VStack(spacing: 12) {
            HStack {
                Text("Serie \(setNumber)")
                    .font(.headline)

                Spacer()

                Button(action: onDelete) {
                    Image(systemName: "trash")
                        .foregroundColor(.red)
                }
            }

            HStack(spacing: 16) {
                VStack(alignment: .leading) {
                    Text("Repeticiones")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    Stepper("\(set.reps)", value: $set.reps, in: 1...100)
                }

                VStack(alignment: .leading) {
                    Text("Peso (kg)")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    HStack {
                        Button(action: { set.weight = max(0, set.weight - 2.5) }) {
                            Image(systemName: "minus.circle")
                        }

                        Text(String(format: "%.1f", set.weight))
                            .frame(minWidth: 50)
                            .multilineTextAlignment(.center)

                        Button(action: { set.weight += 2.5 }) {
                            Image(systemName: "plus.circle")
                        }
                    }
                }
            }

            HStack {
                Text("Descanso (seg)")
                    .font(.caption)
                    .foregroundColor(.secondary)

                Spacer()

                Picker("", selection: $set.restTime) {
                    Text("30s").tag(30)
                    Text("45s").tag(45)
                    Text("60s").tag(60)
                    Text("90s").tag(90)
                    Text("120s").tag(120)
                    Text("180s").tag(180)
                }
                .pickerStyle(.menu)
            }

            Toggle(isOn: $set.isCompleted) {
                Text("Completada")
                    .font(.subheadline)
            }
        }
        .padding(.vertical, 8)
    }
}

#Preview {
    ExerciseFormView(isPresented: .constant(true))
        .environmentObject(WorkoutViewModel())
}

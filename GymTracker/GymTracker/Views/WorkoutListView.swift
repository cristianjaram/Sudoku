import SwiftUI

struct WorkoutListView: View {
    @EnvironmentObject var viewModel: WorkoutViewModel
    @State private var showingNewWorkout = false
    @State private var showingActiveWorkout = false
    @State private var newWorkoutName = ""

    var body: some View {
        NavigationView {
            ZStack {
                if viewModel.workouts.isEmpty && !viewModel.isWorkoutActive {
                    EmptyStateView()
                } else {
                    workoutList
                }

                if viewModel.isWorkoutActive {
                    VStack {
                        Spacer()
                        activeWorkoutBanner
                            .padding()
                    }
                }
            }
            .navigationTitle("Entrenamientos")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showingNewWorkout = true }) {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                    }
                }
            }
            .sheet(isPresented: $showingNewWorkout) {
                NewWorkoutSheet(
                    workoutName: $newWorkoutName,
                    isPresented: $showingNewWorkout,
                    onStart: startNewWorkout
                )
            }
            .sheet(isPresented: $showingActiveWorkout) {
                if let workout = viewModel.currentWorkout {
                    ActiveWorkoutView(workout: workout)
                }
            }
        }
    }

    private var workoutList: some View {
        List {
            ForEach(viewModel.workouts) { workout in
                NavigationLink(destination: WorkoutDetailView(workout: workout)) {
                    WorkoutRowView(workout: workout)
                }
            }
            .onDelete(perform: viewModel.deleteWorkouts)
        }
    }

    private var activeWorkoutBanner: some View {
        Button(action: { showingActiveWorkout = true }) {
            HStack {
                Image(systemName: "figure.strengthtraining.traditional")
                    .font(.title2)

                VStack(alignment: .leading) {
                    Text("Entrenamiento Activo")
                        .font(.headline)
                    Text("\(viewModel.currentWorkout?.exercises.count ?? 0) ejercicios")
                        .font(.caption)
                }

                Spacer()

                Image(systemName: "chevron.right")
            }
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(12)
            .shadow(radius: 5)
        }
    }

    private func startNewWorkout() {
        guard !newWorkoutName.isEmpty else { return }
        viewModel.startWorkout(name: newWorkoutName)
        newWorkoutName = ""
        showingActiveWorkout = true
    }
}

struct WorkoutRowView: View {
    let workout: Workout

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(workout.name)
                    .font(.headline)

                Spacer()

                Text(workout.dayFormatted.capitalized)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            HStack(spacing: 16) {
                Label("\(workout.totalExercises)", systemImage: "figure.strengthtraining.traditional")
                Label("\(workout.totalSets)", systemImage: "repeat")
                Label(workout.durationFormatted, systemImage: "clock")
            }
            .font(.caption)
            .foregroundColor(.secondary)
        }
        .padding(.vertical, 4)
    }
}

struct EmptyStateView: View {
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "figure.strengthtraining.traditional")
                .font(.system(size: 80))
                .foregroundColor(.gray)

            Text("No hay entrenamientos")
                .font(.title2)
                .fontWeight(.semibold)

            Text("Toca el botón + para empezar tu primer entrenamiento")
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
        }
    }
}

struct NewWorkoutSheet: View {
    @Binding var workoutName: String
    @Binding var isPresented: Bool
    let onStart: () -> Void

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Detalles del Entrenamiento")) {
                    TextField("Nombre (ej: Día de Pecho)", text: $workoutName)
                }
            }
            .navigationTitle("Nuevo Entrenamiento")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancelar") {
                        isPresented = false
                    }
                }

                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Iniciar") {
                        onStart()
                        isPresented = false
                    }
                    .disabled(workoutName.isEmpty)
                }
            }
        }
    }
}

struct ActiveWorkoutView: View {
    @EnvironmentObject var viewModel: WorkoutViewModel
    @Environment(\.dismiss) var dismiss
    @State private var showingExerciseForm = false
    @State private var showingEndWorkoutAlert = false

    let workout: Workout

    var body: some View {
        NavigationView {
            VStack {
                if workout.exercises.isEmpty {
                    emptyExercisesView
                } else {
                    exercisesList
                }
            }
            .navigationTitle(workout.name)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cerrar") {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Finalizar") {
                        showingEndWorkoutAlert = true
                    }
                    .foregroundColor(.red)
                }

                ToolbarItem(placement: .bottomBar) {
                    Button(action: { showingExerciseForm = true }) {
                        Label("Agregar Ejercicio", systemImage: "plus.circle.fill")
                            .font(.headline)
                    }
                }
            }
            .sheet(isPresented: $showingExerciseForm) {
                ExerciseFormView(isPresented: $showingExerciseForm)
            }
            .alert("Finalizar Entrenamiento", isPresented: $showingEndWorkoutAlert) {
                Button("Cancelar", role: .cancel) { }
                Button("Finalizar", role: .destructive) {
                    viewModel.endWorkout()
                    dismiss()
                }
            } message: {
                Text("¿Estás seguro de que quieres finalizar este entrenamiento?")
            }
        }
    }

    private var emptyExercisesView: some View {
        VStack(spacing: 20) {
            Image(systemName: "dumbbell")
                .font(.system(size: 60))
                .foregroundColor(.gray)

            Text("Agrega tu primer ejercicio")
                .font(.title3)
                .fontWeight(.semibold)
        }
    }

    private var exercisesList: some View {
        List {
            ForEach(viewModel.currentWorkout?.exercises ?? []) { exercise in
                ExerciseRowView(exercise: exercise)
            }
            .onDelete { indexSet in
                indexSet.forEach { index in
                    if let exercises = viewModel.currentWorkout?.exercises {
                        viewModel.deleteExerciseFromCurrentWorkout(exercises[index])
                    }
                }
            }
        }
    }
}

struct ExerciseRowView: View {
    let exercise: Exercise

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(exercise.name)
                    .font(.headline)

                Spacer()

                Label(exercise.muscleGroup.rawValue, systemImage: exercise.muscleGroup.icon)
                    .font(.caption)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.blue.opacity(0.1))
                    .foregroundColor(.blue)
                    .cornerRadius(8)
            }

            ForEach(Array(exercise.sets.enumerated()), id: \.element.id) { index, set in
                HStack {
                    Text("Serie \(index + 1)")
                        .font(.subheadline)
                        .frame(width: 60, alignment: .leading)

                    Text("\(set.reps) reps")
                        .font(.subheadline)
                        .frame(width: 60, alignment: .leading)

                    Text(set.displayWeight)
                        .font(.subheadline)

                    Spacer()

                    if set.isCompleted {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(.green)
                    }
                }
                .padding(.vertical, 2)
            }

            if !exercise.notes.isEmpty {
                Text(exercise.notes)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .padding(.top, 4)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    WorkoutListView()
        .environmentObject(WorkoutViewModel())
}

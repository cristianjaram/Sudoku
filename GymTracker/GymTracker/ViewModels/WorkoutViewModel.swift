import Foundation
import SwiftUI

class WorkoutViewModel: ObservableObject {
    @Published var workouts: [Workout] = []
    @Published var currentWorkout: Workout?
    @Published var isWorkoutActive: Bool = false
    @Published var workoutStartTime: Date?

    private let persistence = PersistenceController.shared

    init() {
        loadWorkouts()
    }

    func loadWorkouts() {
        workouts = persistence.loadWorkouts()
            .sorted { $0.date > $1.date }
    }

    func addWorkout(_ workout: Workout) {
        persistence.addWorkout(workout)
        loadWorkouts()
    }

    func updateWorkout(_ workout: Workout) {
        persistence.updateWorkout(workout)
        loadWorkouts()
    }

    func deleteWorkout(_ workout: Workout) {
        persistence.deleteWorkout(workout)
        loadWorkouts()
    }

    func deleteWorkouts(at offsets: IndexSet) {
        offsets.forEach { index in
            let workout = workouts[index]
            persistence.deleteWorkout(workout)
        }
        loadWorkouts()
    }

    func startWorkout(name: String) {
        let workout = Workout(name: name)
        currentWorkout = workout
        isWorkoutActive = true
        workoutStartTime = Date()
    }

    func endWorkout() {
        guard var workout = currentWorkout else { return }

        if let startTime = workoutStartTime {
            workout.duration = Date().timeIntervalSince(startTime)
        }

        addWorkout(workout)
        currentWorkout = nil
        isWorkoutActive = false
        workoutStartTime = nil
    }

    func addExerciseToCurrentWorkout(_ exercise: Exercise) {
        guard var workout = currentWorkout else { return }
        workout.exercises.append(exercise)
        currentWorkout = workout
    }

    func updateExerciseInCurrentWorkout(_ exercise: Exercise) {
        guard var workout = currentWorkout else { return }
        if let index = workout.exercises.firstIndex(where: { $0.id == exercise.id }) {
            workout.exercises[index] = exercise
            currentWorkout = workout
        }
    }

    func deleteExerciseFromCurrentWorkout(_ exercise: Exercise) {
        guard var workout = currentWorkout else { return }
        workout.exercises.removeAll { $0.id == exercise.id }
        currentWorkout = workout
    }

    func getWorkouts(for muscleGroup: MuscleGroup) -> [Workout] {
        workouts.filter { workout in
            workout.exercises.contains { $0.muscleGroup == muscleGroup }
        }
    }

    func getExerciseHistory(name: String) -> [Exercise] {
        var history: [Exercise] = []
        for workout in workouts {
            if let exercise = workout.exercises.first(where: { $0.name == name }) {
                history.append(exercise)
            }
        }
        return history.sorted { workout(for: $0)?.date ?? Date() > workout(for: $1)?.date ?? Date() }
    }

    private func workout(for exercise: Exercise) -> Workout? {
        workouts.first { workout in
            workout.exercises.contains { $0.id == exercise.id }
        }
    }
}

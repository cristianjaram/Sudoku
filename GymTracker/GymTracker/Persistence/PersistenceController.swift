import Foundation

class PersistenceController {
    static let shared = PersistenceController()

    private let workoutsKey = "SavedWorkouts"

    private init() {}

    func saveWorkouts(_ workouts: [Workout]) {
        do {
            let encoder = JSONEncoder()
            let data = try encoder.encode(workouts)
            UserDefaults.standard.set(data, forKey: workoutsKey)
        } catch {
            print("Error saving workouts: \(error.localizedDescription)")
        }
    }

    func loadWorkouts() -> [Workout] {
        guard let data = UserDefaults.standard.data(forKey: workoutsKey) else {
            return []
        }

        do {
            let decoder = JSONDecoder()
            let workouts = try decoder.decode([Workout].self, from: data)
            return workouts
        } catch {
            print("Error loading workouts: \(error.localizedDescription)")
            return []
        }
    }

    func deleteWorkout(_ workout: Workout) {
        var workouts = loadWorkouts()
        workouts.removeAll { $0.id == workout.id }
        saveWorkouts(workouts)
    }

    func updateWorkout(_ workout: Workout) {
        var workouts = loadWorkouts()
        if let index = workouts.firstIndex(where: { $0.id == workout.id }) {
            workouts[index] = workout
            saveWorkouts(workouts)
        }
    }

    func addWorkout(_ workout: Workout) {
        var workouts = loadWorkouts()
        workouts.append(workout)
        saveWorkouts(workouts)
    }
}

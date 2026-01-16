import Foundation

struct WorkoutSet: Identifiable, Codable, Equatable {
    let id: UUID
    var reps: Int
    var weight: Double
    var restTime: Int
    var isCompleted: Bool

    init(
        id: UUID = UUID(),
        reps: Int = 10,
        weight: Double = 0,
        restTime: Int = 60,
        isCompleted: Bool = false
    ) {
        self.id = id
        self.reps = reps
        self.weight = weight
        self.restTime = restTime
        self.isCompleted = isCompleted
    }

    var volume: Double {
        weight * Double(reps)
    }

    var displayWeight: String {
        if weight == 0 {
            return "Peso corporal"
        }
        return String(format: "%.1f kg", weight)
    }
}

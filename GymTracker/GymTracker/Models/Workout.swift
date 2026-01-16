import Foundation

struct Workout: Identifiable, Codable, Equatable {
    let id: UUID
    var name: String
    var date: Date
    var exercises: [Exercise]
    var duration: TimeInterval
    var notes: String

    init(
        id: UUID = UUID(),
        name: String,
        date: Date = Date(),
        exercises: [Exercise] = [],
        duration: TimeInterval = 0,
        notes: String = ""
    ) {
        self.id = id
        self.name = name
        self.date = date
        self.exercises = exercises
        self.duration = duration
        self.notes = notes
    }

    var totalVolume: Double {
        exercises.reduce(0) { $0 + $1.totalVolume }
    }

    var totalSets: Int {
        exercises.reduce(0) { $0 + $1.totalSets }
    }

    var totalExercises: Int {
        exercises.count
    }

    var durationFormatted: String {
        let hours = Int(duration) / 3600
        let minutes = (Int(duration) % 3600) / 60

        if hours > 0 {
            return "\(hours)h \(minutes)m"
        } else {
            return "\(minutes)m"
        }
    }

    var dateFormatted: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        formatter.locale = Locale(identifier: "es_ES")
        return formatter.string(from: date)
    }

    var dayFormatted: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEEE, d MMMM"
        formatter.locale = Locale(identifier: "es_ES")
        return formatter.string(from: date)
    }
}

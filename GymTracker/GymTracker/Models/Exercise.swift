import Foundation

struct Exercise: Identifiable, Codable, Equatable {
    let id: UUID
    var name: String
    var muscleGroup: MuscleGroup
    var sets: [WorkoutSet]
    var notes: String

    init(
        id: UUID = UUID(),
        name: String,
        muscleGroup: MuscleGroup,
        sets: [WorkoutSet] = [],
        notes: String = ""
    ) {
        self.id = id
        self.name = name
        self.muscleGroup = muscleGroup
        self.sets = sets
        self.notes = notes
    }

    var totalVolume: Double {
        sets.reduce(0) { $0 + ($1.weight * Double($1.reps)) }
    }

    var totalSets: Int {
        sets.count
    }

    var totalReps: Int {
        sets.reduce(0) { $0 + $1.reps }
    }
}

enum MuscleGroup: String, Codable, CaseIterable, Identifiable {
    case pecho = "Pecho"
    case espalda = "Espalda"
    case piernas = "Piernas"
    case hombros = "Hombros"
    case brazos = "Brazos"
    case abdomen = "Abdomen"
    case cardio = "Cardio"
    case fullBody = "Cuerpo Completo"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .pecho: return "figure.arms.open"
        case .espalda: return "figure.stand"
        case .piernas: return "figure.walk"
        case .hombros: return "figure.flexibility"
        case .brazos: return "figure.strengthtraining.traditional"
        case .abdomen: return "figure.core.training"
        case .cardio: return "figure.run"
        case .fullBody: return "figure.mixed.cardio"
        }
    }
}

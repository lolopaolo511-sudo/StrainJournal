import Foundation
import SwiftData

enum SubstanceCategory: String, Codable, CaseIterable, Identifiable {
    case cannabis = "Cannabis"
    case mushroom = "Mushroom"
    case other = "Other"

    var id: String { rawValue }

    var symbolName: String {
        switch self {
        case .cannabis: return "leaf.fill"
        case .mushroom: return "circle.hexagongrid.fill"
        case .other: return "questionmark.circle.fill"
        }
    }
}

enum ConsumptionMethod: String, Codable, CaseIterable, Identifiable {
    case smoked = "Smoked"
    case vaporized = "Vaporized"
    case edible = "Edible"
    case tea = "Tea"
    case tincture = "Tincture"
    case capsule = "Capsule"
    case other = "Other"

    var id: String { rawValue }
}

/// A single journal entry. The app only ever records what the user types —
/// it never suggests or recommends amounts, timing, or dosing.
@Model
final class JournalEntry {
    var date: Date
    var categoryRaw: String
    var itemName: String
    var methodRaw: String
    var amountText: String
    var moodBefore: Int
    var moodAfter: Int
    var effectTags: [String]
    var notes: String

    var category: SubstanceCategory {
        get { SubstanceCategory(rawValue: categoryRaw) ?? .other }
        set { categoryRaw = newValue.rawValue }
    }

    var method: ConsumptionMethod {
        get { ConsumptionMethod(rawValue: methodRaw) ?? .other }
        set { methodRaw = newValue.rawValue }
    }

    init(date: Date = .now,
         category: SubstanceCategory = .cannabis,
         itemName: String = "",
         method: ConsumptionMethod = .other,
         amountText: String = "",
         moodBefore: Int = 3,
         moodAfter: Int = 3,
         effectTags: [String] = [],
         notes: String = "") {
        self.date = date
        self.categoryRaw = category.rawValue
        self.itemName = itemName
        self.methodRaw = method.rawValue
        self.amountText = amountText
        self.moodBefore = moodBefore
        self.moodAfter = moodAfter
        self.effectTags = effectTags
        self.notes = notes
    }
}

/// General educational reference entry. Deliberately excludes potency
/// numbers, dosing charts, and cultivation/growing instructions.
struct ReferenceItem: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let category: SubstanceCategory
    let subtype: String
    let summary: String
    let reportedEffects: [String]
    let legalNote: String
    let safetyNote: String?
}

let allEffectTags = [
    "Relaxed", "Euphoric", "Happy", "Sleepy", "Creative",
    "Focused", "Anxious", "Hungry", "Talkative", "Introspective",
    "Visual effects", "Nauseous", "Uplifted", "Calm", "Giggly"
]

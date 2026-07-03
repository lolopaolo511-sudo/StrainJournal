import XCTest
@testable import StrainJournal

final class JournalEntryTests: XCTestCase {

    // MARK: - Category round-tripping

    func testCategoryRoundTripsThroughRawValue() {
        let entry = JournalEntry(category: .mushroom)
        XCTAssertEqual(entry.category, .mushroom)
        entry.category = .cannabis
        XCTAssertEqual(entry.categoryRaw, "Cannabis")
        XCTAssertEqual(entry.category, .cannabis)
    }

    func testCategoryRoundTripsForEveryCase() {
        for category in SubstanceCategory.allCases {
            let entry = JournalEntry(category: category)
            XCTAssertEqual(entry.categoryRaw, category.rawValue)
            XCTAssertEqual(entry.category, category)
        }
    }

    func testCategoryFallsBackToOtherForUnknownRawValue() {
        let entry = JournalEntry(category: .cannabis)
        entry.categoryRaw = "NotARealCategory"
        XCTAssertEqual(entry.category, .other)
    }

    // MARK: - Method round-tripping

    func testMethodRoundTripsThroughRawValue() {
        let entry = JournalEntry(method: .edible)
        XCTAssertEqual(entry.method, .edible)
        entry.method = .tincture
        XCTAssertEqual(entry.methodRaw, "Tincture")
        XCTAssertEqual(entry.method, .tincture)
    }

    func testMethodRoundTripsForEveryCase() {
        for method in ConsumptionMethod.allCases {
            let entry = JournalEntry(method: method)
            XCTAssertEqual(entry.methodRaw, method.rawValue)
            XCTAssertEqual(entry.method, method)
        }
    }

    func testMethodFallsBackToOtherForUnknownRawValue() {
        let entry = JournalEntry(method: .smoked)
        entry.methodRaw = "NotARealMethod"
        XCTAssertEqual(entry.method, .other)
    }

    // MARK: - Defaults

    func testDefaultsAreSensible() {
        let entry = JournalEntry()
        XCTAssertEqual(entry.category, .cannabis)
        XCTAssertEqual(entry.method, .other)
        XCTAssertEqual(entry.itemName, "")
        XCTAssertEqual(entry.amountText, "")
        XCTAssertEqual(entry.notes, "")
        XCTAssertEqual(entry.moodBefore, 3)
        XCTAssertEqual(entry.moodAfter, 3)
        XCTAssertTrue(entry.effectTags.isEmpty)
        XCTAssertEqual(entry.date.timeIntervalSinceNow, 0, accuracy: 5)
    }

    func testAmountTextIsNeverPrefilledOrModifiedByInit() {
        // The amount field must always be exactly what the caller typed —
        // never suggested, defaulted to a non-empty value, or transformed.
        let entry = JournalEntry(amountText: "about half of what I usually have")
        XCTAssertEqual(entry.amountText, "about half of what I usually have")
    }

    // MARK: - Effect tag mutation

    func testEffectTagsStartEmptyAndCanBeAppended() {
        let entry = JournalEntry()
        XCTAssertTrue(entry.effectTags.isEmpty)

        entry.effectTags.append("Relaxed")
        XCTAssertEqual(entry.effectTags, ["Relaxed"])

        entry.effectTags.append("Creative")
        XCTAssertEqual(entry.effectTags, ["Relaxed", "Creative"])
    }

    func testEffectTagsCanBeRemoved() {
        let entry = JournalEntry(effectTags: ["Relaxed", "Sleepy", "Calm"])
        entry.effectTags.removeAll { $0 == "Sleepy" }
        XCTAssertEqual(entry.effectTags, ["Relaxed", "Calm"])
    }

    func testEffectTagsCanBeReplacedWholesale() {
        let entry = JournalEntry(effectTags: ["Relaxed"])
        entry.effectTags = ["Focused", "Talkative"]
        XCTAssertEqual(entry.effectTags, ["Focused", "Talkative"])
    }

    func testEffectTagsAllowDuplicates() {
        // The model doesn't dedupe — that's a UI-layer concern, not enforced here.
        let entry = JournalEntry()
        entry.effectTags.append("Happy")
        entry.effectTags.append("Happy")
        XCTAssertEqual(entry.effectTags, ["Happy", "Happy"])
    }
}

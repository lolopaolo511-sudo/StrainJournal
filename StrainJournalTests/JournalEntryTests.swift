import XCTest
@testable import StrainJournal

final class JournalEntryTests: XCTestCase {
    func testCategoryRoundTripsThroughRawValue() {
        let entry = JournalEntry(category: .mushroom)
        XCTAssertEqual(entry.category, .mushroom)
        entry.category = .cannabis
        XCTAssertEqual(entry.categoryRaw, "Cannabis")
    }

    func testMethodRoundTripsThroughRawValue() {
        let entry = JournalEntry(method: .edible)
        XCTAssertEqual(entry.method, .edible)
    }

    func testDefaultsAreSensible() {
        let entry = JournalEntry()
        XCTAssertEqual(entry.moodBefore, 3)
        XCTAssertEqual(entry.moodAfter, 3)
        XCTAssertTrue(entry.effectTags.isEmpty)
    }
}

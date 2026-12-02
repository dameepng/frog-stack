import XCTest

final class SeededUIExplorationTests: XCTestCase {
    @MainActor
    func testAppSurvivesSeededInput() {
        continueAfterFailure = false
        let seed: UInt64 = 42
        let eventCount = 24
        var random = SeededGenerator(seed: seed)

        let app = XCUIApplication()
        app.launch()
        XCTAssertEqual(app.state, .runningForeground)

        for event in 1...eventCount {
            let action = random.next() % 4
            let context = "Seed \(seed), event \(event) of \(eventCount)"

            switch action {
            case 0, 1:
                let x = Int(random.next() % 61) + 20
                let y = Int(random.next() % 61) + 20
                XCTContext.runActivity(named: "\(context): tap \(x)%, \(y)%") { _ in
                    app.coordinate(withNormalizedOffset: CGVector(dx: CGFloat(x) / 100, dy: CGFloat(y) / 100)).tap()
                    XCTAssertEqual(app.state, .runningForeground)
                }
            case 2:
                XCTContext.runActivity(named: "\(context): swipe up") { _ in
                    app.swipeUp()
                    XCTAssertEqual(app.state, .runningForeground)
                }
            default:
                XCTContext.runActivity(named: "\(context): swipe down") { _ in
                    app.swipeDown()
                    XCTAssertEqual(app.state, .runningForeground)
                }
            }
        }

        let evidence = XCTAttachment(screenshot: app.screenshot())
        evidence.name = "Seed \(seed) after \(eventCount) events"
        evidence.lifetime = .keepAlways
        add(evidence)
    }
}

private struct SeededGenerator: RandomNumberGenerator {
    private var state: UInt64

    init(seed: UInt64) {
        state = seed
    }

    mutating func next() -> UInt64 {
        state &+= 0x9E3779B97F4A7C15
        var value = state
        value = (value ^ (value >> 30)) &* 0xBF58476D1CE4E5B9
        value = (value ^ (value >> 27)) &* 0x94D049BB133111EB
        return value ^ (value >> 31)
    }
}

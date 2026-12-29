import StoryblokCore
import XCTest

@testable import PortfolioFeature

@MainActor
final class WorkIndexModelTests: XCTestCase {
    private func makeModel() async -> WorkIndexModel {
        let model = WorkIndexModel(
            client: ContentClient(
                configuration: StoryblokConfiguration(accessToken: "mock", source: .mock)
            )
        )
        await model.load()
        return model
    }

    func testAnUnknownTagDoesNotEmptyTheList() async {
        let model = await makeModel()
        let before = model.visibleItems.map(\.id)

        model.select(tag: "a-tag-nothing-carries")

        XCTAssertNil(model.activeTag)
        XCTAssertEqual(model.visibleItems.map(\.id), before)
    }

    func testTheListHoldsProjectsAndWebsitesTogether() async {
        let model = await makeModel()

        XCTAssertTrue(model.visibleItems.contains { $0.sliceTags.contains("Websites") })
        XCTAssertTrue(model.visibleItems.contains { !$0.sliceTags.contains("Websites") })
    }

    func testSelectingATagKeepsOnlyWorksThatCarryIt() async {
        let model = await makeModel()
        guard let tag = model.availableTags.first else {
            return
        }

        model.select(tag: tag)

        XCTAssertEqual(model.activeTag, tag)
        XCTAssertFalse(model.visibleItems.isEmpty)
        XCTAssertTrue(model.visibleItems.allSatisfy { $0.tags.contains(tag) })
    }
}

import SwiftTreeSitter
import TreeSitterEex
import XCTest

final class TreeSitterEexTests: XCTestCase {
    func testCanLoadGrammar() throws {
        let parser = Parser()
        let language = Language(language: tree_sitter_eex())
        XCTAssertNoThrow(
            try parser.setLanguage(language),
            "Error loading EEx grammar")
    }
}

import Foundation
import Testing
@testable import WordCounter

@Suite("TextStats")
struct TextStatsTests {

    @Test("counts words correctly")
    func wordCount() {
        let stats = TextStats(text: "Hello world from SwiftAnvil")
        #expect(stats.wordCount == 4)
    }

    @Test("counts lines correctly")
    func lineCount() {
        let stats = TextStats(text: "Line 1\nLine 2\nLine 3")
        #expect(stats.lineCount == 3)
    }

    @Test("counts characters correctly")
    func characterCount() {
        let stats = TextStats(text: "abc")
        #expect(stats.characterCount == 3)
    }

    @Test("handles empty text")
    func emptyText() {
        let stats = TextStats(text: "")
        #expect(stats.wordCount == 0)
        #expect(stats.lineCount == 1)
        #expect(stats.characterCount == 0)
    }

    @Test("handles multiline with empty lines")
    func multilineWithEmptyLines() {
        let stats = TextStats(text: "Hello\n\nWorld\n")
        #expect(stats.wordCount == 2)
        #expect(stats.lineCount == 4)
    }
}

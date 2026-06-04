import ArgumentParser
import Foundation

/// Count words, lines, and characters in text files.
@main
struct WordCounterCommand: AsyncParsableCommand {
    static let configuration = CommandConfiguration(
        commandName: "wordcounter",
        abstract: "Count words, lines, and characters in text files.",
        version: "1.0.0"
    )

    @Argument(help: "Path to the text file to analyze")
    var filePath: String

    @Flag(name: .shortAndLong, help: "Show only word count")
    var words: Bool = false

    @Flag(name: .shortAndLong, help: "Show only line count")
    var lines: Bool = false

    @Flag(name: .shortAndLong, help: "Show only character count")
    var chars: Bool = false

    mutating func run() async throws {
        let url = URL(fileURLWithPath: filePath)
        let content: String
        do {
            content = try String(contentsOf: url, encoding: .utf8)
        } catch {
            print("Error reading file: \(error.localizedDescription)")
            throw ExitCode.failure
        }

        let stats = TextStats(text: content)

        let showAll = !words && !lines && !chars

        if showAll || words {
            print("Words: \(stats.wordCount)")
        }
        if showAll || lines {
            print("Lines: \(stats.lineCount)")
        }
        if showAll || chars {
            print("Characters: \(stats.characterCount)")
        }
    }
}

struct TextStats {
    let text: String

    var wordCount: Int {
        text.split(whereSeparator: \.isWhitespace).count
    }

    var lineCount: Int {
        text.split(separator: "\n", omittingEmptySubsequences: false).count
    }

    var characterCount: Int {
        text.count
    }
}

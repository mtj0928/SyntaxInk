import Foundation
import SwiftSyntaxInk
import SyntaxInk
import Testing

@Test(arguments: [
    ("""
    struct Counter {
        var storage: Int
        var value: Int {
            borrow { return storage }
            mutate { return &storage }
        }
    }
    """, ["borrow", "mutate"]),
    ("""
    struct Counter {
        var storage: Int
        var value: Int {
            yielding borrow { yield storage }
            yielding mutate { yield &storage }
        }
    }
    """, ["yielding", "borrow", "mutate"]),
    ("""
    @diagnose(DeprecatedDeclaration, as: warning)
    func useLegacyAPI() {}
    """, ["@diagnose"]),
    ("""
    @c @implementation
    func echo(_ value: CInt) -> CInt { value }
    """, ["@c", "@implementation"]),
    ("""
    @abi(func previousName())
    public func currentName() {}
    @concurrent func process() async {}
    @safe func checked() {}
    @unsafe func unchecked() {}
    """, ["@abi", "@concurrent", "@safe", "@unsafe"]),
    ("""
    @export(implementation) @inline(always)
    public func helper() {}
    @specialize(where T == Int)
    public func identity<T>(_ value: T) -> T { value }
    @section("__DATA,example") @used let entry = 1
    """, ["@export", "@inline", "@specialize", "@section", "@used"]),
])
func highlightsKeywordsAndAttributesThroughSwift64(_ source: String, _ keywords: [String]) throws {
    let theme = SwiftTheme { kind in
        SyntaxStyle(
            font: .system(size: 12, weight: .regular),
            color: kind == .keywords ? SyntaxColor(red: 255, green: 0, blue: 0) : SyntaxColor(red: 0, green: 0, blue: 0)
        )
    }
    let highlighted = SwiftSyntaxHighlighter(theme: theme).highlight(source)
    let keywordColor = AttributedString("keyword").applying(theme.configuration.styleResolver(.keywords)).swiftUI.foregroundColor

    #expect(String(highlighted.characters) == source)
    for keyword in keywords {
        let range = try #require(highlighted.range(of: keyword))
        #expect(highlighted[range].runs.allSatisfy { $0.swiftUI.foregroundColor == keywordColor }, "Expected keyword style for \(keyword)")
    }
}

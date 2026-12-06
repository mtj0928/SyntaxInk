import Foundation
import SwiftSyntax

public struct AttributeHeuristicHighlightRule: SwiftSyntaxHighlightRule {
    public var configuration: SwiftTheme.Configuration
    var predefinedAttributes: [String] {
        // See the Swift language reference and Swift Evolution proposals.
        // https://docs.swift.org/swift-book/documentation/the-swift-programming-language/attributes/
        [
            "abi",
            "available",
            "backDeployed",
            "c",
            "concurrent",
            "diagnose",
            "discardableResult",
            "dynamicCallable",
            "dynamicMemberLookup",
            "export",
            "frozen",
            "GKInspectable",
            "implementation",
            "inline",
            "inlinable",
            "main",
            "nonobjc",
            "NSApplicationMain",
            "NSCopying",
            "NSManaged",
            "objc",
            "objcMembers",
            "preconcurrency",
            "propertyWrapper",
            "resultBuilder",
            "requires_stored_property_inits",
            "safe",
            "section",
            "specialize",
            "testable",
            "UIApplicationMain",
            "unchecked",
            "unsafe",
            "usableFromInline",
            "used",
            "warn_unqualified_access",
            "IBAction",
            "IBSegueAction",
            "IBOutlet",
            "IBDesignable",
            "IBInspectable",
            "autoclosure",
            "convention",
            "escaping",
            "Sendable",
            "unknown"
        ]
    }
    public init(configuration: SwiftTheme.Configuration) {
        self.configuration = configuration
    }
    
    public func attributes(for token: TokenSyntax) -> AttributedString? {
        let attributeName: String
        if let identifierTypeSyntax = token.parent?.as(IdentifierTypeSyntax.self),
           identifierTypeSyntax.parent?.is(AttributeSyntax.self) ?? false {
            attributeName = token.text
        } else if token.tokenKind == .atSign,
                  let attribute = token.parent?.as(AttributeSyntax.self),
                  let identifierTypeSyntax = attribute.attributeName.as(IdentifierTypeSyntax.self) {
            attributeName = identifierTypeSyntax.name.text
        } else {
            return nil
        }


        let attributedString = AttributedString(token.text)

        return predefinedAttributes.contains(attributeName)
        ? attributedString.applying(configuration.style(for: .keywords))
        : attributedString.applying(configuration.style(for: .otherTypeNames))
    }
}

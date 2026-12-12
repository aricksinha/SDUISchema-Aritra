//
//  A11yModifierTests.swift
//  
//
//  Created by Aritra on 12/12/26.
//

import XCTest
import SwiftUI
import SDUISchema
import SDUIDesignSystem
@testable import SDUIRendering

final class A11yModifierTests: XCTestCase {

    func test_isEmpty_isTrueOnlyWhenNothingIsSpecified() {
        XCTAssertTrue(A11yMeta().isEmpty)
        XCTAssertFalse(A11yMeta(label: "x").isEmpty)
        XCTAssertFalse(A11yMeta(hint: "x").isEmpty)
        XCTAssertFalse(A11yMeta(isHeader: false).isEmpty)
        XCTAssertFalse(A11yMeta(hidden: false).isEmpty)
    }
    
    func test_nodesWithEveryAccessibilityCombination_buildWithoutCrashing() {
        let theme = StaticTheme.placeholder
        let registry = RendererRegistry(fallback: UnknownNodePlaceholder(showsDiagnostics: false))
        let metas = [
            A11yMeta(label: "Order 1042", hint: "Opens details"),
            A11yMeta(label: ""),
            A11yMeta(isHeader: true),
            A11yMeta(hidden: true),
            A11yMeta(label: "x", hint: "y", isHeader: true, hidden: false)
        ]
        for meta in metas {
            _ = makeNodeView(Node(id: "n", type: "x", accessibility: meta), theme: theme, registry: registry)
        }
    }
}

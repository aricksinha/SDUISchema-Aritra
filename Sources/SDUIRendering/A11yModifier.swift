//
//  A11yModifier.swift
//
//
//  Created by Aritra on 22/11/26.
//

import SwiftUI
import SDUISchema

extension A11yMeta {
    /// True when the server specified nothing, so no modifier is applied.
    var isEmpty: Bool {
        label == nil && hint == nil && isHeader == nil && hidden == nil
    }
}

/// Maps a node's `A11yMeta` onto SwiftUI accessibility modifiers.
///
/// Applied once in `makeNodeView`, so no renderer has to remember it.
/// A non-empty `label` makes the whole node a single VoiceOver element
/// with that label. That is what a server means by labeling a card.
struct A11yModifier: ViewModifier {
    let meta: A11yMeta

    @ViewBuilder
    func body(content: Content) -> some View {
        if let label = meta.label, !label.isEmpty {
            decorate(content.accessibilityElement(children: .combine).accessibilityLabel(label))
        } else {
            decorate(content)
        }
    }

    private func decorate<V: View>(_ view: V) -> some View {
        view
            // An empty hint announces nothing, so no conditional is needed.
            .accessibilityHint(meta.hint ?? "")
            .accessibilityAddTraits(meta.isHeader == true ? .isHeader : [])
            .accessibilityHidden(meta.hidden ?? false)
    }
}

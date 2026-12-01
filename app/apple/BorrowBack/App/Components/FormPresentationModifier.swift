//
//  FormPresentationModifier.swift
//  BorrowBack
//
//  Created by Timo Köthe on 20.11.26.
//

import SwiftUI

/// Fits a centered sheet to its preferred height while preserving compact detents.
struct FormPresentationModifier: ViewModifier {
    // Read from the presenting window; a form sheet can itself have compact width.
    let isExpanded: Bool
    let compactDetent: PresentationDetent
    @ScaledMetric private var preferredHeight: CGFloat

    init(isExpanded: Bool, preferredHeight: CGFloat, compactDetent: PresentationDetent) {
        self.isExpanded = isExpanded
        self.compactDetent = compactDetent
        _preferredHeight = ScaledMetric(wrappedValue: preferredHeight, relativeTo: .body)
    }

    func body(content: Content) -> some View {
        content
            .frame(idealHeight: isExpanded ? preferredHeight : nil)
            .presentationSizing(.form.fitted(horizontal: false, vertical: true))
            .presentationDetents(isExpanded ? [.large] : [compactDetent, .large])
            .presentationDragIndicator(isExpanded ? .hidden : .visible)
    }
}

extension View {
    func formPresentation(
        isExpanded: Bool,
        preferredHeight: CGFloat = 780,
        compactDetent: PresentationDetent = .medium
    ) -> some View {
        modifier(FormPresentationModifier(
            isExpanded: isExpanded,
            preferredHeight: preferredHeight,
            compactDetent: compactDetent
        ))
    }
}

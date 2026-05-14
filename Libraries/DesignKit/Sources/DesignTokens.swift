//
//  DesignTokens.swift
//  TestRunnerExample
//
//  Created by Taylor McCorkill on 5/12/26.
//
import SwiftUI

/// A minimal design system library that demonstrates a dynamic library target.
public struct DesignTokens {
    public static let primaryColor = Color.blue
    public static let secondaryColor = Color.green
    public static let errorColor = Color.red
    public static let cornerRadius: CGFloat = 12
    public static let padding: CGFloat = 16
}

/// A resuable button style from the design system
public struct PrimaryButtonStyle: ButtonStyle {
    public init() {}
    
    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding(DesignTokens.padding)
            .background(DesignTokens.primaryColor)
            .foregroundColor(.white)
            .clipShape(RoundedRectangle(cornerRadius: DesignTokens.cornerRadius))
            .opacity(configuration.isPressed ? 0.8 : 1)
    }
}

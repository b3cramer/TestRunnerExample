//
//  Counter.swift
//  TestRunnerExample
//
//  Created by Taylor McCorkill on 5/12/26.
//
import SwiftUI
import Networking
import DesignKit

/// A simple view that displays a counter
public struct Counter {
    public static let identifier = "com.example.counter"
    
    public static func makeView() -> some View {
        CounterView()
    }
}

struct CounterView: View {
    @State private var count: Int = 0
    
    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Counter ")
                .font(.title)
                .accessibilityIdentifier("counter_title")
            
            Text("\(count)")
                .font(.system(size: 48, weight: .bold))
                .accessibilityIdentifier("counter_value")
            
            HStack(spacing: DesignTokens.padding) {
                Button("Decrement") {
                    count -= 1
                }
                .buttonStyle(PrimaryButtonStyle())
                .accessibilityIdentifier("decrement_button")
                
                Button("Increment") {
                    count += 1
                }
                .buttonStyle(PrimaryButtonStyle())
                .accessibilityIdentifier("increment_button")

            }
        }
        .padding()
    }
}

//
//  Greetings.swift
//  TestRunnerExample
//
//  Created by Taylor McCorkill on 5/13/26.
//
import SwiftUI
import Networking
import DesignKit

//A simple feature that displays a greeting
public struct Greetings {
    public static let identifier = "com.example.greeting"
    
    public static func makeView() -> some View {
        GreetingView()
    }
}

struct GreetingView: View {
    @State private var name: String = ""
    
    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Hello, \(name.isEmpty ? "World" : name)!")
                .font(.title)
                .foregroundColor(.primary)
                .accessibilityIdentifier("greeting_title")
            
            TextField("Enter your name", text: $name)
                .textFieldStyle(.roundedBorder)
                .padding(.horizontal)
                .accessibilityIdentifier("name_input")
            
            if !name.isEmpty {
                Text("Hello, \(name)!")
                    .font(.headline)
                    .foregroundColor(DesignTokens.primaryColor)
                    .accessibilityIdentifier("greetings_message")
            }
        }
    }
}

//
//  TestRunnerExampleApp.swift
//  TestRunnerExample
//
//  Created by Taylor McCorkill on 5/12/26.
//

import SwiftUI
import Counter
import Greetings

@main
struct TestRunnerExampleApp: App {
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                List {
                    NavigationLink("Greetings") {
                        Greetings.makeView()
                    }
                    .accessibilityIdentifier("greetings_link")

                    NavigationLink("Counter") {
                        Counter.makeView()
                    }
                    .accessibilityIdentifier("counter_link")
                }
                .navigationTitle("Test Runner Example")
                .accessibilityIdentifier("main_list")
            }
        }
    }
}

//
//  ContentView.swift
//  SwiftDemo
//
//  Created by Manprasatkul on 1/16/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            List(Destination.allCases, id: \.id) { destination in
                NavigationLink(
                    value: destination,
                    label: {
                        Text(destination.title)
                    }
                )
            }
            .navigationTitle("Swift Demo")
            .navigationDestination(for: Destination.self) { destination in
                VStack {
                    switch destination {
                    case .chart:
                        ChartView()
                    case .concurrency:
                        ConcurrencyView()
                    }
                }
                .navigationTitle(destination.title)
            }
        }
    }
}

#Preview {
    ContentView()
}

//
//  ContentView.swift
//  iOS-Design-Patterns
//
//  Created by Anton Skidan on 30.04.2026.
//

import SwiftUI

struct FeaturesListView: View {
  let features: [DemoFeature]
  
  var body: some View {
    NavigationView {
      ScrollView {
        LazyVStack(spacing: 16) {
          ForEach(features) { feature in
            NavigationLink(destination: feature.makeView()) {
              FeatureCardView(feature: feature)
            }
          }
        }
        .padding()
      }
      .navigationTitle(AppTextConstants.appNavigationTitle)
    }
  }
}

#Preview {
  let container = AppContainer()
  return FeaturesListView(
    features: FeatureRegistry.makeFeatures(container: container)
  )
}

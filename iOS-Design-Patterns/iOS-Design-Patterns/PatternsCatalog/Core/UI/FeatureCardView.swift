//
//  FeatureCardView.swift
//  iOS-Design-Patterns
//
//  Created by Anton Skidan on 30.04.2026.
//

import SwiftUI

struct FeatureCardView: View {
  let feature: DemoFeature
  
  var body: some View {
    VStack(alignment: .leading, spacing: 8) {
      Text(feature.title)
        .font(.headline)
      
      Text(feature.description)
        .font(.subheadline)
        .foregroundColor(.gray)
    }
    .padding()
    .frame(maxWidth: .infinity, alignment: .leading)
    .background(
      RoundedRectangle(cornerRadius: 16)
        .fill(Color(.secondarySystemBackground))
    )
  }
}

#Preview {
  FeatureCardView(
    feature: DemoFeature(
      title: AppTextConstants.networkingFeatureTitle,
      description: AppTextConstants.networkingFeatureDescription,
      makeView: {
        AnyView(
          NetworkingDemoScreen(
            viewModel: AppContainer().networkingDemo.makeViewModel()
          )
        )
      }
    )
  )
}

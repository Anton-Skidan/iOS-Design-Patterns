//
//  DemoFeature.swift
//  iOS-Design-Patterns
//
//  Created by Anton Skidan on 30.04.2026.
//

import Foundation
import SwiftUI

struct DemoFeature: Identifiable {
  let id = UUID()
  let title: String
  let description: String
  let makeView: () -> AnyView
}

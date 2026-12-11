import SwiftUI
import UIKit

// HR Onboarding Document Check (iOS, style B). Activation and checks go through the FaceVerifier enum.
struct CheckView: View {
    @State private var message = "Starting..."
    @State private var busy = false

    var body: some View {
        VStack(spacing: 16) {
            Text("HR Onboarding Document Check").font(.headline)
            Text(message).multilineTextAlignment(.center)
            Button("Start check") { runCheck() }
                .disabled(busy)
        }
        .padding()
        .task {
            FaceVerifier.activate { code in
                DispatchQueue.main.async {
                    message = code == 0 ? "Ready" : "Activation failed (\(code))"
                }
            }
        }
    }

    private func runCheck() {
        guard let probe = UIImage(named: "probe"),
              let reference = UIImage(named: "reference") else {
            message = "Add probe and reference images to Assets."
            return
        }
        busy = true
        Task { @MainActor in
            let score = await FaceVerifier.compare(probe, with: reference)
            message = score.map { $0 >= Float(FaceVerifier.matchThreshold) ? "Match" : "No match" } ?? "No face found."
            busy = false
        }
    }
}

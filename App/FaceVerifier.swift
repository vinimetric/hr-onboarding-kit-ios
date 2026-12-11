import FaceRecognitionKit
import UIKit

/// Stateless helper. Each call runs on the engine's worker queue.
enum FaceVerifier {
    // Keep the license key out of source control.
    static let licenseKey = "YOUR_LICENSE_KEY"
    static let matchThreshold = 0.80

    static func activate(onDone: @escaping (Int) -> Void) {
        FaceEngine.shared.start(license: licenseKey, onDone: onDone)
    }

    static func compare(_ probe: UIImage, with reference: UIImage) async -> Float? {
        await withCheckedContinuation { continuation in
            FaceEngine.shared.worker.async {
                let p = CameraFrameUtils.enginePreparedImage(probe)
                let r = CameraFrameUtils.enginePreparedImage(reference)
                guard let fp = FaceDetector.detect(p).first,
                      let fr = FaceDetector.detect(r).first,
                      let tp = FaceDetector.template(p, face: fp),
                      let tr = FaceDetector.template(r, face: fr) else {
                    continuation.resume(returning: nil)
                    return
                }
                continuation.resume(returning: FaceDetector.similarity(tp, tr))
            }
        }
    }
}

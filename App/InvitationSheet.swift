import SwiftUI
import UIKit

struct InvitationSheet: UIViewControllerRepresentable {
    let text: String

    func makeUIViewController(context _: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: [text], applicationActivities: nil)
    }

    func updateUIViewController(_: UIActivityViewController, context _: Context) {
        // Each presentation gets a new controller with a fixed invitation.
    }
}

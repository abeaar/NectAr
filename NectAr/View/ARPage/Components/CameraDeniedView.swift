import SwiftUI
import UIKit

/// Covers the AR screen when NectAr is not allowed to use the camera.
struct CameraDeniedView: View {
    let onBack: () -> Void

    var body: some View {
        ZStack(alignment: .top) {
            Theme.background
                .ignoresSafeArea()

            Image("Honeycomb")
                .resizable()
                .ignoresSafeArea()

            BackButton(action: onBack)

            VStack(spacing: 24) {
                Image("AbeeIcon")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 200)
                    .accessibilityHidden(true)

                Text("Camera Access Is Off")
                    .font(Font.custom("SourGummy-Bold", size: 48, relativeTo: .largeTitle))

                Text("nectAR needs the camera to place devices in your room. Ask a grown-up to turn on Camera for NectAr in Settings.")
                    .font(Font.custom("Fredoka-Medium", size: 28, relativeTo: .title2))
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: 640)

                Button {
                    if let url = URL(string: UIApplication.openSettingsURLString) {
                        UIApplication.shared.open(url)
                    }
                } label: {
                    Text("Open Settings")
                        .font(Font.custom("SourGummy-Bold", size: 32, relativeTo: .title2))
                        .foregroundStyle(Theme.cream)
                        .padding(.horizontal, 32)
                        .frame(minHeight: 72)
                        .background(Theme.brown)
                        .cornerRadius(16)
                }
            }
            .foregroundStyle(Theme.brown)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }
}

#Preview {
    CameraDeniedView(onBack: {})
}

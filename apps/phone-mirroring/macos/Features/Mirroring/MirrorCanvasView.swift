import SwiftUI

struct MirrorCanvasView: View {
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                LinearGradient(
                    colors: [
                        Color.black.opacity(0.92),
                        Color(red: 0.07, green: 0.07, blue: 0.1),
                        Color.black.opacity(0.95)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )

                RoundedRectangle(cornerRadius: 34)
                    .fill(Color.black)
                    .overlay {
                        VStack(spacing: 14) {
                            Image(systemName: "iphone.gen3")
                                .font(.system(size: 35, weight: .ultraLight))
                                .foregroundStyle(Color.mirrorPurple.opacity(0.88))
                            Text("No live screen")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundStyle(.white)
                            Text("Pair an Android phone to start a\nuser-approved screen-sharing session.")
                                .font(.system(size: 11))
                                .multilineTextAlignment(.center)
                                .lineSpacing(3)
                                .foregroundStyle(.white.opacity(0.58))
                        }
                        .padding(22)
                    }
                    .overlay {
                        RoundedRectangle(cornerRadius: 34)
                            .strokeBorder(.white.opacity(0.12), lineWidth: 1)
                    }
                    .overlay(alignment: .top) {
                        Capsule()
                            .fill(.white.opacity(0.14))
                            .frame(width: 68, height: 5)
                            .padding(.top, 12)
                    }
                    .frame(
                        width: min(geometry.size.width * 0.46, 320),
                        height: min(geometry.size.height * 0.76, 630)
                    )
                    .shadow(color: .black.opacity(0.45), radius: 32, y: 18)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .clipped()
        }
    }
}

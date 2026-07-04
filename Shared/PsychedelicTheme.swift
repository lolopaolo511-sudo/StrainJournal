import SwiftUI

enum PsychedelicPalette {
    static let magenta = Color(red: 1.00, green: 0.24, blue: 0.67)
    static let orange = Color(red: 1.00, green: 0.55, blue: 0.27)
    static let amber = Color(red: 1.00, green: 0.82, blue: 0.25)
    static let teal = Color(red: 0.18, green: 0.90, blue: 0.65)
    static let purple = Color(red: 0.48, green: 0.18, blue: 0.97)
    static let indigo = Color(red: 0.29, green: 0.00, blue: 0.88)

    static let gradientColors: [Color] = [magenta, orange, amber, teal, purple, indigo, magenta]
}

/// A slow, flowing gradient with soft floating color blobs — the app's
/// "flowy hippie" backdrop. Respects Reduce Motion.
struct PsychedelicBackground: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var animate = false

    var body: some View {
        ZStack {
            AngularGradient(
                colors: PsychedelicPalette.gradientColors,
                center: .center,
                angle: .degrees(animate ? 360 : 0)
            )

            GeometryReader { proxy in
                let size = proxy.size
                Circle()
                    .fill(PsychedelicPalette.teal.opacity(0.55))
                    .frame(width: size.width * 0.7)
                    .blur(radius: 70)
                    .offset(x: animate ? size.width * 0.25 : -size.width * 0.15,
                            y: animate ? -size.height * 0.15 : size.height * 0.2)
                Circle()
                    .fill(PsychedelicPalette.magenta.opacity(0.5))
                    .frame(width: size.width * 0.6)
                    .blur(radius: 70)
                    .offset(x: animate ? -size.width * 0.2 : size.width * 0.3,
                            y: animate ? size.height * 0.3 : -size.height * 0.1)
            }
        }
        .onAppear {
            guard !reduceMotion else { return }
            withAnimation(.linear(duration: 26).repeatForever(autoreverses: true)) {
                animate = true
            }
        }
        .ignoresSafeArea()
    }
}

extension Font {
    static func groovy(_ size: CGFloat, weight: Font.Weight = .bold) -> Font {
        .system(size: size, weight: weight, design: .rounded)
    }
}

/// A frosted, glassy surface for placing readable content over the
/// flowing background without losing contrast.
struct GroovyCard<Content: View>: View {
    var cornerRadius: CGFloat = 28
    @ViewBuilder var content: Content

    var body: some View {
        content
            .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
    }
}

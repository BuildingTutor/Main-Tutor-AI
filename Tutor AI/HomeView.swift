//
//  HomeView.swift
//  Tutor AI
//
//  Created by Aidan Golikov on 10/15/25.
//

import SwiftUI

struct RecentSession: Identifiable {
    let id = UUID()
    let subject: String
    let subtitle: String
    let symbol: String
}

struct HomeView: View {
    @State private var sessions: [RecentSession] = [
        .init(subject: "Math",
              subtitle: "Solve 2x² - 3x + 4 = 0",
              symbol: "function")
    ]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 28) {
                header

                VStack(spacing: 24) {
                    bigCameraButton

                    Button(action: {}) {
                        Text("Ask AI Tutor")
                            .font(.system(size: 22, weight: .bold))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 18)
                    }
                    .buttonStyle(PrimaryRoundedButton())
                }

                VStack(alignment: .leading, spacing: 16) {
                    Text("Recent Sessions")
                        .font(.system(size: 24, weight: .semibold))
                        .foregroundStyle(.primary)

                    ForEach(sessions) { session in
                        sessionCard(session)
                    }
                }
            }
            .padding(.horizontal, 24)
            .padding(.top, 20)
            .padding(.bottom, 32)
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .navigationBarHidden(true)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("What do you want\nhelp with today?")
                .font(.system(size: 42, weight: .bold))
                .foregroundStyle(.primary)
                .lineSpacing(2)

            Text("Snap a photo or ask your AI tutor")
                .font(.system(size: 18, weight: .medium))
                .foregroundStyle(.secondary)
        }
    }

    private var bigCameraButton: some View {
        ZStack {
            Circle()
                .fill(Color.brandBlue)
                .frame(width: 240, height: 240)
                .shadow(color: Color.brandBlue.opacity(0.35), radius: 16, x: 0, y: 10)

            ZStack {
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(.white)
                    .frame(width: 64, height: 64)

                Image(systemName: "camera.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 28, height: 28)
                    .foregroundColor(.brandBlue)
            }

            // Framing brackets
            Group {
                framingCorner()
                    .offset(x: -68, y: -68)
                    .rotationEffect(.degrees(0))
                framingCorner()
                    .offset(x: 68, y: -68)
                    .rotationEffect(.degrees(90))
                framingCorner()
                    .offset(x: 68, y: 68)
                    .rotationEffect(.degrees(180))
                framingCorner()
                    .offset(x: -68, y: 68)
                    .rotationEffect(.degrees(270))
            }
            .foregroundStyle(.white.opacity(0.9))
        }
        .frame(maxWidth: .infinity)
        .padding(.top, 6)
    }

    private func framingCorner() -> some View {
        RoundedRectangle(cornerRadius: 6, style: .continuous)
            .trim(from: 0, to: 0.25)
            .stroke(style: StrokeStyle(lineWidth: 10, lineCap: .round))
            .frame(width: 120, height: 120)
    }

    private func sessionCard(_ session: RecentSession) -> some View {
        HStack(spacing: 16) {
            ZStack {
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(Color.white.opacity(0.9))
                Image(systemName: session.symbol)
                    .font(.system(size: 24, weight: .semibold))
                    .foregroundStyle(.gray)
            }
            .frame(width: 64, height: 64)

            VStack(alignment: .leading, spacing: 4) {
                Text(session.subject)
                    .font(.system(size: 22, weight: .semibold))
                    .foregroundStyle(.primary)
                Text(session.subtitle)
                    .font(.system(size: 17))
                    .foregroundStyle(.secondary)
            }

            Spacer()
        }
        .padding(18)
        .background(
            RoundedRectangle(cornerRadius: 22, style: .continuous)
                .fill(Color(uiColor: .secondarySystemBackground))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 22, style: .continuous)
                .stroke(Color.black.opacity(0.04), lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.06), radius: 8, x: 0, y: 4)
    }
}

struct PrimaryRoundedButton: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .foregroundStyle(.white)
            .background(
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .fill(Color.brandBlue)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .stroke(.white.opacity(configuration.isPressed ? 0.4 : 0.6), lineWidth: 1)
            )
            .scaleEffect(configuration.isPressed ? 0.98 : 1)
            .shadow(color: Color.brandBlue.opacity(0.35), radius: 12, x: 0, y: 8)
            .animation(.easeOut(duration: 0.12), value: configuration.isPressed)
    }
}

extension Color {
    static let brandBlue = Color(red: 39/255, green: 122/255, blue: 255/255)
}

#Preview {
    NavigationStack { HomeView() }
}

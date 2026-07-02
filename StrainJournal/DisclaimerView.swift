import SwiftUI

struct DisclaimerView: View {
    var onAcknowledge: () -> Void

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text("Before you start")
                        .font(.title2.bold())

                    Text("This app is a private, personal record-keeping and general-education tool. It does not provide medical, legal, or dosing advice, and it does not tell you what or how much to use.")

                    Text("Cannabis and psilocybin laws vary widely by country, state, and city. It's your responsibility to know and follow the laws where you live.")

                    Text("If you forage wild mushrooms, never rely on this app — or any app — alone for identification. Several toxic species closely resemble psychoactive ones. Consult an expert in person.")

                    Text("If you or someone you know is struggling with substance use, resources like SAMHSA's National Helpline (1-800-662-4357, US, 24/7) are available.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
                .padding()
            }
            .navigationTitle("Welcome")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("I understand") { onAcknowledge() }
                }
            }
        }
    }
}

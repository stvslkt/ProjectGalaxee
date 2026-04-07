import SwiftUI

struct CreateSheet: View {
    @Environment(\.dismiss) var dismiss

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 0) {

                ForEach(createOptions, id: \.title) { option in
                    Button {
                        dismiss()
                    } label: {
                        HStack(spacing: 16) {
                            Circle()
                                .fill(Color.white.opacity(0.1))
                                .frame(width: 52, height: 52)
                                .overlay(
                                    Image(systemName: option.icon)
                                        .font(.system(size: 22))
                                        .foregroundStyle(.white)
                                )
                            VStack(alignment: .leading, spacing: 4) {
                                Text(option.title)
                                    .font(.headline)
                                    .foregroundStyle(.white)
                                Text(option.subtitle)
                                    .font(.subheadline)
                                    .foregroundStyle(.white.opacity(0.6))
                            }
                            Spacer()
                        }
                        .padding(.horizontal)
                        .padding(.vertical, 12)
                    }
                    Divider()
                        .background(Color.white.opacity(0.1))
                        .padding(.leading, 80)
                }
            }
            .padding(.top)
            .navigationTitle("Create")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .font(.system(size: 24))
                            .foregroundStyle(.white.opacity(0.6))
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .presentationDetents([.medium])
        .presentationDragIndicator(.visible)
    }

    let createOptions = [
        CreateOption(icon: "music.note.list", title: "Playlist", subtitle: "Create a playlist with songs"),
        CreateOption(icon: "person.2.fill",   title: "Collaborative Playlist", subtitle: "Create a playlist together with friends"),
        CreateOption(icon: "radio",           title: "Radio Station", subtitle: "Start a radio station from a song or artist"),
    ]
}

struct CreateOption {
    let icon: String
    let title: String
    let subtitle: String
}

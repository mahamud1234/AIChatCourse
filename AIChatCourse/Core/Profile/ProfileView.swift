//
//  ProfileView.swift
//  AIChatCourse
//
//  Created by Md Mahamudul Islam on 12/17/26.
//

import SwiftUI

struct ProfileView: View {

    @State private var showSettingsView: Bool = false
    @State private var showCreatedAvatarView: Bool = false
    @State private var currentUser: UserModel? = .mock
    @State private var myAvatars: [AvatarModel] = []
    @State private var isLoading: Bool = true

    var body: some View {
        NavigationStack {
            List {
                myInfoSection
                myAvatarSection

            }
            .navigationTitle("Profile")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    settingsButton
                }
            }
        }
        .sheet(isPresented: $showSettingsView) {
            SettingsView()
        }
        .fullScreenCover(isPresented: $showCreatedAvatarView) {
            Text("Hello")
        }
        .task {
            await loadData()
        }
    }

    private func loadData() async {
        try? await Task.sleep(for: .seconds(3))
        isLoading = false
        myAvatars =  []       //AvatarModel.mocks
    }

    private var myInfoSection: some View {
        Section {
            ZStack {
                Circle()
                    .fill(currentUser?.profileColor ?? .accent)
            }
            .frame(width: 100, height: 100)
            .frame(maxWidth: .infinity)
            .clearingListBackground()
        }
    }



    private var myAvatarSection: some View {
            Section {
                if myAvatars.isEmpty {
                    Group {
                        if isLoading {
                            ProgressView()
                        } else {
                            Text("click + to create your avatar")
                        }
                    }
                    .padding(50)
                    .frame(maxWidth: .infinity)
                    .font(.body)
                    .foregroundColor(.secondary)
                    .clearingListBackground()
                } else {
                    ForEach(myAvatars, id: \.self) { avatar in
                        CustomListCellView(
                            title: avatar.name,
                            subtitle: nil,
                            listImage: avatar.profileImageName
                        )
                        .clearingListBackground()
                        .onTapGesture {

                        }
                    }
                    .onDelete { indexSet in
                        onDeleteAvatar(indexSet: indexSet)
                    }
                }
            } header: {
                HStack(spacing: 0) {
                    Text("My Avatar")
                    Spacer()
                    Image(systemName: "plus.circle.fill")
                        .font(.title)
                        .foregroundStyle(.accent)
                        .onTapGesture {
                            onAvatarButtonPressed()
                        }
                }
            }
        }


    private var settingsButton: some View {

        Image(systemName: "gear")
            .font(.headline)
            .foregroundColor(.accentColor)
            .onTapGesture {
                onSettingsButtonPressed()
            }
    }

    private func onSettingsButtonPressed() {
        showSettingsView = true
    }

    private func onAvatarButtonPressed() {
        showCreatedAvatarView = true
    }

    private func onDeleteAvatar(indexSet: IndexSet) {
        guard let index = indexSet.first else { return }
        myAvatars.remove(at: index)
    }
}

#Preview {
    ProfileView()
        .environment(AppState())
}

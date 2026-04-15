//
//  DetailViewScreen.swift
//  BlossomMovie
//
//  Created by S Sulakshana on 2026-04-09.
//

import SwiftUI

struct DetailViewScreen: View {
    @Environment(\.dismiss) private var dismiss
    let title: TVShow
    
    var titleName: String {
        return (title.name ?? title.originalName) ?? ""
    }
    let viewModel = ViewModel()
    @Environment(\.modelContext) var modelContext
    
    var body: some View {
        GeometryReader{ geometry in
            switch viewModel.videoIdStatus {
            case .notSharted:
                EmptyView()
            case .fetching:
                ProgressView()
                    .frame(width: geometry.size.width, height: geometry.size.height)
            case .success:
                ScrollView {
                    LazyVStack(alignment: .leading){
                        YoutubePlayer(videoId: viewModel.videoId)
                            .aspectRatio(1.3, contentMode: .fit)
                        AsyncImage(url: URL(string: title.posterPath ?? "")){
                            image in
                            image.resizable()
                                .scaledToFit()
                        } placeholder: {
                            ProgressView()
                        }
                        .frame(width: geometry.size.width, height: geometry.size.height * 0.85)
                        
                        Text((title.name ?? title.originalName) ?? "")
                            .bold()
                            .font(.title2)
                            .padding(5)
                        
                        Text(title.overview ?? "")
                            .padding(5)
                        
                        HStack {
                            Spacer()
                            Button {
                                let saveTitle = title
                                saveTitle.title = titleName
                                modelContext.insert(saveTitle)
                                try? modelContext.save()
                                dismiss()
                            } label: {
                                Text(Constants.downloadString)
                                    .ghostButton()
                            }
                            Spacer()
                        }
                    }
                }
            case .failed(let underlyingError):
                Text(underlyingError.localizedDescription)
            }
        }
        .task {
            await viewModel.getVideoId(for: titleName)
        }
    }
}

#Preview {
    DetailViewScreen(title: TVShow.previewTitles[0])
}

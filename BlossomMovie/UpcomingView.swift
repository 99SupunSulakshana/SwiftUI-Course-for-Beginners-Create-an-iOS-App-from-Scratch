//
//  UpcomingView.swift
//  BlossomMovie
//
//  Created by S Sulakshana on 2026-04-12.
//

import SwiftUI

struct UpcomingView: View {
    let viewModel = ViewModel()
    var body: some View {
        GeometryReader { geo in
            switch viewModel.upcomingStatus {
            case .notSharted:
                EmptyView()
            case .fetching:
                ProgressView()
                    .frame(width: geo.size.width, height: geo.size.height)
            case .success:
                VerticalListView(titles: viewModel.upcomingMovies, canDelete: false)
            case .failed(let underlyingError):
                Text(underlyingError.localizedDescription)
            }
        }
        .task {
            await viewModel.getUpcomingMovies()
        }
    }
}

#Preview {
    UpcomingView()
}

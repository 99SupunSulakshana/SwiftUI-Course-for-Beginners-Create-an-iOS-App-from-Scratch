//
//  HorizontalListView.swift
//  BlossomMovie
//
//  Created by S Sulakshana on 2026-03-28.
//

import SwiftUI

struct HorizontalListView: View {
    
    let header : String
    var titles = [TVShow]()
    let onSelect: (TVShow) -> Void
    
    
    var body: some View {
        VStack(alignment: .leading) {
   
            Text(header)
                .font(.title).padding(10)
            ScrollView(.horizontal){
                LazyHStack{
                    ForEach(titles){title in
                        AsyncImage(url: URL(string: title.posterPath ?? "")){
                            image in
                            image.resizable()
                                .scaledToFit()
                                .clipShape(RoundedRectangle(cornerRadius: 10))
                        } placeholder: {
                            ProgressView()
                        }
                        .frame(width: 120, height: 200)
                        .onTapGesture {
                            onSelect(title)
                        }
                    }
                }
            }
            .frame(height: 250)
            .padding(10)
        }
    }
}

#Preview {
    HorizontalListView(header: Constants.trendingMovieString, titles: TVShow.previewTitles){ title in 
        
    }
}

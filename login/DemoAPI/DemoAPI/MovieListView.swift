//
//  MovieListView.swift
//  DemoAPI
//
//  Created by Likitha Lakshmi Prasanna Chadaram (V) on 22/09/26.
//

import Foundation
import SwiftUI
// MARK: - Models
struct MovieResponse: Codable {
    let page: Int
    let results: [Movie]
    let totalPages: Int
    let totalResults: Int

    enum CodingKeys: String, CodingKey {
        case page, results
        case totalPages = "total_pages"
        case totalResults = "total_results"
    }
}

struct Movie: Codable, Identifiable {
    let id: Int
    let title: String
    let overview: String
    let posterPath: String?
    let releaseDate: String?
    let voteAverage: Double

    enum CodingKeys: String, CodingKey {
        case id, title, overview
        case posterPath = "poster_path"
        case releaseDate = "release_date"
        case voteAverage = "vote_average"
    }
}

// MARK: - Errors
enum MovieError: Error {
    case invalidURL
    case invalidResponse
    case decodingFailed
}

// MARK: - Network Call
func fetchPopularMovies() async throws -> [Movie] {
    let apiKey = "62b6ec8c66d05f376681cbc53c5d7c38"
    guard let url = URL(string: "https://api.themoviedb.org/3/movie/popular?api_key=\(apiKey)&language=en-US&page=1") else {
        throw MovieError.invalidURL
    }

    var request = URLRequest(url: url)
    request.httpMethod = "GET"
    request.setValue("application/json", forHTTPHeaderField: "Content-Type")

    let (data, response) = try await URLSession.shared.data(for: request)

    guard let httpResponse = response as? HTTPURLResponse,
          (200...299).contains(httpResponse.statusCode) else {
        throw MovieError.invalidResponse
    }

    do {
        let decoded = try JSONDecoder().decode(MovieResponse.self, from: data)
        return decoded.results
    } catch {
        throw MovieError.decodingFailed
    }
}
struct MovieListView: View {
    @State private var movies: [Movie] = []

    var body: some View {
        List(movies) { movie in
            VStack(alignment: .leading) {
                Text(movie.title).font(.headline)
                Text("⭐️ \(movie.voteAverage, specifier: "%.1f")")
                    .font(.subheadline)
            }
        }
        .task {
            do {
                movies = try await fetchPopularMovies()
            } catch {
                print("Error fetching movies: \(error)")
            }
        }
    }
}

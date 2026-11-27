import Foundation

nonisolated enum HeroServiceError: LocalizedError {
    case badStatus(Int)
    case noData

    var errorDescription: String? {
        switch self {
        case .badStatus(let code): "The server responded with status \(code)."
        case .noData: "The server returned no data."
        }
    }
}

nonisolated struct HeroService {

    private let allHeroesURL = URL(
        string:
            "https://cdn.jsdelivr.net/gh/akabab/superhero-api@0.3.0/api/all.json"
    )!

    func fetchAllHeroes(
        completion: @escaping @Sendable (Result<[Hero], Error>) -> Void
    ) {
        let task = URLSession.shared.dataTask(with: allHeroesURL) {
            data,
            response,
            error in
            if let error {
                completion(.failure(error))
                return
            }

            if let http = response as? HTTPURLResponse,
                !(200...299).contains(http.statusCode)
            {
                completion(
                    .failure(HeroServiceError.badStatus(http.statusCode))
                )
                return
            }
            guard let data else {
                completion(.failure(HeroServiceError.noData))
                return
            }

            do {
                let heroes = try JSONDecoder().decode([Hero].self, from: data)
                completion(.success(heroes))
            } catch {
                completion(.failure(error))
            }
        }
        task.resume()
    }
}

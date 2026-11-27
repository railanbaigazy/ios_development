import UIKit

nonisolated final class ImageLoader: @unchecked Sendable {

    static let shared = ImageLoader()

    private let cache = NSCache<NSURL, UIImage>()

    private init() {}

    func loadImage(
        from url: URL,
        completion: @escaping @MainActor @Sendable (UIImage?) -> Void
    ) {
        if let cached = cache.object(forKey: url as NSURL) {
            DispatchQueue.main.async { completion(cached) }
            return
        }

        URLSession.shared.dataTask(with: url) { data, _, _ in
            let image = data.flatMap { UIImage(data: $0) }

            if let image {
                self.cache.setObject(image, forKey: url as NSURL)
            }

            DispatchQueue.main.async { completion(image) }
        }.resume()
    }
}

//
//  ImageKitUploader.swift
//  Familyapp
//
//  Created by 苏婷婷 on 2025/4/13.
//
import Foundation
import SwiftUI

struct ImageKitUploader {
    static func upload(imageData: Data, fileName: String = UUID().uuidString, completion: @escaping (Result<String, any Error>) -> Void) {
        let boundary = "Boundary-\(UUID().uuidString)"
        var request = URLRequest(url: URL(string: "https://upload.imagekit.io/api/v1/files/upload")!)
        request.httpMethod = "POST"
        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")

        // 🔑 替换成你自己的 ImageKit public key
        let publicKey = "your_public_api_key"

        let formData = NSMutableData()

        // Form Data for Image
        formData.append("--\(boundary)\r\n".data(using: .utf8)!)
        formData.append("Content-Disposition: form-data; name=\"file\"; filename=\"\(fileName).jpg\"\r\n".data(using: .utf8)!)
        formData.append("Content-Type: image/jpeg\r\n\r\n".data(using: .utf8)!)
        formData.append(imageData)
        formData.append("\r\n".data(using: .utf8)!)

        // Form Data for fileName
        formData.append("--\(boundary)\r\n".data(using: .utf8)!)
        formData.append("Content-Disposition: form-data; name=\"fileName\"\r\n\r\n".data(using: .utf8)!)
        formData.append("\(fileName).jpg\r\n".data(using: .utf8)!)

        // Form Data for publicKey
        formData.append("--\(boundary)\r\n".data(using: .utf8)!)
        formData.append("Content-Disposition: form-data; name=\"publicKey\"\r\n\r\n".data(using: .utf8)!)
        formData.append("\(publicKey)\r\n".data(using: .utf8)!)

        // End boundary
        formData.append("--\(boundary)--\r\n".data(using: .utf8)!)

        request.httpBody = formData as Data

        // Perform the network request
        URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }

            guard let data = data,
                  let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
                  let url = json["url"] as? String else {
                completion(.failure(NSError(domain: "imagekit", code: -2)))
                return
            }

            completion(.success(url))
        }.resume()
    }
}

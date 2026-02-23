//
//  QuizManager.swift
//  iQuiz
//
//  Created by Anthony Soeung on 2/23/26.
//


import Foundation

class QuizManager {
    static let shared = QuizManager()
    var quizzes: [QuizTopic] = []
    
    let defaultURL = "http://tednewardsandbox.site44.com/questions.json"
    
    func fetchQuizzes(from urlString: String?, completion: @escaping (Bool) -> Void) {
        let finalURLString = urlString ?? UserDefaults.standard.string(forKey: "quiz_url") ?? defaultURL
        
        guard let url = URL(string: finalURLString) else {
            completion(false)
            return
        }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            if let data = data {
                do {
                    let decoder = JSONDecoder()
                    self.quizzes = try decoder.decode([QuizTopic].self, from: data)
                    completion(true)
                } catch {
                    print("JSON Error: \(error)")
                    completion(false)
                }
            } else {
                completion(false)
            }
        }.resume()
    }
}
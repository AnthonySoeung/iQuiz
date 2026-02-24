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
                self.saveToLocalDisk(data);
                
                do {
                    let decodedQuizzes = try JSONDecoder().decode([QuizTopic].self, from: data);
                    self.quizzes = decodedQuizzes;
                    completion(true);
                } catch {
                    print("JSON Decoding Error: \(error)");
                    completion(false);
                }
            } else {
                let success = self.loadFromLocalDisk();
                completion(success);
            }
        }.resume();
    }
    
    private var localFileURL: URL {
        let paths = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)
        return paths[0].appendingPathComponent("quizzes.json")
    }

    func saveToLocalDisk(_ data: Data) {
        try? data.write(to: localFileURL)
    }

    func loadFromLocalDisk() -> Bool {
        guard let data = try? Data(contentsOf: localFileURL) else { return false }
        do {
            self.quizzes = try JSONDecoder().decode([QuizTopic].self, from: data)
            return true
        } catch {
            return false
        }
    }
}

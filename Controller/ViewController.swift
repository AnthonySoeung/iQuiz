//
//  ViewController.swift
//  iQuiz
//
//  Created by Anthony Soeung on 2/16/26.
//

import UIKit

class ViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {

    @IBOutlet weak var tableView: UITableView!
    
    private let refreshControl = UIRefreshControl()

        override func viewDidLoad() {
            super.viewDidLoad();
            tableView.dataSource = self;
            tableView.delegate = self;
            
            // extra credit's pull to refresh
            refreshControl.addTarget(self, action: #selector(refreshQuizData(_:)), for: .valueChanged);
            tableView.refreshControl = refreshControl;
            
            loadData();
        }

        @objc private func refreshQuizData(_ sender: Any) {
            loadData()
        }

        func loadData() {
            QuizManager.shared.fetchQuizzes(from: nil) { success in
                DispatchQueue.main.async {
                    self.refreshControl.endRefreshing()
                    if success {
                        self.tableView.reloadData()
                    } else {
                        self.showNetworkError()
                    }
                }
            }
        }

        func showNetworkError() {
            let alert = UIAlertController(title: "Network Error", message: "Could not download quiz data. Please check your connection.", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            self.present(alert, animated: true)
        }

        func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
            return QuizManager.shared.quizzes.count
        }

        func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            let cell = tableView.dequeueReusableCell(withIdentifier: "QuizCell", for: indexPath)
            let quiz = QuizManager.shared.quizzes[indexPath.row]
            cell.textLabel?.text = quiz.title
            cell.detailTextLabel?.text = quiz.desc
            cell.imageView?.image = UIImage(systemName: "questionmark.circle")
            return cell
        }
        
        override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
            if segue.identifier == "showQuestion" {
                if let destination = segue.destination as? QuestionViewController,
                   let indexPath = tableView.indexPathForSelectedRow {
                    destination.quiz = QuizManager.shared.quizzes[indexPath.row]
                }
            }
        }
    @IBAction func settingsTapped(_ sender: Any) {
        let alert = UIAlertController(title: "Settings", message: "Update Quiz Source URL", preferredStyle: .alert)
        
        alert.addTextField { (textField) in
            textField.text = UserDefaults.standard.string(forKey: "quiz_url") ?? QuizManager.shared.defaultURL
        }
        
        let checkAction = UIAlertAction(title: "Check Now", style: .default) { _ in
            let newURL = alert.textFields![0].text
            UserDefaults.standard.set(newURL, forKey: "quiz_url")
            self.loadData()
        }
        
        alert.addAction(checkAction)
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        self.present(alert, animated: true)
        }
    }

//
//  ViewController.swift
//  iQuiz
//
//  Created by Anthony Soeung on 2/16/26.
//

import UIKit

class ViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {

    @IBOutlet weak var tableView: UITableView!
    
    let quizzes = QuizRepository.data;

    override func viewDidLoad() {
        super.viewDidLoad();
        tableView.dataSource = self;
        tableView.delegate = self;
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return quizzes.count;
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "QuizCell", for: indexPath);
        let quiz = quizzes[indexPath.row]
        
        cell.textLabel?.text = quiz.title;
        cell.detailTextLabel?.text = quiz.description;
        cell.imageView?.image = UIImage(systemName: quiz.iconName);
        
        return cell
    }

    @IBAction func settingsTapped(_ sender: Any) {
        let alert = UIAlertController(title: "Settings", message: "Settings go here", preferredStyle: .alert);
        alert.addAction(UIAlertAction(title: "OK", style: .default));
        self.present(alert, animated: true);
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showQuestion" {
            if let destination = segue.destination as? QuestionViewController,
               let indexPath = tableView.indexPathForSelectedRow {
                destination.quiz = QuizRepository.data[indexPath.row];
            }
        }
    }
}


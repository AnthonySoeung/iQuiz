//
//  QuestionViewController.swift
//  iQuiz
//
//  Created by Anthony Soeung on 2/22/26.
//

import UIKit

class QuestionViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {
    @IBOutlet weak var questionLabel: UILabel!
    
    @IBOutlet weak var submitButton: UIButton!
    @IBOutlet weak var answerTable: UITableView!

    var quiz: QuizTopic?;
    var currentQuestionIndex = 0;
    var selectedAnswerIndex: Int?;
    var score = 0;

        override func viewDidLoad() {
            super.viewDidLoad();
            
            answerTable.dataSource = self;
            answerTable.delegate = self;
            submitButton.isEnabled = false;
            
            loadQuestion();
        }
        
        func loadQuestion() {
            if let question = quiz?.questions[currentQuestionIndex] {
                questionLabel.text = question.text;
                answerTable.reloadData();
            }
        }


    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return quiz?.questions[currentQuestionIndex].answers.count ?? 0;
        }

        func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            let cell = tableView.dequeueReusableCell(withIdentifier: "AnswerCell", for: indexPath);
            cell.textLabel?.text = quiz?.questions[currentQuestionIndex].answers[indexPath.row];
            return cell;
        }

        func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
            selectedAnswerIndex = indexPath.row;
            submitButton.isEnabled = true;
        }
    @IBAction func submitTapped(_ sender: Any) {
        performSegue(withIdentifier: "showAnswer", sender: self);
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showAnswer" {
            if let dest = segue.destination as? AnswerViewController,
               let question = quiz?.questions[currentQuestionIndex] {
                
                dest.questionText = question.text;
                dest.correctAnswer = question.answers[question.correctAnswerIndex];
                
                let userIsCorrect = (selectedAnswerIndex == question.correctAnswerIndex);
                dest.isCorrect = userIsCorrect;
                dest.quiz = quiz;
                dest.currentQuestionIndex = currentQuestionIndex;
                
            
                if userIsCorrect {
                    dest.currentScore = score + 1;
                } else {
                    dest.currentScore = score;
                }
            }
        }
    }
}

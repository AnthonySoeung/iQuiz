//
//  AnswerViewController.swift
//  iQuiz
//
//  Created by Anthony Soeung on 2/22/26.
//


import UIKit

class AnswerViewController: UIViewController {
    @IBOutlet weak var questionLabel: UILabel!
    @IBOutlet weak var correctLabel: UILabel!
    @IBOutlet weak var resultLabel: UILabel!
    
    var questionText: String?;
    var correctAnswer: String?;
    var isCorrect: Bool = false;
    var currentScore: Int = 0;
    var currentQuestionIndex: Int = 0;
    var quiz: QuizTopic?;

    override func viewDidLoad() {
        super.viewDidLoad();
        questionLabel.text = questionText;
        correctLabel.text = "Correct Answer: \(correctAnswer ?? "")";
        resultLabel.text = isCorrect ? "You got it right!" : "Sorry, that's wrong.";
    }

    @IBAction func nextTapped(_ sender: Any) {
        let nextIndex = currentQuestionIndex + 1;
        
        if nextIndex < (quiz?.questions.count ?? 0) {
            if let nav = navigationController {
                if let questionVC = nav.viewControllers.first(where: { $0 is QuestionViewController }) as? QuestionViewController {
                    questionVC.currentQuestionIndex = nextIndex;
                    questionVC.score = currentScore;
                    questionVC.selectedAnswerIndex = nil;
                    nav.popToViewController(questionVC, animated: true);
                    questionVC.loadQuestion();
                }
            }
        } else {
            performSegue(withIdentifier: "showFinished", sender: self);
        }
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showFinished" {
            if let dest = segue.destination as? FinishedViewController {
                dest.finalScore = currentScore;
                dest.totalQuestions = quiz?.questions.count ?? 0;
            }
        }
    }
}

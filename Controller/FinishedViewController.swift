//
//  FinishedViewController.swift
//  iQuiz
//
//  Created by Anthony Soeung on 2/22/26.
//


import UIKit

class FinishedViewController: UIViewController {
    @IBOutlet weak var scoreLabel: UILabel!
    @IBOutlet weak var messageLabel: UILabel!
    
    var finalScore: Int = 0;
    var totalQuestions: Int = 0;

    override func viewDidLoad() {
        super.viewDidLoad();
        
        scoreLabel.text = "You got \(finalScore) out of \(totalQuestions) correct!";
        let percentage = Double(finalScore) / Double(totalQuestions);
        if percentage == 1.0 {
            messageLabel.text = "Perfect!";
        } else if percentage >= 0.5 {
            messageLabel.text = "Almost!";
        } else {
            messageLabel.text = "Better luck next time!";
        }
    }

    @IBAction func backToStartTapped(_ sender: Any) {
        self.navigationController?.popToRootViewController(animated: true);
    }
}

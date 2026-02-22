//
//  QuizTopic.swift
//  iQuiz
//
//  Created by Anthony Soeung on 2/18/26.
//


import UIKit


struct Question {
    let text: String;
    let answers: [String];
    let correctAnswerIndex: Int;
}

struct QuizTopic {
    let title: String;
    let description: String;
    let iconName: String;
    let questions: [Question];
}



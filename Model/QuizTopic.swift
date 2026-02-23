//
//  QuizTopic.swift
//  iQuiz
//
//  Created by Anthony Soeung on 2/18/26.
//


import UIKit
import Foundation

struct Question: Codable {
    let text: String;
    let answers: [String];
    let answer: String;
    
    var correctAnswerIndex: Int {
        return (Int(answer) ?? 1) - 1;
    }
}

struct QuizTopic: Codable {
    let title: String;
    let desc: String;
    let questions: [Question];
}



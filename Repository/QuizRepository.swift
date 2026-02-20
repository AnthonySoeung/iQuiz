//
//  QuizRepository.swift
//  iQuiz
//
//  Created by Anthony Soeung on 2/18/26.
//


import Foundation

struct QuizRepository {
    static let data = [
        QuizTopic(title: "Mathematics", description: "Numbers, equations, and logic.", iconName: "function"),
        QuizTopic(title: "Marvel Super Heroes", description: "Avengers and comic lore.", iconName: "shield"),
        QuizTopic(title: "Science", description: "Biology, Chemistry, and Physics.", iconName: "atom")
    ];
}

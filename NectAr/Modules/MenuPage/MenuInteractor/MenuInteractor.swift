//
//  MenuInteractor.swift
//  NectAr
//
//  Created by Putri Aziza Mufva on 28/08/26.
//

import Foundation

final class MenuInteractor {
    private let quizUnlockService: QuizUnlockService

    init(quizUnlockService: QuizUnlockService) {
        self.quizUnlockService = quizUnlockService
    }

    func fetchStories() -> [Story] {
        return StoryCatalog.released
    }

    func isQuizUnlocked(for storyID: Story.ID) -> Bool {
        return quizUnlockService.isUnlocked(storyID)
    }
}

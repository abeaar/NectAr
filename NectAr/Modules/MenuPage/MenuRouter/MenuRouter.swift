//
//  MenuRouter.swift
//  NectAr
//
//  Created by Putri Aziza Mufva on 02/09/26.
//

import SwiftUI

final class MenuRouter {
    private let onStart: (Story.ID) -> Void
    private let onQuiz: () -> Void

    init(onStart: @escaping (Story.ID) -> Void, onQuiz: @escaping () -> Void) {
        self.onStart = onStart
        self.onQuiz = onQuiz
    }

    func navStory(id: Story.ID) {
        onStart(id)
    }

    func navQuiz() {
        onQuiz()
    }

    static func createModule(
        quizUnlockService: QuizUnlockService,
        onStart: @escaping (Story.ID) -> Void,
        onQuiz: @escaping () -> Void
    ) -> MenuView {
        let router = MenuRouter(onStart: onStart, onQuiz: onQuiz)
        let interactor = MenuInteractor(quizUnlockService: quizUnlockService)
        return MenuView(presenter: MenuPresenter(interactor: interactor, router: router))
    }
}

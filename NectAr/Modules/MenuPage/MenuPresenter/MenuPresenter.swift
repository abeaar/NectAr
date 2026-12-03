//
//  MenuPresenter.swift
//  NectAr
//
//  Created by Putri Aziza Mufva on 28/08/26.
//

import Foundation
import SwiftUI

/// Shared by `MenuView` and every `ExpandableCard`, so they all agree on which
/// card is active and which one is expanded.
@Observable
final class MenuPresenter {
    private let interactor: MenuInteractor
    private let router: MenuRouter
    private let sound = SoundViewModel()

    let stories: [Story]
    var activeStoryID: Story.ID?
    private(set) var expandedStoryID: Story.ID?

    init(interactor: MenuInteractor, router: MenuRouter) {
        self.interactor = interactor
        self.router = router
        stories = interactor.fetchStories()
    }

    func selectFirstStoryIfNeeded() {
        if activeStoryID == nil {
            activeStoryID = stories.first?.id
        }
    }

    func isActive(_ storyID: Story.ID) -> Bool {
        activeStoryID == storyID
    }

    func isExpanded(_ storyID: Story.ID) -> Bool {
        expandedStoryID == storyID
    }

    func isQuizUnlocked(for storyID: Story.ID) -> Bool {
        interactor.isQuizUnlocked(for: storyID)
    }

    func activeStoryChanged() {
        sound.play("CardBubble.mp3")
        withAnimation(.easeInOut(duration: 0.3)) {
            expandedStoryID = nil
        }
    }

    func expandCard(id: Story.ID) {
        guard isActive(id), !isExpanded(id) else { return }
        sound.play("bubble.mp3")
        withAnimation(Theme.easeOutBack) {
            expandedStoryID = id
        }
    }

    func collapseCard() {
        withAnimation(Theme.easeInBack) {
            expandedStoryID = nil
        }
    }

    func playStory(id: Story.ID) {
        sound.play("bubble.mp3")
        router.navStory(id: id)
    }

    func openQuiz() {
        router.navQuiz()
    }
}

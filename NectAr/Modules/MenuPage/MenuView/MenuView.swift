//
//  MenuView.swift
//  NectAr
//
//  Created by Putri Aziza Mufva on 10/08/26.
//

import SwiftUI

struct MenuView: View {
    
    @State private var presenter: MenuPresenter

    private let cardWidth: CGFloat = 500

    init(presenter: MenuPresenter) {
        _presenter = State(initialValue: presenter)
    }

    var body: some View {
        ZStack {
            Theme.cream.ignoresSafeArea()

            Image("Honeycomb")
                .resizable()
                .ignoresSafeArea()

            Image("MenuPageBG")
                .resizable()
                .ignoresSafeArea()

            GeometryReader { geometry in
                let horizontalPadding = (geometry.size.width - cardWidth) / 2

                ZStack {
                    
                    VStack (spacing: 110) {
                        // carousel
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: -50) {
                                ForEach(presenter.stories) { story in
                                    
                                    ExpandableCard(
                                        story: story,
                                        presenter: presenter
                                    )
                                    .frame(width: cardWidth)
                                    .scrollTransition(axis: .horizontal) { content, phase in
                                        content
                                            .scaleEffect(phase.isIdentity ? 1.0 : 0.5)
                                    }
                                    .zIndex(presenter.isExpanded(story.id) ? 2 : (presenter.isActive(story.id) ? 1 : 0))
                                }
                            }
                            .scrollTargetLayout()
                        }
                        .frame(height: 500)
                        .scrollClipDisabled()
                        .safeAreaPadding(.horizontal, horizontalPadding)
                        .scrollTargetBehavior(.viewAligned)
                        .scrollPosition(id: $presenter.activeStoryID)
                        .onChange(of: presenter.activeStoryID) { oldValue, newValue in
                            guard oldValue != newValue else { return }
                            presenter.activeStoryChanged()
                        }
                        .padding(.top, 85)
                        
                        HStack(spacing: 12) {
                            ForEach(presenter.stories.count > 1 ? presenter.stories : []) { story in
                                Circle()
                                    .fill(presenter.isActive(story.id) ? Theme.brown : Theme.brown.opacity(0.3))
                                    .frame(width: 12, height: 12)
                                    .animation(.easeInOut, value: presenter.activeStoryID)
                            }
                        }
                        .onAppear {
                            presenter.selectFirstStoryIfNeeded()
                        }
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
            }
        }
    }
}

#Preview {
    MenuRouter.createModule(
        quizUnlockService: QuizUnlockService(),
        onStart: { _ in },
        onQuiz: {}
    )
}

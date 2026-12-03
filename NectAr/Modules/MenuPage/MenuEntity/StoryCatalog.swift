//
//  StoryCatalog.swift
//  NectAr
//
//  Created by abr on 01/08/26.
//

import Foundation

enum StoryCatalog {
    /// Stories whose AR scene matches their description.
    private static let releasedIDs: Set<Story.ID> = ["wifi"]

    /// The stories shown in the menu.
    static var released: [Story] {
        all.filter { releasedIDs.contains($0.id) }
    }

    static let all: [Story] = [
        Story(id: "wifi", title: "Wifi", icon: "StoryCard-1", description: "Ever wonder how a text message from a phone reaches a laptop without any wires? It’s all thanks to Wi-Fi! \n\nJump in to see the invisible data packages flying around your own room!"),
        Story(id: "streaming", title: "Streaming YouTube", icon: "StoryCard-2", description: "Watching videos online feels easy, even when they come from faraway places. That instant magic is powered by streaming! \n\nExplore how millions of data frames zoom straight to your screen in real time."),
        Story(id: "iot", title: "Internet of Things", icon: "StoryCard-1", description: "Your living room light turns on the moment you walk through the front door, no switches touched. Explore the Internet of Things (IoT)! \n\nDiscover the hidden wireless network connecting the gadgets around you"),
        Story(id: "game", title: "Gaming", icon: "StoryCard-2", description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut."),
        Story(id: "browsing", title: "Browsing the web", icon: "StoryCard-1", description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut.")
    ]
}

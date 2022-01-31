# Matinee

I missed a film because I saved the title but forgot which showing I meant. I wanted to bookmark a time and send it to a friend.

<img src="Docs/Matinee.png" width="285" alt="Saturday listings with five showings and four illustrated posters">

Bookmark **Signal Point** at 13:30, then search for **Pear Season**. The earlier film disappears from the list but you still see a warning. It ends at 15:14, so you'd miss the start of the 14:30 showing.

My first instinct was to check the filtered list for clashes. That would miss this exact case. The [view model](App/CinemaViewModel.swift) uses the whole program to check times. A Combine pipeline takes care of the visible rows. Try saving just the 20:00 showing of Signal Point and checking **Saved**.

I tried the UIKit bridge in both directions. A [hosting controller](App/AppDelegate.swift) puts SwiftUI inside a navigation controller. Tap a time to open the [system share sheet](App/InvitationSheet.swift) from SwiftUI. You can cancel without sending anything.

The cinema and films are made up. Bookmarks last for one session and the overlap check allows back-to-back films with no break.

## Run it

Open [Matinee.xcodeproj](Matinee.xcodeproj) and select an iPhone simulator. Press ⌘R to run or ⌘U to run the tests. No external packages.

The January 2022 target is Xcode 13.2, Swift 5.5.2, iOS 15.2 SDK and iOS 15 or later. I ran the tests and took the screenshot with Xcode 26.3 on an iPhone 15 Pro simulator running iOS 18.6.

Reconstructed exercise. Author dates and times follow a reconstructed study schedule. Committer dates record the rebuild.

//
//  BookSearchApp.swift
//  BookSearch
//
//  Created by rahul v on 11/11/26.
//

import SwiftUI

import FirebaseCore
import FirebaseAuth

/* NOTES FOR FINAL PROJECT
    1- How are quotes split? quotes should be grouped with the book they belong to and uncategorized quotes are all on the quotes page
    2- providing a value in the title field of a quote should automatically group it with the book it belongs to - if the book is on your bookshelf
    3- Detail View - all the relevant fields for your book should draw metadata from GB api
    4- you should be able to provide your own rating for each book
    5- Notes should also belong to each book - should it have its own dedicated, centralized page where you can store uncategorized notes
    6- wishlist with barcode scanner?
    7- userBook must be different than a standard book object
 
 Features to add -
    * launch screen
    * bookshelf home page /////
    * notes page /////
    * wishlist /////
    * firebase connectivity?
 
 FIXES:
 Edit can permanently delete a quote if the user leaves without saving. Delete also happens immediately without confirmation or an undo option. 
 */




class AppDelegate: NSObject, UIApplicationDelegate {
    func application(_ application: UIApplication,
                   didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
    FirebaseApp.configure()
    return true
  }
}


@main
struct BookSearchApp: App {
    
// -------------------- copied from firebase --------------------
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    
    @StateObject var books = BooksViewModel()
    @StateObject var authvm = AuthViewModel()
    @StateObject var wishlist = WishlistViewModel()
    @StateObject var shelf = ShelfViewModel()
    @StateObject var notes = NoteViewModel()
    
    var body: some Scene {
        WindowGroup {
            Group {
                if authvm.isLoggedIn {
                    ShelfView()
                        .environmentObject(books)
                        .environmentObject(authvm)
                        .environmentObject(wishlist)
                        .environmentObject(shelf)
                        .environmentObject(notes)
                } else {
                    LoginView()
                        .environmentObject(authvm)
                }
            }
            .onChange(of: authvm.currentUserId) {_, _ in
                    reloadAllUserData()
            }
            .onAppear {
                reloadAllUserData()
            }
            
        }
    }
    
    private func reloadAllUserData() {
        shelf.loadMyBooks()
        wishlist.loadWishlist()
        notes.loadNotes()
    }
}

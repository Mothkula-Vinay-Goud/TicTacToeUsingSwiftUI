//
//  loginScreen.swift
//  TICTACTOE
//
//  Created by Vinay Goud Mothkula on 3/7/26.
//

import SwiftUI

struct loginScreen: View {
    @State var userNameOne: String = ""
    @State var userNameTwo: String = ""
    
    var body: some View {
        NavigationStack{
            
            TextField("Enter Your Name", text: $userNameOne)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                
                .padding(10)
            TextField("Enter Friend's Name", text: $userNameTwo)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding(10)
                
            
            NavigationLink("Play Game"){
                ContentView(userNameOne: userNameOne, userNameTwo: userNameTwo )
            }
            
            .navigationTitle(Text("Tic Tac Toe"))
            Spacer()
            
            
        }
        
        
            
    }
}

#Preview {
    loginScreen()
}

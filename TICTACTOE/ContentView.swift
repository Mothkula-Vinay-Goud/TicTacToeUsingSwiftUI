//
//  ContentView.swift
//  TICTACTOE
//
//  Created by Vinay Goud Mothkula on 3/6/26.
//

import SwiftUI
import Foundation

struct ContentView: View {
    @State var arr = Array(repeating: Array(repeating: "-", count: 3), count: 3)
    @State var turn : Bool = true
    @State private var showAlert = false
    @State var userNameOne : String
    @State var userNameTwo: String
    var body: some View {
        Text("Tic Tac Toe")
            .font(.largeTitle)
            .baselineOffset(-100)
        Spacer()
        Text("Turn : \(turn ? "\(userNameOne)(X)" : "\(userNameTwo)(O)")")
            .font(.title)
            .baselineOffset(20)
            .onTapGesture {
                turn.toggle()
                reset()
            
            }
        VStack(alignment: .center) {
            
            ForEach(0..<arr.count, id: \.self){ i in
                HStack(alignment: .center){
                    Spacer()
                        ForEach(0..<arr[i].count, id:\.self){j in
                            Text(arr[i][j])
                                .font(.system(size: 100))
                                .foregroundColor(.blue)
                                .onTapGesture {apGesture in
                                    toggle(i,j)
                                }
                            Spacer()
                        }
                    }
                 }
            }
        Spacer()
        .alert("\(turn ? userNameTwo : userNameOne) wins!", isPresented: $showAlert) {
            Button("OK", role: .cancel) {
                reset()
            }
        }
        
        }
    func reset(){
        arr = Array(repeating: Array(repeating: "-", count: 3), count: 3)
        showAlert = false
    }
        
        
    func checkWin(_ row: Int, _ col: Int) -> Bool{
        let str = turn ? "X" : "O"
        if arr[row][col] == str{
            if arr[row][0] == str && arr[row][1] == str && arr[row][2] == str{
                return true
            }
            if arr[0][col] == str && arr[1][col] == str && arr[2][col] == str{
                return true
            }
        }
        if (arr[0][0] == str && arr[1][1] == str && arr[2][2] == str) || (arr[0][2] == str && arr[1][1] == str && arr[2][0] == str){
            return true
        }
        return false
    }
    
    func toggle(_ row: Int, _ col: Int){
        if arr[row][col] == "-"{
            if turn {
                arr[row][col] = "X"
                if checkWin(row, col){
                    showAlert = true
                    print("X wins")
                }
                turn = false
            }else{
                arr[row][col] = "O"
                if checkWin(row, col){
                    showAlert = true
                    print("O wins")
                }
                turn = true
            }
        }
        
        
        
    }
}

#Preview {
    ContentView(userNameOne: "Vinay", userNameTwo: "Tarani")
}

//
//  ContentView.swift
//  SwiftDSAPractice
//
//  Created by Vijay Anand on 25/12/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Text("DSA Practice")
                .font(.title)
            
            Button("Run Two Pointer problems") {
                let result = twoSumWithTwoPointer([2, 7, 11, 15], 26)
                print("\(result)")
                let isValid = isValidPalindrome("mad    aM")
                print("\(isValid)")
                let compress = compressString("leed")
                print("\(compress)")
                let reversed = reverseStr("aa9bcc")
                print("\(reversed)")
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}

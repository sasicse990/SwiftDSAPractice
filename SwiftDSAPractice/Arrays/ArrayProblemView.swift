//
//  ArrayProblemView.swift
//  SwiftDSAPractice
//
//  Created by Vijay Anand on 25/12/26.
//
import Foundation
import SwiftUI

struct ArrayProblemView: View {
    
    var body: some View {
        VStack {
            Text("Array DSA problems")
                .font(.title)
                .padding()
            
            Button("Run solution") {
                print("Your solutions:")
                
            }
        }
    }
}

#Preview {
    ArrayProblemView()
}

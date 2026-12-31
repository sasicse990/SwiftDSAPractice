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
                //print("Your solutions: \(leftTriangle(3))")
                //print("Your solutions: \(trianglePattern(3))")
                //dimondPattern(3)
                //square(3)
                //rightTriangle(3)
                let isPrime = calculateFib(17)
                print("\(isPrime)")
                
            }
        }
    }
}

#Preview {
    ArrayProblemView()
}

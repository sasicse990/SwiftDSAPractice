//
//  ArrayProblems.swift
//  SwiftDSAPractice
//
//  Created by Vijay Anand on 25/12/26.
//

import Foundation

/*
 1    Find Maximum Number
 2    Find Minimum Number
 3    Find Second Largest Number
 
 */


// Lets practice Find Maximum Number

func findMaximumNumber(_ input: [Int]) -> Int? {
    
    guard !input.isEmpty else {return nil}

    var max = input[0]
    
    for number in 1..<input.count {
        
        if max < input[number] {
            max = input[number]
        }
    }
    
    return max
}

// Lets practice Find Minimum Number

func findMinimumNumber(_ input: [Int]) -> Int? {
    guard !input.isEmpty else {return nil}

    var min = input[0]
    
    for number in 1..<input.count {
        
        if input[number] < min {
            min = input[number]
        }
    }
    
    return min
}


// Lets practice Find Second Largest Number

func findSecondLargestNumber(_ input: [Int]) -> Int? {
    
    guard !input.isEmpty else {return nil}

    var largest: Int?
    var secondLargest: Int?
    
    for number in input {
        if largest == nil || number > largest! {
            secondLargest = largest
            largest = number
        } else if number < largest! && (secondLargest == nil || number > secondLargest!) {
            secondLargest = number
        }
    }
    
    return secondLargest
}

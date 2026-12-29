//
//  HashMapSet.swift
//  SwiftDSAPractice
//
//  Created by Vijay Anand on 29/12/26.
//

import Foundation

// Problem: Two Sum    Hash Map


func twoSumHashMap(_ input: [Int], _ target: Int) -> [Int] {
    
    var map: [Int: Int] = [:]
    
    for (index, number) in input.enumerated() {
        let complement = target - number
        
        if let previousIndex = map[complement] {
            return [previousIndex, index]
        }
        
        map[number] = index
    }
    
    return []
}

// Problem: Valid Anagram    Hash Map

func isValidAnagram(_ s: String, _ t: String) -> Bool {
        
    if s.count != t.count {
        return false
    }
    
    var frequency: [Character: Int] = [:]
        
    for char in s {
        frequency[char, default: 0] += 1
    }
    
    for char in t {
        frequency[char, default: 0] -= 1
        
        if frequency[char, default: 0] < 0 {
            return false
        }
    }
    
    return true
}


// out of syllabus that print * with shape

func leftTriangle(_ rows: Int) {
    
    for i in 1...rows {
        
        for j in 1...i {
            print("*", terminator: " ")
        }
        
        print()
    }
}

func rightTriangle(_ rows: Int) {
    
    for i in 1...rows {
        
        // Spaces
        for _ in 0..<(rows-i) {
            print(" ", terminator: " ")
        }
        
        // Stars
        for _ in 0..<i {
            print("*", terminator: " ")
        }
        
        
        print()
    }
}


func square(_ rows: Int) {
    
    for i in 1...rows {
        
        for j in 1...rows {
            print("*", terminator: " ")
        }
        
        print()
    }
}

func trianglePattern(_ rows: Int) {
    
    for i in 1...rows {
        for _ in stride(from: 0, to: rows-i, by: 1) {
            print(" ", terminator: " ")
        }
        
        for _ in 1...(2*i-1) {
            print("*", terminator: " ")
        }
        print()
    }
}

func dimondPattern(_ rows: Int) {
    
    for i in 1...rows {
        for _ in stride(from: 0, to: rows-i, by: 1) {
            print(" ", terminator: " ")
        }
        
        for _ in 1...(2*i-1) {
            print("*", terminator: " ")
        }
        print()
    }
    
    for i in stride(from: rows-1, through: 1, by: -1) {
        for _ in stride(from: 0, to: rows-i, by: 1) {
            print(" ", terminator: " ")
        }
        
        for _ in 1...(2*i-1) {
            print("*", terminator: " ")
        }
        print()
    }
}

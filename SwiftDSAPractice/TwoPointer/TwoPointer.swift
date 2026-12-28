//
//  TwoSum.swift
//  SwiftDSAPractice
//
//  Created by Vijay Anand on 25/12/26.
//

import Foundation

// Two pointer problems


func twoSum(_ numbers: [Int],_ target: Int) -> [Int] {

    var map: [Int: Int] = [:]
    for (index, number) in numbers.enumerated() {
        let complemenry = target - number
        if let previousIndex = map[complemenry] {
            return [previousIndex, index]
        }
        map[number] = index
        
    }
    return []
}


// efficiant while given array already sorted space complexity : O(1)

func twoSumWithTwoPointer(_ numbers: [Int],_ target: Int) -> [Int] {

    var left = 0
    var right = numbers.count - 1
    
    while left < right {
        let sum = numbers[left] + numbers[right]
        if sum == target {
            return [left, right]
        } else if sum > target {
            right -= 1
        } else {
            left += 1
        }
    }
    
    return []
}

// madam

func isValidPalindrome(_ input: String) -> Bool {
    
    let char = Array(input.lowercased().filter({ char in
        char.isLetter || char.isNumber && char != " "
    }))
    
    var left = 0
    var right = char.count - 1
    
    while left < right {
        if char[right] != char[left] {
            return false
        }
        
        left += 1
        right -= 1
    }
    
    return true
}

// aaabcca -> a3b1c2a1

func compressString(_ input: String) -> String {
    let char = Array(input)
    var result = ""
    var count = 1
    guard !char.isEmpty else {
        return result
    }
    for index in 1...char.count - 1 {
        if char[index - 1] == char[index] {
            count += 1
        } else {
            result += "\(char[index - 1])\(count)"
            count = 1
        }
    }
    
    result += "\(char[char.count - 1])\(count)"
    
    return result
}

// reverse string

func reverseStr(_ input: String) -> String {
    var char = Array(input)
    
    guard !char.isEmpty else {
        return ""
    }
    
    var left = 0
    var right = char.count - 1
    
    while left < right {
        //char.swapAt(left, right)
        let temp = char[left]
        char[left] = char[right]
        char[right] = temp
        left += 1
        right -= 1
    }
    
    return String(char)
}

// Moving zero

func moveZeroatEnd(_ input: inout [Int]) -> [Int] {
    
    var j = 0
    
    for i in 0..<input.count {
        if input[i] != 0 {
            input.swapAt(i, j)
            j += 1
        }
    }
    
    return input
}

// Remove duplicates from sorted array

//Merge Sorted array

//Valid Polyindrome ||

// Container with Most Water

// 3sum

// Trapping rain water

//Squares of sorted array


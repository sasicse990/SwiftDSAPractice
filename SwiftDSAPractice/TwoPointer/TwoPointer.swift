//
//  TwoSum.swift
//  SwiftDSAPractice
//
//  Created by Vijay Anand on 25/12/26.
//

import Foundation

// Two pointer problems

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
// 1: return unique values count
func removeDuplicatesFromSortedArray(_ input: inout [Int]) -> Int {

    guard !input.isEmpty else { return 0 }

    var j = 0

    for i in 1..<input.count {

        if input[i] != input[j] {
            j += 1
            input[j] = input[i]
        }
    }

    return j + 1
}
// 2: return unique values

func removeDuplicates(_ input: [Int]) -> [Int] {

    guard !input.isEmpty else { return [] }

    var result: [Int] = [input[0]]

    for i in 1..<input.count {
        if input[i] != result[result.count - 1] {
            result.append(input[i])
        }
    }

    return result
}

// Remove Duplicates from Sorted Array    Two Pointers

func removeDuplicates(_ nums: inout [Int]) -> Int {
    guard !nums.isEmpty else {
        return 0
    }
    
    var i: Int = 0
    
    for j in 1..<nums.count {
        if nums[i] != nums[j] {
            i += 1
            nums[i] = nums[j]
        }
    }
    
    return i + 1
}

//Merge Sorted array

//Valid Polyindrome ||

// Container with Most Water

// 3sum

// Trapping rain water

//Squares of sorted array


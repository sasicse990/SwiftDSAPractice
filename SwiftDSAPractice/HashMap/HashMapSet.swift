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

// Problem: Contains Duplicate Hash Set

func containsDuplicate(_ nums: [Int]) -> Bool {
    
    var temp: Set<Int> = Set<Int>()
    
    for num in nums {
        
        if !temp.insert(num).inserted {
            return true
        }
    }
    
    return false
}

func containsDuplicateWithoutInbuild(_ nums: [Int]) -> Bool {
    
    var temp: Set<Int> = Set<Int>()
    
    for num in nums {
        
        if temp.contains(num) {
            return true
        } else {
            temp.insert(num)
        }
    }
    
    return false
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

// Given number is prime or not

func isPrimeNumber(_ number: Int) -> Bool {
    if number <= 1 {return false}
    var i = 2
    while i * i <= number {
        if number % i == 0 {
            return false
        }
        
        i += 1
    }
    return true
}


// Given number factorial result

func calculateFactorial(_ num: Int) -> Int {
    
    if num < 0 {return -1}
    if num == 0 {return 1}
    var result = 1
    for i in 1...num {
        result *= i
    }
    return result
}

// Print fibinoci series of given number

func calculateFib(_ num: Int) -> [Int] {
    if num <= 0 {return []}
    
    var first = 0
    var second = 1
    
    var result: [Int] = []
    
    for _ in 0...num {
        print(first)
        result.append(first)
        
        let next = first + second
        first = second
        second = next
    }
    
    return result
}

func gcd(_ a: Int, _ b: Int) -> Int {

    var first = a
    var second = b

    while second != 0 {

        let remainder = first % second

        first = second
        second = remainder
    }

    return first
}

//print(gcd(12, 18)) // 6
//print(gcd(20, 30)) // 10
//print(gcd(15, 25)) // 5

func lcm(_ a: Int, _ b: Int) -> Int {

    if a == 0 || b == 0 {
        return 0
    }

    return abs((a / gcd(a, b)) * b)
}


//print(lcm(4, 6))   // 12
//print(lcm(10, 15)) // 30
//print(lcm(12, 18)) // 36

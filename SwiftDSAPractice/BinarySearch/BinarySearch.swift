//
//  BinarySearch.swift
//  SwiftDSAPractice
//
//  Created by Vijay Anand on 30/12/26.
//

import Foundation

// Problem: Find target Using Binary search

// [10, 20, 30, 40, 50, 60]

func findTarget(_ nums: [Int], _ target: Int) -> Int {
    
    var left = 0
    var right = nums.count - 1
    
    while left <= right {
        let mid = left + (right - left) / 2
        
        if nums[mid] == target {
            return mid
        } else if nums[mid] < target {
            left = mid + 1
        } else {
            right = mid - 1
        }
    }
    
    return -1
}

func containsTarget(_ nums: [Int], _ target: Int) -> Bool {
    
    var left = 0
    var right = nums.count - 1
    
    while left <= right {
        let mid = left + (right - left) / 2
        
        if nums[mid] == target {
            return true
        } else if nums[mid] < target {
            left = mid + 1
        } else {
            right = mid - 1
        }
    }
    
    return false
}

// sample: let nums = [10, 20, 30, 30, 30, 40, 50]
//let target = 30

func findFirstOccoranceTarget(_ nums: [Int], _ target: Int) -> Int {
    
    var left = 0
    var right = nums.count - 1
    
    var minIndex = -1
    
    while left <= right {
        let mid = left + (right - left) / 2
        
        if nums[mid] == target {
            minIndex = mid
            right = mid - 1
        } else if nums[mid] < target {
            left = mid + 1
        } else {
            right = mid - 1
        }
    }
    
    return minIndex
}


func findLastOccoranceTarget(_ nums: [Int], _ target: Int) -> Int {
    
    var left = 0
    var right = nums.count - 1
    
    var maxIndex = -1
    
    while left <= right {
        let mid = left + (right - left) / 2
        
        if nums[mid] == target {
            maxIndex = mid
            left = mid + 1
        } else if nums[mid] < target {
            left = mid + 1
        } else {
            right = mid - 1
        }
    }
    
    return maxIndex
}

func findCountOccoranceTarget(_ nums: [Int], _ target: Int) -> Int {
    
    var left = 0
    var right = nums.count - 1

    var minIndex: Int = -1
    var maxIndex: Int = -1
    
    while left <= right {
        let mid = left + (right - left) / 2
        
        if nums[mid] == target {
            minIndex = mid
            right = mid - 1
        } else if nums[mid] < target {
            left = mid + 1
        } else {
            right = mid - 1
        }
    }
    
     left = 0
     right = nums.count - 1
    
    while left <= right {
        let mid = left + (right - left) / 2
        
        if nums[mid] == target {
            maxIndex = mid
            left = mid + 1
        } else if nums[mid] < target {
            left = mid + 1
        } else {
            right = mid - 1
        }
    }
    
    if minIndex == -1 {
        return 0
    }
    
    return (maxIndex - minIndex) + 1
}






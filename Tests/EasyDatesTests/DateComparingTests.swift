//
//  DateComparingTests.swift
//  EasyDates
//
//  Created by Elyan Gutierrez on 1/29/26.
//

@testable import EasyDates
import Foundation
import Testing

@Test
func isAmountOfDaysFromNowTest() async throws {
    let expectedDate = Calendar.current.date(byAdding: .day, value: 2, to: Date())
    
    do {
        try #require(expectedDate != nil)
    } catch {
        print(error.localizedDescription)
    }
    
    #expect(expectedDate!.isAmountOfDaysFromNow(2))
}

@Test
func isNotAmountOfDaysFromNowTest() async throws {
    let expectedDate = Calendar.current.date(byAdding: .day, value: 3, to: Date())
    
    do {
        try #require(expectedDate != nil)
    } catch {
        print(error.localizedDescription)
    }
    
    #expect(expectedDate!.isAmountOfDaysFromNow(2) == false)
}

@Test
func isAmountOfDaysBeforeNowTest() async throws {
    let expectedDate = Calendar.current.date(byAdding: .day, value: -2, to: Date())
    
    do {
        try #require(expectedDate != nil)
    } catch {
        print(error.localizedDescription)
    }
    
    #expect(expectedDate!.isAmountOfDaysBeforeNow(2))
}

@Test
func isNotAmountOfDaysBeforeNowTest() async throws {
    let expectedDate = Calendar.current.date(byAdding: .day, value: -3, to: Date())
    
    do {
        try #require(expectedDate != nil)
    } catch {
        print(error.localizedDescription)
    }
    
    #expect(expectedDate!.isAmountOfDaysBeforeNow(2) == false)
}

//
//  DayCheckingTests.swift
//  EasyDates
//
//  Created by Elyan Gutierrez on 1/29/26.
//

@testable import EasyDates
import Foundation
import Testing

@Test
func isWeekdayTest() async throws {
    var dateComponents = DateComponents()
    dateComponents.weekday = 2
    dateComponents.weekOfYear = 10
    
    let monday = Calendar.current.date(from: dateComponents)
    
    do {
        try #require(monday != nil)
    } catch {
        print(error.localizedDescription)
    }
    
    #expect(monday!.isWeekday)
}

@Test
func isWeekendTest() async throws {
    var dateComponents = DateComponents()
    dateComponents.weekday = 1
    dateComponents.weekOfYear = 10
    
    let sunday = Calendar.current.date(from: dateComponents)
    
    do {
        try #require(sunday != nil)
    } catch {
        print(error.localizedDescription)
    }
    
    #expect(sunday!.isWeekday == false)
}

@Test
func isSundayTest() async throws {
    var dateComponents = DateComponents()
    dateComponents.weekday = 1
    dateComponents.weekOfYear = 10
    
    let sunday = Calendar.current.date(from: dateComponents)
    
    do {
        try #require(sunday != nil)
    } catch {
        print(error.localizedDescription)
    }
    
    #expect(sunday!.isSunday)
}

@Test
func isWednesdayTest() async throws {
    var dateComponents = DateComponents()
    dateComponents.weekday = 4
    dateComponents.weekOfYear = 10
    
    let wednesday = Calendar.current.date(from: dateComponents)
    
    do {
        try #require(wednesday != nil)
    } catch {
        print(error.localizedDescription)
    }
    
    #expect(wednesday!.isWednesday)
}

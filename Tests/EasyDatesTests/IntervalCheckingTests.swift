//
//  IntervalCheckingTests.swift
//  EasyDates
//
//  Created by Elyan Gutierrez on 1/30/26.
//

@testable import EasyDates
import Foundation
import Testing

@Test
func isStartOfHourTest() async throws {
    let components = DateComponents(year: 2026, month: 1, day: 30, hour: 14, minute: 0, second: 0)
    
    let startOfHour = Calendar.current.date(from: components)
    
    do {
        try #require(startOfHour != nil)
    } catch {
        print(error.localizedDescription)
    }
    
    #expect(startOfHour!.isStartOfHour())
}

@Test
func isNotStartOfHourTest() async throws {
    let components = DateComponents(year: 2026, month: 1, day: 30, hour: 14, minute: 2, second: 50)
    
    let invalidStartOfHour = Calendar.current.date(from: components)
    
    do {
        try #require(invalidStartOfHour != nil)
    } catch {
        print(error.localizedDescription)
    }
    
    #expect(invalidStartOfHour!.isStartOfHour() == false)
}

@Test
func isEndOfHourTest() async throws {
    let components = DateComponents(year: 2026, month: 1, day: 30, hour: 14, minute: 59, second: 59)
    
    let endOfHour = Calendar.current.date(from: components)
    
    do {
        try #require(endOfHour != nil)
    } catch {
        print(error.localizedDescription)
    }
    
    #expect(endOfHour!.isEndOfHour())
}

@Test
func isNotEndOfHourTest() async throws {
    let components = DateComponents(year: 2026, month: 1, day: 30, hour: 14, minute: 45, second: 5)
    
    let invalidEndOfHour = Calendar.current.date(from: components)
    
    do {
        try #require(invalidEndOfHour != nil)
    } catch {
        print(error.localizedDescription)
    }
    
    #expect(invalidEndOfHour!.isEndOfHour() == false)
}

@Test
func isStartOfDayTest() async throws {
    let components = DateComponents(year: 2026, month: 1, day: 30, hour: 0, minute: 0, second: 0)
    
    let startOfDay = Calendar.current.date(from: components)
    
    do {
        try #require(startOfDay != nil)
    } catch {
        print(error.localizedDescription)
    }
    
    #expect(startOfDay!.isStartOfDay())
}

@Test
func isEndOfDayTest() async throws {
    let components = DateComponents(year: 2026, month: 1, day: 30, hour: 2, minute: 1, second: 0)
    
    let invalidStartOfDay = Calendar.current.date(from: components)
    
    do {
        try #require(invalidStartOfDay != nil)
    } catch {
        print(error.localizedDescription)
    }
    
    #expect(invalidStartOfDay!.isStartOfDay() == false)
}

@Test
func isStartOfWeekTest() async throws {
    var dateComponents = DateComponents()
    dateComponents.weekday = 1
    dateComponents.weekOfYear = 10
    
    let startOfWeek = Calendar.current.date(from: dateComponents)
    
    do {
        try #require(startOfWeek != nil)
    } catch {
        print(error.localizedDescription)
    }
    
    #expect(startOfWeek!.isStartOfWeek())
}

@Test
func isNotStartOfWeekTest() async throws {
    var dateComponents = DateComponents()
    dateComponents.weekday = 3
    dateComponents.weekOfYear = 10
    
    let invalidStartOfWeek = Calendar.current.date(from: dateComponents)
    
    do {
        try #require(invalidStartOfWeek != nil)
    } catch {
        print(error.localizedDescription)
    }
    
    #expect(invalidStartOfWeek!.isStartOfWeek() == false)
}

@Test
func isEndOfWeekTest() async throws {
    var dateComponents = DateComponents()
    dateComponents.weekday = 7
    dateComponents.weekOfYear = 10
    
    let endOfWeek = Calendar.current.date(from: dateComponents)
    
    do {
        try #require(endOfWeek != nil)
    } catch {
        print(error.localizedDescription)
    }
    
    #expect(endOfWeek!.isEndOfWeek())
}

@Test
func isNotEndOfWeekTest() async throws {
    var dateComponents = DateComponents()
    dateComponents.weekday = 6
    dateComponents.weekOfYear = 10
    
    let invalidEndOfWeek = Calendar.current.date(from: dateComponents)
    
    do {
        try #require(invalidEndOfWeek != nil)
    } catch {
        print(error.localizedDescription)
    }
    
    #expect(invalidEndOfWeek!.isEndOfWeek() == false)
}

@Test
func isStartOfMonthTest() async throws {
    let components = DateComponents(year: 2026, month: 1, day: 1, hour: 0, minute: 0, second: 0)
    
    let startOfMonth = Calendar.current.date(from: components)
    
    do {
        try #require(startOfMonth != nil)
    } catch {
        print(error.localizedDescription)
    }
    
    #expect(startOfMonth!.isStartOfMonth())
}

@Test
func isNotStartOfMonthTest() async throws {
    let components = DateComponents(year: 2026, month: 1, day: 5, hour: 2, minute: 56, second: 4)
    
    let invalidStartOfMonth = Calendar.current.date(from: components)
    
    do {
        try #require(invalidStartOfMonth != nil)
    } catch {
        print(error.localizedDescription)
    }
    
    #expect(invalidStartOfMonth!.isStartOfMonth() == false)
}

//@Test
//func isEndOfMonthTest() async throws {
//    let components = DateComponents(year: 2026, month: 1, day: 31, hour: 23, minute: 59, second: 59)
//    
//    let endOfMonth = Calendar.current.date(from: components)
//    
//    do {
//        try #require(endOfMonth != nil)
//    } catch {
//        print(error.localizedDescription)
//    }
//    
//    #expect(endOfMonth!.isEndOfMonth())
//}
//
//@Test
//func isStartOfYearTest() async throws {
//    
//}
//
//@Test
//func isEndOfYearTest() async throws {
//    
//}

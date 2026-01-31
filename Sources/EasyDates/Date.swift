//
//  Date.swift
//  EasyDates
//
//  Created by Elyan Gutierrez on 1/28/26.
//

import Foundation

extension Date {
    
    // Day checking
    
    var isWeekday: Bool {
        return !Calendar.current.isDateInWeekend(self)
    }
    
    var isSunday: Bool {
        return Calendar.current.component(.weekday, from: self) == 1
    }
    
    var isMonday: Bool {
        return Calendar.current.component(.weekday, from: self) == 2
    }
    
    var isTuesday: Bool {
        return Calendar.current.component(.weekday, from: self) == 3
    }
    
    var isWednesday: Bool {
        return Calendar.current.component(.weekday, from: self) == 4
    }
    
    var isThursday: Bool {
        return Calendar.current.component(.weekday, from: self) == 5
    }
    
    var isFriday: Bool {
        return Calendar.current.component(.weekday, from: self) == 6
    }
    
    var isSaturday: Bool {
        return Calendar.current.component(.weekday, from: self) == 7
    }
    
    // Comparing dates
    
    func isAmountOfDaysFromNow(_ amountOfDays: Int) -> Bool {
        let currentDay = Calendar.current.startOfDay(for: Date())
        
        let targetDate = Calendar.current.date(byAdding: .day, value: amountOfDays, to: currentDay)!
        
        return Calendar.current.isDate(self, inSameDayAs: targetDate)
    }
    
    func isAmountOfDaysBeforeNow(_ amountOfDays: Int) -> Bool {
        let currentDay = Calendar.current.startOfDay(for: Date())
        
        let targetDate = Calendar.current.date(byAdding: .day, value: -amountOfDays, to: currentDay)!
        
        return Calendar.current.isDate(self, inSameDayAs: targetDate)
    }
    
    // Dates that have / will take place, dates in past / in future

    func timeAgo() -> String {
        let components = Calendar.current.dateComponents([.day, .hour, .minute, .second], from: self, to: Date())
        
        let seconds = components.second ?? 0
        
        if seconds >= 0 && seconds < 10 {
            return "Just now"
        }
        
        if #available(macOS 10.15, *) {
            let formatter = RelativeDateTimeFormatter()
            return formatter.format(for: self, to: Date())
        }
        
        if let day = components.day, day > 0 {
            return "^[\(day) day](inflect: true) ago"
        }
        
        if let hour = components.hour, hour > 0 {
            return "^[\(hour) hour](inflect: true) ago"
        }
        
        if let minute = components.minute, minute > 0 {
            return "^[\(minute) minute](inflect: true) ago"
        }
        
        if let second = components.second, second > 5 {
            return "^[\(second) second](inflect: true) ago"
        }
        
        return ""
    }
    
    func willHappenIn() -> String {
        let components = Calendar.current.dateComponents([.day, .hour, .minute, .second], from: Date(), to: self)
        
        let seconds = components.second ?? 0
        
        if seconds >= 0 && seconds < 10 {
            return "Just now"
        }
        
        if #available(macOS 10.15, *) {
            let formatter = RelativeDateTimeFormatter()
            return formatter.format(for: Date(), to: self)
        }
        
        if let day = components.day, day > 0 {
            return "in ^[\(day) day](inflect: true)"
        }
        
        if let hour = components.hour, hour > 0 {
            return "in ^[\(hour) hour](inflect: true)"
        }
        
        if let minute = components.minute, minute > 0 {
            return "in ^[\(minute) minute](inflect: true)"
        }
        
        if let second = components.second, second > 5 {
            return "in ^[\(second) second](inflect: true)"
        }
        
        return ""
    }
    
    // Date chaining
    
    func today() -> Date {
        let startOfDay = Calendar.current.startOfDay(for: self)
        return startOfDay
    }
    
    func next(_ day: Day) -> Date {
        var nextDay = Date()
        
        var components = DateComponents()
        components.weekday = day.mapDayToInt
        
        if let nextMatchingDay = Calendar.current.nextDate(after: self, matching: components, matchingPolicy: .nextTimePreservingSmallerComponents) {
            nextDay = nextMatchingDay
        }
        
        return nextDay
    }
    
    func next(_ day: Day, _ weeksFromNow: Int) -> Date {
        let nextDay = self.next(day)
        
        return Calendar.current.date(byAdding: .weekOfYear, value: weeksFromNow, to: nextDay) ?? nextDay
    }
    
    func at(_ time: String) -> Date {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "HH:mm"
        dateFormatter.locale = Locale(identifier: "en_US_POSIX")
        
        return dateFormatter.date(from: time) ?? Date()
    }
    
    func after() -> Date {
        return Calendar.current.date(byAdding: .day, value: 1, to: self) ?? self
    }
    
    func before() -> Date {
        return Calendar.current.date(byAdding: .day, value: -1, to: self) ?? self
    }
    
    // Interval checking
    
    func isStartOfHour() -> Bool {
        let components = Calendar.current.dateComponents([.minute, .second], from: self)
        return components.minute == 0 && components.second == 0
    }
    
    func isEndOfHour() -> Bool {
        let components = Calendar.current.dateComponents([.minute, .second], from: self)
        return components.minute == 59 && components.second == 59
    }
    
    func isStartOfDay() -> Bool {
        let components = Calendar.current.dateComponents([.hour, .minute, .second], from: self)
        return components.hour == 0 && components.minute == 0 && components.second == 0
    }
    
    func isEndOfDay() -> Bool {
        let components = Calendar.current.dateComponents([.hour, .minute, .second], from: self)
        return components.hour == 23 && components.minute == 59 && components.second == 59
    }
    
    func isStartOfWeek() -> Bool {
        return Calendar.current.component(.weekday, from: self) == 1
    }
    
    func isEndOfWeek() -> Bool {
        return Calendar.current.component(.weekday, from: self) == 7
    }
    
    func isStartOfMonth() -> Bool {
        let month = Calendar.current.dateInterval(of: .month, for: self)
        
        if let month = month {
            let firstDayOfMonth = month.start
            
            return Calendar.current.isDate(self, inSameDayAs: firstDayOfMonth)
        }
        
        return false
    }
    
    func isEndOfMonth() -> Bool {
        guard let dayRange = Calendar.current.range(of: .day, in: .month, for: self) else { return false }
        let lastDay = dayRange.upperBound - 1
        
        let components = Calendar.current.dateComponents([.day, .hour, .minute, .second], from: self)
        
        return components.day == lastDay && components.hour == 23 && components.second == 59 && components.minute == 59
    }
    
    func isStartOfYear() -> Bool {
        let year = Calendar.current.dateInterval(of: .year, for: self)
        
        if let year = year {
            let firstDayOfYear = year.start
            
            return Calendar.current.isDate(self, inSameDayAs: firstDayOfYear)
        }
        
        return false
    }
    
    func isEndOfYear() -> Bool {
        guard let monthRange = Calendar.current.range(of: .month, in: .year, for: self) else { return false }
        let lastMonth = monthRange.upperBound - 1
        
        let components = Calendar.current.dateComponents([.month, .day, .hour, .minute, .second], from: self)
        
        return components.month == lastMonth && self.isEndOfMonth()
    }
}


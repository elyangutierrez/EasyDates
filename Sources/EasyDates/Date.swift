//
//  Date.swift
//  EasyDates
//
//  Created by Elyan Gutierrez on 1/28/26.
//

import Foundation

extension Date {
    
    /// Day checking
    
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
    
    /// Comparing dates
    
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
    
    /// Dates that have / will take place, dates in past / in future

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
    
    /// Date chaining
    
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
    
    /// Interval checking
    
    func isStartOfHour() -> Bool {
        let hour = Calendar.current.dateInterval(of: .hour, for: self)
        
        if let hour = hour {
            let firstMinuteOfHour = hour.start
            
            return self == firstMinuteOfHour
        }
        
        return false
    }
    
    func isEndOfHour() -> Bool {
        let hour = Calendar.current.dateInterval(of: .hour, for: self)
        
        if let hour = hour {
            let lastMinuteOfHour = hour.end
            
            return self == lastMinuteOfHour
        }
        
        return false
    }
    
    func isStartOfDay() -> Bool {
        let day = Calendar.current.dateInterval(of: .day, for: self)
        
        if let day = day {
            let firstSecondOfDay = day.start
            
            return self == firstSecondOfDay
        }
        
        return false
    }
    
    func isEndOfDay() -> Bool {
        let day = Calendar.current.dateInterval(of: .day, for: self)
        
        if let day = day {
            let lastSecondOfDay = day.end
            
            return self == lastSecondOfDay
        }
        
        return false
    }
    
    func isStartOfWeek() -> Bool {
        return Calendar.current.component(.day, from: self) == 1
    }
    
    func isEndOfWeek() -> Bool {
        return Calendar.current.component(.day, from: self) == 7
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
        let month = Calendar.current.dateInterval(of: .month, for: self)
        
        if let month = month {
            let lastDayOfMonth = month.end
            
            return Calendar.current.isDate(self, inSameDayAs: lastDayOfMonth)
        }
        
        return false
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
        let year = Calendar.current.dateInterval(of: .year, for: self)
        
        if let year = year {
            let firstDayOfYear = year.end
            
            return Calendar.current.isDate(self, inSameDayAs: firstDayOfYear)
        }
        
        return false
    }
}


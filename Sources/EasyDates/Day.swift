//
//  Day.swift
//  EasyDates
//
//  Created by Elyan Gutierrez on 1/28/26.
//

import Foundation

internal enum Day {
    case sunday, monday, tuesday, wednesday, thursday, friday, saturday
    
    var mapDayToInt: Int {
        switch self {
        case .sunday:
            return 1
        case .monday:
            return 2
        case .tuesday:
            return 3
        case .wednesday:
            return 4
        case .thursday:
            return 5
        case .friday:
            return 6
        case .saturday:
            return 7
        }
    }
}

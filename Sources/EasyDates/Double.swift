//
//  Double.swift
//  EasyDates
//
//  Created by Elyan Gutierrez on 1/28/26.
//

import Foundation

extension Double {
    var minutes: TimeInterval {
        self * 60
    }
    
    var hours: TimeInterval {
        self * 3600
    }
    
    var days: TimeInterval {
        self * 86400
    }
}

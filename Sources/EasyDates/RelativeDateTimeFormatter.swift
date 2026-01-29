//
//  RelativeDateTimeFormatter.swift
//  EasyDates
//
//  Created by Elyan Gutierrez on 1/28/26.
//

import Foundation

@available(macOS 10.15, *)
extension RelativeDateTimeFormatter {
    func format(for given: Date, to current: Date) -> String {
        self.unitsStyle = .full
        return self.localizedString(for: given, relativeTo: current)
    }
}

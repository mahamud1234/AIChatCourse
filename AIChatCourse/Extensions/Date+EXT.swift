//
//  Date+EXT.swift
//  AIChatCourse
//
//  Created by Md Mahamudul Islam on 12/29/26.
//

import Foundation


extension Date {

    func addingTimeInterval(days: Int = 0, hours: Int = 0, minutes: Int = 0) -> Date {
        let daySeconds = days * 24 * 60 * 60
        let hourSeconds = hours * 60 * 60
        let minuteSeconds = minutes * 60

        return self.addingTimeInterval(TimeInterval(daySeconds + hourSeconds + minuteSeconds))
    }
}

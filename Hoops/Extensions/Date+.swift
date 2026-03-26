//
//  Date+.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 13.01.2026.
//

import Foundation

// Source - https://stackoverflow.com/a
// Posted by Vasily  Bodnarchuk, modified by community. See post 'Timeline' for change history
// Retrieved 2026-01-13, License - CC BY-SA 4.0

extension Date {
    func get(_ components: Calendar.Component..., calendar: Calendar = Calendar.current) -> DateComponents {
        return calendar.dateComponents(Set(components), from: self)
    }

    func get(_ component: Calendar.Component, calendar: Calendar = Calendar.current) -> Int {
        return calendar.component(component, from: self)
    }
}

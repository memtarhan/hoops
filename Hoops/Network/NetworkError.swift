//
//  NetworkError.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 3.01.2026.
//

import Foundation

enum NetworkError: Error, CustomStringConvertible {
    case failed
    case invalidEndpoint
    case invalidData

    var description: String {
        switch self {
        case .failed:
            return "Failed to connect"
        case .invalidEndpoint:
            return "Invalid endpoint"
        case .invalidData:
            return "Invalid data"
        }
    }
}

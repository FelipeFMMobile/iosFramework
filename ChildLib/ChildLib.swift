//
//  ChildLib.swift
//  ChildLib
//
//  Created by Felipe Menezes on 11/09/25.
//

import Foundation
import SwiftUI
import NotificationCenter

public struct PaymentInfo: Equatable {
    public var paymentID: String
    public var paymentType: String

    public init(paymentID: String, paymentType: String) {
        self.paymentID = paymentID
        self.paymentType = paymentType
    }
}

public struct Child {
    public init() {}
    public static let myNotification = Notification.Name("MyNotification")
    public func hello() -> String {
        return "Hello, I'm the child lib!"
    }

    public func schedulePayment(_ prefix: String) {
        Task {
            createPayment(prefix)
            try await Task.sleep(for: .seconds(2))
            schedulePayment(prefix)
        }
    }

    public func createPayment(_ prefix: String) {
        let payment = PaymentInfo(paymentID: "\(prefix): 123", paymentType: "credit_card")
        // Do some payment stuff
        NotificationCenter.default.post(
            name: Self.myNotification,
            object: nil,
            userInfo: [
                "payment": payment
            ]
        )
    }
}

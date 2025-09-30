//
//  ParentLib.swift
//  ParentLib
//
//  Created by Felipe Menezes on 11/09/25.
//

import Foundation
internal import ChildLib
import NotificationCenter

public class Parent {
    let child = Child()
    public init() {
        // listening event
        NotificationCenter.default.addObserver(self, selector: #selector(didReceivePayment(_:)),
                                               name: Child.myNotification, object: nil)
    }
    public func hello() -> String {
        return "Hello, I'm the Parent Library!"
    }

    public func startPayments() {
        child.schedulePayment("parent")
    }

    @objc public func didReceivePayment(_ notification: Notification) {
        guard let payment = notification.userInfo?["payment"] as? PaymentInfo else {
            print("payment not found")
            return
        }
        print("new payment - \(payment.paymentID)")
    }
}

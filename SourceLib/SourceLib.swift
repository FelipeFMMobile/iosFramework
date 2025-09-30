//
//  SourceLib.swift
//  SourceLib
//
//  Created by Felipe Menezes on 29/09/25.
//

import ChildLib

public struct SourceLib {
    let child = Child()
    public init() {}
    public func startOtherPayment() {
        child.schedulePayment("source")
    }
}

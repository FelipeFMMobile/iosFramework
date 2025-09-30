//
//  ContentView.swift
//  FrameWorkApp
//
//  Created by Felipe Menezes on 11/09/25.
//

import SwiftUI
import ParentLib
import SourceLib

struct ContentView: View {
    let parentLib = Parent()
    let sourceLib = SourceLib()
    var body: some View {
        ParentView().onAppear {
            parentLib.startPayments()
            sourceLib.startOtherPayment()
        }
    }
}

#Preview {
    ContentView()
}

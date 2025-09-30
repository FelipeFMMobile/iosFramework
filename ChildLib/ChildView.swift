//
//  File.swift
//  FrameWorkApp
//
//  Created by Felipe Menezes on 11/09/25.
//
import SwiftUI

public struct ChildView: View {
    public init() { }
    public var body: some View {
        VStack(spacing: 20.0) {
            Image(systemName: "tray.fill")
                .imageScale(.large)
                .foregroundStyle(.tint)
                .accentColor(.my)
            Text(Child().hello())
        }
        .padding()
    }
}

#Preview {
    ChildView()
}

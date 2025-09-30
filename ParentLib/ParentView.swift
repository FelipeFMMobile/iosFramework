//
//  File.swift
//  FrameWorkApp
//
//  Created by Felipe Menezes on 11/09/25.
//
import SwiftUI
internal import ChildLib

public struct ParentView: View {
    public init() { }
    public var body: some View {
        VStack(spacing: 20.0) {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
                .accentColor(.my)
            Text(Parent().hello())
        }
        .padding()
        ChildView()
    }
}

#Preview {
    ParentView()
}

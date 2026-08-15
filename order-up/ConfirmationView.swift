//
//  ConfirmationView.swift
//  order-up
//
//  Created by YJ Soon on 15/8/26.
//

import SwiftUI

struct ConfirmationView: View {
    let milo: Int
    let teh: Int
    let toast: Int
    var onPay: () -> Void

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(spacing: 20) {
            Text("Your Order")
                .font(.largeTitle)
                .bold()

            if milo > 0 {
                Text("🥤 Milo: \(milo)")
            }
            if teh > 0 {
                Text("🍵 Teh: \(teh)")
            }
            if toast > 0 {
                Text("🍞 Kaya Toast: \(toast)")
            }

            Text("Total  $\(Double(milo) * 1.5 + Double(teh) * 1.2 + Double(toast) * 2.0, specifier: "%.2f")")
                .font(.title)
                .bold()

            Button("Pay") {
                onPay()
                dismiss()
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .font(.title2)
        }
        .padding(20)
    }
}

#Preview {
    ConfirmationView(milo: 1, teh: 1, toast: 1) {
    }
}

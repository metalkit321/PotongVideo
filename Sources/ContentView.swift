import SwiftUI

struct ContentView: View {
    @State private var hasil = "Belum dihitung"

    var body: some View {
        VStack(spacing: 20) {
            Text("Potong Video")
                .font(.title)
            Text(hasil)
            Button("Coba video 260 detik") {
                let bagian = hitungBagian(durasi: 260)
                hasil = bagian
                    .map { "\(Int($0)) detik" }
                    .joined(separator: "\n")
            }
        }
        .padding()
    }

    func hitungBagian(durasi: Double) -> [Double] {
        stride(from: 0.0, to: durasi, by: 75).map { mulai in
            min(75, durasi - mulai)
        }
    }
}
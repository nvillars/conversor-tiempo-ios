import SwiftUI
import UIKit

struct ContentView: View {
    @State private var minutos = ""
    @State private var segundos: Int?
    @State private var mensajeError: String?
    @FocusState private var campoActivo: Bool
    @ScaledMetric(relativeTo: .largeTitle) private var tamanoResultado = 56.0

    private let verde = Color(red: 0.03, green: 0.37, blue: 0.32)
    private let menta = Color(red: 0.66, green: 0.96, blue: 0.84)

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                encabezado
                formulario
                resultado
            }
            .padding(.vertical, 28)
            .padding(.horizontal, 20)
            .frame(maxWidth: 520)
            .frame(maxWidth: .infinity)
        }
        .background(Color(uiColor: .systemGroupedBackground).ignoresSafeArea())
        .scrollDismissesKeyboard(.interactively)
        .onChange(of: minutos) {
            // Al editar, quita el resultado de la conversión anterior.
            segundos = nil
            mensajeError = nil
        }
    }

    private var encabezado: some View {
        VStack(alignment: .leading, spacing: 12) {
            Image(systemName: "timer")
                .font(.system(size: 27, weight: .semibold))
                .foregroundStyle(verde)
                .frame(width: 54, height: 54)
                .background(menta, in: RoundedRectangle(cornerRadius: 17))
                .accessibilityHidden(true)

            Text("Minutos a segundos")
                .font(.largeTitle.weight(.bold))
                .accessibilityAddTraits(.isHeader)

            Text("Ingresa una cantidad entera de minutos.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
    }

    private var formulario: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Minutos")
                .font(.headline)
                .accessibilityHidden(true)

            TextField("Ej. 5", text: $minutos)
                .font(.title2.monospacedDigit())
                .keyboardType(.numberPad)
                .focused($campoActivo)
                .onSubmit(convertir)
                .accessibilityLabel("Minutos")
                .padding(.horizontal, 14)
                .padding(.vertical, 12)
                .background(
                    Color(uiColor: .tertiarySystemFill),
                    in: RoundedRectangle(cornerRadius: 12)
                )

            if let mensajeError {
                Label(mensajeError, systemImage: "exclamationmark.circle")
                    .font(.footnote)
                    .foregroundStyle(.red)
            }

            Button(action: convertir) {
                Label("Convertir", systemImage: "arrow.right")
                    .font(.headline)
                    .frame(maxWidth: .infinity, minHeight: 36)
            }
            .buttonStyle(.borderedProminent)
            .buttonBorderShape(.roundedRectangle(radius: 12))
            .tint(verde)
            .foregroundStyle(.white)
        }
        .padding(18)
        .background(
            Color(uiColor: .secondarySystemGroupedBackground),
            in: RoundedRectangle(cornerRadius: 22)
        )
        .overlay {
            RoundedRectangle(cornerRadius: 22)
                .strokeBorder(Color.primary.opacity(0.08))
                .allowsHitTesting(false)
        }
    }

    private var resultado: some View {
        VStack(alignment: .leading, spacing: 12) {
            Label("Resultado", systemImage: "stopwatch")
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(menta)

            if let segundos {
                Text(segundos.formatted())
                    .font(.system(size: tamanoResultado, weight: .bold, design: .rounded))
                    .monospacedDigit()
                    .lineLimit(1)
                    .minimumScaleFactor(0.4)
                    .accessibilityLabel("\(segundos) segundos")

                Text("segundos")
                    .font(.headline)
                    .foregroundStyle(.white.opacity(0.84))
                    .accessibilityHidden(true)
            } else {
                Text("1 minuto = 60 segundos")
                    .font(.title3.weight(.semibold))
            }
        }
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(20)
        .background(
            LinearGradient(
                colors: [
                    Color(red: 0.05, green: 0.24, blue: 0.21),
                    Color(red: 0.04, green: 0.13, blue: 0.17)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            ),
            in: RoundedRectangle(cornerRadius: 22)
        )
    }

    private func convertir() {
        do {
            segundos = try ConversorTiempo.segundos(desde: minutos)
            mensajeError = nil
            campoActivo = false
        } catch {
            segundos = nil
            mensajeError = error.localizedDescription
            campoActivo = true
        }
    }
}

#Preview("Claro") {
    ContentView()
}

#Preview("Oscuro") {
    ContentView()
        .preferredColorScheme(.dark)
}

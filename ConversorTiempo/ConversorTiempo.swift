import Foundation

enum ConversorTiempo {
    enum ErrorConversion: LocalizedError {
        case campoVacio
        case minutosInvalidos
        case resultadoDemasiadoGrande

        var errorDescription: String? {
            switch self {
            case .campoVacio:
                return "Escribe cuántos minutos quieres convertir."
            case .minutosInvalidos:
                return "Ingresa un número entero mayor o igual a cero."
            case .resultadoDemasiadoGrande:
                return "El resultado es demasiado grande. Prueba con menos minutos."
            }
        }
    }

    static func segundos(desde texto: String) throws -> Int {
        let entrada = texto.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !entrada.isEmpty else {
            throw ErrorConversion.campoVacio
        }

        guard let minutos = Int(entrada), minutos >= 0 else {
            throw ErrorConversion.minutosInvalidos
        }

        // Un minuto tiene 60 segundos. Comprueba que el resultado quepa en Int.
        let conversion = minutos.multipliedReportingOverflow(by: 60)
        guard !conversion.overflow else {
            throw ErrorConversion.resultadoDemasiadoGrande
        }

        return conversion.partialValue
    }
}

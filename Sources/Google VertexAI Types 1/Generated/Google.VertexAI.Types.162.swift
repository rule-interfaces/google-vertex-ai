import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ReservationAffinity: Hashable, Sendable, JSON.Coded {
        public var key: String?
        @Named("reservationAffinityType")
        public var reservationAffinityType: Google.VertexAI.GoogleCloudAiplatformV1ReservationAffinity.ReservationAffinityType?
        public var values: [String]?

        public init(key: String? = nil, reservationAffinityType: Google.VertexAI.GoogleCloudAiplatformV1ReservationAffinity.ReservationAffinityType? = nil, values: [String]? = nil) {
            self.key = key
            self.reservationAffinityType = reservationAffinityType
            self.values = values
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ReservationAffinity.ReservationAffinityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TYPE_UNSPECIFIED": .typeUnspecified
            case "NO_RESERVATION": .noReservation
            case "ANY_RESERVATION": .anyReservation
            case "SPECIFIC_RESERVATION": .specificReservation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .typeUnspecified: "TYPE_UNSPECIFIED"
        case .noReservation: "NO_RESERVATION"
        case .anyReservation: "ANY_RESERVATION"
        case .specificReservation: "SPECIFIC_RESERVATION"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ReservationAffinity {
    public enum ReservationAffinityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case typeUnspecified
        case noReservation
        case anyReservation
        case specificReservation
        case other(String)
    }
}

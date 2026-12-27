import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1NotebookReservationAffinity: Hashable, Sendable, JSON.Coded {
        @Named("consumeReservationType")
        public var consumeReservationType: Google.VertexAI.GoogleCloudAiplatformV1NotebookReservationAffinity.ConsumeReservationType?
        public var key: String?
        public var values: [String]?

        public init(consumeReservationType: Google.VertexAI.GoogleCloudAiplatformV1NotebookReservationAffinity.ConsumeReservationType? = nil, key: String? = nil, values: [String]? = nil) {
            self.consumeReservationType = consumeReservationType
            self.key = key
            self.values = values
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1NotebookReservationAffinity.ConsumeReservationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RESERVATION_AFFINITY_TYPE_UNSPECIFIED": .reservationAffinityTypeUnspecified
            case "RESERVATION_NONE": .reservationNone
            case "RESERVATION_ANY": .reservationAny
            case "RESERVATION_SPECIFIC": .reservationSpecific
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .reservationAffinityTypeUnspecified: "RESERVATION_AFFINITY_TYPE_UNSPECIFIED"
        case .reservationNone: "RESERVATION_NONE"
        case .reservationAny: "RESERVATION_ANY"
        case .reservationSpecific: "RESERVATION_SPECIFIC"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1NotebookReservationAffinity {
    public enum ConsumeReservationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reservationAffinityTypeUnspecified
        case reservationNone
        case reservationAny
        case reservationSpecific
        case other(String)
    }
}

public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Presets: Hashable, Sendable, JSON.Coded {
        public var modality: Google.VertexAI.GoogleCloudAiplatformV1Presets.Modality?
        public var query: Google.VertexAI.GoogleCloudAiplatformV1Presets.Query?

        public init(modality: Google.VertexAI.GoogleCloudAiplatformV1Presets.Modality? = nil, query: Google.VertexAI.GoogleCloudAiplatformV1Presets.Query? = nil) {
            self.modality = modality
            self.query = query
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1Presets.Modality {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MODALITY_UNSPECIFIED": .modalityUnspecified
            case "IMAGE": .image
            case "TEXT": .text
            case "TABULAR": .tabular
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .modalityUnspecified: "MODALITY_UNSPECIFIED"
        case .image: "IMAGE"
        case .text: "TEXT"
        case .tabular: "TABULAR"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1Presets.Query {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PRECISE": .precise
            case "FAST": .fast
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .precise: "PRECISE"
        case .fast: "FAST"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1Presets {
    public enum Modality: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case modalityUnspecified
        case image
        case text
        case tabular
        case other(String)
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1Presets {
    public enum Query: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case precise
        case fast
        case other(String)
    }
}

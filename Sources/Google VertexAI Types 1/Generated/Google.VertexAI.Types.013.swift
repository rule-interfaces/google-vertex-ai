public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Principal: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: Google.VertexAI.GoogleCloudAiplatformV1Principal.TypeValue?

        public init(id: String? = nil, type: Google.VertexAI.GoogleCloudAiplatformV1Principal.TypeValue? = nil) {
            self.id = id
            self.type = type
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1Principal.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TYPE_UNSPECIFIED": .typeUnspecified
            case "USER": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .typeUnspecified: "TYPE_UNSPECIFIED"
        case .user: "USER"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1Principal {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case typeUnspecified
        case user
        case other(String)
    }
}

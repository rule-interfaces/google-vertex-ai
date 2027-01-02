import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Teammate: Hashable, Sendable, JSON.Coded {
        public var email: String?
        @Named("expansionMode")
        public var expansionMode: Google.VertexAI.GoogleCloudAiplatformV1Teammate.ExpansionMode?
        @Named("gaiaId")
        public var gaiaId: String?

        public init(email: String? = nil, expansionMode: Google.VertexAI.GoogleCloudAiplatformV1Teammate.ExpansionMode? = nil, gaiaId: String? = nil) {
            self.email = email
            self.expansionMode = expansionMode
            self.gaiaId = gaiaId
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1Teammate.ExpansionMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EXPANSION_MODE_UNSPECIFIED": .expansionModeUnspecified
            case "INFER": .infer
            case "EXPANDED": .expanded
            case "NON_EXPANDED": .nonExpanded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .expansionModeUnspecified: "EXPANSION_MODE_UNSPECIFIED"
        case .infer: "INFER"
        case .expanded: "EXPANDED"
        case .nonExpanded: "NON_EXPANDED"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1Teammate {
    public enum ExpansionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case expansionModeUnspecified
        case infer
        case expanded
        case nonExpanded
        case other(String)
    }
}

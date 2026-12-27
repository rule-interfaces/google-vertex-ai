import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1CometSpec: Hashable, Sendable, JSON.Coded {
        @Named("sourceLanguage")
        public var sourceLanguage: String?
        @Named("targetLanguage")
        public var targetLanguage: String?
        public var version: Google.VertexAI.GoogleCloudAiplatformV1CometSpec.Version?

        public init(sourceLanguage: String? = nil, targetLanguage: String? = nil, version: Google.VertexAI.GoogleCloudAiplatformV1CometSpec.Version? = nil) {
            self.sourceLanguage = sourceLanguage
            self.targetLanguage = targetLanguage
            self.version = version
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1CometSpec.Version {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMET_VERSION_UNSPECIFIED": .cometVersionUnspecified
            case "COMET_22_SRC_REF": .comet22SrcRef
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cometVersionUnspecified: "COMET_VERSION_UNSPECIFIED"
        case .comet22SrcRef: "COMET_22_SRC_REF"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1CometSpec {
    public enum Version: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cometVersionUnspecified
        case comet22SrcRef
        case other(String)
    }
}

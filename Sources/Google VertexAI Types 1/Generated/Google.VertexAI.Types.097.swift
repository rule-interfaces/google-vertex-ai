import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FunctionCallingConfig: Hashable, Sendable, JSON.Coded {
        @Named("allowedFunctionNames")
        public var allowedFunctionNames: [String]?
        public var mode: Google.VertexAI.GoogleCloudAiplatformV1FunctionCallingConfig.Mode?
        @Named("streamFunctionCallArguments")
        public var streamFunctionCallArguments: Bool?

        public init(allowedFunctionNames: [String]? = nil, mode: Google.VertexAI.GoogleCloudAiplatformV1FunctionCallingConfig.Mode? = nil, streamFunctionCallArguments: Bool? = nil) {
            self.allowedFunctionNames = allowedFunctionNames
            self.mode = mode
            self.streamFunctionCallArguments = streamFunctionCallArguments
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1FunctionCallingConfig.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MODE_UNSPECIFIED": .modeUnspecified
            case "AUTO": .auto
            case "ANY": .any
            case "NONE": .none
            case "VALIDATED": .validated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .modeUnspecified: "MODE_UNSPECIFIED"
        case .auto: "AUTO"
        case .any: "ANY"
        case .none: "NONE"
        case .validated: "VALIDATED"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1FunctionCallingConfig {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case modeUnspecified
        case auto
        case any
        case none
        case validated
        case other(String)
    }
}

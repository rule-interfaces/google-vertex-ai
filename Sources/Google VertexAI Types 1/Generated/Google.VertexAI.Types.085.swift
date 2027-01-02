import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FileStatus: Hashable, Sendable, JSON.Coded {
        @Named("errorStatus")
        public var errorStatus: String?
        public var state: Google.VertexAI.GoogleCloudAiplatformV1FileStatus.State?

        public init(errorStatus: String? = nil, state: Google.VertexAI.GoogleCloudAiplatformV1FileStatus.State? = nil) {
            self.errorStatus = errorStatus
            self.state = state
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1FileStatus.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "ACTIVE": .active
            case "ERROR": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .active: "ACTIVE"
        case .error: "ERROR"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1FileStatus {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case active
        case error
        case other(String)
    }
}

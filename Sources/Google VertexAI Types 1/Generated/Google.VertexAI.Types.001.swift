import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1CorpusStatus: Hashable, Sendable, JSON.Coded {
        @Named("errorStatus")
        public var errorStatus: String?
        public var state: Google.VertexAI.GoogleCloudAiplatformV1CorpusStatus.State?

        public init(errorStatus: String? = nil, state: Google.VertexAI.GoogleCloudAiplatformV1CorpusStatus.State? = nil) {
            self.errorStatus = errorStatus
            self.state = state
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1CorpusStatus.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNKNOWN": .unknown
            case "INITIALIZED": .initialized
            case "ACTIVE": .active
            case "ERROR": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "UNKNOWN"
        case .initialized: "INITIALIZED"
        case .active: "ACTIVE"
        case .error: "ERROR"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1CorpusStatus {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case initialized
        case active
        case error
        case other(String)
    }
}

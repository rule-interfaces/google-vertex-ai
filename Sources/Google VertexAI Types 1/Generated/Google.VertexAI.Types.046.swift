public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Event: Hashable, Sendable, JSON.Coded {
        public var artifact: String?
        @Named("eventTime")
        public var eventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var execution: String?
        public var labels: [String: String]?
        public var type: Google.VertexAI.GoogleCloudAiplatformV1Event.TypeValue?

        public init(
            artifact: String? = nil,
            eventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            execution: String? = nil,
            labels: [String: String]? = nil,
            type: Google.VertexAI.GoogleCloudAiplatformV1Event.TypeValue? = nil
        ) {
            self.artifact = artifact
            self.eventTime = eventTime
            self.execution = execution
            self.labels = labels
            self.type = type
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1Event.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TYPE_UNSPECIFIED": .typeUnspecified
            case "INPUT": .input
            case "OUTPUT": .output
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .typeUnspecified: "TYPE_UNSPECIFIED"
        case .input: "INPUT"
        case .output: "OUTPUT"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1Event {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case typeUnspecified
        case input
        case output
        case other(String)
    }
}

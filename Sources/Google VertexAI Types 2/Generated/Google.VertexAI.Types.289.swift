public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FunctionResponse: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var parts: [Google.VertexAI.GoogleCloudAiplatformV1FunctionResponsePart]?
        public var response: [String: JSON]?
        public var scheduling: Google.VertexAI.GoogleCloudAiplatformV1FunctionResponse.Scheduling?

        public init(
            id: String? = nil,
            name: String? = nil,
            parts: [Google.VertexAI.GoogleCloudAiplatformV1FunctionResponsePart]? = nil,
            response: [String: JSON]? = nil,
            scheduling: Google.VertexAI.GoogleCloudAiplatformV1FunctionResponse.Scheduling? = nil
        ) {
            self.id = id
            self.name = name
            self.parts = parts
            self.response = response
            self.scheduling = scheduling
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1FunctionResponse.Scheduling {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SCHEDULING_UNSPECIFIED": .schedulingUnspecified
            case "SILENT": .silent
            case "WHEN_IDLE": .whenIdle
            case "INTERRUPT": .interrupt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .schedulingUnspecified: "SCHEDULING_UNSPECIFIED"
        case .silent: "SILENT"
        case .whenIdle: "WHEN_IDLE"
        case .interrupt: "INTERRUPT"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1FunctionResponse {
    public enum Scheduling: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case schedulingUnspecified
        case silent
        case whenIdle
        case interrupt
        case other(String)
    }
}

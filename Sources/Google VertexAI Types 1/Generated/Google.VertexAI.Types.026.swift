import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1DirectRawPredictResponse: Hashable, Sendable, JSON.Coded {
        public var output: IETF.RFC.`4648`.Base64.Bytes?

        public init(output: IETF.RFC.`4648`.Base64.Bytes? = nil) {
            self.output = output
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ImportEvaluationSetRequestAgentEngineSource: Hashable, Sendable, JSON.Coded {
        public var location: String?
        @Named("projectId")
        public var projectId: String?
        @Named("reasoningEngineId")
        public var reasoningEngineId: String?
        @Named("sessionIds")
        public var sessionIds: [String]?

        public init(location: String? = nil, projectId: String? = nil, reasoningEngineId: String? = nil, sessionIds: [String]? = nil) {
            self.location = location
            self.projectId = projectId
            self.reasoningEngineId = reasoningEngineId
            self.sessionIds = sessionIds
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ImportEvaluationSetRequestCloudTraceSource: Hashable, Sendable, JSON.Coded {
        @Named("agentResource")
        public var agentResource: String?
        @Named("projectId")
        public var projectId: String?
        @Named("sessionIds")
        public var sessionIds: [String]?
        @Named("traceIds")
        public var traceIds: [String]?

        public init(agentResource: String? = nil, projectId: String? = nil, sessionIds: [String]? = nil, traceIds: [String]? = nil) {
            self.agentResource = agentResource
            self.projectId = projectId
            self.sessionIds = sessionIds
            self.traceIds = traceIds
        }
    }
}

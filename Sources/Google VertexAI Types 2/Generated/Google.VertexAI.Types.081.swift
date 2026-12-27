public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1LineageSubgraph: Hashable, Sendable, JSON.Coded {
        public var artifacts: [Google.VertexAI.GoogleCloudAiplatformV1Artifact]?
        public var events: [Google.VertexAI.GoogleCloudAiplatformV1Event]?
        public var executions: [Google.VertexAI.GoogleCloudAiplatformV1Execution]?

        public init(
            artifacts: [Google.VertexAI.GoogleCloudAiplatformV1Artifact]? = nil,
            events: [Google.VertexAI.GoogleCloudAiplatformV1Event]? = nil,
            executions: [Google.VertexAI.GoogleCloudAiplatformV1Execution]? = nil
        ) {
            self.artifacts = artifacts
            self.events = events
            self.executions = executions
        }
    }
}

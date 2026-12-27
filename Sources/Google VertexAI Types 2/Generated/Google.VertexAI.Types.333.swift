public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PipelineTaskDetailArtifactList: Hashable, Sendable, JSON.Coded {
        public var artifacts: [Google.VertexAI.GoogleCloudAiplatformV1Artifact]?

        public init(artifacts: [Google.VertexAI.GoogleCloudAiplatformV1Artifact]? = nil) {
            self.artifacts = artifacts
        }
    }
}

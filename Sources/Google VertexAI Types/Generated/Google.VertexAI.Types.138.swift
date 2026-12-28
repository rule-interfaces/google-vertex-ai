import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1CreatePipelineJobRequest: Hashable, Sendable, JSON.Coded {
        public var parent: String?
        @Named("pipelineJob")
        public var pipelineJob: Google.VertexAI.GoogleCloudAiplatformV1PipelineJob?
        @Named("pipelineJobId")
        public var pipelineJobId: String?

        @inline(never)
        public init(parent: String? = nil, pipelineJob: Google.VertexAI.GoogleCloudAiplatformV1PipelineJob? = nil, pipelineJobId: String? = nil) {
            self.parent = parent
            self.pipelineJob = pipelineJob
            self.pipelineJobId = pipelineJobId
        }
    }
}

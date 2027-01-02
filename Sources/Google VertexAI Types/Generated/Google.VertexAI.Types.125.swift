import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PipelineJobDetail: Hashable, Sendable, JSON.Coded {
        @Named("pipelineContext")
        public var pipelineContext: Google.VertexAI.GoogleCloudAiplatformV1Context?
        @Named("pipelineRunContext")
        public var pipelineRunContext: Google.VertexAI.GoogleCloudAiplatformV1Context?
        @Named("taskDetails")
        public var taskDetails: [Google.VertexAI.GoogleCloudAiplatformV1PipelineTaskDetail]?

        public init(
            pipelineContext: Google.VertexAI.GoogleCloudAiplatformV1Context? = nil,
            pipelineRunContext: Google.VertexAI.GoogleCloudAiplatformV1Context? = nil,
            taskDetails: [Google.VertexAI.GoogleCloudAiplatformV1PipelineTaskDetail]? = nil
        ) {
            self.pipelineContext = pipelineContext
            self.pipelineRunContext = pipelineRunContext
            self.taskDetails = taskDetails
        }
    }
}

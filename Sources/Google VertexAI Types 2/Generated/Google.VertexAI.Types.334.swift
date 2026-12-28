import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PipelineTaskExecutorDetail: Hashable, Sendable, JSON.Coded {
        @Named("containerDetail")
        public var containerDetail: Google.VertexAI.GoogleCloudAiplatformV1PipelineTaskExecutorDetailContainerDetail?
        @Named("customJobDetail")
        public var customJobDetail: Google.VertexAI.GoogleCloudAiplatformV1PipelineTaskExecutorDetailCustomJobDetail?

        public init(
            containerDetail: Google.VertexAI.GoogleCloudAiplatformV1PipelineTaskExecutorDetailContainerDetail? = nil,
            customJobDetail: Google.VertexAI.GoogleCloudAiplatformV1PipelineTaskExecutorDetailCustomJobDetail? = nil
        ) {
            self.containerDetail = containerDetail
            self.customJobDetail = customJobDetail
        }
    }
}

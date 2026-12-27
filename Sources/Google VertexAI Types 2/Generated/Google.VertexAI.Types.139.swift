import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1TunedModelRef: Hashable, Sendable, JSON.Coded {
        @Named("pipelineJob")
        public var pipelineJob: String?
        @Named("tunedModel")
        public var tunedModel: String?
        @Named("tuningJob")
        public var tuningJob: String?

        public init(pipelineJob: String? = nil, tunedModel: String? = nil, tuningJob: String? = nil) {
            self.pipelineJob = pipelineJob
            self.tunedModel = tunedModel
            self.tuningJob = tuningJob
        }
    }
}

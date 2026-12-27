import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SummarizationQualityInput: Hashable, Sendable, JSON.Coded {
        public var instance: Google.VertexAI.GoogleCloudAiplatformV1SummarizationQualityInstance?
        @Named("metricSpec")
        public var metricSpec: Google.VertexAI.GoogleCloudAiplatformV1SummarizationQualitySpec?

        public init(instance: Google.VertexAI.GoogleCloudAiplatformV1SummarizationQualityInstance? = nil, metricSpec: Google.VertexAI.GoogleCloudAiplatformV1SummarizationQualitySpec? = nil) {
            self.instance = instance
            self.metricSpec = metricSpec
        }
    }
}

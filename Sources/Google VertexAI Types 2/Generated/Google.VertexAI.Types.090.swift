import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SamplingStrategy: Hashable, Sendable, JSON.Coded {
        @Named("randomSampleConfig")
        public var randomSampleConfig: Google.VertexAI.GoogleCloudAiplatformV1SamplingStrategyRandomSampleConfig?

        public init(randomSampleConfig: Google.VertexAI.GoogleCloudAiplatformV1SamplingStrategyRandomSampleConfig? = nil) {
            self.randomSampleConfig = randomSampleConfig
        }
    }
}

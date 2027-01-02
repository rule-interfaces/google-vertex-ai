public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1OnlineEvaluatorConfig: Hashable, Sendable, JSON.Coded {
        @Named("maxEvaluatedSamplesPerRun")
        public var maxEvaluatedSamplesPerRun: Coder::Coder.Text<Int64>?
        @Named("randomSampling")
        public var randomSampling: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorConfigRandomSampling?

        public init(maxEvaluatedSamplesPerRun: Coder::Coder.Text<Int64>? = nil, randomSampling: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorConfigRandomSampling? = nil) {
            self.maxEvaluatedSamplesPerRun = maxEvaluatedSamplesPerRun
            self.randomSampling = randomSampling
        }
    }
}

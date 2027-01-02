import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluateDatasetResponse: Hashable, Sendable, JSON.Coded {
        @Named("aggregationOutput")
        public var aggregationOutput: Google.VertexAI.GoogleCloudAiplatformV1AggregationOutput?
        @Named("outputInfo")
        public var outputInfo: Google.VertexAI.GoogleCloudAiplatformV1OutputInfo?

        public init(aggregationOutput: Google.VertexAI.GoogleCloudAiplatformV1AggregationOutput? = nil, outputInfo: Google.VertexAI.GoogleCloudAiplatformV1OutputInfo? = nil) {
            self.aggregationOutput = aggregationOutput
            self.outputInfo = outputInfo
        }
    }
}

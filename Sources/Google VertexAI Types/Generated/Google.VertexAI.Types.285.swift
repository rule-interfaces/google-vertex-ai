import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1AggregationOutput: Hashable, Sendable, JSON.Coded {
        @Named("aggregationResults")
        public var aggregationResults: [Google.VertexAI.GoogleCloudAiplatformV1AggregationResult]?
        public var dataset: Google.VertexAI.GoogleCloudAiplatformV1EvaluationDataset?

        public init(aggregationResults: [Google.VertexAI.GoogleCloudAiplatformV1AggregationResult]? = nil, dataset: Google.VertexAI.GoogleCloudAiplatformV1EvaluationDataset? = nil) {
            self.aggregationResults = aggregationResults
            self.dataset = dataset
        }
    }
}

import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ModelMonitoringObjectiveConfigTrainingDataset: Hashable, Sendable, JSON.Coded {
        @Named("bigquerySource")
        public var bigquerySource: Google.VertexAI.GoogleCloudAiplatformV1BigQuerySource?
        @Named("dataFormat")
        public var dataFormat: String?
        public var dataset: String?
        @Named("gcsSource")
        public var gcsSource: Google.VertexAI.GoogleCloudAiplatformV1GcsSource?
        @Named("loggingSamplingStrategy")
        public var loggingSamplingStrategy: Google.VertexAI.GoogleCloudAiplatformV1SamplingStrategy?
        @Named("targetField")
        public var targetField: String?

        public init(
            bigquerySource: Google.VertexAI.GoogleCloudAiplatformV1BigQuerySource? = nil,
            dataFormat: String? = nil,
            dataset: String? = nil,
            gcsSource: Google.VertexAI.GoogleCloudAiplatformV1GcsSource? = nil,
            loggingSamplingStrategy: Google.VertexAI.GoogleCloudAiplatformV1SamplingStrategy? = nil,
            targetField: String? = nil
        ) {
            self.bigquerySource = bigquerySource
            self.dataFormat = dataFormat
            self.dataset = dataset
            self.gcsSource = gcsSource
            self.loggingSamplingStrategy = loggingSamplingStrategy
            self.targetField = targetField
        }
    }
}

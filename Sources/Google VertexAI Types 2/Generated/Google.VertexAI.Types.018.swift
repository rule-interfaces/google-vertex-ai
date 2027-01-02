import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1BatchPredictionJobInputConfig: Hashable, Sendable, JSON.Coded {
        @Named("bigquerySource")
        public var bigquerySource: Google.VertexAI.GoogleCloudAiplatformV1BigQuerySource?
        @Named("gcsSource")
        public var gcsSource: Google.VertexAI.GoogleCloudAiplatformV1GcsSource?
        @Named("instancesFormat")
        public var instancesFormat: String?
        @Named("vertexMultimodalDatasetSource")
        public var vertexMultimodalDatasetSource: Google.VertexAI.GoogleCloudAiplatformV1VertexMultimodalDatasetSource?

        public init(
            bigquerySource: Google.VertexAI.GoogleCloudAiplatformV1BigQuerySource? = nil,
            gcsSource: Google.VertexAI.GoogleCloudAiplatformV1GcsSource? = nil,
            instancesFormat: String? = nil,
            vertexMultimodalDatasetSource: Google.VertexAI.GoogleCloudAiplatformV1VertexMultimodalDatasetSource? = nil
        ) {
            self.bigquerySource = bigquerySource
            self.gcsSource = gcsSource
            self.instancesFormat = instancesFormat
            self.vertexMultimodalDatasetSource = vertexMultimodalDatasetSource
        }
    }
}

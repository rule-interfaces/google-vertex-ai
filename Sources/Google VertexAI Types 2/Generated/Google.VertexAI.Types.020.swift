import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1BatchPredictionJobOutputConfig: Hashable, Sendable, JSON.Coded {
        @Named("bigqueryDestination")
        public var bigqueryDestination: Google.VertexAI.GoogleCloudAiplatformV1BigQueryDestination?
        @Named("gcsDestination")
        public var gcsDestination: Google.VertexAI.GoogleCloudAiplatformV1GcsDestination?
        @Named("predictionsFormat")
        public var predictionsFormat: String?
        @Named("vertexMultimodalDatasetDestination")
        public var vertexMultimodalDatasetDestination: Google.VertexAI.GoogleCloudAiplatformV1VertexMultimodalDatasetDestination?

        public init(
            bigqueryDestination: Google.VertexAI.GoogleCloudAiplatformV1BigQueryDestination? = nil,
            gcsDestination: Google.VertexAI.GoogleCloudAiplatformV1GcsDestination? = nil,
            predictionsFormat: String? = nil,
            vertexMultimodalDatasetDestination: Google.VertexAI.GoogleCloudAiplatformV1VertexMultimodalDatasetDestination? = nil
        ) {
            self.bigqueryDestination = bigqueryDestination
            self.gcsDestination = gcsDestination
            self.predictionsFormat = predictionsFormat
            self.vertexMultimodalDatasetDestination = vertexMultimodalDatasetDestination
        }
    }
}

import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FeatureValueDestination: Hashable, Sendable, JSON.Coded {
        @Named("bigqueryDestination")
        public var bigqueryDestination: Google.VertexAI.GoogleCloudAiplatformV1BigQueryDestination?
        @Named("csvDestination")
        public var csvDestination: Google.VertexAI.GoogleCloudAiplatformV1CsvDestination?
        @Named("tfrecordDestination")
        public var tfrecordDestination: Google.VertexAI.GoogleCloudAiplatformV1TFRecordDestination?

        public init(
            bigqueryDestination: Google.VertexAI.GoogleCloudAiplatformV1BigQueryDestination? = nil,
            csvDestination: Google.VertexAI.GoogleCloudAiplatformV1CsvDestination? = nil,
            tfrecordDestination: Google.VertexAI.GoogleCloudAiplatformV1TFRecordDestination? = nil
        ) {
            self.bigqueryDestination = bigqueryDestination
            self.csvDestination = csvDestination
            self.tfrecordDestination = tfrecordDestination
        }
    }
}

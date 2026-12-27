import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1VertexMultimodalDatasetDestination: Hashable, Sendable, JSON.Coded {
        @Named("bigqueryDestination")
        public var bigqueryDestination: Google.VertexAI.GoogleCloudAiplatformV1BigQueryDestination?
        @Named("displayName")
        public var displayName: String?

        public init(bigqueryDestination: Google.VertexAI.GoogleCloudAiplatformV1BigQueryDestination? = nil, displayName: String? = nil) {
            self.bigqueryDestination = bigqueryDestination
            self.displayName = displayName
        }
    }
}

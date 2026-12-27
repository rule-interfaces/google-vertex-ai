import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1VertexMultimodalDatasetSource: Hashable, Sendable, JSON.Coded {
        @Named("datasetName")
        public var datasetName: String?

        public init(datasetName: String? = nil) {
            self.datasetName = datasetName
        }
    }
}

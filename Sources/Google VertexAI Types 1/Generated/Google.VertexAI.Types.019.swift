import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1BatchPredictionJobOutputInfo: Hashable, Sendable, JSON.Coded {
        @Named("bigqueryOutputDataset")
        public var bigqueryOutputDataset: String?
        @Named("bigqueryOutputTable")
        public var bigqueryOutputTable: String?
        @Named("gcsOutputDirectory")
        public var gcsOutputDirectory: String?
        @Named("vertexMultimodalDatasetName")
        public var vertexMultimodalDatasetName: String?

        public init(bigqueryOutputDataset: String? = nil, bigqueryOutputTable: String? = nil, gcsOutputDirectory: String? = nil, vertexMultimodalDatasetName: String? = nil) {
            self.bigqueryOutputDataset = bigqueryOutputDataset
            self.bigqueryOutputTable = bigqueryOutputTable
            self.gcsOutputDirectory = gcsOutputDirectory
            self.vertexMultimodalDatasetName = vertexMultimodalDatasetName
        }
    }
}

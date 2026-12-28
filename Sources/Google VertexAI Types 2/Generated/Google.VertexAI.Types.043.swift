import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ImportEvaluationSetRequestGcsSource: Hashable, Sendable, JSON.Coded {
        @Named("gcsUri")
        public var gcsUri: String?
        @Named("importSchemaConfig")
        public var importSchemaConfig: Google.VertexAI.GoogleCloudAiplatformV1ImportEvaluationSetRequestImportSchemaConfig?

        public init(gcsUri: String? = nil, importSchemaConfig: Google.VertexAI.GoogleCloudAiplatformV1ImportEvaluationSetRequestImportSchemaConfig? = nil) {
            self.gcsUri = gcsUri
            self.importSchemaConfig = importSchemaConfig
        }
    }
}

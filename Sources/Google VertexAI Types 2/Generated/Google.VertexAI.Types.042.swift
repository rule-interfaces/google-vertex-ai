import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ImportEvaluationSetRequestInlineSource: Hashable, Sendable, JSON.Coded {
        public var content: IETF.RFC.`4648`.Base64.Bytes?
        @Named("importSchemaConfig")
        public var importSchemaConfig: Google.VertexAI.GoogleCloudAiplatformV1ImportEvaluationSetRequestImportSchemaConfig?

        public init(content: IETF.RFC.`4648`.Base64.Bytes? = nil, importSchemaConfig: Google.VertexAI.GoogleCloudAiplatformV1ImportEvaluationSetRequestImportSchemaConfig? = nil) {
            self.content = content
            self.importSchemaConfig = importSchemaConfig
        }
    }
}

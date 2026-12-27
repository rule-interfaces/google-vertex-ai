import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SyntheticField: Hashable, Sendable, JSON.Coded {
        public var content: Google.VertexAI.GoogleCloudAiplatformV1Content?
        @Named("fieldName")
        public var fieldName: String?

        public init(content: Google.VertexAI.GoogleCloudAiplatformV1Content? = nil, fieldName: String? = nil) {
            self.content = content
            self.fieldName = fieldName
        }
    }
}

public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SyntheticExample: Hashable, Sendable, JSON.Coded {
        public var fields: [Google.VertexAI.GoogleCloudAiplatformV1SyntheticField]?

        public init(fields: [Google.VertexAI.GoogleCloudAiplatformV1SyntheticField]? = nil) {
            self.fields = fields
        }
    }
}

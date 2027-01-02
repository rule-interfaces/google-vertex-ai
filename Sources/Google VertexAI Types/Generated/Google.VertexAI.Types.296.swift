public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ContentMap: Hashable, Sendable, JSON.Coded {
        public var values: [String: Google.VertexAI.GoogleCloudAiplatformV1ContentMapContents]?

        public init(values: [String: Google.VertexAI.GoogleCloudAiplatformV1ContentMapContents]? = nil) {
            self.values = values
        }
    }
}

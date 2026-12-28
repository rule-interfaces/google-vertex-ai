public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RubricContent: Hashable, Sendable, JSON.Coded {
        public var property: Google.VertexAI.GoogleCloudAiplatformV1RubricContentProperty?

        public init(property: Google.VertexAI.GoogleCloudAiplatformV1RubricContentProperty? = nil) {
            self.property = property
        }
    }
}

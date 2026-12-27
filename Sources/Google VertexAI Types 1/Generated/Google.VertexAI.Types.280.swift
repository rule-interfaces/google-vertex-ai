public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1CustomDetectorConfigFilterValue: Hashable, Sendable, JSON.Coded {
        public var literal: String?

        public init(literal: String? = nil) {
            self.literal = literal
        }
    }
}

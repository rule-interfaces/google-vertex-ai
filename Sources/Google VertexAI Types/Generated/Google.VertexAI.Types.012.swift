public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Content: Hashable, Sendable, JSON.Coded {
        public var parts: [Google.VertexAI.GoogleCloudAiplatformV1Part]?
        public var role: String?

        public init(parts: [Google.VertexAI.GoogleCloudAiplatformV1Part]? = nil, role: String? = nil) {
            self.parts = parts
            self.role = role
        }
    }
}

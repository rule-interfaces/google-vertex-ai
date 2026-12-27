public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1TrialContext: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var parameters: [Google.VertexAI.GoogleCloudAiplatformV1TrialParameter]?

        public init(description: String? = nil, parameters: [Google.VertexAI.GoogleCloudAiplatformV1TrialParameter]? = nil) {
            self.description = description
            self.parameters = parameters
        }
    }
}

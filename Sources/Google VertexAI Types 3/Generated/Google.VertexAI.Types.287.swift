public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GeminiPreferenceExample: Hashable, Sendable, JSON.Coded {
        public var completions: [Google.VertexAI.GoogleCloudAiplatformV1GeminiPreferenceExampleCompletion]?
        public var contents: [Google.VertexAI.GoogleCloudAiplatformV1Content]?

        public init(completions: [Google.VertexAI.GoogleCloudAiplatformV1GeminiPreferenceExampleCompletion]? = nil, contents: [Google.VertexAI.GoogleCloudAiplatformV1Content]? = nil) {
            self.completions = completions
            self.contents = contents
        }
    }
}

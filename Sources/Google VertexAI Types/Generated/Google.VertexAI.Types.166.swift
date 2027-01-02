import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1AugmentPromptResponse: Hashable, Sendable, JSON.Coded {
        @Named("augmentedPrompt")
        public var augmentedPrompt: [Google.VertexAI.GoogleCloudAiplatformV1Content]?
        public var facts: [Google.VertexAI.GoogleCloudAiplatformV1Fact]?

        public init(augmentedPrompt: [Google.VertexAI.GoogleCloudAiplatformV1Content]? = nil, facts: [Google.VertexAI.GoogleCloudAiplatformV1Fact]? = nil) {
            self.augmentedPrompt = augmentedPrompt
            self.facts = facts
        }
    }
}

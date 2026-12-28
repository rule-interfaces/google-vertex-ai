import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ReasoningEngineSpecSourceCodeSpecAgentConfigSource: Hashable, Sendable, JSON.Coded {
        @Named("adkConfig")
        public var adkConfig: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecSourceCodeSpecAgentConfigSourceAdkConfig?
        @Named("inlineSource")
        public var inlineSource: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecSourceCodeSpecInlineSource?

        public init(
            adkConfig: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecSourceCodeSpecAgentConfigSourceAdkConfig? = nil,
            inlineSource: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecSourceCodeSpecInlineSource? = nil
        ) {
            self.adkConfig = adkConfig
            self.inlineSource = inlineSource
        }
    }
}

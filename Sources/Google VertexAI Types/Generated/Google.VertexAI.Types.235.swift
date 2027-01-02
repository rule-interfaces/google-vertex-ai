import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ReasoningEngineSpecSourceCodeSpec: Hashable, Sendable, JSON.Coded {
        @Named("agentConfigSource")
        public var agentConfigSource: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecSourceCodeSpecAgentConfigSource?
        @Named("developerConnectSource")
        public var developerConnectSource: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecSourceCodeSpecDeveloperConnectSource?
        @Named("gitSource")
        public var gitSource: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecSourceCodeSpecGitSource?
        @Named("imageSpec")
        public var imageSpec: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecSourceCodeSpecImageSpec?
        @Named("inlineSource")
        public var inlineSource: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecSourceCodeSpecInlineSource?
        @Named("pythonSpec")
        public var pythonSpec: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecSourceCodeSpecPythonSpec?

        public init(
            agentConfigSource: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecSourceCodeSpecAgentConfigSource? = nil,
            developerConnectSource: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecSourceCodeSpecDeveloperConnectSource? = nil,
            gitSource: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecSourceCodeSpecGitSource? = nil,
            imageSpec: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecSourceCodeSpecImageSpec? = nil,
            inlineSource: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecSourceCodeSpecInlineSource? = nil,
            pythonSpec: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecSourceCodeSpecPythonSpec? = nil
        ) {
            self.agentConfigSource = agentConfigSource
            self.developerConnectSource = developerConnectSource
            self.gitSource = gitSource
            self.imageSpec = imageSpec
            self.inlineSource = inlineSource
            self.pythonSpec = pythonSpec
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ReasoningEngineSpecSourceCodeSpecAgentConfigSourceAdkConfig: Hashable, Sendable, JSON.Coded {
        @Named("jsonConfig")
        public var jsonConfig: [String: JSON]?

        public init(jsonConfig: [String: JSON]? = nil) {
            self.jsonConfig = jsonConfig
        }
    }
}

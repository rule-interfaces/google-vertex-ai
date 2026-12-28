import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ToolConfig: Hashable, Sendable, JSON.Coded {
        @Named("functionCallingConfig")
        public var functionCallingConfig: Google.VertexAI.GoogleCloudAiplatformV1FunctionCallingConfig?
        @Named("includeServerSideToolInvocations")
        public var includeServerSideToolInvocations: Bool?
        @Named("retrievalConfig")
        public var retrievalConfig: Google.VertexAI.GoogleCloudAiplatformV1RetrievalConfig?

        public init(
            functionCallingConfig: Google.VertexAI.GoogleCloudAiplatformV1FunctionCallingConfig? = nil,
            includeServerSideToolInvocations: Bool? = nil,
            retrievalConfig: Google.VertexAI.GoogleCloudAiplatformV1RetrievalConfig? = nil
        ) {
            self.functionCallingConfig = functionCallingConfig
            self.includeServerSideToolInvocations = includeServerSideToolInvocations
            self.retrievalConfig = retrievalConfig
        }
    }
}

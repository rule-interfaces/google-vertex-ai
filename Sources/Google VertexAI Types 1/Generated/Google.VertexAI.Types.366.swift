import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1CustomDetectorConfigFilterFieldQualifiers: Hashable, Sendable, JSON.Coded {
        @Named("toolName")
        public var toolName: String?
        @Named("toolParameterName")
        public var toolParameterName: String?

        public init(toolName: String? = nil, toolParameterName: String? = nil) {
            self.toolName = toolName
            self.toolParameterName = toolParameterName
        }
    }
}

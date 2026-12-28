import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ToolCallRule: Hashable, Sendable, JSON.Coded {
        public var expression: String?
        @Named("normalizedExpression")
        public var normalizedExpression: String?
        public var parameters: [Google.VertexAI.GoogleCloudAiplatformV1ToolCallRuleParameterDeclaration]?
        @Named("toolDefinition")
        public var toolDefinition: [String: JSON]?

        public init(
            expression: String? = nil,
            normalizedExpression: String? = nil,
            parameters: [Google.VertexAI.GoogleCloudAiplatformV1ToolCallRuleParameterDeclaration]? = nil,
            toolDefinition: [String: JSON]? = nil
        ) {
            self.expression = expression
            self.normalizedExpression = normalizedExpression
            self.parameters = parameters
            self.toolDefinition = toolDefinition
        }
    }
}

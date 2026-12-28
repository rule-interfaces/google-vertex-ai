import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ModelArmorConfig: Hashable, Sendable, JSON.Coded {
        @Named("promptTemplateName")
        public var promptTemplateName: String?
        @Named("responseTemplateName")
        public var responseTemplateName: String?

        public init(promptTemplateName: String? = nil, responseTemplateName: String? = nil) {
            self.promptTemplateName = promptTemplateName
            self.responseTemplateName = responseTemplateName
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GenerateContentRequestOutputConfig: Hashable, Sendable, JSON.Coded {
        @Named("outputUriPrefix")
        public var outputUriPrefix: String?

        public init(outputUriPrefix: String? = nil) {
            self.outputUriPrefix = outputUriPrefix
        }
    }
}

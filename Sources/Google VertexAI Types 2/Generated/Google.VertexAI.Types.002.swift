import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1VertexAiSearchConfig: Hashable, Sendable, JSON.Coded {
        @Named("servingConfig")
        public var servingConfig: String?

        public init(servingConfig: String? = nil) {
            self.servingConfig = servingConfig
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListFilesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Google.VertexAI.GoogleCloudAiplatformV1ClaudeFile]?
        public var nextPage: String?

        public init(data: [Google.VertexAI.GoogleCloudAiplatformV1ClaudeFile]? = nil, nextPage: String? = nil) {
            self.data = data
            self.nextPage = nextPage
        }
    }
}

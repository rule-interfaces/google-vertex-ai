import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ResourceRuntime: Hashable, Sendable, JSON.Coded {
        @Named("accessUris")
        public var accessUris: [String: String]?

        public init(accessUris: [String: String]? = nil) {
            self.accessUris = accessUris
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PipelineTemplateMetadata: Hashable, Sendable, JSON.Coded {
        public var version: String?

        public init(version: String? = nil) {
            self.version = version
        }
    }
}

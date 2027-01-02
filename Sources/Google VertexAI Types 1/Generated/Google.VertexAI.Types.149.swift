import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1MigrateResourceRequestMigrateMlEngineModelVersionConfig: Hashable, Sendable, JSON.Coded {
        public var endpoint: String?
        @Named("modelDisplayName")
        public var modelDisplayName: String?
        @Named("modelVersion")
        public var modelVersion: String?

        public init(endpoint: String? = nil, modelDisplayName: String? = nil, modelVersion: String? = nil) {
            self.endpoint = endpoint
            self.modelDisplayName = modelDisplayName
            self.modelVersion = modelVersion
        }
    }
}

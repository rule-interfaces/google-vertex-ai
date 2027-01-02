import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1MigrateResourceRequestMigrateAutomlModelConfig: Hashable, Sendable, JSON.Coded {
        public var model: String?
        @Named("modelDisplayName")
        public var modelDisplayName: String?

        public init(model: String? = nil, modelDisplayName: String? = nil) {
            self.model = model
            self.modelDisplayName = modelDisplayName
        }
    }
}

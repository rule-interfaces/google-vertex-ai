import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RagEngineConfig: Hashable, Sendable, JSON.Coded {
        public var name: String?
        @Named("ragManagedDbConfig")
        public var ragManagedDbConfig: Google.VertexAI.GoogleCloudAiplatformV1RagManagedDbConfig?

        public init(name: String? = nil, ragManagedDbConfig: Google.VertexAI.GoogleCloudAiplatformV1RagManagedDbConfig? = nil) {
            self.name = name
            self.ragManagedDbConfig = ragManagedDbConfig
        }
    }
}

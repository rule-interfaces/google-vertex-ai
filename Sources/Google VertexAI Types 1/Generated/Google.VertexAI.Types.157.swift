import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ContainerRegistryDestination: Hashable, Sendable, JSON.Coded {
        @Named("outputUri")
        public var outputUri: String?

        public init(outputUri: String? = nil) {
            self.outputUri = outputUri
        }
    }
}

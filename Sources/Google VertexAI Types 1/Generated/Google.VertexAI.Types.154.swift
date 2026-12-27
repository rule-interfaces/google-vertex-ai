import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GenieSource: Hashable, Sendable, JSON.Coded {
        @Named("baseModelUri")
        public var baseModelUri: String?

        public init(baseModelUri: String? = nil) {
            self.baseModelUri = baseModelUri
        }
    }
}

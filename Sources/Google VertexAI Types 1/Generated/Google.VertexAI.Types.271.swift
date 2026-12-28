import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SampledShapleyAttribution: Hashable, Sendable, JSON.Coded {
        @Named("pathCount")
        public var pathCount: Int32?

        public init(pathCount: Int32? = nil) {
            self.pathCount = pathCount
        }
    }
}

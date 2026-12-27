public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SafetySpec: Hashable, Sendable, JSON.Coded {
        public var version: Int32?

        public init(version: Int32? = nil) {
            self.version = version
        }
    }
}

public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1KeepAliveProbeHttpGet: Hashable, Sendable, JSON.Coded {
        public var path: String?
        public var port: Int32?

        public init(path: String? = nil, port: Int32? = nil) {
            self.path = path
            self.port = port
        }
    }
}

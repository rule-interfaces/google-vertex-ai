public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ProbeTcpSocketAction: Hashable, Sendable, JSON.Coded {
        public var host: String?
        public var port: Int32?

        public init(host: String? = nil, port: Int32? = nil) {
            self.host = host
            self.port = port
        }
    }
}

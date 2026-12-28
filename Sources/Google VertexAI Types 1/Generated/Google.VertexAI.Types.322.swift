public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ProbeGrpcAction: Hashable, Sendable, JSON.Coded {
        public var port: Int32?
        public var service: String?

        public init(port: Int32? = nil, service: String? = nil) {
            self.port = port
            self.service = service
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1NfsMount: Hashable, Sendable, JSON.Coded {
        @Named("mountPoint")
        public var mountPoint: String?
        public var path: String?
        public var server: String?

        public init(mountPoint: String? = nil, path: String? = nil, server: String? = nil) {
            self.mountPoint = mountPoint
            self.path = path
            self.server = server
        }
    }
}

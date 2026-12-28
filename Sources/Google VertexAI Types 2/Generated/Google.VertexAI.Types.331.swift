import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ProbeHttpGetAction: Hashable, Sendable, JSON.Coded {
        public var host: String?
        @Named("httpHeaders")
        public var httpHeaders: [Google.VertexAI.GoogleCloudAiplatformV1ProbeHttpHeader]?
        public var path: String?
        public var port: Int32?
        public var scheme: String?

        public init(host: String? = nil, httpHeaders: [Google.VertexAI.GoogleCloudAiplatformV1ProbeHttpHeader]? = nil, path: String? = nil, port: Int32? = nil, scheme: String? = nil) {
            self.host = host
            self.httpHeaders = httpHeaders
            self.path = path
            self.port = port
            self.scheme = scheme
        }
    }
}

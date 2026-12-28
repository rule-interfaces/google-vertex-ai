import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1KeepAliveProbe: Hashable, Sendable, JSON.Coded {
        @Named("httpGet")
        public var httpGet: Google.VertexAI.GoogleCloudAiplatformV1KeepAliveProbeHttpGet?
        @Named("maxSeconds")
        public var maxSeconds: Int32?

        public init(httpGet: Google.VertexAI.GoogleCloudAiplatformV1KeepAliveProbeHttpGet? = nil, maxSeconds: Int32? = nil) {
            self.httpGet = httpGet
            self.maxSeconds = maxSeconds
        }
    }
}

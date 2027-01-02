import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FindNeighborsRequestQueryRRF: Hashable, Sendable, JSON.Coded {
        public var alpha: Google.ProtocolBuffers.Floating?

        public init(alpha: Google.ProtocolBuffers.Floating? = nil) {
            self.alpha = alpha
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1DeployedIndexAuthConfigAuthProvider: Hashable, Sendable, JSON.Coded {
        @Named("allowedIssuers")
        public var allowedIssuers: [String]?
        public var audiences: [String]?

        public init(allowedIssuers: [String]? = nil, audiences: [String]? = nil) {
            self.allowedIssuers = allowedIssuers
            self.audiences = audiences
        }
    }
}

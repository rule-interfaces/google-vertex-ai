import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1LogprobsResultCandidate: Hashable, Sendable, JSON.Coded {
        @Named("logProbability")
        public var logProbability: Double?
        public var token: String?
        @Named("tokenId")
        public var tokenId: Int32?

        public init(logProbability: Double? = nil, token: String? = nil, tokenId: Int32? = nil) {
            self.logProbability = logProbability
            self.token = token
            self.tokenId = tokenId
        }
    }
}

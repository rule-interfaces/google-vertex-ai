import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1CorroborateContentResponse: Hashable, Sendable, JSON.Coded {
        public var claims: [Google.VertexAI.GoogleCloudAiplatformV1Claim]?
        @Named("corroborationScore")
        public var corroborationScore: Google.ProtocolBuffers.Floating?

        public init(claims: [Google.VertexAI.GoogleCloudAiplatformV1Claim]? = nil, corroborationScore: Google.ProtocolBuffers.Floating? = nil) {
            self.claims = claims
            self.corroborationScore = corroborationScore
        }
    }
}

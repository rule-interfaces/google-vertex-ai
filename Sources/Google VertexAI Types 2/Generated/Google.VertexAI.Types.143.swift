import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1CorroborateContentResponse: Hashable, Sendable, JSON.Coded {
        public var claims: [Google.VertexAI.GoogleCloudAiplatformV1Claim]?
        @Named("corroborationScore")
        public var corroborationScore: Double?

        public init(claims: [Google.VertexAI.GoogleCloudAiplatformV1Claim]? = nil, corroborationScore: Double? = nil) {
            self.claims = claims
            self.corroborationScore = corroborationScore
        }
    }
}

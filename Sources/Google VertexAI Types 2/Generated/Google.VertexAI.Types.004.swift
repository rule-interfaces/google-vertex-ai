import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ComputeTokensResponse: Hashable, Sendable, JSON.Coded {
        @Named("tokensInfo")
        public var tokensInfo: [Google.VertexAI.GoogleCloudAiplatformV1TokensInfo]?

        public init(tokensInfo: [Google.VertexAI.GoogleCloudAiplatformV1TokensInfo]? = nil) {
            self.tokensInfo = tokensInfo
        }
    }
}

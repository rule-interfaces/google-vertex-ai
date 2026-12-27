public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1TokensInfo: Hashable, Sendable, JSON.Coded {
        public var role: String?
        @Named("tokenIds")
        public var tokenIds: [Coder::Coder.Text<Int64>]?
        public var tokens: [IETF.RFC.`4648`.Base64.Bytes]?

        public init(role: String? = nil, tokenIds: [Coder::Coder.Text<Int64>]? = nil, tokens: [IETF.RFC.`4648`.Base64.Bytes]? = nil) {
            self.role = role
            self.tokenIds = tokenIds
            self.tokens = tokens
        }
    }
}

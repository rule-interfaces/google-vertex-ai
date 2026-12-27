public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GenerateFetchAccessTokenResponse: Hashable, Sendable, JSON.Coded {
        @Named("accessToken")
        public var accessToken: String?
        @Named("expireTime")
        public var expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(accessToken: String? = nil, expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.accessToken = accessToken
            self.expireTime = expireTime
        }
    }
}

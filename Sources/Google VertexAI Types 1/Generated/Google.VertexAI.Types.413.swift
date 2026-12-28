import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FunctionResponseBlob: Hashable, Sendable, JSON.Coded {
        public var data: IETF.RFC.`4648`.Base64.Bytes?
        @Named("displayName")
        public var displayName: String?
        @Named("mimeType")
        public var mimeType: String?

        public init(data: IETF.RFC.`4648`.Base64.Bytes? = nil, displayName: String? = nil, mimeType: String? = nil) {
            self.data = data
            self.displayName = displayName
            self.mimeType = mimeType
        }
    }
}

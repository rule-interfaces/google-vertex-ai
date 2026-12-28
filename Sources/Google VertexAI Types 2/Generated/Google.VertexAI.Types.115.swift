import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Chunk: Hashable, Sendable, JSON.Coded {
        public var data: IETF.RFC.`4648`.Base64.Bytes?
        public var metadata: Google.VertexAI.GoogleCloudAiplatformV1Metadata?
        @Named("mimeType")
        public var mimeType: String?

        public init(data: IETF.RFC.`4648`.Base64.Bytes? = nil, metadata: Google.VertexAI.GoogleCloudAiplatformV1Metadata? = nil, mimeType: String? = nil) {
            self.data = data
            self.metadata = metadata
            self.mimeType = mimeType
        }
    }
}

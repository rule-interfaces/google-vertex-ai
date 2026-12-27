public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1TensorboardBlob: Hashable, Sendable, JSON.Coded {
        public var data: IETF.RFC.`4648`.Base64.Bytes?
        public var id: String?

        public init(data: IETF.RFC.`4648`.Base64.Bytes? = nil, id: String? = nil) {
            self.data = data
            self.id = id
        }
    }
}

public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Metadata: Hashable, Sendable, JSON.Coded {
        public var attributes: [String: IETF.RFC.`4648`.Base64.Bytes]?

        public init(attributes: [String: IETF.RFC.`4648`.Base64.Bytes]? = nil) {
            self.attributes = attributes
        }
    }
}

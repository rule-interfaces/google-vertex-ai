public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1ThoughtSignatureDelta: Hashable, Sendable, JSON.Coded {
        public var signature: IETF.RFC.`4648`.Base64.Bytes?

        public init(signature: IETF.RFC.`4648`.Base64.Bytes? = nil) {
            self.signature = signature
        }
    }
}

public import Google_VertexAI_Types_1
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1ThoughtStep: Hashable, Sendable, JSON.Coded {
        public var signature: IETF.RFC.`4648`.Base64.Bytes?
        public var summary: [Google.VertexAI.GenaiVertexV1Content]?

        public init(signature: IETF.RFC.`4648`.Base64.Bytes? = nil, summary: [Google.VertexAI.GenaiVertexV1Content]? = nil) {
            self.signature = signature
            self.summary = summary
        }
    }
}

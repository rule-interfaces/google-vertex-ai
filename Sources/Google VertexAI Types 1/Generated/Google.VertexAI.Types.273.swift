public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1CreateDecisionResponseNoulAnswer: Hashable, Sendable, JSON.Coded {
        public var noul: Google.ProtocolBuffers.Floating?

        public init(noul: Google.ProtocolBuffers.Floating? = nil) {
            self.noul = noul
        }
    }
}

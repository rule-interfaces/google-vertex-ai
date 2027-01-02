public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleIamV1Policy: Hashable, Sendable, JSON.Coded {
        public var bindings: [Google.VertexAI.GoogleIamV1Binding]?
        public var etag: IETF.RFC.`4648`.Base64.Bytes?
        public var version: Int32?

        public init(bindings: [Google.VertexAI.GoogleIamV1Binding]? = nil, etag: IETF.RFC.`4648`.Base64.Bytes? = nil, version: Int32? = nil) {
            self.bindings = bindings
            self.etag = etag
            self.version = version
        }
    }
}

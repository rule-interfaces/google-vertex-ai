public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleLongrunningOperation: Hashable, Sendable, JSON.Coded {
        public var done: Bool?
        public var error: Google.VertexAI.GoogleRpcStatus?
        public var metadata: [String: JSON]?
        public var name: String?
        public var response: [String: JSON]?

        public init(done: Bool? = nil, error: Google.VertexAI.GoogleRpcStatus? = nil, metadata: [String: JSON]? = nil, name: String? = nil, response: [String: JSON]? = nil) {
            self.done = done
            self.error = error
            self.metadata = metadata
            self.name = name
            self.response = response
        }
    }
}

public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleRpcStatus: Hashable, Sendable, JSON.Coded {
        public var code: Int32?
        public var details: [[String: JSON]]?
        public var message: String?

        public init(code: Int32? = nil, details: [[String: JSON]]? = nil, message: String? = nil) {
            self.code = code
            self.details = details
            self.message = message
        }
    }
}

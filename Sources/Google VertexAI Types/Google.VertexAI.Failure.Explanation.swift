public import JSON
public import JSON_Macros

extension Google.VertexAI.Failure {
    @Coded(nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var code: Int32?
        public var message: String?
        public var status: String?
        public var details: [JSON]?

        public init(code: Int32? = nil, message: String? = nil, status: String? = nil, details: [JSON]? = nil) {
            self.code = code
            self.message = message
            self.status = status
            self.details = details
        }
    }
}

public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleIamV1Binding: Hashable, Sendable, JSON.Coded {
        public var condition: Google.VertexAI.GoogleTypeExpr?
        public var members: [String]?
        public var role: String?

        public init(condition: Google.VertexAI.GoogleTypeExpr? = nil, members: [String]? = nil, role: String? = nil) {
            self.condition = condition
            self.members = members
            self.role = role
        }
    }
}

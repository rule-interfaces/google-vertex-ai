import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleLongrunningListOperationsResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var operations: [Google.VertexAI.GoogleLongrunningOperation]?
        public var unreachable: [String]?

        public init(nextPageToken: String? = nil, operations: [Google.VertexAI.GoogleLongrunningOperation]? = nil, unreachable: [String]? = nil) {
            self.nextPageToken = nextPageToken
            self.operations = operations
            self.unreachable = unreachable
        }
    }
}

public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1ModelOutputStep: Hashable, Sendable, JSON.Coded {
        public var content: [Google.VertexAI.GenaiVertexV1Content]?
        public var error: Google.VertexAI.GoogleRpcStatus?

        public init(content: [Google.VertexAI.GenaiVertexV1Content]? = nil, error: Google.VertexAI.GoogleRpcStatus? = nil) {
            self.content = content
            self.error = error
        }
    }
}

public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1TextContent: Hashable, Sendable, JSON.Coded {
        public var annotations: [Google.VertexAI.GenaiVertexV1TextContentAnnotation]?
        public var text: String?

        public init(annotations: [Google.VertexAI.GenaiVertexV1TextContentAnnotation]? = nil, text: String? = nil) {
            self.annotations = annotations
            self.text = text
        }
    }
}

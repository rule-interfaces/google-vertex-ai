import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1UserInputStep: Hashable, Sendable, JSON.Coded {
        @Named("contentList")
        public var contentList: Google.VertexAI.GenaiVertexV1ContentList?
        @Named("contentString")
        public var contentString: String?

        public init(contentList: Google.VertexAI.GenaiVertexV1ContentList? = nil, contentString: String? = nil) {
            self.contentList = contentList
            self.contentString = contentString
        }
    }
}

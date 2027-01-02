import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1ResponseFormatList: Hashable, Sendable, JSON.Coded {
        @Named("responseFormats")
        public var responseFormats: [Google.VertexAI.GenaiVertexV1ResponseFormat]?

        public init(responseFormats: [Google.VertexAI.GenaiVertexV1ResponseFormat]? = nil) {
            self.responseFormats = responseFormats
        }
    }
}

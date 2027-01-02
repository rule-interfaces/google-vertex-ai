import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RagChunkPageSpan: Hashable, Sendable, JSON.Coded {
        @Named("firstPage")
        public var firstPage: Int32?
        @Named("lastPage")
        public var lastPage: Int32?

        public init(firstPage: Int32? = nil, lastPage: Int32? = nil) {
            self.firstPage = firstPage
            self.lastPage = lastPage
        }
    }
}

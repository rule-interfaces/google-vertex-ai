import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Fact: Hashable, Sendable, JSON.Coded {
        public var chunk: Google.VertexAI.GoogleCloudAiplatformV1RagChunk?
        public var query: String?
        public var score: Double?
        public var summary: String?
        public var title: String?
        public var uri: String?
        @Named("vectorDistance")
        public var vectorDistance: Double?

        public init(
            chunk: Google.VertexAI.GoogleCloudAiplatformV1RagChunk? = nil,
            query: String? = nil,
            score: Double? = nil,
            summary: String? = nil,
            title: String? = nil,
            uri: String? = nil,
            vectorDistance: Double? = nil
        ) {
            self.chunk = chunk
            self.query = query
            self.score = score
            self.summary = summary
            self.title = title
            self.uri = uri
            self.vectorDistance = vectorDistance
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RougeSpec: Hashable, Sendable, JSON.Coded {
        @Named("rougeType")
        public var rougeType: String?
        @Named("splitSummaries")
        public var splitSummaries: Bool?
        @Named("useStemmer")
        public var useStemmer: Bool?

        public init(rougeType: String? = nil, splitSummaries: Bool? = nil, useStemmer: Bool? = nil) {
            self.rougeType = rougeType
            self.splitSummaries = splitSummaries
            self.useStemmer = useStemmer
        }
    }
}

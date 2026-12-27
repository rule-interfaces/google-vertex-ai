import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Claim: Hashable, Sendable, JSON.Coded {
        @Named("endIndex")
        public var endIndex: Int32?
        @Named("factIndexes")
        public var factIndexes: [Int32]?
        public var score: Double?
        @Named("startIndex")
        public var startIndex: Int32?

        public init(endIndex: Int32? = nil, factIndexes: [Int32]? = nil, score: Double? = nil, startIndex: Int32? = nil) {
            self.endIndex = endIndex
            self.factIndexes = factIndexes
            self.score = score
            self.startIndex = startIndex
        }
    }
}

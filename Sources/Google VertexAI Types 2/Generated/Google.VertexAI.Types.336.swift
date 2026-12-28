import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GroundingSupport: Hashable, Sendable, JSON.Coded {
        @Named("confidenceScores")
        public var confidenceScores: [Double]?
        @Named("groundingChunkIndices")
        public var groundingChunkIndices: [Int32]?
        @Named("renderedParts")
        public var renderedParts: [Int32]?
        public var segment: Google.VertexAI.GoogleCloudAiplatformV1Segment?

        public init(confidenceScores: [Double]? = nil, groundingChunkIndices: [Int32]? = nil, renderedParts: [Int32]? = nil, segment: Google.VertexAI.GoogleCloudAiplatformV1Segment? = nil) {
            self.confidenceScores = confidenceScores
            self.groundingChunkIndices = groundingChunkIndices
            self.renderedParts = renderedParts
            self.segment = segment
        }
    }
}

import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1IndexDatapoint: Hashable, Sendable, JSON.Coded {
        @Named("crowdingTag")
        public var crowdingTag: Google.VertexAI.GoogleCloudAiplatformV1IndexDatapointCrowdingTag?
        @Named("datapointId")
        public var datapointId: String?
        @Named("embeddingMetadata")
        public var embeddingMetadata: [String: JSON]?
        @Named("featureVector")
        public var featureVector: [Google.ProtocolBuffers.Floating]?
        @Named("numericRestricts")
        public var numericRestricts: [Google.VertexAI.GoogleCloudAiplatformV1IndexDatapointNumericRestriction]?
        public var restricts: [Google.VertexAI.GoogleCloudAiplatformV1IndexDatapointRestriction]?
        @Named("sparseEmbedding")
        public var sparseEmbedding: Google.VertexAI.GoogleCloudAiplatformV1IndexDatapointSparseEmbedding?

        public init(
            crowdingTag: Google.VertexAI.GoogleCloudAiplatformV1IndexDatapointCrowdingTag? = nil,
            datapointId: String? = nil,
            embeddingMetadata: [String: JSON]? = nil,
            featureVector: [Google.ProtocolBuffers.Floating]? = nil,
            numericRestricts: [Google.VertexAI.GoogleCloudAiplatformV1IndexDatapointNumericRestriction]? = nil,
            restricts: [Google.VertexAI.GoogleCloudAiplatformV1IndexDatapointRestriction]? = nil,
            sparseEmbedding: Google.VertexAI.GoogleCloudAiplatformV1IndexDatapointSparseEmbedding? = nil
        ) {
            self.crowdingTag = crowdingTag
            self.datapointId = datapointId
            self.embeddingMetadata = embeddingMetadata
            self.featureVector = featureVector
            self.numericRestricts = numericRestricts
            self.restricts = restricts
            self.sparseEmbedding = sparseEmbedding
        }
    }
}

import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SpeculativeDecodingSpec: Hashable, Sendable, JSON.Coded {
        @Named("draftModelSpeculation")
        public var draftModelSpeculation: Google.VertexAI.GoogleCloudAiplatformV1SpeculativeDecodingSpecDraftModelSpeculation?
        @Named("ngramSpeculation")
        public var ngramSpeculation: Google.VertexAI.GoogleCloudAiplatformV1SpeculativeDecodingSpecNgramSpeculation?
        @Named("speculativeTokenCount")
        public var speculativeTokenCount: Int32?

        public init(
            draftModelSpeculation: Google.VertexAI.GoogleCloudAiplatformV1SpeculativeDecodingSpecDraftModelSpeculation? = nil,
            ngramSpeculation: Google.VertexAI.GoogleCloudAiplatformV1SpeculativeDecodingSpecNgramSpeculation? = nil,
            speculativeTokenCount: Int32? = nil
        ) {
            self.draftModelSpeculation = draftModelSpeculation
            self.ngramSpeculation = ngramSpeculation
            self.speculativeTokenCount = speculativeTokenCount
        }
    }
}

import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1VertexRagStoreRagResource: Hashable, Sendable, JSON.Coded {
        @Named("ragCorpus")
        public var ragCorpus: String?
        @Named("ragFileIds")
        public var ragFileIds: [String]?

        public init(ragCorpus: String? = nil, ragFileIds: [String]? = nil) {
            self.ragCorpus = ragCorpus
            self.ragFileIds = ragFileIds
        }
    }
}

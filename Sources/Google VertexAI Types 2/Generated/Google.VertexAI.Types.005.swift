import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1CountTokensResponse: Hashable, Sendable, JSON.Coded {
        @Named("promptTokensDetails")
        public var promptTokensDetails: [Google.VertexAI.GoogleCloudAiplatformV1ModalityTokenCount]?
        @Named("totalBillableCharacters")
        public var totalBillableCharacters: Int32?
        @Named("totalTokens")
        public var totalTokens: Int32?

        public init(promptTokensDetails: [Google.VertexAI.GoogleCloudAiplatformV1ModalityTokenCount]? = nil, totalBillableCharacters: Int32? = nil, totalTokens: Int32? = nil) {
            self.promptTokensDetails = promptTokensDetails
            self.totalBillableCharacters = totalBillableCharacters
            self.totalTokens = totalTokens
        }
    }
}

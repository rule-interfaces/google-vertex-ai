import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SpeculativeDecodingSpecDraftModelSpeculation: Hashable, Sendable, JSON.Coded {
        @Named("draftModel")
        public var draftModel: String?

        public init(draftModel: String? = nil) {
            self.draftModel = draftModel
        }
    }
}

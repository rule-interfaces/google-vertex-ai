import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1MemoryBankCustomizationConfigConsolidationConfig: Hashable, Sendable, JSON.Coded {
        @Named("revisionsPerCandidateCount")
        public var revisionsPerCandidateCount: Int32?

        public init(revisionsPerCandidateCount: Int32? = nil) {
            self.revisionsPerCandidateCount = revisionsPerCandidateCount
        }
    }
}

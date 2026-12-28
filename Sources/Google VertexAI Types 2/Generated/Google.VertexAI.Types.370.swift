public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1LogprobsResultTopCandidates: Hashable, Sendable, JSON.Coded {
        public var candidates: [Google.VertexAI.GoogleCloudAiplatformV1LogprobsResultCandidate]?

        public init(candidates: [Google.VertexAI.GoogleCloudAiplatformV1LogprobsResultCandidate]? = nil) {
            self.candidates = candidates
        }
    }
}

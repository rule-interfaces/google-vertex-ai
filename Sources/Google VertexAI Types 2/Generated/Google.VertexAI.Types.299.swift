import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1LogprobsResult: Hashable, Sendable, JSON.Coded {
        @Named("chosenCandidates")
        public var chosenCandidates: [Google.VertexAI.GoogleCloudAiplatformV1LogprobsResultCandidate]?
        @Named("topCandidates")
        public var topCandidates: [Google.VertexAI.GoogleCloudAiplatformV1LogprobsResultTopCandidates]?

        public init(
            chosenCandidates: [Google.VertexAI.GoogleCloudAiplatformV1LogprobsResultCandidate]? = nil,
            topCandidates: [Google.VertexAI.GoogleCloudAiplatformV1LogprobsResultTopCandidates]? = nil
        ) {
            self.chosenCandidates = chosenCandidates
            self.topCandidates = topCandidates
        }
    }
}

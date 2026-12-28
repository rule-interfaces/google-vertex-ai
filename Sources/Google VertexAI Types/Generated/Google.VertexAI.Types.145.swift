import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListOptimalTrialsResponse: Hashable, Sendable, JSON.Coded {
        @Named("optimalTrials")
        public var optimalTrials: [Google.VertexAI.GoogleCloudAiplatformV1Trial]?

        public init(optimalTrials: [Google.VertexAI.GoogleCloudAiplatformV1Trial]? = nil) {
            self.optimalTrials = optimalTrials
        }
    }
}

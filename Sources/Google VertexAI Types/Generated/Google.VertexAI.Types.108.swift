import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1NasJobSpec: Hashable, Sendable, JSON.Coded {
        @Named("multiTrialAlgorithmSpec")
        public var multiTrialAlgorithmSpec: Google.VertexAI.GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpec?
        @Named("resumeNasJobId")
        public var resumeNasJobId: String?
        @Named("searchSpaceSpec")
        public var searchSpaceSpec: String?

        @inline(never)
        public init(multiTrialAlgorithmSpec: Google.VertexAI.GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpec? = nil, resumeNasJobId: String? = nil, searchSpaceSpec: String? = nil) {
            self.multiTrialAlgorithmSpec = multiTrialAlgorithmSpec
            self.resumeNasJobId = resumeNasJobId
            self.searchSpaceSpec = searchSpaceSpec
        }
    }
}

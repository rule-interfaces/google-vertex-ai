import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpecSearchTrialSpec: Hashable, Sendable, JSON.Coded {
        @Named("maxFailedTrialCount")
        public var maxFailedTrialCount: Int32?
        @Named("maxParallelTrialCount")
        public var maxParallelTrialCount: Int32?
        @Named("maxTrialCount")
        public var maxTrialCount: Int32?
        @Named("searchTrialJobSpec")
        public var searchTrialJobSpec: Google.VertexAI.GoogleCloudAiplatformV1CustomJobSpec?

        public init(
            maxFailedTrialCount: Int32? = nil,
            maxParallelTrialCount: Int32? = nil,
            maxTrialCount: Int32? = nil,
            searchTrialJobSpec: Google.VertexAI.GoogleCloudAiplatformV1CustomJobSpec? = nil
        ) {
            self.maxFailedTrialCount = maxFailedTrialCount
            self.maxParallelTrialCount = maxParallelTrialCount
            self.maxTrialCount = maxTrialCount
            self.searchTrialJobSpec = searchTrialJobSpec
        }
    }
}

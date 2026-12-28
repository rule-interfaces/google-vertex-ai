import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1TuningDataStats: Hashable, Sendable, JSON.Coded {
        @Named("preferenceOptimizationDataStats")
        public var preferenceOptimizationDataStats: Google.VertexAI.GoogleCloudAiplatformV1PreferenceOptimizationDataStats?
        @Named("supervisedTuningDataStats")
        public var supervisedTuningDataStats: Google.VertexAI.GoogleCloudAiplatformV1SupervisedTuningDataStats?

        @inline(never)
        public init(
            preferenceOptimizationDataStats: Google.VertexAI.GoogleCloudAiplatformV1PreferenceOptimizationDataStats? = nil,
            supervisedTuningDataStats: Google.VertexAI.GoogleCloudAiplatformV1SupervisedTuningDataStats? = nil
        ) {
            self.preferenceOptimizationDataStats = preferenceOptimizationDataStats
            self.supervisedTuningDataStats = supervisedTuningDataStats
        }
    }
}

public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PreferenceOptimizationDataStats: Hashable, Sendable, JSON.Coded {
        @Named("droppedExampleIndices")
        public var droppedExampleIndices: [Coder::Coder.Text<Int64>]?
        @Named("droppedExampleReasons")
        public var droppedExampleReasons: [String]?
        @Named("scoreVariancePerExampleDistribution")
        public var scoreVariancePerExampleDistribution: Google.VertexAI.GoogleCloudAiplatformV1DatasetDistribution?
        @Named("scoresDistribution")
        public var scoresDistribution: Google.VertexAI.GoogleCloudAiplatformV1DatasetDistribution?
        @Named("totalBillableTokenCount")
        public var totalBillableTokenCount: Coder::Coder.Text<Int64>?
        @Named("tuningDatasetExampleCount")
        public var tuningDatasetExampleCount: Coder::Coder.Text<Int64>?
        @Named("tuningStepCount")
        public var tuningStepCount: Coder::Coder.Text<Int64>?
        @Named("userDatasetExamples")
        public var userDatasetExamples: [Google.VertexAI.GoogleCloudAiplatformV1GeminiPreferenceExample]?
        @Named("userInputTokenDistribution")
        public var userInputTokenDistribution: Google.VertexAI.GoogleCloudAiplatformV1DatasetDistribution?
        @Named("userOutputTokenDistribution")
        public var userOutputTokenDistribution: Google.VertexAI.GoogleCloudAiplatformV1DatasetDistribution?

        public init(
            droppedExampleIndices: [Coder::Coder.Text<Int64>]? = nil,
            droppedExampleReasons: [String]? = nil,
            scoreVariancePerExampleDistribution: Google.VertexAI.GoogleCloudAiplatformV1DatasetDistribution? = nil,
            scoresDistribution: Google.VertexAI.GoogleCloudAiplatformV1DatasetDistribution? = nil,
            totalBillableTokenCount: Coder::Coder.Text<Int64>? = nil,
            tuningDatasetExampleCount: Coder::Coder.Text<Int64>? = nil,
            tuningStepCount: Coder::Coder.Text<Int64>? = nil,
            userDatasetExamples: [Google.VertexAI.GoogleCloudAiplatformV1GeminiPreferenceExample]? = nil,
            userInputTokenDistribution: Google.VertexAI.GoogleCloudAiplatformV1DatasetDistribution? = nil,
            userOutputTokenDistribution: Google.VertexAI.GoogleCloudAiplatformV1DatasetDistribution? = nil
        ) {
            self.droppedExampleIndices = droppedExampleIndices
            self.droppedExampleReasons = droppedExampleReasons
            self.scoreVariancePerExampleDistribution = scoreVariancePerExampleDistribution
            self.scoresDistribution = scoresDistribution
            self.totalBillableTokenCount = totalBillableTokenCount
            self.tuningDatasetExampleCount = tuningDatasetExampleCount
            self.tuningStepCount = tuningStepCount
            self.userDatasetExamples = userDatasetExamples
            self.userInputTokenDistribution = userInputTokenDistribution
            self.userOutputTokenDistribution = userOutputTokenDistribution
        }
    }
}

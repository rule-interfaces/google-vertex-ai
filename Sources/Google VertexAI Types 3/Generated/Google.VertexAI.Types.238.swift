public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SupervisedTuningDataStats: Hashable, Sendable, JSON.Coded {
        @Named("droppedExampleReasons")
        public var droppedExampleReasons: [String]?
        @Named("totalBillableCharacterCount")
        public var totalBillableCharacterCount: Coder::Coder.Text<Int64>?
        @Named("totalBillableTokenCount")
        public var totalBillableTokenCount: Coder::Coder.Text<Int64>?
        @Named("totalTruncatedExampleCount")
        public var totalTruncatedExampleCount: Coder::Coder.Text<Int64>?
        @Named("totalTuningCharacterCount")
        public var totalTuningCharacterCount: Coder::Coder.Text<Int64>?
        @Named("truncatedExampleIndices")
        public var truncatedExampleIndices: [Coder::Coder.Text<Int64>]?
        @Named("tuningDatasetExampleCount")
        public var tuningDatasetExampleCount: Coder::Coder.Text<Int64>?
        @Named("tuningStepCount")
        public var tuningStepCount: Coder::Coder.Text<Int64>?
        @Named("userDatasetExamples")
        public var userDatasetExamples: [Google.VertexAI.GoogleCloudAiplatformV1Content]?
        @Named("userInputTokenDistribution")
        public var userInputTokenDistribution: Google.VertexAI.GoogleCloudAiplatformV1SupervisedTuningDatasetDistribution?
        @Named("userMessagePerExampleDistribution")
        public var userMessagePerExampleDistribution: Google.VertexAI.GoogleCloudAiplatformV1SupervisedTuningDatasetDistribution?
        @Named("userOutputTokenDistribution")
        public var userOutputTokenDistribution: Google.VertexAI.GoogleCloudAiplatformV1SupervisedTuningDatasetDistribution?

        public init(
            droppedExampleReasons: [String]? = nil,
            totalBillableCharacterCount: Coder::Coder.Text<Int64>? = nil,
            totalBillableTokenCount: Coder::Coder.Text<Int64>? = nil,
            totalTruncatedExampleCount: Coder::Coder.Text<Int64>? = nil,
            totalTuningCharacterCount: Coder::Coder.Text<Int64>? = nil,
            truncatedExampleIndices: [Coder::Coder.Text<Int64>]? = nil,
            tuningDatasetExampleCount: Coder::Coder.Text<Int64>? = nil,
            tuningStepCount: Coder::Coder.Text<Int64>? = nil,
            userDatasetExamples: [Google.VertexAI.GoogleCloudAiplatformV1Content]? = nil,
            userInputTokenDistribution: Google.VertexAI.GoogleCloudAiplatformV1SupervisedTuningDatasetDistribution? = nil,
            userMessagePerExampleDistribution: Google.VertexAI.GoogleCloudAiplatformV1SupervisedTuningDatasetDistribution? = nil,
            userOutputTokenDistribution: Google.VertexAI.GoogleCloudAiplatformV1SupervisedTuningDatasetDistribution? = nil
        ) {
            self.droppedExampleReasons = droppedExampleReasons
            self.totalBillableCharacterCount = totalBillableCharacterCount
            self.totalBillableTokenCount = totalBillableTokenCount
            self.totalTruncatedExampleCount = totalTruncatedExampleCount
            self.totalTuningCharacterCount = totalTuningCharacterCount
            self.truncatedExampleIndices = truncatedExampleIndices
            self.tuningDatasetExampleCount = tuningDatasetExampleCount
            self.tuningStepCount = tuningStepCount
            self.userDatasetExamples = userDatasetExamples
            self.userInputTokenDistribution = userInputTokenDistribution
            self.userMessagePerExampleDistribution = userMessagePerExampleDistribution
            self.userOutputTokenDistribution = userOutputTokenDistribution
        }
    }
}

public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ActiveLearningConfig: Hashable, Sendable, JSON.Coded {
        @Named("maxDataItemCount")
        public var maxDataItemCount: Coder::Coder.Text<Int64>?
        @Named("maxDataItemPercentage")
        public var maxDataItemPercentage: Int32?
        @Named("sampleConfig")
        public var sampleConfig: Google.VertexAI.GoogleCloudAiplatformV1SampleConfig?
        @Named("trainingConfig")
        public var trainingConfig: Google.VertexAI.GoogleCloudAiplatformV1TrainingConfig?

        public init(
            maxDataItemCount: Coder::Coder.Text<Int64>? = nil,
            maxDataItemPercentage: Int32? = nil,
            sampleConfig: Google.VertexAI.GoogleCloudAiplatformV1SampleConfig? = nil,
            trainingConfig: Google.VertexAI.GoogleCloudAiplatformV1TrainingConfig? = nil
        ) {
            self.maxDataItemCount = maxDataItemCount
            self.maxDataItemPercentage = maxDataItemPercentage
            self.sampleConfig = sampleConfig
            self.trainingConfig = trainingConfig
        }
    }
}

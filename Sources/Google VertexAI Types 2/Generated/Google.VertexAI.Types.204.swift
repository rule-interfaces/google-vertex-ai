public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1TrainingConfig: Hashable, Sendable, JSON.Coded {
        @Named("timeoutTrainingMilliHours")
        public var timeoutTrainingMilliHours: Coder::Coder.Text<Int64>?

        public init(timeoutTrainingMilliHours: Coder::Coder.Text<Int64>? = nil) {
            self.timeoutTrainingMilliHours = timeoutTrainingMilliHours
        }
    }
}

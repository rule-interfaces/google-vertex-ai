public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1TunedModelCheckpoint: Hashable, Sendable, JSON.Coded {
        @Named("checkpointId")
        public var checkpointId: String?
        public var endpoint: String?
        public var epoch: Coder::Coder.Text<Int64>?
        public var step: Coder::Coder.Text<Int64>?

        public init(checkpointId: String? = nil, endpoint: String? = nil, epoch: Coder::Coder.Text<Int64>? = nil, step: Coder::Coder.Text<Int64>? = nil) {
            self.checkpointId = checkpointId
            self.endpoint = endpoint
            self.epoch = epoch
            self.step = step
        }
    }
}

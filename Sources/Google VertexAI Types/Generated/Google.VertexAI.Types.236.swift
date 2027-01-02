public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1TimeSeriesDataPoint: Hashable, Sendable, JSON.Coded {
        public var blobs: Google.VertexAI.GoogleCloudAiplatformV1TensorboardBlobSequence?
        public var scalar: Google.VertexAI.GoogleCloudAiplatformV1Scalar?
        public var step: Coder::Coder.Text<Int64>?
        public var tensor: Google.VertexAI.GoogleCloudAiplatformV1TensorboardTensor?
        @Named("wallTime")
        public var wallTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            blobs: Google.VertexAI.GoogleCloudAiplatformV1TensorboardBlobSequence? = nil,
            scalar: Google.VertexAI.GoogleCloudAiplatformV1Scalar? = nil,
            step: Coder::Coder.Text<Int64>? = nil,
            tensor: Google.VertexAI.GoogleCloudAiplatformV1TensorboardTensor? = nil,
            wallTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.blobs = blobs
            self.scalar = scalar
            self.step = step
            self.tensor = tensor
            self.wallTime = wallTime
        }
    }
}

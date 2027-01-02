public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1TensorboardTimeSeriesMetadata: Hashable, Sendable, JSON.Coded {
        @Named("maxBlobSequenceLength")
        public var maxBlobSequenceLength: Coder::Coder.Text<Int64>?
        @Named("maxStep")
        public var maxStep: Coder::Coder.Text<Int64>?
        @Named("maxWallTime")
        public var maxWallTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(maxBlobSequenceLength: Coder::Coder.Text<Int64>? = nil, maxStep: Coder::Coder.Text<Int64>? = nil, maxWallTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.maxBlobSequenceLength = maxBlobSequenceLength
            self.maxStep = maxStep
            self.maxWallTime = maxWallTime
        }
    }
}

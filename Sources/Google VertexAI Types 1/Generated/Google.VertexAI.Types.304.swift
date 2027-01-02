public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1StudyTimeConstraint: Hashable, Sendable, JSON.Coded {
        @Named("endTime")
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("maxDuration")
        public var maxDuration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?

        public init(endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, maxDuration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil) {
            self.endTime = endTime
            self.maxDuration = maxDuration
        }
    }
}

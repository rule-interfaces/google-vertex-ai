public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1MemoryGenerationTriggerConfigGenerationTriggerRule: Hashable, Sendable, JSON.Coded {
        @Named("eventCount")
        public var eventCount: Int32?
        @Named("fixedInterval")
        public var fixedInterval: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("idleDuration")
        public var idleDuration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("overlapEventCount")
        public var overlapEventCount: Int32?

        public init(
            eventCount: Int32? = nil,
            fixedInterval: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            idleDuration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            overlapEventCount: Int32? = nil
        ) {
            self.eventCount = eventCount
            self.fixedInterval = fixedInterval
            self.idleDuration = idleDuration
            self.overlapEventCount = overlapEventCount
        }
    }
}

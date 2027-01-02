public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1IngestionDirectContentsSourceEvent: Hashable, Sendable, JSON.Coded {
        public var content: Google.VertexAI.GoogleCloudAiplatformV1Content?
        @Named("eventId")
        public var eventId: String?
        @Named("eventTime")
        public var eventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(content: Google.VertexAI.GoogleCloudAiplatformV1Content? = nil, eventId: String? = nil, eventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.content = content
            self.eventId = eventId
            self.eventTime = eventTime
        }
    }
}

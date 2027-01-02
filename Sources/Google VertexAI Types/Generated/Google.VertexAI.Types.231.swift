public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SessionEvent: Hashable, Sendable, JSON.Coded {
        public var actions: Google.VertexAI.GoogleCloudAiplatformV1EventActions?
        public var author: String?
        public var content: Google.VertexAI.GoogleCloudAiplatformV1Content?
        @Named("errorCode")
        public var errorCode: String?
        @Named("errorMessage")
        public var errorMessage: String?
        @Named("eventMetadata")
        public var eventMetadata: Google.VertexAI.GoogleCloudAiplatformV1EventMetadata?
        @Named("invocationId")
        public var invocationId: String?
        public var name: String?
        @Named("rawEvent")
        public var rawEvent: [String: JSON]?
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            actions: Google.VertexAI.GoogleCloudAiplatformV1EventActions? = nil,
            author: String? = nil,
            content: Google.VertexAI.GoogleCloudAiplatformV1Content? = nil,
            errorCode: String? = nil,
            errorMessage: String? = nil,
            eventMetadata: Google.VertexAI.GoogleCloudAiplatformV1EventMetadata? = nil,
            invocationId: String? = nil,
            name: String? = nil,
            rawEvent: [String: JSON]? = nil,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.actions = actions
            self.author = author
            self.content = content
            self.errorCode = errorCode
            self.errorMessage = errorMessage
            self.eventMetadata = eventMetadata
            self.invocationId = invocationId
            self.name = name
            self.rawEvent = rawEvent
            self.timestamp = timestamp
        }
    }
}

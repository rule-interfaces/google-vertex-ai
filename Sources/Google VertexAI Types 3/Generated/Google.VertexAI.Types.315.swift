public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluationInstanceDeprecatedAgentDataAgentEvent: Hashable, Sendable, JSON.Coded {
        @Named("activeTools")
        public var activeTools: [Google.VertexAI.GoogleCloudAiplatformV1Tool]?
        public var author: String?
        public var content: Google.VertexAI.GoogleCloudAiplatformV1Content?
        @Named("eventTime")
        public var eventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("stateDelta")
        public var stateDelta: [String: JSON]?

        public init(
            activeTools: [Google.VertexAI.GoogleCloudAiplatformV1Tool]? = nil,
            author: String? = nil,
            content: Google.VertexAI.GoogleCloudAiplatformV1Content? = nil,
            eventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            stateDelta: [String: JSON]? = nil
        ) {
            self.activeTools = activeTools
            self.author = author
            self.content = content
            self.eventTime = eventTime
            self.stateDelta = stateDelta
        }
    }
}

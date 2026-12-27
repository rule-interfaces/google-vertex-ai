public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SlackSourceSlackChannelsSlackChannel: Hashable, Sendable, JSON.Coded {
        @Named("channelId")
        public var channelId: String?
        @Named("endTime")
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(channelId: String? = nil, endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.channelId = channelId
            self.endTime = endTime
            self.startTime = startTime
        }
    }
}

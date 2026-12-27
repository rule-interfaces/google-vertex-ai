public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ScheduleRunResponse: Hashable, Sendable, JSON.Coded {
        @Named("runResponse")
        public var runResponse: String?
        @Named("scheduledRunTime")
        public var scheduledRunTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(runResponse: String? = nil, scheduledRunTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.runResponse = runResponse
            self.scheduledRunTime = scheduledRunTime
        }
    }
}

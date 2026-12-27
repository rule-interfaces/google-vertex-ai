public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FeatureViewSync: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("finalStatus")
        public var finalStatus: Google.VertexAI.GoogleRpcStatus?
        public var name: String?
        @Named("runTime")
        public var runTime: Google.VertexAI.GoogleTypeInterval?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("syncSummary")
        public var syncSummary: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewSyncSyncSummary?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            finalStatus: Google.VertexAI.GoogleRpcStatus? = nil,
            name: String? = nil,
            runTime: Google.VertexAI.GoogleTypeInterval? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            syncSummary: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewSyncSyncSummary? = nil
        ) {
            self.createTime = createTime
            self.finalStatus = finalStatus
            self.name = name
            self.runTime = runTime
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.syncSummary = syncSummary
        }
    }
}

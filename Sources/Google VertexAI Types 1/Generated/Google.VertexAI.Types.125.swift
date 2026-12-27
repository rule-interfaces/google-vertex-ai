public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FeatureViewSyncSyncSummary: Hashable, Sendable, JSON.Coded {
        @Named("rowSynced")
        public var rowSynced: Coder::Coder.Text<Int64>?
        @Named("systemWatermarkTime")
        public var systemWatermarkTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("totalSlot")
        public var totalSlot: Coder::Coder.Text<Int64>?

        public init(rowSynced: Coder::Coder.Text<Int64>? = nil, systemWatermarkTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, totalSlot: Coder::Coder.Text<Int64>? = nil) {
            self.rowSynced = rowSynced
            self.systemWatermarkTime = systemWatermarkTime
            self.totalSlot = totalSlot
        }
    }
}

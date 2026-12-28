public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FeatureViewDirectWriteResponseWriteResponse: Hashable, Sendable, JSON.Coded {
        @Named("dataKey")
        public var dataKey: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewDataKey?
        @Named("onlineStoreWriteTime")
        public var onlineStoreWriteTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(dataKey: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewDataKey? = nil, onlineStoreWriteTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.dataKey = dataKey
            self.onlineStoreWriteTime = onlineStoreWriteTime
        }
    }
}

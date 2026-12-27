public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EntityType: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var etag: String?
        public var labels: [String: String]?
        @Named("monitoringConfig")
        public var monitoringConfig: Google.VertexAI.GoogleCloudAiplatformV1FeaturestoreMonitoringConfig?
        public var name: String?
        @Named("offlineStorageTtlDays")
        public var offlineStorageTtlDays: Int32?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            etag: String? = nil,
            labels: [String: String]? = nil,
            monitoringConfig: Google.VertexAI.GoogleCloudAiplatformV1FeaturestoreMonitoringConfig? = nil,
            name: String? = nil,
            offlineStorageTtlDays: Int32? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.description = description
            self.etag = etag
            self.labels = labels
            self.monitoringConfig = monitoringConfig
            self.name = name
            self.offlineStorageTtlDays = offlineStorageTtlDays
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.updateTime = updateTime
        }
    }
}

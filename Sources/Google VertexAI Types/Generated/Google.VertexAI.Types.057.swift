public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluationSet: Hashable, Sendable, JSON.Coded {
        @Named("agentConfigs")
        public var agentConfigs: [String: Google.VertexAI.GoogleCloudAiplatformV1AgentConfig]?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        @Named("evaluationItems")
        public var evaluationItems: [String]?
        public var labels: [String: String]?
        public var metadata: JSON?
        public var name: String?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            agentConfigs: [String: Google.VertexAI.GoogleCloudAiplatformV1AgentConfig]? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            evaluationItems: [String]? = nil,
            labels: [String: String]? = nil,
            metadata: JSON? = nil,
            name: String? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.agentConfigs = agentConfigs
            self.createTime = createTime
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.evaluationItems = evaluationItems
            self.labels = labels
            self.metadata = metadata
            self.name = name
            self.updateTime = updateTime
        }
    }
}

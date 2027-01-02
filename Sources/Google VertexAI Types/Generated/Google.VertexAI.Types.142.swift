public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SemanticGovernancePolicy: Hashable, Sendable, JSON.Coded {
        public var agent: String?
        @Named("agentIdentity")
        public var agentIdentity: String?
        @Named("agentResponseCustomization")
        public var agentResponseCustomization: Google.VertexAI.GoogleCloudAiplatformV1AgentResponseCustomization?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        @Named("dryRun")
        public var dryRun: Bool?
        public var etag: String?
        @Named("mcpTools")
        public var mcpTools: [Google.VertexAI.GoogleCloudAiplatformV1SemanticGovernancePolicyMcpTool]?
        public var name: String?
        @Named("naturalLanguageConstraint")
        public var naturalLanguageConstraint: String?
        @Named("toolCallRule")
        public var toolCallRule: Google.VertexAI.GoogleCloudAiplatformV1ToolCallRule?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            agent: String? = nil,
            agentIdentity: String? = nil,
            agentResponseCustomization: Google.VertexAI.GoogleCloudAiplatformV1AgentResponseCustomization? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            displayName: String? = nil,
            dryRun: Bool? = nil,
            etag: String? = nil,
            mcpTools: [Google.VertexAI.GoogleCloudAiplatformV1SemanticGovernancePolicyMcpTool]? = nil,
            name: String? = nil,
            naturalLanguageConstraint: String? = nil,
            toolCallRule: Google.VertexAI.GoogleCloudAiplatformV1ToolCallRule? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.agent = agent
            self.agentIdentity = agentIdentity
            self.agentResponseCustomization = agentResponseCustomization
            self.createTime = createTime
            self.description = description
            self.displayName = displayName
            self.dryRun = dryRun
            self.etag = etag
            self.mcpTools = mcpTools
            self.name = name
            self.naturalLanguageConstraint = naturalLanguageConstraint
            self.toolCallRule = toolCallRule
            self.updateTime = updateTime
        }
    }
}

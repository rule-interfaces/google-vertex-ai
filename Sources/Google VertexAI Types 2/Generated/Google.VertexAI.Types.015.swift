public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Agent: Hashable, Sendable, JSON.Coded {
        @Named("agentIdentity")
        public var agentIdentity: Google.VertexAI.GoogleCloudAiplatformV1AgentIdentity?
        @Named("aiApplication")
        public var aiApplication: String?
        @Named("allowedTeammates")
        public var allowedTeammates: Google.VertexAI.GoogleCloudAiplatformV1AllowedTeammates?
        public var baseAgent: String?
        public var baseEnvironment: JSON?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("effectiveIdentity")
        public var effectiveIdentity: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var id: String?
        @Named("memoryConfig")
        public var memoryConfig: Google.VertexAI.GoogleCloudAiplatformV1AgentMemoryConfig?
        public var metadata: [String: String]?
        @Named("modelConfig")
        public var modelConfig: Google.VertexAI.GoogleCloudAiplatformV1AgentModelConfig?
        public var name: String?
        public var object: String?
        @Named("observabilityConfig")
        public var observabilityConfig: Google.VertexAI.GoogleCloudAiplatformV1ObservabilityConfig?
        public var owner: Google.VertexAI.GoogleCloudAiplatformV1Principal?
        public var persona: Google.VertexAI.GoogleCloudAiplatformV1Persona?
        public var status: Google.VertexAI.GoogleCloudAiplatformV1AgentStatus?
        public var systemInstruction: String?
        public var tools: [Google.VertexAI.GoogleCloudAiplatformV1AgentTool]?
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            agentIdentity: Google.VertexAI.GoogleCloudAiplatformV1AgentIdentity? = nil,
            aiApplication: String? = nil,
            allowedTeammates: Google.VertexAI.GoogleCloudAiplatformV1AllowedTeammates? = nil,
            baseAgent: String? = nil,
            baseEnvironment: JSON? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            effectiveIdentity: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            id: String? = nil,
            memoryConfig: Google.VertexAI.GoogleCloudAiplatformV1AgentMemoryConfig? = nil,
            metadata: [String: String]? = nil,
            modelConfig: Google.VertexAI.GoogleCloudAiplatformV1AgentModelConfig? = nil,
            name: String? = nil,
            object: String? = nil,
            observabilityConfig: Google.VertexAI.GoogleCloudAiplatformV1ObservabilityConfig? = nil,
            owner: Google.VertexAI.GoogleCloudAiplatformV1Principal? = nil,
            persona: Google.VertexAI.GoogleCloudAiplatformV1Persona? = nil,
            status: Google.VertexAI.GoogleCloudAiplatformV1AgentStatus? = nil,
            systemInstruction: String? = nil,
            tools: [Google.VertexAI.GoogleCloudAiplatformV1AgentTool]? = nil,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.agentIdentity = agentIdentity
            self.aiApplication = aiApplication
            self.allowedTeammates = allowedTeammates
            self.baseAgent = baseAgent
            self.baseEnvironment = baseEnvironment
            self.created = created
            self.description = description
            self.effectiveIdentity = effectiveIdentity
            self.encryptionSpec = encryptionSpec
            self.id = id
            self.memoryConfig = memoryConfig
            self.metadata = metadata
            self.modelConfig = modelConfig
            self.name = name
            self.object = object
            self.observabilityConfig = observabilityConfig
            self.owner = owner
            self.persona = persona
            self.status = status
            self.systemInstruction = systemInstruction
            self.tools = tools
            self.updated = updated
        }
    }
}

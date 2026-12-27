public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1CachedContent: Hashable, Sendable, JSON.Coded {
        public var contents: [Google.VertexAI.GoogleCloudAiplatformV1Content]?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        @Named("expireTime")
        public var expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var model: String?
        public var name: String?
        @Named("systemInstruction")
        public var systemInstruction: Google.VertexAI.GoogleCloudAiplatformV1Content?
        @Named("toolConfig")
        public var toolConfig: Google.VertexAI.GoogleCloudAiplatformV1ToolConfig?
        public var tools: [Google.VertexAI.GoogleCloudAiplatformV1Tool]?
        public var ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("usageMetadata")
        public var usageMetadata: Google.VertexAI.GoogleCloudAiplatformV1CachedContentUsageMetadata?

        public init(
            contents: [Google.VertexAI.GoogleCloudAiplatformV1Content]? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            model: String? = nil,
            name: String? = nil,
            systemInstruction: Google.VertexAI.GoogleCloudAiplatformV1Content? = nil,
            toolConfig: Google.VertexAI.GoogleCloudAiplatformV1ToolConfig? = nil,
            tools: [Google.VertexAI.GoogleCloudAiplatformV1Tool]? = nil,
            ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            usageMetadata: Google.VertexAI.GoogleCloudAiplatformV1CachedContentUsageMetadata? = nil
        ) {
            self.contents = contents
            self.createTime = createTime
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.expireTime = expireTime
            self.model = model
            self.name = name
            self.systemInstruction = systemInstruction
            self.toolConfig = toolConfig
            self.tools = tools
            self.ttl = ttl
            self.updateTime = updateTime
            self.usageMetadata = usageMetadata
        }
    }
}

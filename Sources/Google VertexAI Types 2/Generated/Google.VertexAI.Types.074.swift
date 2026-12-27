public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1MemoryRevision: Hashable, Sendable, JSON.Coded {
        public var context: String?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("expireTime")
        public var expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("extractedMemories")
        public var extractedMemories: [Google.VertexAI.GoogleCloudAiplatformV1IntermediateExtractedMemory]?
        public var fact: String?
        public var labels: [String: String]?
        public var name: String?
        @Named("structuredData")
        public var structuredData: [String: JSON]?

        public init(
            context: String? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            extractedMemories: [Google.VertexAI.GoogleCloudAiplatformV1IntermediateExtractedMemory]? = nil,
            fact: String? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            structuredData: [String: JSON]? = nil
        ) {
            self.context = context
            self.createTime = createTime
            self.expireTime = expireTime
            self.extractedMemories = extractedMemories
            self.fact = fact
            self.labels = labels
            self.name = name
            self.structuredData = structuredData
        }
    }
}

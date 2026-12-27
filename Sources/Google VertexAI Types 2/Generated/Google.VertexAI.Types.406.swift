public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1MemoryBankCustomizationConfigGenerateMemoriesExampleGeneratedMemory: Hashable, Sendable, JSON.Coded {
        public var fact: String?
        public var topics: [Google.VertexAI.GoogleCloudAiplatformV1MemoryTopicId]?

        public init(fact: String? = nil, topics: [Google.VertexAI.GoogleCloudAiplatformV1MemoryTopicId]? = nil) {
            self.fact = fact
            self.topics = topics
        }
    }
}

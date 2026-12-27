public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1MemoryBankCustomizationConfigMemoryTopicCustomMemoryTopic: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var label: String?

        public init(description: String? = nil, label: String? = nil) {
            self.description = description
            self.label = label
        }
    }
}

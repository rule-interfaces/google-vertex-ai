import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1MemoryBankCustomizationConfigMemoryTopic: Hashable, Sendable, JSON.Coded {
        @Named("customMemoryTopic")
        public var customMemoryTopic: Google.VertexAI.GoogleCloudAiplatformV1MemoryBankCustomizationConfigMemoryTopicCustomMemoryTopic?
        @Named("managedMemoryTopic")
        public var managedMemoryTopic: Google.VertexAI.GoogleCloudAiplatformV1MemoryBankCustomizationConfigMemoryTopicManagedMemoryTopic?

        public init(
            customMemoryTopic: Google.VertexAI.GoogleCloudAiplatformV1MemoryBankCustomizationConfigMemoryTopicCustomMemoryTopic? = nil,
            managedMemoryTopic: Google.VertexAI.GoogleCloudAiplatformV1MemoryBankCustomizationConfigMemoryTopicManagedMemoryTopic? = nil
        ) {
            self.customMemoryTopic = customMemoryTopic
            self.managedMemoryTopic = managedMemoryTopic
        }
    }
}

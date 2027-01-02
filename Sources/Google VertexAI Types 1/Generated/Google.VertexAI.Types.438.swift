import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1MemoryBankCustomizationConfigMemoryTopicManagedMemoryTopic: Hashable, Sendable, JSON.Coded {
        @Named("managedTopicEnum")
        public var managedTopicEnum: Google.VertexAI.GoogleCloudAiplatformV1MemoryBankCustomizationConfigMemoryTopicManagedMemoryTopic.ManagedTopicEnum?

        public init(managedTopicEnum: Google.VertexAI.GoogleCloudAiplatformV1MemoryBankCustomizationConfigMemoryTopicManagedMemoryTopic.ManagedTopicEnum? = nil) {
            self.managedTopicEnum = managedTopicEnum
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1MemoryBankCustomizationConfigMemoryTopicManagedMemoryTopic.ManagedTopicEnum {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MANAGED_TOPIC_ENUM_UNSPECIFIED": .managedTopicEnumUnspecified
            case "USER_PERSONAL_INFO": .userPersonalInfo
            case "USER_PREFERENCES": .userPreferences
            case "KEY_CONVERSATION_DETAILS": .keyConversationDetails
            case "EXPLICIT_INSTRUCTIONS": .explicitInstructions
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .managedTopicEnumUnspecified: "MANAGED_TOPIC_ENUM_UNSPECIFIED"
        case .userPersonalInfo: "USER_PERSONAL_INFO"
        case .userPreferences: "USER_PREFERENCES"
        case .keyConversationDetails: "KEY_CONVERSATION_DETAILS"
        case .explicitInstructions: "EXPLICIT_INSTRUCTIONS"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1MemoryBankCustomizationConfigMemoryTopicManagedMemoryTopic {
    public enum ManagedTopicEnum: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case managedTopicEnumUnspecified
        case userPersonalInfo
        case userPreferences
        case keyConversationDetails
        case explicitInstructions
        case other(String)
    }
}

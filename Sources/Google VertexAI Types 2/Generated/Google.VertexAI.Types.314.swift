public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1CustomDetectorConfigFilterField: Hashable, Sendable, JSON.Coded {
        public var qualifiers: Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfigFilterFieldQualifiers?
        public var type: Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfigFilterField.TypeValue?

        public init(
            qualifiers: Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfigFilterFieldQualifiers? = nil,
            type: Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfigFilterField.TypeValue? = nil
        ) {
            self.qualifiers = qualifiers
            self.type = type
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfigFilterField.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TYPE_UNSPECIFIED": .typeUnspecified
            case "USER_PROMPT_TEXT": .userPromptText
            case "USER_PROMPT_LENGTH_CHARS": .userPromptLengthChars
            case "USER_PROMPT_TURN_COUNT": .userPromptTurnCount
            case "LLM_RESPONSE_TEXT": .llmResponseText
            case "LLM_RESPONSE_LENGTH_CHARS": .llmResponseLengthChars
            case "LLM_RESPONSE_TURN_COUNT": .llmResponseTurnCount
            case "TOOL_CALL_COUNT": .toolCallCount
            case "TOOL_CALL_ARGS": .toolCallArgs
            case "TOOL_CALL_RESPONSE": .toolCallResponse
            case "ERROR_COUNT": .errorCount
            case "AGENT_ID": .agentId
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .typeUnspecified: "TYPE_UNSPECIFIED"
        case .userPromptText: "USER_PROMPT_TEXT"
        case .userPromptLengthChars: "USER_PROMPT_LENGTH_CHARS"
        case .userPromptTurnCount: "USER_PROMPT_TURN_COUNT"
        case .llmResponseText: "LLM_RESPONSE_TEXT"
        case .llmResponseLengthChars: "LLM_RESPONSE_LENGTH_CHARS"
        case .llmResponseTurnCount: "LLM_RESPONSE_TURN_COUNT"
        case .toolCallCount: "TOOL_CALL_COUNT"
        case .toolCallArgs: "TOOL_CALL_ARGS"
        case .toolCallResponse: "TOOL_CALL_RESPONSE"
        case .errorCount: "ERROR_COUNT"
        case .agentId: "AGENT_ID"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfigFilterField {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case typeUnspecified
        case userPromptText
        case userPromptLengthChars
        case userPromptTurnCount
        case llmResponseText
        case llmResponseLengthChars
        case llmResponseTurnCount
        case toolCallCount
        case toolCallArgs
        case toolCallResponse
        case errorCount
        case agentId
        case other(String)
    }
}

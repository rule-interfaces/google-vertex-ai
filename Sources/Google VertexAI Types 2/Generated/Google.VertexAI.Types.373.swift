import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1CodeMenderAgentConfigFindRequest: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("findingId")
        public var findingId: String?
        public var mode: Google.VertexAI.GenaiVertexV1CodeMenderAgentConfigFindRequest.Mode?
        @Named("sourceFiles")
        public var sourceFiles: [Google.VertexAI.GenaiVertexV1CodeMenderAgentConfigFileContent]?

        public init(
            description: String? = nil,
            findingId: String? = nil,
            mode: Google.VertexAI.GenaiVertexV1CodeMenderAgentConfigFindRequest.Mode? = nil,
            sourceFiles: [Google.VertexAI.GenaiVertexV1CodeMenderAgentConfigFileContent]? = nil
        ) {
            self.description = description
            self.findingId = findingId
            self.mode = mode
            self.sourceFiles = sourceFiles
        }
    }
}

extension Google.VertexAI.GenaiVertexV1CodeMenderAgentConfigFindRequest.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MODE_UNSPECIFIED": .modeUnspecified
            case "MODE_SCAN": .modeScan
            case "MODE_VERIFY": .modeVerify
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .modeUnspecified: "MODE_UNSPECIFIED"
        case .modeScan: "MODE_SCAN"
        case .modeVerify: "MODE_VERIFY"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GenaiVertexV1CodeMenderAgentConfigFindRequest {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case modeUnspecified
        case modeScan
        case modeVerify
        case other(String)
    }
}

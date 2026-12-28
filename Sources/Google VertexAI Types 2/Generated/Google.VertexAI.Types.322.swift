import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1CodeMenderAgentConfig: Hashable, Sendable, JSON.Coded {
        @Named("findRequest")
        public var findRequest: Google.VertexAI.GenaiVertexV1CodeMenderAgentConfigFindRequest?
        @Named("fixRequest")
        public var fixRequest: Google.VertexAI.GenaiVertexV1CodeMenderAgentConfigFixRequest?
        public var model: String?
        @Named("sessionConfig")
        public var sessionConfig: Google.VertexAI.GenaiVertexV1CodeMenderAgentConfigSessionConfig?
        @Named("sessionId")
        public var sessionId: String?

        public init(
            findRequest: Google.VertexAI.GenaiVertexV1CodeMenderAgentConfigFindRequest? = nil,
            fixRequest: Google.VertexAI.GenaiVertexV1CodeMenderAgentConfigFixRequest? = nil,
            model: String? = nil,
            sessionConfig: Google.VertexAI.GenaiVertexV1CodeMenderAgentConfigSessionConfig? = nil,
            sessionId: String? = nil
        ) {
            self.findRequest = findRequest
            self.fixRequest = fixRequest
            self.model = model
            self.sessionConfig = sessionConfig
            self.sessionId = sessionId
        }
    }
}

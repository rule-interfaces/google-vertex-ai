import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1CodeMenderAgentConfigFixRequest: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("findingId")
        public var findingId: String?
        @Named("preFixTriage")
        public var preFixTriage: Bool?
        @Named("sourceFiles")
        public var sourceFiles: [Google.VertexAI.GenaiVertexV1CodeMenderAgentConfigFileContent]?

        public init(description: String? = nil, findingId: String? = nil, preFixTriage: Bool? = nil, sourceFiles: [Google.VertexAI.GenaiVertexV1CodeMenderAgentConfigFileContent]? = nil) {
            self.description = description
            self.findingId = findingId
            self.preFixTriage = preFixTriage
            self.sourceFiles = sourceFiles
        }
    }
}

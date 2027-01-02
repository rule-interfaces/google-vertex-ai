import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1Tool: Hashable, Sendable, JSON.Coded {
        @Named("codeExecution")
        public var codeExecution: JSON?
        @Named("computerUse")
        public var computerUse: Google.VertexAI.GenaiVertexV1ComputerUse?
        @Named("fileSearch")
        public var fileSearch: Google.VertexAI.GenaiVertexV1FileSearch?
        public var function: Google.VertexAI.GenaiVertexV1Function?
        @Named("googleMaps")
        public var googleMaps: Google.VertexAI.GenaiVertexV1GoogleMaps?
        @Named("googleSearch")
        public var googleSearch: Google.VertexAI.GenaiVertexV1GoogleSearch?
        @Named("mcpServer")
        public var mcpServer: Google.VertexAI.GenaiVertexV1McpServer?
        public var retrieval: Google.VertexAI.GenaiVertexV1Retrieval?
        @Named("urlContext")
        public var urlContext: JSON?

        @inline(never)
        public init(
            codeExecution: JSON? = nil,
            computerUse: Google.VertexAI.GenaiVertexV1ComputerUse? = nil,
            fileSearch: Google.VertexAI.GenaiVertexV1FileSearch? = nil,
            function: Google.VertexAI.GenaiVertexV1Function? = nil,
            googleMaps: Google.VertexAI.GenaiVertexV1GoogleMaps? = nil,
            googleSearch: Google.VertexAI.GenaiVertexV1GoogleSearch? = nil,
            mcpServer: Google.VertexAI.GenaiVertexV1McpServer? = nil,
            retrieval: Google.VertexAI.GenaiVertexV1Retrieval? = nil,
            urlContext: JSON? = nil
        ) {
            self.codeExecution = codeExecution
            self.computerUse = computerUse
            self.fileSearch = fileSearch
            self.function = function
            self.googleMaps = googleMaps
            self.googleSearch = googleSearch
            self.mcpServer = mcpServer
            self.retrieval = retrieval
            self.urlContext = urlContext
        }
    }
}

import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Tool: Hashable, Sendable, JSON.Coded {
        @Named("codeExecution")
        public var codeExecution: JSON?
        @Named("computerUse")
        public var computerUse: Google.VertexAI.GoogleCloudAiplatformV1ToolComputerUse?
        @Named("enterpriseWebSearch")
        public var enterpriseWebSearch: Google.VertexAI.GoogleCloudAiplatformV1EnterpriseWebSearch?
        @Named("exaAiSearch")
        public var exaAiSearch: Google.VertexAI.GoogleCloudAiplatformV1ToolExaAiSearch?
        @Named("functionDeclarations")
        public var functionDeclarations: [Google.VertexAI.GoogleCloudAiplatformV1FunctionDeclaration]?
        @Named("googleMaps")
        public var googleMaps: Google.VertexAI.GoogleCloudAiplatformV1GoogleMaps?
        @Named("googleSearch")
        public var googleSearch: Google.VertexAI.GoogleCloudAiplatformV1ToolGoogleSearch?
        @Named("googleSearchRetrieval")
        public var googleSearchRetrieval: Google.VertexAI.GoogleCloudAiplatformV1GoogleSearchRetrieval?
        @Named("parallelAiSearch")
        public var parallelAiSearch: Google.VertexAI.GoogleCloudAiplatformV1ToolParallelAiSearch?
        public var retrieval: Google.VertexAI.GoogleCloudAiplatformV1Retrieval?
        @Named("urlContext")
        public var urlContext: JSON?

        @inline(never)
        public init(
            codeExecution: JSON? = nil,
            computerUse: Google.VertexAI.GoogleCloudAiplatformV1ToolComputerUse? = nil,
            enterpriseWebSearch: Google.VertexAI.GoogleCloudAiplatformV1EnterpriseWebSearch? = nil,
            exaAiSearch: Google.VertexAI.GoogleCloudAiplatformV1ToolExaAiSearch? = nil,
            functionDeclarations: [Google.VertexAI.GoogleCloudAiplatformV1FunctionDeclaration]? = nil,
            googleMaps: Google.VertexAI.GoogleCloudAiplatformV1GoogleMaps? = nil,
            googleSearch: Google.VertexAI.GoogleCloudAiplatformV1ToolGoogleSearch? = nil,
            googleSearchRetrieval: Google.VertexAI.GoogleCloudAiplatformV1GoogleSearchRetrieval? = nil,
            parallelAiSearch: Google.VertexAI.GoogleCloudAiplatformV1ToolParallelAiSearch? = nil,
            retrieval: Google.VertexAI.GoogleCloudAiplatformV1Retrieval? = nil,
            urlContext: JSON? = nil
        ) {
            self.codeExecution = codeExecution
            self.computerUse = computerUse
            self.enterpriseWebSearch = enterpriseWebSearch
            self.exaAiSearch = exaAiSearch
            self.functionDeclarations = functionDeclarations
            self.googleMaps = googleMaps
            self.googleSearch = googleSearch
            self.googleSearchRetrieval = googleSearchRetrieval
            self.parallelAiSearch = parallelAiSearch
            self.retrieval = retrieval
            self.urlContext = urlContext
        }
    }
}

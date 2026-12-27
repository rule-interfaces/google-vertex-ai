public import Google_VertexAI_Types

extension Google.VertexAI {
    public struct Path: Sendable {
        package let contract: GoogleVertexAIContracts.API

        public init(_ api: GoogleVertexAIContracts.API) { contract = api }
    }
}

extension Google.VertexAI.Path {
    public struct Projects: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var projects: Google.VertexAI.Path.Projects { .init(contract: contract) }
}

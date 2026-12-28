public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.Dataset {
    public struct SavedQueries: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let datasetId: String
    }
}

extension Google.VertexAI.Path.Dataset {
    public var savedQueries: Google.VertexAI.Path.Dataset.SavedQueries { .init(contract: contract, datasetId: datasetId) }
}

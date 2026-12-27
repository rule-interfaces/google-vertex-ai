public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.Dataset {
    public struct SavedQuery: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let datasetId: String
        package let savedQueryId: String
    }
}

extension Google.VertexAI.Path.Dataset {
    public func savedQuery(_ savedQueryId: String) -> Google.VertexAI.Path.Dataset.SavedQuery { .init(contract: contract, datasetId: datasetId, savedQueryId: savedQueryId) }
}

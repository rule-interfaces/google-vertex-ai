public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.Dataset {
    public struct DataItems: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let datasetId: String
    }
}

extension Google.VertexAI.Path.Dataset {
    public var dataItems: Google.VertexAI.Path.Dataset.DataItems { .init(contract: contract, datasetId: datasetId) }
}

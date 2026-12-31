public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.Dataset {
    public struct DataItem: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let datasetId: String
        package let dataItemId: String
    }
}

extension Google.VertexAI.Path.Dataset {
    public func dataItem(_ dataItemId: String) -> Google.VertexAI.Path.Dataset.DataItem { .init(contract: contract, datasetId: datasetId, dataItemId: dataItemId) }
}

public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.Dataset.DataItem {
    public struct Annotations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let datasetId: String
        package let dataItemId: String
    }
}

extension Google.VertexAI.Path.Dataset.DataItem {
    public var annotations: Google.VertexAI.Path.Dataset.DataItem.Annotations { .init(contract: contract, datasetId: datasetId, dataItemId: dataItemId) }
}

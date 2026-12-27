public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Contracts_6
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path {
    public struct Datasets: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var datasets: Google.VertexAI.Path.Datasets { .init(contract: contract) }
}

extension Google.VertexAI.Path.Datasets {
    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        parent: String? = nil,
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListDatasetsResponse {
        try await self.contract.datasets.list(
            GoogleVertexAIContracts6.Datasets.Request.ListQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken, parent: parent, readMask: readMask)
        )
    }

    public func create(
        _ query: GoogleVertexAIContracts6.Datasets.Request.CreateQuery,
        _ request: GoogleVertexAIContracts6.Datasets.Request.Create
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.datasets.create(query, request)
    }
}

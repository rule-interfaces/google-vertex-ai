public import Coder
public import Google_Protocol_Buffers
import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location.RagCorpus {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let ragCorporaId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.Project.Location.RagCorpus {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.Project.Location.RagCorpus.Operation {
        .init(contract: contract, projectId: projectId, locationId: locationId, ragCorporaId: ragCorporaId, operationId: operationId)
    }
}

extension Google.VertexAI.Path.Project.Location.RagCorpus.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.ragCorpora.operations.cancel(projectId: self.projectId, locationId: self.locationId, ragCorporaId: self.ragCorporaId, operationId: self.operationId)
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.ragCorpora.operations.get(
            projectId: self.projectId,
            locationId: self.locationId,
            ragCorporaId: self.ragCorporaId,
            operationId: self.operationId,
            GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.ragCorpora.operations.delete(projectId: self.projectId, locationId: self.locationId, ragCorporaId: self.ragCorporaId, operationId: self.operationId)
    }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.ragCorpora.operations.wait(
            projectId: self.projectId,
            locationId: self.locationId,
            ragCorporaId: self.ragCorporaId,
            operationId: self.operationId,
            GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}

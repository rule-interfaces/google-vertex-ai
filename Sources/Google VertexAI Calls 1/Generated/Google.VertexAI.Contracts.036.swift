public import Coder
public import Google_Protocol_Buffers
import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location.RagEngineConfig {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.Project.Location.RagEngineConfig {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.Project.Location.RagEngineConfig.Operation {
        .init(contract: contract, projectId: projectId, locationId: locationId, operationId: operationId)
    }
}

extension Google.VertexAI.Path.Project.Location.RagEngineConfig.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.ragEngineConfig.operations.cancel(projectId: self.projectId, locationId: self.locationId, operationId: self.operationId)
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.ragEngineConfig.operations.get(
            projectId: self.projectId,
            locationId: self.locationId,
            operationId: self.operationId,
            GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.ragEngineConfig.operations.delete(projectId: self.projectId, locationId: self.locationId, operationId: self.operationId)
    }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.ragEngineConfig.operations.wait(
            projectId: self.projectId,
            locationId: self.locationId,
            operationId: self.operationId,
            GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}

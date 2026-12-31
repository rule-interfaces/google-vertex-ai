public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location.IndexEndpoint {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let indexEndpointId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.Project.Location.IndexEndpoint {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.Project.Location.IndexEndpoint.Operation {
        .init(contract: contract, projectId: projectId, locationId: locationId, indexEndpointId: indexEndpointId, operationId: operationId)
    }
}

extension Google.VertexAI.Path.Project.Location.IndexEndpoint.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.indexEndpoints.operations.cancel(
            projectId: self.projectId,
            locationId: self.locationId,
            indexEndpointId: self.indexEndpointId,
            operationId: self.operationId
        )
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.indexEndpoints.operations.get(
            projectId: self.projectId,
            locationId: self.locationId,
            indexEndpointId: self.indexEndpointId,
            operationId: self.operationId,
            GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.indexEndpoints.operations.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            indexEndpointId: self.indexEndpointId,
            operationId: self.operationId
        )
    }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.indexEndpoints.operations.wait(
            projectId: self.projectId,
            locationId: self.locationId,
            indexEndpointId: self.indexEndpointId,
            operationId: self.operationId,
            GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}

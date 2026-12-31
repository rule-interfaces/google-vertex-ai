public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location.Featurestore.EntityType.Feature {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let featurestoreId: String
        package let entityTypeId: String
        package let featureId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Featurestore.EntityType.Feature {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.Project.Location.Featurestore.EntityType.Feature.Operation {
        .init(contract: contract, projectId: projectId, locationId: locationId, featurestoreId: featurestoreId, entityTypeId: entityTypeId, featureId: featureId, operationId: operationId)
    }
}

extension Google.VertexAI.Path.Project.Location.Featurestore.EntityType.Feature.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.featurestores.entityTypes.features.operations.cancel(
            projectId: self.projectId,
            locationId: self.locationId,
            featurestoreId: self.featurestoreId,
            entityTypeId: self.entityTypeId,
            featureId: self.featureId,
            operationId: self.operationId
        )
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featurestores.entityTypes.features.operations.get(
            projectId: self.projectId,
            locationId: self.locationId,
            featurestoreId: self.featurestoreId,
            entityTypeId: self.entityTypeId,
            featureId: self.featureId,
            operationId: self.operationId,
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.featurestores.entityTypes.features.operations.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            featurestoreId: self.featurestoreId,
            entityTypeId: self.entityTypeId,
            featureId: self.featureId,
            operationId: self.operationId
        )
    }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featurestores.entityTypes.features.operations.wait(
            projectId: self.projectId,
            locationId: self.locationId,
            featurestoreId: self.featurestoreId,
            entityTypeId: self.entityTypeId,
            featureId: self.featureId,
            operationId: self.operationId,
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}

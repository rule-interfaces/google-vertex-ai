public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location.FeatureGroup.Feature {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let featureGroupId: String
        package let featureId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.Project.Location.FeatureGroup.Feature {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.Project.Location.FeatureGroup.Feature.Operation {
        .init(contract: contract, projectId: projectId, locationId: locationId, featureGroupId: featureGroupId, featureId: featureId, operationId: operationId)
    }
}

extension Google.VertexAI.Path.Project.Location.FeatureGroup.Feature.Operation {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featureGroups.features.operations.get(
            projectId: self.projectId,
            locationId: self.locationId,
            featureGroupId: self.featureGroupId,
            featureId: self.featureId,
            operationId: self.operationId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.featureGroups.features.operations.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            featureGroupId: self.featureGroupId,
            featureId: self.featureId,
            operationId: self.operationId
        )
    }

    public func wait(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.projects.locations.featureGroups.features.operations.wait(
            projectId: self.projectId,
            locationId: self.locationId,
            featureGroupId: self.featureGroupId,
            featureId: self.featureId,
            operationId: self.operationId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Operations.Request.WaitQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }

    public func waitOperationId(
        timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featureGroups.features.operations.waitOperationId(
            projectId: self.projectId,
            locationId: self.locationId,
            featureGroupId: self.featureGroupId,
            featureId: self.featureId,
            operationId: self.operationId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Operations.Request.WaitOperationIdQuery(timeout: timeout, fields: fields)
        )
    }
}

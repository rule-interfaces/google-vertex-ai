public import Coder
public import Google_Protocol_Buffers
import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location {
    public struct DeploymentResourcePool: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let deploymentResourcePoolId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func deploymentResourcePool(_ deploymentResourcePoolId: String) -> Google.VertexAI.Path.Project.Location.DeploymentResourcePool {
        .init(contract: contract, projectId: projectId, locationId: locationId, deploymentResourcePoolId: deploymentResourcePoolId)
    }
}

extension Google.VertexAI.Path.Project.Location.DeploymentResourcePool {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1DeploymentResourcePool {
        try await self.contract.projects.locations.deploymentResourcePools.get(
            projectId: self.projectId,
            locationId: self.locationId,
            deploymentResourcePoolId: self.deploymentResourcePoolId,
            GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dedicatedResources: Google.VertexAI.GoogleCloudAiplatformV1DedicatedResources? = nil,
        disableContainerLogging: Bool? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        name: String? = nil,
        satisfiesPzi: Bool? = nil,
        satisfiesPzs: Bool? = nil,
        serviceAccount: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.deploymentResourcePools.update(
            projectId: self.projectId,
            locationId: self.locationId,
            deploymentResourcePoolId: self.deploymentResourcePoolId,
            GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request.Update(
                createTime: createTime,
                dedicatedResources: dedicatedResources,
                disableContainerLogging: disableContainerLogging,
                encryptionSpec: encryptionSpec,
                name: name,
                satisfiesPzi: satisfiesPzi,
                satisfiesPzs: satisfiesPzs,
                serviceAccount: serviceAccount
            )
        )
    }

    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.deploymentResourcePools.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            deploymentResourcePoolId: self.deploymentResourcePoolId,
            GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request.DeleteQuery(fields: fields)
        )
    }

    public func queryDeployedModels(
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1QueryDeployedModelsResponse {
        try await self.contract.projects.locations.deploymentResourcePools.queryDeployedModels(
            projectId: self.projectId,
            locationId: self.locationId,
            deploymentResourcePoolId: self.deploymentResourcePoolId,
            GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request.QueryDeployedModelsQuery(pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }
}

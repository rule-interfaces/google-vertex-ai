public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Project.Location {
    public struct Model: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let modelId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func model(_ modelId: String) -> Google.VertexAI.Path.Project.Location.Model { .init(contract: contract, projectId: projectId, locationId: locationId, modelId: modelId) }
}

extension Google.VertexAI.Path.Project.Location.Model {
    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Model {
        try await self.contract.projects.locations.models.get(projectId: self.projectId, locationId: self.locationId, modelId: self.modelId)
    }

    public func update(
        _ query: GoogleVertexAIContracts4.Projects.Locations.Models.Request.UpdateQuery,
        _ request: GoogleVertexAIContracts4.Projects.Locations.Models.Request.Update
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Model {
        try await self.contract.projects.locations.models.update(projectId: self.projectId, locationId: self.locationId, modelId: self.modelId, query, request)
    }

    public func delete() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.models.delete(projectId: self.projectId, locationId: self.locationId, modelId: self.modelId)
    }

    public func deleteVersion() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.models.deleteVersion(projectId: self.projectId, locationId: self.locationId, modelId: self.modelId)
    }

    public func export(outputConfig: Google.VertexAI.GoogleCloudAiplatformV1ExportModelRequestOutputConfig) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.models.export(
            projectId: self.projectId,
            locationId: self.locationId,
            modelId: self.modelId,
            GoogleVertexAIContracts4.Projects.Locations.Models.Request.Export(outputConfig: outputConfig)
        )
    }

    public func getIamPolicy(optionsRequestedPolicyVersion: Int32? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy {
        try await self.contract.projects.locations.models.getIamPolicy(
            projectId: self.projectId,
            locationId: self.locationId,
            modelId: self.modelId,
            GoogleVertexAIContracts4.Projects.Locations.Models.Request.GetIamPolicyQuery(optionsRequestedPolicyVersion: optionsRequestedPolicyVersion)
        )
    }

    public func listCheckpoints(pageSize: Int32? = nil, pageToken: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListModelVersionCheckpointsResponse {
        try await self.contract.projects.locations.models.listCheckpoints(
            projectId: self.projectId,
            locationId: self.locationId,
            modelId: self.modelId,
            GoogleVertexAIContracts4.Projects.Locations.Models.Request.ListCheckpointsQuery(pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func listVersions(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListModelVersionsResponse {
        try await self.contract.projects.locations.models.listVersions(
            projectId: self.projectId,
            locationId: self.locationId,
            modelId: self.modelId,
            GoogleVertexAIContracts4.Projects.Locations.Models.Request.ListVersionsQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken, readMask: readMask)
        )
    }

    public func mergeVersionAliases(versionAliases: [String]) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Model {
        try await self.contract.projects.locations.models.mergeVersionAliases(
            projectId: self.projectId,
            locationId: self.locationId,
            modelId: self.modelId,
            GoogleVertexAIContracts4.Projects.Locations.Models.Request.MergeVersionAliases(versionAliases: versionAliases)
        )
    }

    public func setIamPolicy(policy: Google.VertexAI.GoogleIamV1Policy) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy {
        try await self.contract.projects.locations.models.setIamPolicy(
            projectId: self.projectId,
            locationId: self.locationId,
            modelId: self.modelId,
            GoogleVertexAIContracts4.Projects.Locations.Models.Request.SetIamPolicy(policy: policy)
        )
    }

    public func testIamPermissions(permissions: [String]? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1TestIamPermissionsResponse {
        try await self.contract.projects.locations.models.testIamPermissions(
            projectId: self.projectId,
            locationId: self.locationId,
            modelId: self.modelId,
            GoogleVertexAIContracts4.Projects.Locations.Models.Request.TestIamPermissionsQuery(permissions: permissions)
        )
    }

    public func updateExplanationDataset(examples: Google.VertexAI.GoogleCloudAiplatformV1Examples? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.models.updateExplanationDataset(
            projectId: self.projectId,
            locationId: self.locationId,
            modelId: self.modelId,
            GoogleVertexAIContracts4.Projects.Locations.Models.Request.UpdateExplanationDataset(examples: examples)
        )
    }
}

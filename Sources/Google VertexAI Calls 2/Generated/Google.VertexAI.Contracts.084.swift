public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Project.Location {
    public struct NotebookRuntimeTemplate: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let notebookRuntimeTemplateId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func notebookRuntimeTemplate(_ notebookRuntimeTemplateId: String) -> Google.VertexAI.Path.Project.Location.NotebookRuntimeTemplate {
        .init(contract: contract, projectId: projectId, locationId: locationId, notebookRuntimeTemplateId: notebookRuntimeTemplateId)
    }
}

extension Google.VertexAI.Path.Project.Location.NotebookRuntimeTemplate {
    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntimeTemplate {
        try await self.contract.projects.locations.notebookRuntimeTemplates.get(projectId: self.projectId, locationId: self.locationId, notebookRuntimeTemplateId: self.notebookRuntimeTemplateId)
    }

    public func update(
        _ query: GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.UpdateQuery,
        _ request: GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.Update
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntimeTemplate {
        try await self.contract.projects.locations.notebookRuntimeTemplates.update(
            projectId: self.projectId,
            locationId: self.locationId,
            notebookRuntimeTemplateId: self.notebookRuntimeTemplateId,
            query,
            request
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.notebookRuntimeTemplates.delete(projectId: self.projectId, locationId: self.locationId, notebookRuntimeTemplateId: self.notebookRuntimeTemplateId)
    }

    public func getIamPolicy(optionsRequestedPolicyVersion: Int32? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy {
        try await self.contract.projects.locations.notebookRuntimeTemplates.getIamPolicy(
            projectId: self.projectId,
            locationId: self.locationId,
            notebookRuntimeTemplateId: self.notebookRuntimeTemplateId,
            GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.GetIamPolicyQuery(optionsRequestedPolicyVersion: optionsRequestedPolicyVersion)
        )
    }

    public func setIamPolicy(policy: Google.VertexAI.GoogleIamV1Policy) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy {
        try await self.contract.projects.locations.notebookRuntimeTemplates.setIamPolicy(
            projectId: self.projectId,
            locationId: self.locationId,
            notebookRuntimeTemplateId: self.notebookRuntimeTemplateId,
            GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.SetIamPolicy(policy: policy)
        )
    }

    public func testIamPermissions(permissions: [String]? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1TestIamPermissionsResponse {
        try await self.contract.projects.locations.notebookRuntimeTemplates.testIamPermissions(
            projectId: self.projectId,
            locationId: self.locationId,
            notebookRuntimeTemplateId: self.notebookRuntimeTemplateId,
            GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.TestIamPermissionsQuery(permissions: permissions)
        )
    }
}

import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct CustomJob: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let customJobId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func customJob(_ customJobId: String) -> Google.VertexAI.Path.Project.Location.CustomJob {
        .init(contract: contract, projectId: projectId, locationId: locationId, customJobId: customJobId)
    }
}

extension Google.VertexAI.Path.Project.Location.CustomJob {
    public func cancel(_ request: JSON) async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.customJobs.cancel(projectId: self.projectId, locationId: self.locationId, customJobId: self.customJobId, request)
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1CustomJob {
        try await self.contract.projects.locations.customJobs.get(
            projectId: self.projectId,
            locationId: self.locationId,
            customJobId: self.customJobId,
            GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Request.GetQuery(fields: fields)
        )
    }

    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.customJobs.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            customJobId: self.customJobId,
            GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Request.DeleteQuery(fields: fields)
        )
    }
}

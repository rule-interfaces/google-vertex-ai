public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Project.Location.NasJob {
    public struct NasTrialDetails: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let nasJobId: String
    }
}

extension Google.VertexAI.Path.Project.Location.NasJob {
    public var nasTrialDetails: Google.VertexAI.Path.Project.Location.NasJob.NasTrialDetails { .init(contract: contract, projectId: projectId, locationId: locationId, nasJobId: nasJobId) }
}

extension Google.VertexAI.Path.Project.Location.NasJob.NasTrialDetails {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListNasTrialDetailsResponse {
        try await self.contract.projects.locations.nasJobs.nasTrialDetails.list(
            projectId: self.projectId,
            locationId: self.locationId,
            nasJobId: self.nasJobId,
            GoogleVertexAIContracts4.Projects.Locations.NasJobs.NasTrialDetails.Request.ListQuery(pageSize: pageSize, pageToken: pageToken)
        )
    }
}

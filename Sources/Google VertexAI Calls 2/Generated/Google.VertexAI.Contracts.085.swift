public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9

extension Google.VertexAI.Path.Project.Location.NasJob {
    public struct NasTrialDetail: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let nasJobId: String
        package let nasTrialDetailId: String
    }
}

extension Google.VertexAI.Path.Project.Location.NasJob {
    public func nasTrialDetail(_ nasTrialDetailId: String) -> Google.VertexAI.Path.Project.Location.NasJob.NasTrialDetail {
        .init(contract: contract, projectId: projectId, locationId: locationId, nasJobId: nasJobId, nasTrialDetailId: nasTrialDetailId)
    }
}

extension Google.VertexAI.Path.Project.Location.NasJob.NasTrialDetail {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1NasTrialDetail {
        try await self.contract.projects.locations.nasJobs.nasTrialDetails.get(
            projectId: self.projectId,
            locationId: self.locationId,
            nasJobId: self.nasJobId,
            nasTrialDetailId: self.nasTrialDetailId,
            GoogleVertexAIContracts4.Projects.Locations.NasJobs.NasTrialDetails.Request.GetQuery(fields: fields)
        )
    }
}

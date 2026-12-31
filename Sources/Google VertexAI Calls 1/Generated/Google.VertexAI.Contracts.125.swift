import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct DataLabelingJob: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let dataLabelingJobId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func dataLabelingJob(_ dataLabelingJobId: String) -> Google.VertexAI.Path.Project.Location.DataLabelingJob {
        .init(contract: contract, projectId: projectId, locationId: locationId, dataLabelingJobId: dataLabelingJobId)
    }
}

extension Google.VertexAI.Path.Project.Location.DataLabelingJob {
    public func cancel(_ request: JSON) async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.dataLabelingJobs.cancel(projectId: self.projectId, locationId: self.locationId, dataLabelingJobId: self.dataLabelingJobId, request)
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1DataLabelingJob {
        try await self.contract.projects.locations.dataLabelingJobs.get(
            projectId: self.projectId,
            locationId: self.locationId,
            dataLabelingJobId: self.dataLabelingJobId,
            GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.Request.GetQuery(fields: fields)
        )
    }

    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.dataLabelingJobs.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            dataLabelingJobId: self.dataLabelingJobId,
            GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.Request.DeleteQuery(fields: fields)
        )
    }
}

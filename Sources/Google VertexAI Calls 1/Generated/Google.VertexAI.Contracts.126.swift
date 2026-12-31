import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types

extension Google.VertexAI.Path.Project.Location.DataLabelingJob {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let dataLabelingJobId: String
    }
}

extension Google.VertexAI.Path.Project.Location.DataLabelingJob {
    public var operations: Google.VertexAI.Path.Project.Location.DataLabelingJob.Operations {
        .init(contract: contract, projectId: projectId, locationId: locationId, dataLabelingJobId: dataLabelingJobId)
    }
}

extension Google.VertexAI.Path.Project.Location.DataLabelingJob.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.projects.locations.dataLabelingJobs.operations.list(
            projectId: self.projectId,
            locationId: self.locationId,
            dataLabelingJobId: self.dataLabelingJobId,
            GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }
}

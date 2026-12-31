public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9

extension Google.VertexAI.Path.Project.Location.PipelineJob {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let pipelineJobId: String
    }
}

extension Google.VertexAI.Path.Project.Location.PipelineJob {
    public var operations: Google.VertexAI.Path.Project.Location.PipelineJob.Operations { .init(contract: contract, projectId: projectId, locationId: locationId, pipelineJobId: pipelineJobId) }
}

extension Google.VertexAI.Path.Project.Location.PipelineJob.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.projects.locations.pipelineJobs.operations.list(
            projectId: self.projectId,
            locationId: self.locationId,
            pipelineJobId: self.pipelineJobId,
            GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }
}

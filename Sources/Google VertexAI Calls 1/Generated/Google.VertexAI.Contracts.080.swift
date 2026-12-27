public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Project.Location {
    public struct PipelineJobs: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var pipelineJobs: Google.VertexAI.Path.Project.Location.PipelineJobs { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.PipelineJobs {
    public func batchCancel(names: [String]) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.pipelineJobs.batchCancel(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.BatchCancel(names: names)
        )
    }

    public func batchDelete(names: [String]) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.pipelineJobs.batchDelete(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.BatchDelete(names: names)
        )
    }

    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListPipelineJobsResponse {
        try await self.contract.projects.locations.pipelineJobs.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.ListQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken, readMask: readMask)
        )
    }

    public func create(
        _ query: GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.CreateQuery,
        _ request: GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.Create
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1PipelineJob {
        try await self.contract.projects.locations.pipelineJobs.create(projectId: self.projectId, locationId: self.locationId, query, request)
    }
}

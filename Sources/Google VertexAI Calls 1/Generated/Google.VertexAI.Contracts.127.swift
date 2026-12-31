public import Coder
public import Google_Protocol_Buffers
import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location.DataLabelingJob {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let dataLabelingJobId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.Project.Location.DataLabelingJob {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.Project.Location.DataLabelingJob.Operation {
        .init(contract: contract, projectId: projectId, locationId: locationId, dataLabelingJobId: dataLabelingJobId, operationId: operationId)
    }
}

extension Google.VertexAI.Path.Project.Location.DataLabelingJob.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.dataLabelingJobs.operations.cancel(
            projectId: self.projectId,
            locationId: self.locationId,
            dataLabelingJobId: self.dataLabelingJobId,
            operationId: self.operationId
        )
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.dataLabelingJobs.operations.get(
            projectId: self.projectId,
            locationId: self.locationId,
            dataLabelingJobId: self.dataLabelingJobId,
            operationId: self.operationId,
            GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.dataLabelingJobs.operations.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            dataLabelingJobId: self.dataLabelingJobId,
            operationId: self.operationId
        )
    }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.dataLabelingJobs.operations.wait(
            projectId: self.projectId,
            locationId: self.locationId,
            dataLabelingJobId: self.dataLabelingJobId,
            operationId: self.operationId,
            GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}

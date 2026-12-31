import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct BatchPredictionJob: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let batchPredictionJobId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func batchPredictionJob(_ batchPredictionJobId: String) -> Google.VertexAI.Path.Project.Location.BatchPredictionJob {
        .init(contract: contract, projectId: projectId, locationId: locationId, batchPredictionJobId: batchPredictionJobId)
    }
}

extension Google.VertexAI.Path.Project.Location.BatchPredictionJob {
    public func cancel(_ request: JSON) async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.batchPredictionJobs.cancel(projectId: self.projectId, locationId: self.locationId, batchPredictionJobId: self.batchPredictionJobId, request)
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1BatchPredictionJob {
        try await self.contract.projects.locations.batchPredictionJobs.get(
            projectId: self.projectId,
            locationId: self.locationId,
            batchPredictionJobId: self.batchPredictionJobId,
            GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Request.GetQuery(fields: fields)
        )
    }

    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.batchPredictionJobs.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            batchPredictionJobId: self.batchPredictionJobId,
            GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Request.DeleteQuery(fields: fields)
        )
    }
}

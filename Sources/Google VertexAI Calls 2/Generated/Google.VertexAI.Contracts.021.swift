public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import Google_VertexAI_Types_3
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct HyperparameterTuningJob: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let hyperparameterTuningJobId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func hyperparameterTuningJob(_ hyperparameterTuningJobId: String) -> Google.VertexAI.Path.Project.Location.HyperparameterTuningJob {
        .init(contract: contract, projectId: projectId, locationId: locationId, hyperparameterTuningJobId: hyperparameterTuningJobId)
    }
}

extension Google.VertexAI.Path.Project.Location.HyperparameterTuningJob {
    public func cancel(_ request: JSON) async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.hyperparameterTuningJobs.cancel(
            projectId: self.projectId,
            locationId: self.locationId,
            hyperparameterTuningJobId: self.hyperparameterTuningJobId,
            request
        )
    }

    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1HyperparameterTuningJob {
        try await self.contract.projects.locations.hyperparameterTuningJobs.get(projectId: self.projectId, locationId: self.locationId, hyperparameterTuningJobId: self.hyperparameterTuningJobId)
    }

    public func delete() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.hyperparameterTuningJobs.delete(projectId: self.projectId, locationId: self.locationId, hyperparameterTuningJobId: self.hyperparameterTuningJobId)
    }
}

public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_2
public import JSON

extension Google.VertexAI.Path.Project.Location.Study {
    public struct Trial: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let studyId: String
        package let trialId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Study {
    public func trial(_ trialId: String) -> Google.VertexAI.Path.Project.Location.Study.Trial {
        .init(contract: contract, projectId: projectId, locationId: locationId, studyId: studyId, trialId: trialId)
    }
}

extension Google.VertexAI.Path.Project.Location.Study.Trial {
    public func addTrialMeasurement(
        measurement: Google.VertexAI.GoogleCloudAiplatformV1Measurement,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Trial {
        try await self.contract.projects.locations.studies.trials.addTrialMeasurement(
            projectId: self.projectId,
            locationId: self.locationId,
            studyId: self.studyId,
            trialId: self.trialId,
            GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.AddTrialMeasurementQuery(fields: fields),
            GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.AddTrialMeasurement(measurement: measurement)
        )
    }

    public func checkTrialEarlyStoppingState(
        _ query: GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.CheckTrialEarlyStoppingStateQuery,
        _ request: JSON
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.studies.trials.checkTrialEarlyStoppingState(
            projectId: self.projectId,
            locationId: self.locationId,
            studyId: self.studyId,
            trialId: self.trialId,
            query,
            request
        )
    }

    public func complete(
        fields: String? = nil,
        finalMeasurement: Google.VertexAI.GoogleCloudAiplatformV1Measurement? = nil,
        infeasibleReason: String? = nil,
        trialInfeasible: Bool? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Trial {
        try await self.contract.projects.locations.studies.trials.complete(
            projectId: self.projectId,
            locationId: self.locationId,
            studyId: self.studyId,
            trialId: self.trialId,
            GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.CompleteQuery(fields: fields),
            GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.Complete(finalMeasurement: finalMeasurement, infeasibleReason: infeasibleReason, trialInfeasible: trialInfeasible)
        )
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Trial {
        try await self.contract.projects.locations.studies.trials.get(
            projectId: self.projectId,
            locationId: self.locationId,
            studyId: self.studyId,
            trialId: self.trialId,
            GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.studies.trials.delete(projectId: self.projectId, locationId: self.locationId, studyId: self.studyId, trialId: self.trialId)
    }

    public func stop(
        _ query: GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.StopQuery,
        _ request: JSON
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Trial {
        try await self.contract.projects.locations.studies.trials.stop(projectId: self.projectId, locationId: self.locationId, studyId: self.studyId, trialId: self.trialId, query, request)
    }
}

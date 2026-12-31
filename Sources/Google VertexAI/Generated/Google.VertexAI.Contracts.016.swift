public import Coder
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON

extension Google.VertexAI.Path.Project.Location.Study {
    public struct Trials: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let studyId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Study {
    public var trials: Google.VertexAI.Path.Project.Location.Study.Trials { .init(contract: contract, projectId: projectId, locationId: locationId, studyId: studyId) }
}

extension Google.VertexAI.Path.Project.Location.Study.Trials {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListTrialsResponse {
        try await self.contract.projects.locations.studies.trials.list(
            projectId: self.projectId,
            locationId: self.locationId,
            studyId: self.studyId,
            GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        fields: String? = nil,
        clientId: String? = nil,
        customJob: String? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        finalMeasurement: Google.VertexAI.GoogleCloudAiplatformV1Measurement? = nil,
        id: String? = nil,
        infeasibleReason: String? = nil,
        measurements: [Google.VertexAI.GoogleCloudAiplatformV1Measurement]? = nil,
        name: String? = nil,
        parameters: [Google.VertexAI.GoogleCloudAiplatformV1TrialParameter]? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        state: GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.Create.State? = nil,
        webAccessUris: [String: String]? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Trial {
        try await self.contract.projects.locations.studies.trials.create(
            projectId: self.projectId,
            locationId: self.locationId,
            studyId: self.studyId,
            GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.CreateQuery(fields: fields),
            GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.Create(
                clientId: clientId,
                customJob: customJob,
                endTime: endTime,
                finalMeasurement: finalMeasurement,
                id: id,
                infeasibleReason: infeasibleReason,
                measurements: measurements,
                name: name,
                parameters: parameters,
                startTime: startTime,
                state: state,
                webAccessUris: webAccessUris
            )
        )
    }

    public func listOptimalTrials(
        _ query: GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.ListOptimalTrialsQuery,
        _ request: JSON
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListOptimalTrialsResponse {
        try await self.contract.projects.locations.studies.trials.listOptimalTrials(projectId: self.projectId, locationId: self.locationId, studyId: self.studyId, query, request)
    }

    public func suggest(
        clientId: String,
        suggestionCount: Int32,
        fields: String? = nil,
        contexts: [Google.VertexAI.GoogleCloudAiplatformV1TrialContext]? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.studies.trials.suggest(
            projectId: self.projectId,
            locationId: self.locationId,
            studyId: self.studyId,
            GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.SuggestQuery(fields: fields),
            GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.Suggest(clientId: clientId, suggestionCount: suggestionCount, contexts: contexts)
        )
    }
}

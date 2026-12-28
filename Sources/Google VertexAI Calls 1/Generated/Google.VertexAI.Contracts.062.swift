public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location {
    public struct HyperparameterTuningJobs: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var hyperparameterTuningJobs: Google.VertexAI.Path.Project.Location.HyperparameterTuningJobs { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.HyperparameterTuningJobs {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListHyperparameterTuningJobsResponse {
        try await self.contract.projects.locations.hyperparameterTuningJobs.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, readMask: readMask)
        )
    }

    public func create(
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        displayName: String? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        error: Google.VertexAI.GoogleRpcStatus? = nil,
        labels: [String: String]? = nil,
        maxFailedTrialCount: Int32? = nil,
        maxTrialCount: Int32? = nil,
        name: String? = nil,
        parallelTrialCount: Int32? = nil,
        satisfiesPzi: Bool? = nil,
        satisfiesPzs: Bool? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        state: GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Request.Create.State? = nil,
        studySpec: Google.VertexAI.GoogleCloudAiplatformV1StudySpec? = nil,
        trialJobSpec: Google.VertexAI.GoogleCloudAiplatformV1CustomJobSpec? = nil,
        trials: [Google.VertexAI.GoogleCloudAiplatformV1Trial]? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1HyperparameterTuningJob {
        try await self.contract.projects.locations.hyperparameterTuningJobs.create(
            projectId: self.projectId,
            locationId: self.locationId,
            Self.createRequest(
                createTime: createTime,
                displayName: displayName,
                encryptionSpec: encryptionSpec,
                endTime: endTime,
                error: error,
                labels: labels,
                maxFailedTrialCount: maxFailedTrialCount,
                maxTrialCount: maxTrialCount,
                name: name,
                parallelTrialCount: parallelTrialCount,
                satisfiesPzi: satisfiesPzi,
                satisfiesPzs: satisfiesPzs,
                startTime: startTime,
                state: state,
                studySpec: studySpec,
                trialJobSpec: trialJobSpec,
                trials: trials,
                updateTime: updateTime
            )
        )
    }

    @inline(never)
    private static func createRequest(
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        displayName: String? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        error: Google.VertexAI.GoogleRpcStatus? = nil,
        labels: [String: String]? = nil,
        maxFailedTrialCount: Int32? = nil,
        maxTrialCount: Int32? = nil,
        name: String? = nil,
        parallelTrialCount: Int32? = nil,
        satisfiesPzi: Bool? = nil,
        satisfiesPzs: Bool? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        state: GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Request.Create.State? = nil,
        studySpec: Google.VertexAI.GoogleCloudAiplatformV1StudySpec? = nil,
        trialJobSpec: Google.VertexAI.GoogleCloudAiplatformV1CustomJobSpec? = nil,
        trials: [Google.VertexAI.GoogleCloudAiplatformV1Trial]? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) -> GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Request.Create {
        GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Request.Create(
            createTime: createTime,
            displayName: displayName,
            encryptionSpec: encryptionSpec,
            endTime: endTime,
            error: error,
            labels: labels,
            maxFailedTrialCount: maxFailedTrialCount,
            maxTrialCount: maxTrialCount,
            name: name,
            parallelTrialCount: parallelTrialCount,
            satisfiesPzi: satisfiesPzi,
            satisfiesPzs: satisfiesPzs,
            startTime: startTime,
            state: state,
            studySpec: studySpec,
            trialJobSpec: trialJobSpec,
            trials: trials,
            updateTime: updateTime
        )
    }
}

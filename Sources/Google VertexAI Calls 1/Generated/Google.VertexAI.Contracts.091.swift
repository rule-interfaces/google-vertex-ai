public import Coder
public import Google_VertexAI_Contracts_6
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location {
    public struct TuningJobs: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var tuningJobs: Google.VertexAI.Path.Project.Location.TuningJobs { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.TuningJobs {
    public func list(filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListTuningJobsResponse {
        try await self.contract.projects.locations.tuningJobs.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        baseModel: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        error: Google.VertexAI.GoogleRpcStatus? = nil,
        evaluateDatasetRuns: [Google.VertexAI.GoogleCloudAiplatformV1EvaluateDatasetRun]? = nil,
        experiment: String? = nil,
        gcsMetricsUri: String? = nil,
        labels: [String: String]? = nil,
        name: String? = nil,
        preTunedModel: Google.VertexAI.GoogleCloudAiplatformV1PreTunedModel? = nil,
        preferenceOptimizationSpec: Google.VertexAI.GoogleCloudAiplatformV1PreferenceOptimizationSpec? = nil,
        serviceAccount: String? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        state: GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Request.Create.State? = nil,
        supervisedTuningSpec: Google.VertexAI.GoogleCloudAiplatformV1SupervisedTuningSpec? = nil,
        tunedModel: Google.VertexAI.GoogleCloudAiplatformV1TunedModel? = nil,
        tunedModelDisplayName: String? = nil,
        tuningDataStats: Google.VertexAI.GoogleCloudAiplatformV1TuningDataStats? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1TuningJob {
        try await self.contract.projects.locations.tuningJobs.create(
            projectId: self.projectId,
            locationId: self.locationId,
            Self.createRequest(
                baseModel: baseModel,
                createTime: createTime,
                description: description,
                encryptionSpec: encryptionSpec,
                endTime: endTime,
                error: error,
                evaluateDatasetRuns: evaluateDatasetRuns,
                experiment: experiment,
                gcsMetricsUri: gcsMetricsUri,
                labels: labels,
                name: name,
                preTunedModel: preTunedModel,
                preferenceOptimizationSpec: preferenceOptimizationSpec,
                serviceAccount: serviceAccount,
                startTime: startTime,
                state: state,
                supervisedTuningSpec: supervisedTuningSpec,
                tunedModel: tunedModel,
                tunedModelDisplayName: tunedModelDisplayName,
                tuningDataStats: tuningDataStats,
                updateTime: updateTime
            )
        )
    }

    @inline(never)
    private static func createRequest(
        baseModel: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        error: Google.VertexAI.GoogleRpcStatus? = nil,
        evaluateDatasetRuns: [Google.VertexAI.GoogleCloudAiplatformV1EvaluateDatasetRun]? = nil,
        experiment: String? = nil,
        gcsMetricsUri: String? = nil,
        labels: [String: String]? = nil,
        name: String? = nil,
        preTunedModel: Google.VertexAI.GoogleCloudAiplatformV1PreTunedModel? = nil,
        preferenceOptimizationSpec: Google.VertexAI.GoogleCloudAiplatformV1PreferenceOptimizationSpec? = nil,
        serviceAccount: String? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        state: GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Request.Create.State? = nil,
        supervisedTuningSpec: Google.VertexAI.GoogleCloudAiplatformV1SupervisedTuningSpec? = nil,
        tunedModel: Google.VertexAI.GoogleCloudAiplatformV1TunedModel? = nil,
        tunedModelDisplayName: String? = nil,
        tuningDataStats: Google.VertexAI.GoogleCloudAiplatformV1TuningDataStats? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) -> GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Request.Create {
        GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Request.Create(
            baseModel: baseModel,
            createTime: createTime,
            description: description,
            encryptionSpec: encryptionSpec,
            endTime: endTime,
            error: error,
            evaluateDatasetRuns: evaluateDatasetRuns,
            experiment: experiment,
            gcsMetricsUri: gcsMetricsUri,
            labels: labels,
            name: name,
            preTunedModel: preTunedModel,
            preferenceOptimizationSpec: preferenceOptimizationSpec,
            serviceAccount: serviceAccount,
            startTime: startTime,
            state: state,
            supervisedTuningSpec: supervisedTuningSpec,
            tunedModel: tunedModel,
            tunedModelDisplayName: tunedModelDisplayName,
            tuningDataStats: tuningDataStats,
            updateTime: updateTime
        )
    }

    public func rebaseTunedModel(
        tunedModelRef: Google.VertexAI.GoogleCloudAiplatformV1TunedModelRef,
        artifactDestination: Google.VertexAI.GoogleCloudAiplatformV1GcsDestination? = nil,
        deployToSameEndpoint: Bool? = nil,
        tuningJob: Google.VertexAI.Indirect<Google.VertexAI.GoogleCloudAiplatformV1TuningJob>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.tuningJobs.rebaseTunedModel(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Request.RebaseTunedModel(
                tunedModelRef: tunedModelRef,
                artifactDestination: artifactDestination,
                deployToSameEndpoint: deployToSameEndpoint,
                tuningJob: tuningJob
            )
        )
    }
}

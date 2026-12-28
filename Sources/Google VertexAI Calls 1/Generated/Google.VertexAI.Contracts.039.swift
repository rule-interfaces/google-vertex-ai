public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct BatchPredictionJobs: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var batchPredictionJobs: Google.VertexAI.Path.Project.Location.BatchPredictionJobs { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.BatchPredictionJobs {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListBatchPredictionJobsResponse {
        try await self.contract.projects.locations.batchPredictionJobs.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, readMask: readMask)
        )
    }

    public func create(
        completionStats: Google.VertexAI.GoogleCloudAiplatformV1CompletionStats? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dedicatedResources: Google.VertexAI.GoogleCloudAiplatformV1BatchDedicatedResources? = nil,
        disableContainerLogging: Bool? = nil,
        displayName: String? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        error: Google.VertexAI.GoogleRpcStatus? = nil,
        explanationSpec: Google.VertexAI.GoogleCloudAiplatformV1ExplanationSpec? = nil,
        generateExplanation: Bool? = nil,
        inputConfig: Google.VertexAI.GoogleCloudAiplatformV1BatchPredictionJobInputConfig? = nil,
        instanceConfig: Google.VertexAI.GoogleCloudAiplatformV1BatchPredictionJobInstanceConfig? = nil,
        labels: [String: String]? = nil,
        manualBatchTuningParameters: Google.VertexAI.GoogleCloudAiplatformV1ManualBatchTuningParameters? = nil,
        model: String? = nil,
        modelParameters: JSON? = nil,
        modelVersionId: String? = nil,
        name: String? = nil,
        outputConfig: Google.VertexAI.GoogleCloudAiplatformV1BatchPredictionJobOutputConfig? = nil,
        outputInfo: Google.VertexAI.GoogleCloudAiplatformV1BatchPredictionJobOutputInfo? = nil,
        partialFailures: [Google.VertexAI.GoogleRpcStatus]? = nil,
        resourcesConsumed: Google.VertexAI.GoogleCloudAiplatformV1ResourcesConsumed? = nil,
        satisfiesPzi: Bool? = nil,
        satisfiesPzs: Bool? = nil,
        serviceAccount: String? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        state: GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Request.Create.State? = nil,
        unmanagedContainerModel: Google.VertexAI.GoogleCloudAiplatformV1UnmanagedContainerModel? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1BatchPredictionJob {
        try await self.contract.projects.locations.batchPredictionJobs.create(
            projectId: self.projectId,
            locationId: self.locationId,
            Self.createRequest(
                completionStats: completionStats,
                createTime: createTime,
                dedicatedResources: dedicatedResources,
                disableContainerLogging: disableContainerLogging,
                displayName: displayName,
                encryptionSpec: encryptionSpec,
                endTime: endTime,
                error: error,
                explanationSpec: explanationSpec,
                generateExplanation: generateExplanation,
                inputConfig: inputConfig,
                instanceConfig: instanceConfig,
                labels: labels,
                manualBatchTuningParameters: manualBatchTuningParameters,
                model: model,
                modelParameters: modelParameters,
                modelVersionId: modelVersionId,
                name: name,
                outputConfig: outputConfig,
                outputInfo: outputInfo,
                partialFailures: partialFailures,
                resourcesConsumed: resourcesConsumed,
                satisfiesPzi: satisfiesPzi,
                satisfiesPzs: satisfiesPzs,
                serviceAccount: serviceAccount,
                startTime: startTime,
                state: state,
                unmanagedContainerModel: unmanagedContainerModel,
                updateTime: updateTime
            )
        )
    }

    @inline(never)
    private static func createRequest(
        completionStats: Google.VertexAI.GoogleCloudAiplatformV1CompletionStats? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dedicatedResources: Google.VertexAI.GoogleCloudAiplatformV1BatchDedicatedResources? = nil,
        disableContainerLogging: Bool? = nil,
        displayName: String? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        error: Google.VertexAI.GoogleRpcStatus? = nil,
        explanationSpec: Google.VertexAI.GoogleCloudAiplatformV1ExplanationSpec? = nil,
        generateExplanation: Bool? = nil,
        inputConfig: Google.VertexAI.GoogleCloudAiplatformV1BatchPredictionJobInputConfig? = nil,
        instanceConfig: Google.VertexAI.GoogleCloudAiplatformV1BatchPredictionJobInstanceConfig? = nil,
        labels: [String: String]? = nil,
        manualBatchTuningParameters: Google.VertexAI.GoogleCloudAiplatformV1ManualBatchTuningParameters? = nil,
        model: String? = nil,
        modelParameters: JSON? = nil,
        modelVersionId: String? = nil,
        name: String? = nil,
        outputConfig: Google.VertexAI.GoogleCloudAiplatformV1BatchPredictionJobOutputConfig? = nil,
        outputInfo: Google.VertexAI.GoogleCloudAiplatformV1BatchPredictionJobOutputInfo? = nil,
        partialFailures: [Google.VertexAI.GoogleRpcStatus]? = nil,
        resourcesConsumed: Google.VertexAI.GoogleCloudAiplatformV1ResourcesConsumed? = nil,
        satisfiesPzi: Bool? = nil,
        satisfiesPzs: Bool? = nil,
        serviceAccount: String? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        state: GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Request.Create.State? = nil,
        unmanagedContainerModel: Google.VertexAI.GoogleCloudAiplatformV1UnmanagedContainerModel? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) -> GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Request.Create {
        GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Request.Create(
            completionStats: completionStats,
            createTime: createTime,
            dedicatedResources: dedicatedResources,
            disableContainerLogging: disableContainerLogging,
            displayName: displayName,
            encryptionSpec: encryptionSpec,
            endTime: endTime,
            error: error,
            explanationSpec: explanationSpec,
            generateExplanation: generateExplanation,
            inputConfig: inputConfig,
            instanceConfig: instanceConfig,
            labels: labels,
            manualBatchTuningParameters: manualBatchTuningParameters,
            model: model,
            modelParameters: modelParameters,
            modelVersionId: modelVersionId,
            name: name,
            outputConfig: outputConfig,
            outputInfo: outputInfo,
            partialFailures: partialFailures,
            resourcesConsumed: resourcesConsumed,
            satisfiesPzi: satisfiesPzi,
            satisfiesPzs: satisfiesPzs,
            serviceAccount: serviceAccount,
            startTime: startTime,
            state: state,
            unmanagedContainerModel: unmanagedContainerModel,
            updateTime: updateTime
        )
    }
}

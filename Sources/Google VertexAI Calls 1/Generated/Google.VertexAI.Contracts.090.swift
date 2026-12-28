public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Contracts_6
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct TrainingPipelines: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var trainingPipelines: Google.VertexAI.Path.Project.Location.TrainingPipelines { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.TrainingPipelines {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListTrainingPipelinesResponse {
        try await self.contract.projects.locations.trainingPipelines.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, readMask: readMask)
        )
    }

    public func create(
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        displayName: String? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        error: Google.VertexAI.GoogleRpcStatus? = nil,
        inputDataConfig: Google.VertexAI.GoogleCloudAiplatformV1InputDataConfig? = nil,
        labels: [String: String]? = nil,
        modelId: String? = nil,
        modelToUpload: Google.VertexAI.GoogleCloudAiplatformV1Model? = nil,
        name: String? = nil,
        parentModel: String? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        state: GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Request.Create.State? = nil,
        trainingTaskDefinition: String? = nil,
        trainingTaskInputs: JSON? = nil,
        trainingTaskMetadata: JSON? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1TrainingPipeline {
        try await self.contract.projects.locations.trainingPipelines.create(
            projectId: self.projectId,
            locationId: self.locationId,
            Self.createRequest(
                createTime: createTime,
                displayName: displayName,
                encryptionSpec: encryptionSpec,
                endTime: endTime,
                error: error,
                inputDataConfig: inputDataConfig,
                labels: labels,
                modelId: modelId,
                modelToUpload: modelToUpload,
                name: name,
                parentModel: parentModel,
                startTime: startTime,
                state: state,
                trainingTaskDefinition: trainingTaskDefinition,
                trainingTaskInputs: trainingTaskInputs,
                trainingTaskMetadata: trainingTaskMetadata,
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
        inputDataConfig: Google.VertexAI.GoogleCloudAiplatformV1InputDataConfig? = nil,
        labels: [String: String]? = nil,
        modelId: String? = nil,
        modelToUpload: Google.VertexAI.GoogleCloudAiplatformV1Model? = nil,
        name: String? = nil,
        parentModel: String? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        state: GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Request.Create.State? = nil,
        trainingTaskDefinition: String? = nil,
        trainingTaskInputs: JSON? = nil,
        trainingTaskMetadata: JSON? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) -> GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Request.Create {
        GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Request.Create(
            createTime: createTime,
            displayName: displayName,
            encryptionSpec: encryptionSpec,
            endTime: endTime,
            error: error,
            inputDataConfig: inputDataConfig,
            labels: labels,
            modelId: modelId,
            modelToUpload: modelToUpload,
            name: name,
            parentModel: parentModel,
            startTime: startTime,
            state: state,
            trainingTaskDefinition: trainingTaskDefinition,
            trainingTaskInputs: trainingTaskInputs,
            trainingTaskMetadata: trainingTaskMetadata,
            updateTime: updateTime
        )
    }
}

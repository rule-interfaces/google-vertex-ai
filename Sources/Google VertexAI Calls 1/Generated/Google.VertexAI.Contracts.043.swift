public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct DataLabelingJobs: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var dataLabelingJobs: Google.VertexAI.Path.Project.Location.DataLabelingJobs { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.DataLabelingJobs {
    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListDataLabelingJobsResponse {
        try await self.contract.projects.locations.dataLabelingJobs.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.Request.ListQuery(
                filter: filter,
                orderBy: orderBy,
                pageSize: pageSize,
                pageToken: pageToken,
                readMask: readMask,
                fields: fields
            )
        )
    }

    public func create(
        fields: String? = nil,
        activeLearningConfig: Google.VertexAI.GoogleCloudAiplatformV1ActiveLearningConfig? = nil,
        annotationLabels: [String: String]? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        currentSpend: Google.VertexAI.GoogleTypeMoney? = nil,
        datasets: [String]? = nil,
        displayName: String? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        error: Google.VertexAI.GoogleRpcStatus? = nil,
        inputs: JSON? = nil,
        inputsSchemaUri: String? = nil,
        instructionUri: String? = nil,
        labelerCount: Int32? = nil,
        labelingProgress: Int32? = nil,
        labels: [String: String]? = nil,
        name: String? = nil,
        specialistPools: [String]? = nil,
        state: GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.Request.Create.State? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1DataLabelingJob {
        try await self.contract.projects.locations.dataLabelingJobs.create(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.Request.CreateQuery(fields: fields),
            GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.Request.Create(
                activeLearningConfig: activeLearningConfig,
                annotationLabels: annotationLabels,
                createTime: createTime,
                currentSpend: currentSpend,
                datasets: datasets,
                displayName: displayName,
                encryptionSpec: encryptionSpec,
                error: error,
                inputs: inputs,
                inputsSchemaUri: inputsSchemaUri,
                instructionUri: instructionUri,
                labelerCount: labelerCount,
                labelingProgress: labelingProgress,
                labels: labels,
                name: name,
                specialistPools: specialistPools,
                state: state,
                updateTime: updateTime
            )
        )
    }
}

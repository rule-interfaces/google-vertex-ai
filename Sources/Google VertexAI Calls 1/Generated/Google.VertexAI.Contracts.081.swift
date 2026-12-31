public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct PipelineJobs: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var pipelineJobs: Google.VertexAI.Path.Project.Location.PipelineJobs { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.PipelineJobs {
    public func batchCancel(names: [String], fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.pipelineJobs.batchCancel(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.BatchCancelQuery(fields: fields),
            GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.BatchCancel(names: names)
        )
    }

    public func batchDelete(names: [String], fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.pipelineJobs.batchDelete(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.BatchDeleteQuery(fields: fields),
            GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.BatchDelete(names: names)
        )
    }

    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListPipelineJobsResponse {
        try await self.contract.projects.locations.pipelineJobs.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.ListQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken, readMask: readMask, fields: fields)
        )
    }

    public func create(
        pipelineJobId: String? = nil,
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        displayName: String? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        error: Google.VertexAI.GoogleRpcStatus? = nil,
        jobDetail: Google.VertexAI.GoogleCloudAiplatformV1PipelineJobDetail? = nil,
        labels: [String: String]? = nil,
        name: String? = nil,
        network: String? = nil,
        pipelineSpec: [String: JSON]? = nil,
        preflightValidations: Bool? = nil,
        pscInterfaceConfig: Google.VertexAI.GoogleCloudAiplatformV1PscInterfaceConfig? = nil,
        reservedIpRanges: [String]? = nil,
        runtimeConfig: Google.VertexAI.GoogleCloudAiplatformV1PipelineJobRuntimeConfig? = nil,
        scheduleName: String? = nil,
        serviceAccount: String? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        state: GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.Create.State? = nil,
        templateMetadata: Google.VertexAI.GoogleCloudAiplatformV1PipelineTemplateMetadata? = nil,
        templateUri: String? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1PipelineJob {
        try await self.contract.projects.locations.pipelineJobs.create(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.CreateQuery(pipelineJobId: pipelineJobId, fields: fields),
            GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.Create(
                createTime: createTime,
                displayName: displayName,
                encryptionSpec: encryptionSpec,
                endTime: endTime,
                error: error,
                jobDetail: jobDetail,
                labels: labels,
                name: name,
                network: network,
                pipelineSpec: pipelineSpec,
                preflightValidations: preflightValidations,
                pscInterfaceConfig: pscInterfaceConfig,
                reservedIpRanges: reservedIpRanges,
                runtimeConfig: runtimeConfig,
                scheduleName: scheduleName,
                serviceAccount: serviceAccount,
                startTime: startTime,
                state: state,
                templateMetadata: templateMetadata,
                templateUri: templateUri,
                updateTime: updateTime
            )
        )
    }
}

public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location {
    public struct NotebookExecutionJobs: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var notebookExecutionJobs: Google.VertexAI.Path.Project.Location.NotebookExecutionJobs { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.NotebookExecutionJobs {
    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        view: GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.ListQuery.View? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListNotebookExecutionJobsResponse {
        try await self.contract.projects.locations.notebookExecutionJobs.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.ListQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken, view: view, fields: fields)
        )
    }

    public func create(
        notebookExecutionJobId: String? = nil,
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        customEnvironmentSpec: Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJobCustomEnvironmentSpec? = nil,
        dataformRepositorySource: Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJobDataformRepositorySource? = nil,
        directNotebookSource: Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJobDirectNotebookSource? = nil,
        displayName: String? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        executionTimeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
        executionUser: String? = nil,
        gcsNotebookSource: Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJobGcsNotebookSource? = nil,
        gcsOutputUri: String? = nil,
        jobState: GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.Create.JobState? = nil,
        kernelName: String? = nil,
        labels: [String: String]? = nil,
        name: String? = nil,
        notebookRuntimeTemplateResourceName: String? = nil,
        scheduleResourceName: String? = nil,
        serviceAccount: String? = nil,
        status: Google.VertexAI.GoogleRpcStatus? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        workbenchRuntime: Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJobWorkbenchRuntime? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.notebookExecutionJobs.create(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.CreateQuery(notebookExecutionJobId: notebookExecutionJobId, fields: fields),
            GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.Create(
                createTime: createTime,
                customEnvironmentSpec: customEnvironmentSpec,
                dataformRepositorySource: dataformRepositorySource,
                directNotebookSource: directNotebookSource,
                displayName: displayName,
                encryptionSpec: encryptionSpec,
                executionTimeout: executionTimeout,
                executionUser: executionUser,
                gcsNotebookSource: gcsNotebookSource,
                gcsOutputUri: gcsOutputUri,
                jobState: jobState,
                kernelName: kernelName,
                labels: labels,
                name: name,
                notebookRuntimeTemplateResourceName: notebookRuntimeTemplateResourceName,
                scheduleResourceName: scheduleResourceName,
                serviceAccount: serviceAccount,
                status: status,
                updateTime: updateTime,
                workbenchRuntime: workbenchRuntime
            )
        )
    }
}

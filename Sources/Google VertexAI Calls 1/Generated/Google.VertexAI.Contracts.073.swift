public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location {
    public struct NasJobs: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var nasJobs: Google.VertexAI.Path.Project.Location.NasJobs { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.NasJobs {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListNasJobsResponse {
        try await self.contract.projects.locations.nasJobs.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts4.Projects.Locations.NasJobs.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, readMask: readMask)
        )
    }

    public func create(
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        displayName: String? = nil,
        enableRestrictedImageTraining: Bool? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        error: Google.VertexAI.GoogleRpcStatus? = nil,
        labels: [String: String]? = nil,
        name: String? = nil,
        nasJobOutput: Google.VertexAI.GoogleCloudAiplatformV1NasJobOutput? = nil,
        nasJobSpec: Google.VertexAI.GoogleCloudAiplatformV1NasJobSpec? = nil,
        satisfiesPzi: Bool? = nil,
        satisfiesPzs: Bool? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        state: GoogleVertexAIContracts4.Projects.Locations.NasJobs.Request.Create.State? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1NasJob {
        try await self.contract.projects.locations.nasJobs.create(
            projectId: self.projectId,
            locationId: self.locationId,
            Self.createRequest(
                createTime: createTime,
                displayName: displayName,
                enableRestrictedImageTraining: enableRestrictedImageTraining,
                encryptionSpec: encryptionSpec,
                endTime: endTime,
                error: error,
                labels: labels,
                name: name,
                nasJobOutput: nasJobOutput,
                nasJobSpec: nasJobSpec,
                satisfiesPzi: satisfiesPzi,
                satisfiesPzs: satisfiesPzs,
                startTime: startTime,
                state: state,
                updateTime: updateTime
            )
        )
    }

    @inline(never)
    private static func createRequest(
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        displayName: String? = nil,
        enableRestrictedImageTraining: Bool? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        error: Google.VertexAI.GoogleRpcStatus? = nil,
        labels: [String: String]? = nil,
        name: String? = nil,
        nasJobOutput: Google.VertexAI.GoogleCloudAiplatformV1NasJobOutput? = nil,
        nasJobSpec: Google.VertexAI.GoogleCloudAiplatformV1NasJobSpec? = nil,
        satisfiesPzi: Bool? = nil,
        satisfiesPzs: Bool? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        state: GoogleVertexAIContracts4.Projects.Locations.NasJobs.Request.Create.State? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) -> GoogleVertexAIContracts4.Projects.Locations.NasJobs.Request.Create {
        GoogleVertexAIContracts4.Projects.Locations.NasJobs.Request.Create(
            createTime: createTime,
            displayName: displayName,
            enableRestrictedImageTraining: enableRestrictedImageTraining,
            encryptionSpec: encryptionSpec,
            endTime: endTime,
            error: error,
            labels: labels,
            name: name,
            nasJobOutput: nasJobOutput,
            nasJobSpec: nasJobSpec,
            satisfiesPzi: satisfiesPzi,
            satisfiesPzs: satisfiesPzs,
            startTime: startTime,
            state: state,
            updateTime: updateTime
        )
    }
}

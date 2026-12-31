public import Coder
public import Google_Protocol_Buffers
import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location {
    public struct SpecialistPools: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var specialistPools: Google.VertexAI.Path.Project.Location.SpecialistPools { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.SpecialistPools {
    public func list(
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListSpecialistPoolsResponse {
        try await self.contract.projects.locations.specialistPools.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, readMask: readMask, fields: fields)
        )
    }

    public func create(
        fields: String? = nil,
        displayName: String? = nil,
        name: String? = nil,
        pendingDataLabelingJobs: [String]? = nil,
        specialistManagerEmails: [String]? = nil,
        specialistManagersCount: Int32? = nil,
        specialistWorkerEmails: [String]? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.specialistPools.create(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Request.CreateQuery(fields: fields),
            GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Request.Create(
                displayName: displayName,
                name: name,
                pendingDataLabelingJobs: pendingDataLabelingJobs,
                specialistManagerEmails: specialistManagerEmails,
                specialistManagersCount: specialistManagersCount,
                specialistWorkerEmails: specialistWorkerEmails
            )
        )
    }
}

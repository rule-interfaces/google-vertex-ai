public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location {
    public struct SpecialistPool: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let specialistPoolId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func specialistPool(_ specialistPoolId: String) -> Google.VertexAI.Path.Project.Location.SpecialistPool {
        .init(contract: contract, projectId: projectId, locationId: locationId, specialistPoolId: specialistPoolId)
    }
}

extension Google.VertexAI.Path.Project.Location.SpecialistPool {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1SpecialistPool {
        try await self.contract.projects.locations.specialistPools.get(
            projectId: self.projectId,
            locationId: self.locationId,
            specialistPoolId: self.specialistPoolId,
            GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        displayName: String? = nil,
        name: String? = nil,
        pendingDataLabelingJobs: [String]? = nil,
        specialistManagerEmails: [String]? = nil,
        specialistManagersCount: Int32? = nil,
        specialistWorkerEmails: [String]? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.specialistPools.update(
            projectId: self.projectId,
            locationId: self.locationId,
            specialistPoolId: self.specialistPoolId,
            GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Request.Update(
                displayName: displayName,
                name: name,
                pendingDataLabelingJobs: pendingDataLabelingJobs,
                specialistManagerEmails: specialistManagerEmails,
                specialistManagersCount: specialistManagersCount,
                specialistWorkerEmails: specialistWorkerEmails
            )
        )
    }

    public func delete(force: Bool? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.specialistPools.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            specialistPoolId: self.specialistPoolId,
            GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Request.DeleteQuery(force: force, fields: fields)
        )
    }
}

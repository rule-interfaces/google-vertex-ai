public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_2
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location {
    public struct ServingProfile: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let servingProfileId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func servingProfile(_ servingProfileId: String) -> Google.VertexAI.Path.Project.Location.ServingProfile {
        .init(contract: contract, projectId: projectId, locationId: locationId, servingProfileId: servingProfileId)
    }
}

extension Google.VertexAI.Path.Project.Location.ServingProfile {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ServingProfile {
        try await self.contract.projects.locations.servingProfiles.get(
            projectId: self.projectId,
            locationId: self.locationId,
            servingProfileId: self.servingProfileId,
            GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        cmekConfig: Google.VertexAI.GoogleCloudAiplatformV1ServingProfileCmekConfig? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        displayName: String? = nil,
        name: String? = nil,
        scope: GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request.Update.Scope? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ServingProfile {
        try await self.contract.projects.locations.servingProfiles.update(
            projectId: self.projectId,
            locationId: self.locationId,
            servingProfileId: self.servingProfileId,
            GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request.Update(
                cmekConfig: cmekConfig,
                createTime: createTime,
                description: description,
                displayName: displayName,
                name: name,
                scope: scope,
                updateTime: updateTime
            )
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.servingProfiles.delete(projectId: self.projectId, locationId: self.locationId, servingProfileId: self.servingProfileId)
    }
}

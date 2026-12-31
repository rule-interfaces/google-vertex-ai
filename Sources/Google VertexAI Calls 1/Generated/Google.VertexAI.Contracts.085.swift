public import Coder
public import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_2
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location {
    public struct ServingProfiles: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var servingProfiles: Google.VertexAI.Path.Project.Location.ServingProfiles { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.ServingProfiles {
    public func list(
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListServingProfilesResponse {
        try await self.contract.projects.locations.servingProfiles.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        servingProfileId: String? = nil,
        fields: String? = nil,
        cmekConfig: Google.VertexAI.GoogleCloudAiplatformV1ServingProfileCmekConfig? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        displayName: String? = nil,
        name: String? = nil,
        scope: GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request.Create.Scope? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.servingProfiles.create(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request.CreateQuery(servingProfileId: servingProfileId, fields: fields),
            GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request.Create(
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
}

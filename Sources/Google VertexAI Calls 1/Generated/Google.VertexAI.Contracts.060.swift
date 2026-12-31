public import Coder
public import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_2
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location {
    public struct FeatureGroups: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var featureGroups: Google.VertexAI.Path.Project.Location.FeatureGroups { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.FeatureGroups {
    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListFeatureGroupsResponse {
        try await self.contract.projects.locations.featureGroups.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.ListQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        featureGroupId: String? = nil,
        fields: String? = nil,
        bigQuery: Google.VertexAI.GoogleCloudAiplatformV1FeatureGroupBigQuery? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        etag: String? = nil,
        labels: [String: String]? = nil,
        name: String? = nil,
        serviceAccountEmail: String? = nil,
        serviceAgentType: GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.Create.ServiceAgentType? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featureGroups.create(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.CreateQuery(featureGroupId: featureGroupId, fields: fields),
            GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.Create(
                bigQuery: bigQuery,
                createTime: createTime,
                description: description,
                etag: etag,
                labels: labels,
                name: name,
                serviceAccountEmail: serviceAccountEmail,
                serviceAgentType: serviceAgentType,
                updateTime: updateTime
            )
        )
    }
}

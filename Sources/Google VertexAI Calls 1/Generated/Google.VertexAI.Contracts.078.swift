public import Coder
public import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location {
    public struct OnlineEvaluators: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var onlineEvaluators: Google.VertexAI.Path.Project.Location.OnlineEvaluators { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.OnlineEvaluators {
    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListOnlineEvaluatorsResponse {
        try await self.contract.projects.locations.onlineEvaluators.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.ListQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        fields: String? = nil,
        agentResource: String? = nil,
        cloudObservability: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservability? = nil,
        config: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorConfig? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        displayName: String? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        metricSources: [Google.VertexAI.GoogleCloudAiplatformV1MetricSource]? = nil,
        name: String? = nil,
        state: GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.Create.State? = nil,
        stateDetails: [Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorStateDetails]? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.onlineEvaluators.create(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.CreateQuery(fields: fields),
            GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.Create(
                agentResource: agentResource,
                cloudObservability: cloudObservability,
                config: config,
                createTime: createTime,
                displayName: displayName,
                encryptionSpec: encryptionSpec,
                metricSources: metricSources,
                name: name,
                state: state,
                stateDetails: stateDetails,
                updateTime: updateTime
            )
        )
    }
}

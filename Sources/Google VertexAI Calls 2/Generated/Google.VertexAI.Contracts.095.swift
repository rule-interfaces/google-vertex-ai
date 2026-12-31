public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct OnlineEvaluator: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let onlineEvaluatorId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func onlineEvaluator(_ onlineEvaluatorId: String) -> Google.VertexAI.Path.Project.Location.OnlineEvaluator {
        .init(contract: contract, projectId: projectId, locationId: locationId, onlineEvaluatorId: onlineEvaluatorId)
    }
}

extension Google.VertexAI.Path.Project.Location.OnlineEvaluator {
    public func activate(
        _ query: GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.ActivateQuery,
        _ request: JSON
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.onlineEvaluators.activate(projectId: self.projectId, locationId: self.locationId, onlineEvaluatorId: self.onlineEvaluatorId, query, request)
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluator {
        try await self.contract.projects.locations.onlineEvaluators.get(
            projectId: self.projectId,
            locationId: self.locationId,
            onlineEvaluatorId: self.onlineEvaluatorId,
            GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        agentResource: String? = nil,
        cloudObservability: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservability? = nil,
        config: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorConfig? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        displayName: String? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        metricSources: [Google.VertexAI.GoogleCloudAiplatformV1MetricSource]? = nil,
        name: String? = nil,
        state: GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.Update.State? = nil,
        stateDetails: [Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorStateDetails]? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.onlineEvaluators.update(
            projectId: self.projectId,
            locationId: self.locationId,
            onlineEvaluatorId: self.onlineEvaluatorId,
            GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.Update(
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

    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.onlineEvaluators.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            onlineEvaluatorId: self.onlineEvaluatorId,
            GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.DeleteQuery(fields: fields)
        )
    }

    public func suspend(
        _ query: GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.SuspendQuery,
        _ request: JSON
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.onlineEvaluators.suspend(projectId: self.projectId, locationId: self.locationId, onlineEvaluatorId: self.onlineEvaluatorId, query, request)
    }
}

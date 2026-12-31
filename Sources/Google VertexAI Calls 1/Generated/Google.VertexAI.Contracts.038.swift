public import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location {
    public struct AgentAnomalyDetectionScopes: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var agentAnomalyDetectionScopes: Google.VertexAI.Path.Project.Location.AgentAnomalyDetectionScopes { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.AgentAnomalyDetectionScopes {
    public func list(
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListAgentAnomalyDetectionScopesResponse {
        try await self.contract.projects.locations.agentAnomalyDetectionScopes.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        agentAnomalyDetectionScopeId: String? = nil,
        fields: String? = nil,
        autoEnroll: Bool? = nil,
        displayName: String? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        logBuckets: [String]? = nil,
        name: String? = nil,
        observabilityBuckets: [String]? = nil,
        state: GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.Request.Create.State? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.agentAnomalyDetectionScopes.create(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.Request.CreateQuery(agentAnomalyDetectionScopeId: agentAnomalyDetectionScopeId, fields: fields),
            GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.Request.Create(
                autoEnroll: autoEnroll,
                displayName: displayName,
                encryptionSpec: encryptionSpec,
                logBuckets: logBuckets,
                name: name,
                observabilityBuckets: observabilityBuckets,
                state: state
            )
        )
    }
}

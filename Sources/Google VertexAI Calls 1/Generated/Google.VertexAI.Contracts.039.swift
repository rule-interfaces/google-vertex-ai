public import Coder
import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct Agents: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var agents: Google.VertexAI.Path.Project.Location.Agents { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.Agents {
    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListAgentsResponse {
        try await self.contract.projects.locations.agents.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts1.Projects.Locations.Agents.Request.ListQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        fields: String? = nil,
        agentIdentity: Google.VertexAI.GoogleCloudAiplatformV1AgentIdentity? = nil,
        aiApplication: String? = nil,
        allowedTeammates: Google.VertexAI.GoogleCloudAiplatformV1AllowedTeammates? = nil,
        baseAgent: String? = nil,
        baseEnvironment: JSON? = nil,
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        effectiveIdentity: String? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        id: String? = nil,
        memoryConfig: Google.VertexAI.GoogleCloudAiplatformV1AgentMemoryConfig? = nil,
        metadata: [String: String]? = nil,
        modelConfig: Google.VertexAI.GoogleCloudAiplatformV1AgentModelConfig? = nil,
        name: String? = nil,
        object: String? = nil,
        observabilityConfig: Google.VertexAI.GoogleCloudAiplatformV1ObservabilityConfig? = nil,
        owner: Google.VertexAI.GoogleCloudAiplatformV1Principal? = nil,
        persona: Google.VertexAI.GoogleCloudAiplatformV1Persona? = nil,
        status: Google.VertexAI.GoogleCloudAiplatformV1AgentStatus? = nil,
        systemInstruction: String? = nil,
        tools: [Google.VertexAI.GoogleCloudAiplatformV1AgentTool]? = nil,
        updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.agents.create(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts1.Projects.Locations.Agents.Request.CreateQuery(fields: fields),
            GoogleVertexAIContracts1.Projects.Locations.Agents.Request.Create(
                agentIdentity: agentIdentity,
                aiApplication: aiApplication,
                allowedTeammates: allowedTeammates,
                baseAgent: baseAgent,
                baseEnvironment: baseEnvironment,
                created: created,
                description: description,
                effectiveIdentity: effectiveIdentity,
                encryptionSpec: encryptionSpec,
                id: id,
                memoryConfig: memoryConfig,
                metadata: metadata,
                modelConfig: modelConfig,
                name: name,
                object: object,
                observabilityConfig: observabilityConfig,
                owner: owner,
                persona: persona,
                status: status,
                systemInstruction: systemInstruction,
                tools: tools,
                updated: updated
            )
        )
    }

    public func search(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1SearchAgentsResponse {
        try await self.contract.projects.locations.agents.search(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts1.Projects.Locations.Agents.Request.SearchQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }
}

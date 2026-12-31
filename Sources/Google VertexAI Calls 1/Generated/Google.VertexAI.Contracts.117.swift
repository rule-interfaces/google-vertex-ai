public import Coder
public import Google_Protocol_Buffers
import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct Agent: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let agentId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func agent(_ agentId: String) -> Google.VertexAI.Path.Project.Location.Agent { .init(contract: contract, projectId: projectId, locationId: locationId, agentId: agentId) }
}

extension Google.VertexAI.Path.Project.Location.Agent {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Agent {
        try await self.contract.projects.locations.agents.get(
            projectId: self.projectId,
            locationId: self.locationId,
            agentId: self.agentId,
            GoogleVertexAIContracts1.Projects.Locations.Agents.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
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
        try await self.contract.projects.locations.agents.update(
            projectId: self.projectId,
            locationId: self.locationId,
            agentId: self.agentId,
            GoogleVertexAIContracts1.Projects.Locations.Agents.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleVertexAIContracts1.Projects.Locations.Agents.Request.Update(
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

    public func delete(force: Bool? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.agents.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            agentId: self.agentId,
            GoogleVertexAIContracts1.Projects.Locations.Agents.Request.DeleteQuery(force: force, fields: fields)
        )
    }

    public func getIamPolicy(optionsRequestedPolicyVersion: Int32? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy {
        try await self.contract.projects.locations.agents.getIamPolicy(
            projectId: self.projectId,
            locationId: self.locationId,
            agentId: self.agentId,
            GoogleVertexAIContracts1.Projects.Locations.Agents.Request.GetIamPolicyQuery(optionsRequestedPolicyVersion: optionsRequestedPolicyVersion, fields: fields)
        )
    }

    public func setIamPolicy(policy: Google.VertexAI.GoogleIamV1Policy, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy {
        try await self.contract.projects.locations.agents.setIamPolicy(
            projectId: self.projectId,
            locationId: self.locationId,
            agentId: self.agentId,
            GoogleVertexAIContracts1.Projects.Locations.Agents.Request.SetIamPolicyQuery(fields: fields),
            GoogleVertexAIContracts1.Projects.Locations.Agents.Request.SetIamPolicy(policy: policy)
        )
    }

    public func testIamPermissions(permissions: [String]? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1TestIamPermissionsResponse {
        try await self.contract.projects.locations.agents.testIamPermissions(
            projectId: self.projectId,
            locationId: self.locationId,
            agentId: self.agentId,
            GoogleVertexAIContracts1.Projects.Locations.Agents.Request.TestIamPermissionsQuery(permissions: permissions, fields: fields)
        )
    }
}

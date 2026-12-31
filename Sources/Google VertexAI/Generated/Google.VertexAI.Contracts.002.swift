public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location {
    public struct SemanticGovernancePolicy: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let semanticGovernancePolicyId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func semanticGovernancePolicy(_ semanticGovernancePolicyId: String) -> Google.VertexAI.Path.Project.Location.SemanticGovernancePolicy {
        .init(contract: contract, projectId: projectId, locationId: locationId, semanticGovernancePolicyId: semanticGovernancePolicyId)
    }
}

extension Google.VertexAI.Path.Project.Location.SemanticGovernancePolicy {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1SemanticGovernancePolicy {
        try await self.contract.projects.locations.semanticGovernancePolicies.get(
            projectId: self.projectId,
            locationId: self.locationId,
            semanticGovernancePolicyId: self.semanticGovernancePolicyId,
            GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        ignoreConflicts: Bool? = nil,
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        validateOnly: Bool? = nil,
        fields: String? = nil,
        agent: String? = nil,
        agentIdentity: String? = nil,
        agentResponseCustomization: Google.VertexAI.GoogleCloudAiplatformV1AgentResponseCustomization? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        displayName: String? = nil,
        dryRun: Bool? = nil,
        etag: String? = nil,
        mcpTools: [Google.VertexAI.GoogleCloudAiplatformV1SemanticGovernancePolicyMcpTool]? = nil,
        name: String? = nil,
        naturalLanguageConstraint: String? = nil,
        toolCallRule: Google.VertexAI.GoogleCloudAiplatformV1ToolCallRule? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.semanticGovernancePolicies.update(
            projectId: self.projectId,
            locationId: self.locationId,
            semanticGovernancePolicyId: self.semanticGovernancePolicyId,
            GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request.UpdateQuery(
                ignoreConflicts: ignoreConflicts,
                updateMask: updateMask,
                validateOnly: validateOnly,
                fields: fields
            ),
            GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request.Update(
                agent: agent,
                agentIdentity: agentIdentity,
                agentResponseCustomization: agentResponseCustomization,
                createTime: createTime,
                description: description,
                displayName: displayName,
                dryRun: dryRun,
                etag: etag,
                mcpTools: mcpTools,
                name: name,
                naturalLanguageConstraint: naturalLanguageConstraint,
                toolCallRule: toolCallRule,
                updateTime: updateTime
            )
        )
    }

    public func delete(etag: String? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.semanticGovernancePolicies.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            semanticGovernancePolicyId: self.semanticGovernancePolicyId,
            GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request.DeleteQuery(etag: etag, fields: fields)
        )
    }
}

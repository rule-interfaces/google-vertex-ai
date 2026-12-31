public import Coder
import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location {
    public struct SemanticGovernancePolicies: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var semanticGovernancePolicies: Google.VertexAI.Path.Project.Location.SemanticGovernancePolicies { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.SemanticGovernancePolicies {
    public func list(
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListSemanticGovernancePoliciesResponse {
        try await self.contract.projects.locations.semanticGovernancePolicies.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        ignoreConflicts: Bool? = nil,
        semanticGovernancePolicyId: String? = nil,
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
        try await self.contract.projects.locations.semanticGovernancePolicies.create(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request.CreateQuery(
                ignoreConflicts: ignoreConflicts,
                semanticGovernancePolicyId: semanticGovernancePolicyId,
                validateOnly: validateOnly,
                fields: fields
            ),
            GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request.Create(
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
}

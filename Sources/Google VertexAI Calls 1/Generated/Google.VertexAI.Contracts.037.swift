public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location {
    public struct SemanticGovernancePolicyEngine: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var semanticGovernancePolicyEngine: Google.VertexAI.Path.Project.Location.SemanticGovernancePolicyEngine { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.SemanticGovernancePolicyEngine {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1SemanticGovernancePolicyEngine {
        try await self.contract.projects.locations.semanticGovernancePolicyEngine.get(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        gatewayConfigs: [String: Google.VertexAI.GoogleCloudAiplatformV1GatewayConfig]? = nil,
        ipAddress: String? = nil,
        name: String? = nil,
        pscForwardingRule: String? = nil,
        pscServiceAttachment: String? = nil,
        state: GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Request.Update.State? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.semanticGovernancePolicyEngine.update(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Request.Update(
                createTime: createTime,
                gatewayConfigs: gatewayConfigs,
                ipAddress: ipAddress,
                name: name,
                pscForwardingRule: pscForwardingRule,
                pscServiceAttachment: pscServiceAttachment,
                state: state,
                updateTime: updateTime
            )
        )
    }

    public func deprovision(fields: String? = nil, force: Bool? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.semanticGovernancePolicyEngine.deprovision(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Request.DeprovisionQuery(fields: fields),
            GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Request.Deprovision(force: force)
        )
    }
}

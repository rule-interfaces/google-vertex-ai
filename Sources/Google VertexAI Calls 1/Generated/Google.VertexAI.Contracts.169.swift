public import Coder
public import Google_Protocol_Buffers
import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct EvaluationSet: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let evaluationSetId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func evaluationSet(_ evaluationSetId: String) -> Google.VertexAI.Path.Project.Location.EvaluationSet {
        .init(contract: contract, projectId: projectId, locationId: locationId, evaluationSetId: evaluationSetId)
    }
}

extension Google.VertexAI.Path.Project.Location.EvaluationSet {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1EvaluationSet {
        try await self.contract.projects.locations.evaluationSets.get(
            projectId: self.projectId,
            locationId: self.locationId,
            evaluationSetId: self.evaluationSetId,
            GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        agentConfigs: [String: Google.VertexAI.GoogleCloudAiplatformV1AgentConfig]? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        displayName: String? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        evaluationItems: [String]? = nil,
        labels: [String: String]? = nil,
        metadata: JSON? = nil,
        name: String? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1EvaluationSet {
        try await self.contract.projects.locations.evaluationSets.update(
            projectId: self.projectId,
            locationId: self.locationId,
            evaluationSetId: self.evaluationSetId,
            GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request.Update(
                agentConfigs: agentConfigs,
                createTime: createTime,
                displayName: displayName,
                encryptionSpec: encryptionSpec,
                evaluationItems: evaluationItems,
                labels: labels,
                metadata: metadata,
                name: name,
                updateTime: updateTime
            )
        )
    }

    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.evaluationSets.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            evaluationSetId: self.evaluationSetId,
            GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request.DeleteQuery(fields: fields)
        )
    }
}

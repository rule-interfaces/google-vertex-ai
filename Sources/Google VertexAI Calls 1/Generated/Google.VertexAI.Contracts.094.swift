public import Coder
import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location {
    public struct RagCorpus: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let ragCorporaId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func ragCorpus(_ ragCorporaId: String) -> Google.VertexAI.Path.Project.Location.RagCorpus {
        .init(contract: contract, projectId: projectId, locationId: locationId, ragCorporaId: ragCorporaId)
    }
}

extension Google.VertexAI.Path.Project.Location.RagCorpus {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1RagCorpus {
        try await self.contract.projects.locations.ragCorpora.get(
            projectId: self.projectId,
            locationId: self.locationId,
            ragCorporaId: self.ragCorporaId,
            GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        fields: String? = nil,
        corpusStatus: Google.VertexAI.GoogleCloudAiplatformV1CorpusStatus? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        displayName: String? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        name: String? = nil,
        satisfiesPzi: Bool? = nil,
        satisfiesPzs: Bool? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        vectorDbConfig: Google.VertexAI.GoogleCloudAiplatformV1RagVectorDbConfig? = nil,
        vertexAiSearchConfig: Google.VertexAI.GoogleCloudAiplatformV1VertexAiSearchConfig? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.ragCorpora.update(
            projectId: self.projectId,
            locationId: self.locationId,
            ragCorporaId: self.ragCorporaId,
            GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Request.UpdateQuery(fields: fields),
            GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Request.Update(
                corpusStatus: corpusStatus,
                createTime: createTime,
                description: description,
                displayName: displayName,
                encryptionSpec: encryptionSpec,
                name: name,
                satisfiesPzi: satisfiesPzi,
                satisfiesPzs: satisfiesPzs,
                updateTime: updateTime,
                vectorDbConfig: vectorDbConfig,
                vertexAiSearchConfig: vertexAiSearchConfig
            )
        )
    }

    public func delete(force: Bool? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.ragCorpora.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            ragCorporaId: self.ragCorporaId,
            GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Request.DeleteQuery(force: force, fields: fields)
        )
    }
}

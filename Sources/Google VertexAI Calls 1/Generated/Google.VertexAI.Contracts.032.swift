public import Coder
import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location {
    public struct RagCorpora: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var ragCorpora: Google.VertexAI.Path.Project.Location.RagCorpora { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.RagCorpora {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListRagCorporaResponse {
        try await self.contract.projects.locations.ragCorpora.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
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
        try await self.contract.projects.locations.ragCorpora.create(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Request.CreateQuery(fields: fields),
            GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Request.Create(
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
}

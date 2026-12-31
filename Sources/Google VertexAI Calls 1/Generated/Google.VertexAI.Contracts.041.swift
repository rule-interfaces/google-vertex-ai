public import Coder
public import Google_Protocol_Buffers
import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location {
    public struct CachedContents: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var cachedContents: Google.VertexAI.Path.Project.Location.CachedContents { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.CachedContents {
    public func list(
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListCachedContentsResponse {
        try await self.contract.projects.locations.cachedContents.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts1.Projects.Locations.CachedContents.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        fields: String? = nil,
        contents: [Google.VertexAI.GoogleCloudAiplatformV1Content]? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        displayName: String? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        model: String? = nil,
        name: String? = nil,
        systemInstruction: Google.VertexAI.GoogleCloudAiplatformV1Content? = nil,
        toolConfig: Google.VertexAI.GoogleCloudAiplatformV1ToolConfig? = nil,
        tools: [Google.VertexAI.GoogleCloudAiplatformV1Tool]? = nil,
        ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        usageMetadata: Google.VertexAI.GoogleCloudAiplatformV1CachedContentUsageMetadata? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1CachedContent {
        try await self.contract.projects.locations.cachedContents.create(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts1.Projects.Locations.CachedContents.Request.CreateQuery(fields: fields),
            GoogleVertexAIContracts1.Projects.Locations.CachedContents.Request.Create(
                contents: contents,
                createTime: createTime,
                displayName: displayName,
                encryptionSpec: encryptionSpec,
                expireTime: expireTime,
                model: model,
                name: name,
                systemInstruction: systemInstruction,
                toolConfig: toolConfig,
                tools: tools,
                ttl: ttl,
                updateTime: updateTime,
                usageMetadata: usageMetadata
            )
        )
    }
}

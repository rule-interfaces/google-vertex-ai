public import Coder
public import Google_Protocol_Buffers
import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location {
    public struct CachedContent: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let cachedContentId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func cachedContent(_ cachedContentId: String) -> Google.VertexAI.Path.Project.Location.CachedContent {
        .init(contract: contract, projectId: projectId, locationId: locationId, cachedContentId: cachedContentId)
    }
}

extension Google.VertexAI.Path.Project.Location.CachedContent {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1CachedContent {
        try await self.contract.projects.locations.cachedContents.get(
            projectId: self.projectId,
            locationId: self.locationId,
            cachedContentId: self.cachedContentId,
            GoogleVertexAIContracts1.Projects.Locations.CachedContents.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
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
        try await self.contract.projects.locations.cachedContents.update(
            projectId: self.projectId,
            locationId: self.locationId,
            cachedContentId: self.cachedContentId,
            GoogleVertexAIContracts1.Projects.Locations.CachedContents.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleVertexAIContracts1.Projects.Locations.CachedContents.Request.Update(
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

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.cachedContents.delete(projectId: self.projectId, locationId: self.locationId, cachedContentId: self.cachedContentId)
    }
}

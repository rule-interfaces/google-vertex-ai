public import Coder
import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location {
    public struct ReasoningEngines: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var reasoningEngines: Google.VertexAI.Path.Project.Location.ReasoningEngines { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.ReasoningEngines {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListReasoningEnginesResponse {
        try await self.contract.projects.locations.reasoningEngines.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        contextSpec: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineContextSpec? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        displayName: String? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        etag: String? = nil,
        labels: [String: String]? = nil,
        name: String? = nil,
        spec: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpec? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.reasoningEngines.create(
            projectId: self.projectId,
            locationId: self.locationId,
            Self.createRequest(
                contextSpec: contextSpec,
                createTime: createTime,
                description: description,
                displayName: displayName,
                encryptionSpec: encryptionSpec,
                etag: etag,
                labels: labels,
                name: name,
                spec: spec,
                updateTime: updateTime
            )
        )
    }

    @inline(never)
    private static func createRequest(
        contextSpec: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineContextSpec? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        displayName: String? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        etag: String? = nil,
        labels: [String: String]? = nil,
        name: String? = nil,
        spec: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpec? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) -> GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.Create {
        GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.Create(
            contextSpec: contextSpec,
            createTime: createTime,
            description: description,
            displayName: displayName,
            encryptionSpec: encryptionSpec,
            etag: etag,
            labels: labels,
            name: name,
            spec: spec,
            updateTime: updateTime
        )
    }
}

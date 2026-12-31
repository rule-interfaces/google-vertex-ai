public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import IETF_RFC_3339
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct Detector: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let detectorId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func detector(_ detectorId: String) -> Google.VertexAI.Path.Project.Location.Detector { .init(contract: contract, projectId: projectId, locationId: locationId, detectorId: detectorId) }
}

extension Google.VertexAI.Path.Project.Location.Detector {
    public func get(revisionId: String? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Detector {
        try await self.contract.projects.locations.detectors.get(
            projectId: self.projectId,
            locationId: self.locationId,
            detectorId: self.detectorId,
            GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.GetQuery(revisionId: revisionId, fields: fields)
        )
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        customDetectorConfig: Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfig? = nil,
        description: String? = nil,
        displayName: String? = nil,
        name: String? = nil,
        revisionCreateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        revisionId: String? = nil,
        selectedRevisionId: String? = nil,
        state: GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.Update.State? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Detector {
        try await self.contract.projects.locations.detectors.update(
            projectId: self.projectId,
            locationId: self.locationId,
            detectorId: self.detectorId,
            GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.Update(
                customDetectorConfig: customDetectorConfig,
                description: description,
                displayName: displayName,
                name: name,
                revisionCreateTime: revisionCreateTime,
                revisionId: revisionId,
                selectedRevisionId: selectedRevisionId,
                state: state
            )
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.detectors.delete(projectId: self.projectId, locationId: self.locationId, detectorId: self.detectorId)
    }

    public func disable(
        _ query: GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.DisableQuery,
        _ request: JSON
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Detector {
        try await self.contract.projects.locations.detectors.disable(projectId: self.projectId, locationId: self.locationId, detectorId: self.detectorId, query, request)
    }

    public func enable(fields: String? = nil, revisionId: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Detector {
        try await self.contract.projects.locations.detectors.enable(
            projectId: self.projectId,
            locationId: self.locationId,
            detectorId: self.detectorId,
            GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.EnableQuery(fields: fields),
            GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.Enable(revisionId: revisionId)
        )
    }

    public func listRevisions(
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListDetectorRevisionsResponse {
        try await self.contract.projects.locations.detectors.listRevisions(
            projectId: self.projectId,
            locationId: self.locationId,
            detectorId: self.detectorId,
            GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.ListRevisionsQuery(pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }
}

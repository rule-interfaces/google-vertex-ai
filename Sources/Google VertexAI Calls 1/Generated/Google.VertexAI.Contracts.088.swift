public import Coder
public import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location {
    public struct Studies: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var studies: Google.VertexAI.Path.Project.Location.Studies { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.Studies {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListStudiesResponse {
        try await self.contract.projects.locations.studies.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts5.Projects.Locations.Studies.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        displayName: String? = nil,
        inactiveReason: String? = nil,
        name: String? = nil,
        state: GoogleVertexAIContracts5.Projects.Locations.Studies.Request.Create.State? = nil,
        studySpec: Google.VertexAI.GoogleCloudAiplatformV1StudySpec? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Study {
        try await self.contract.projects.locations.studies.create(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts5.Projects.Locations.Studies.Request.CreateQuery(fields: fields),
            GoogleVertexAIContracts5.Projects.Locations.Studies.Request.Create(
                createTime: createTime,
                displayName: displayName,
                inactiveReason: inactiveReason,
                name: name,
                state: state,
                studySpec: studySpec
            )
        )
    }

    public func lookup(displayName: String, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Study {
        try await self.contract.projects.locations.studies.lookup(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts5.Projects.Locations.Studies.Request.LookupQuery(fields: fields),
            GoogleVertexAIContracts5.Projects.Locations.Studies.Request.Lookup(displayName: displayName)
        )
    }
}

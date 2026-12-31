public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9

extension Google.VertexAI.Path.Project.Location {
    public struct Study: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let studyId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func study(_ studyId: String) -> Google.VertexAI.Path.Project.Location.Study { .init(contract: contract, projectId: projectId, locationId: locationId, studyId: studyId) }
}

extension Google.VertexAI.Path.Project.Location.Study {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Study {
        try await self.contract.projects.locations.studies.get(
            projectId: self.projectId,
            locationId: self.locationId,
            studyId: self.studyId,
            GoogleVertexAIContracts5.Projects.Locations.Studies.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.studies.delete(projectId: self.projectId, locationId: self.locationId, studyId: self.studyId)
    }
}

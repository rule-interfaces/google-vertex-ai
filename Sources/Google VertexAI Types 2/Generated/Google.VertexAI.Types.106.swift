public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1NotebookRuntime: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dataPersistentDiskSpec")
        public var dataPersistentDiskSpec: Google.VertexAI.GoogleCloudAiplatformV1PersistentDiskSpec?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        @Named("eucConfig")
        public var eucConfig: Google.VertexAI.GoogleCloudAiplatformV1NotebookEucConfig?
        @Named("expirationTime")
        public var expirationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("healthState")
        public var healthState: Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntime.HealthState?
        @Named("idleShutdownConfig")
        public var idleShutdownConfig: Google.VertexAI.GoogleCloudAiplatformV1NotebookIdleShutdownConfig?
        @Named("isUpgradable")
        public var isUpgradable: Bool?
        public var labels: [String: String]?
        @Named("machineSpec")
        public var machineSpec: Google.VertexAI.GoogleCloudAiplatformV1MachineSpec?
        public var name: String?
        @Named("networkSpec")
        public var networkSpec: Google.VertexAI.GoogleCloudAiplatformV1NetworkSpec?
        @Named("networkTags")
        public var networkTags: [String]?
        @Named("notebookRuntimeTemplateRef")
        public var notebookRuntimeTemplateRef: Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntimeTemplateRef?
        @Named("notebookRuntimeType")
        public var notebookRuntimeType: Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntime.NotebookRuntimeType?
        @Named("proxyUri")
        public var proxyUri: String?
        @Named("reservationAffinity")
        public var reservationAffinity: Google.VertexAI.GoogleCloudAiplatformV1NotebookReservationAffinity?
        @Named("runtimeState")
        public var runtimeState: Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntime.RuntimeState?
        @Named("runtimeUser")
        public var runtimeUser: String?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("serviceAccount")
        public var serviceAccount: String?
        @Named("shieldedVmConfig")
        public var shieldedVmConfig: Google.VertexAI.GoogleCloudAiplatformV1ShieldedVmConfig?
        @Named("softwareConfig")
        public var softwareConfig: Google.VertexAI.GoogleCloudAiplatformV1NotebookSoftwareConfig?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var version: String?

        @inline(never)
        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dataPersistentDiskSpec: Google.VertexAI.GoogleCloudAiplatformV1PersistentDiskSpec? = nil,
            description: String? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            eucConfig: Google.VertexAI.GoogleCloudAiplatformV1NotebookEucConfig? = nil,
            expirationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            healthState: Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntime.HealthState? = nil,
            idleShutdownConfig: Google.VertexAI.GoogleCloudAiplatformV1NotebookIdleShutdownConfig? = nil,
            isUpgradable: Bool? = nil,
            labels: [String: String]? = nil,
            machineSpec: Google.VertexAI.GoogleCloudAiplatformV1MachineSpec? = nil,
            name: String? = nil,
            networkSpec: Google.VertexAI.GoogleCloudAiplatformV1NetworkSpec? = nil,
            networkTags: [String]? = nil,
            notebookRuntimeTemplateRef: Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntimeTemplateRef? = nil,
            notebookRuntimeType: Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntime.NotebookRuntimeType? = nil,
            proxyUri: String? = nil,
            reservationAffinity: Google.VertexAI.GoogleCloudAiplatformV1NotebookReservationAffinity? = nil,
            runtimeState: Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntime.RuntimeState? = nil,
            runtimeUser: String? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            serviceAccount: String? = nil,
            shieldedVmConfig: Google.VertexAI.GoogleCloudAiplatformV1ShieldedVmConfig? = nil,
            softwareConfig: Google.VertexAI.GoogleCloudAiplatformV1NotebookSoftwareConfig? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            version: String? = nil
        ) {
            self.createTime = createTime
            self.dataPersistentDiskSpec = dataPersistentDiskSpec
            self.description = description
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.eucConfig = eucConfig
            self.expirationTime = expirationTime
            self.healthState = healthState
            self.idleShutdownConfig = idleShutdownConfig
            self.isUpgradable = isUpgradable
            self.labels = labels
            self.machineSpec = machineSpec
            self.name = name
            self.networkSpec = networkSpec
            self.networkTags = networkTags
            self.notebookRuntimeTemplateRef = notebookRuntimeTemplateRef
            self.notebookRuntimeType = notebookRuntimeType
            self.proxyUri = proxyUri
            self.reservationAffinity = reservationAffinity
            self.runtimeState = runtimeState
            self.runtimeUser = runtimeUser
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.serviceAccount = serviceAccount
            self.shieldedVmConfig = shieldedVmConfig
            self.softwareConfig = softwareConfig
            self.updateTime = updateTime
            self.version = version
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntime.HealthState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HEALTH_STATE_UNSPECIFIED": .healthStateUnspecified
            case "HEALTHY": .healthy
            case "UNHEALTHY": .unhealthy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .healthStateUnspecified: "HEALTH_STATE_UNSPECIFIED"
        case .healthy: "HEALTHY"
        case .unhealthy: "UNHEALTHY"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntime.NotebookRuntimeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NOTEBOOK_RUNTIME_TYPE_UNSPECIFIED": .notebookRuntimeTypeUnspecified
            case "USER_DEFINED": .userDefined
            case "ONE_CLICK": .oneClick
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notebookRuntimeTypeUnspecified: "NOTEBOOK_RUNTIME_TYPE_UNSPECIFIED"
        case .userDefined: "USER_DEFINED"
        case .oneClick: "ONE_CLICK"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntime.RuntimeState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RUNTIME_STATE_UNSPECIFIED": .runtimeStateUnspecified
            case "RUNNING": .running
            case "BEING_STARTED": .beingStarted
            case "BEING_STOPPED": .beingStopped
            case "STOPPED": .stopped
            case "BEING_UPGRADED": .beingUpgraded
            case "ERROR": .error
            case "INVALID": .invalid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .runtimeStateUnspecified: "RUNTIME_STATE_UNSPECIFIED"
        case .running: "RUNNING"
        case .beingStarted: "BEING_STARTED"
        case .beingStopped: "BEING_STOPPED"
        case .stopped: "STOPPED"
        case .beingUpgraded: "BEING_UPGRADED"
        case .error: "ERROR"
        case .invalid: "INVALID"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntime {
    public enum HealthState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case healthStateUnspecified
        case healthy
        case unhealthy
        case other(String)
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntime {
    public enum NotebookRuntimeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notebookRuntimeTypeUnspecified
        case userDefined
        case oneClick
        case other(String)
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntime {
    public enum RuntimeState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case runtimeStateUnspecified
        case running
        case beingStarted
        case beingStopped
        case stopped
        case beingUpgraded
        case error
        case invalid
        case other(String)
    }
}

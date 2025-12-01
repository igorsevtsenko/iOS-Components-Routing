@dynamicMemberLookup
public protocol Component {
    associatedtype Parent
    associatedtype DependencyContainer
    
    var parent: Parent { get }
    var dependencyContainer: DependencyContainer { get }
    
    subscript<T>(dynamicMember keyPath: KeyPath<DependencyContainer, T>) -> T { get }
}

extension Component {
    public subscript<T>(dynamicMember keyPath: KeyPath<DependencyContainer, T>) -> T {
        dependencyContainer[keyPath: keyPath]
    }
}

@dynamicMemberLookup
public struct Dependencies<CurrentComponent: Component> {

    private let component: CurrentComponent

    public init(component: CurrentComponent) {
        self.component = component
    }

    public subscript<T>(dynamicMember keyPath: KeyPath<CurrentComponent.DependencyContainer, T>) -> T {
        component.dependencyContainer[keyPath: keyPath]
    }

    public subscript<T>(dynamicMember keyPath: KeyPath<Dependencies<CurrentComponent.Parent>, T>) -> T {
        component.parent.dependencies[keyPath: keyPath]
    }
}

public extension Component {
    var dependencies: Dependencies<Self> {
        Dependencies(component: self)
    }
}

extension Never: Component {
    public var parent: Never { fatalError("Shouldn't be called") }
    public var dependencyContainer: Never { fatalError("Shouldn't be called") }
    
    public typealias Parent = Never
    public typealias DependencyContainer = Never
}

public extension Component where Parent == Never {
    var parent: Never { fatalError("Shouldn't be called") }
}

public extension Component where DependencyContainer == Never {
    var dependencyContainer: Never { fatalError("Shouldn't be called") }
}

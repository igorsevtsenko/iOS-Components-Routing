import SwiftUI
import Combine

struct FirstFeatureComponent: Component, View {
    
    @StateObject private var vm: FirstFeatureVM
    @StateObject var dependencyContainer: DependencyContainer
    
    init() {
        let myRepository = MyRepository(asd: "123")
        _vm = StateObject(wrappedValue: FirstFeatureVM(myRepository: myRepository))
        _dependencyContainer = StateObject(wrappedValue: DependencyContainer(myRepository: myRepository))
    }
    
    var body: some View {
        FirstFeatureView(vm: vm) { routing in
            switch routing {
            case .two:
                SecondFeatureComponent(parent: self)
            case .three:
                Text("Three")
            case .four:
                Text("Four")
            }
        }
    }
}


extension FirstFeatureComponent {
    
    @MainActor
    final class DependencyContainer: ObservableObject {
        let myRepository: MyRepository
        
        init(myRepository: MyRepository) {
            self.myRepository = myRepository
        }
    }
}

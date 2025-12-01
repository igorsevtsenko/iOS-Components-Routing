import SwiftUI
import Combine

struct SecondFeatureComponent: Component, View {
    
    let parent: FirstFeatureComponent
    
    @StateObject private var vm: SecondFeatureVM
    
    init(parent: FirstFeatureComponent) {
        self.parent = parent
        _vm = StateObject(wrappedValue: SecondFeatureVM(myRepository: parent.dependencies.myRepository))
    }
    
    var body: some View {
        SecondFeatureView(vm: vm)
    }
}

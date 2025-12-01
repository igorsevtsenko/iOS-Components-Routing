import SwiftUI

struct SecondFeatureView: View {
    
    @StateObject private var vm: SecondFeatureVM
    
    init(vm: SecondFeatureVM) {
        _vm = StateObject(wrappedValue: vm)
    }
    
    var body: some View {
        VStack {
            Button("Change repo prop") {
                vm.changeRepoProp()
            }
        }
    }
}

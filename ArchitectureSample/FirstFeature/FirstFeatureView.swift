import SwiftUI

enum FirstFeatureRouting {
    case two
    case three
    case four
}

struct FirstFeatureView<RoutingView: View>: View {
    
    @StateObject private var vm: FirstFeatureVM
    @ViewBuilder private let view: (FirstFeatureRouting) -> RoutingView
    
    init(vm: FirstFeatureVM, @ViewBuilder view: @escaping ((FirstFeatureRouting) -> RoutingView)) {
        _vm = StateObject(wrappedValue: vm)
        self.view = view
    }
    
    var body: some View {
        VStack {
            Button("Toggle views") {
                vm.toggleViews()
            }
            
            view(.two)
            
            if(vm.isToggled) {
                view(.three)
            } else {
                view(.four)
            }
        }
    }
}

import Combine

@MainActor
public final class FirstFeatureVM: ObservableObject {
    
    let myRepository: MyRepository
    
    @Published var isToggled = false
    
    init(myRepository: MyRepository) {
        self.myRepository = myRepository
    }
    
    func toggleViews() {
        isToggled.toggle()
    }
}

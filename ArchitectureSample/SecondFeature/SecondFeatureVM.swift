import Combine

@MainActor
public final class SecondFeatureVM: ObservableObject {
    
    let myRepository: MyRepository
    
    init(myRepository: MyRepository) {
        self.myRepository = myRepository
    }
    
    func changeRepoProp() {
        myRepository.changeProp(to: Int.random(in: 0..<100).description)
        print(myRepository.asd)
    }
}

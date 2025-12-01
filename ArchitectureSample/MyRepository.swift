final class MyRepository {
    var asd: String
    
    init(asd: String) {
        self.asd = asd
        print("HERE REPO INIT")
    }
    
    deinit {
        print("HERE REPO DEINIT")
    }
    
    func changeProp(to value: String) {
        asd = value
    }
}

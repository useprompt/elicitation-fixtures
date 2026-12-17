import Foundation

struct ValidationError: Equatable {
    var id: String
    var copy: String
}

struct LocalizableTextData: Equatable {
    var key: String
    var copy: String
}



import Foundation


enum LoginOptions {
    case apple
    case google
    case facebook
   
    
    var displayName: String {
        switch self {
        case .apple:
            return "Войти через Apple"
        case .google:
            return "Войти через Google"
        case .facebook:
            return "Войти через Facebook"
        }
    }
}

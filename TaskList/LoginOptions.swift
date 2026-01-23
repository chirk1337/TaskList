

import Foundation


enum LoginOptions {
    case apple
    case google
   
    
    var displayName: String {
        switch self {
        case .apple:
            return "Войти через Apple"
        case .google:
            return "Войти через Google"
        }
    }
}

import SwiftUI

@main
struct SylandoApp: App {
    @StateObject var cartViewModel: CartViewModel = CartViewModel()
    @StateObject var shirtsViewModel: ShirtsViewModel = ShirtsViewModel()
    @StateObject var usersViewModel: UserViewModel = UserViewModel()
    var body: some Scene {
        WindowGroup {
            NavigationView().environmentObject(cartViewModel).environmentObject(shirtsViewModel).environmentObject(usersViewModel)
        }
    }
}

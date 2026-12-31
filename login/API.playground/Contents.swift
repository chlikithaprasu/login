import UIKit
struct User:Codable{
    let id:Int
    let firstName:String
    let lastName:String
    
}
struct UserList:Codable{
    var users:[User]
}
enum APIError: Error { case badURL, badResponse(Int) }

func fetchUsers() async throws -> UserList {
    guard let url = URL(string: "https://dummyjson.com/users") else {
        throw APIError.badURL
    }
    let (data, response) = try await URLSession.shared.data(from: url)
    guard let http = response as? HTTPURLResponse, (200...299).contains(http.statusCode) else {
        throw APIError.badResponse((response as? HTTPURLResponse)?.statusCode ?? -1)
    }
    return try JSONDecoder().decode(UserList.self, from: data)
    
}
Task {
    do{
        let userList=try await fetchUsers()
        print(userList)
    }
    catch{
        print(error)
    }
}

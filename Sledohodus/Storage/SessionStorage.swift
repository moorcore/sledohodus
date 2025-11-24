//
//  SessionStorage.swift
//  Sledohodus
//
//  Created by Maxim on 22. 11. 2025..
//

import Foundation
import Security

class SessionStorage {
    private static let service = "com.sledohodus.session"
    private static let account = "session_hash"
    
    @discardableResult
    func saveHash(_ hash: String) -> Bool {
        deleteHash()
        
        guard let data = hash.data(using: .utf8) else {
            return false
        }
        
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: Self.service,
            kSecAttrAccount as String: Self.account,
            kSecValueData as String: data
        ]
        
        let status = SecItemAdd(query as CFDictionary, nil)
        
        if status == errSecSuccess {
            print("✅ [SessionStorage] Session hash saved successfully")
            return true
        } else {
            print("❌ [SessionStorage] Failed to save session hash: \(status)")
            return false
        }
    }
    
    func getHash() -> String? {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: Self.service,
            kSecAttrAccount as String: Self.account,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne
        ]
        
        var result: AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &result)
        
        if status == errSecSuccess,
           let data = result as? Data,
           let hash = String(data: data, encoding: .utf8) {
            print("✅ [SessionStorage] Session hash retrieved successfully")
            return hash
        } else {
            print("ℹ️ [SessionStorage] No session hash found")
            return nil
        }
    }
    
    @discardableResult
    func deleteHash() -> Bool {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: Self.service,
            kSecAttrAccount as String: Self.account
        ]
        
        let status = SecItemDelete(query as CFDictionary)
        
        if status == errSecSuccess || status == errSecItemNotFound {
            print("✅ [SessionStorage] Session hash deleted")
            return true
        } else {
            print("❌ [SessionStorage] Failed to delete session hash: \(status)")
            return false
        }
    }
    
    func hasHash() -> Bool {
        return getHash() != nil
    }
}


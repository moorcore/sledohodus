//
//  FontHelper.swift
//  Sledohodus
//
//  Created by Maxim on 22. 11. 2025..
//

import SwiftUI

extension Font {
    static func montserrat(size: CGFloat) -> Font {
        return .custom("Montserrat-Regular", size: size)
    }
    
    static func montserratMedium(size: CGFloat) -> Font {
        return .custom("Montserrat-Medium", size: size)
    }
    
    static func montserratSemiBold(size: CGFloat) -> Font {
        return .custom("Montserrat-SemiBold", size: size)
    }
    
    static func montserratBold(size: CGFloat) -> Font {
        return .custom("Montserrat-Bold", size: size)
    }
    
    static func montserratLight(size: CGFloat) -> Font {
        return .custom("Montserrat-Light", size: size)
    }
    
    static func montserratExtraBold(size: CGFloat) -> Font {
        return .custom("Montserrat-ExtraBold", size: size)
    }
}

extension Font {
    static var montserratTitle: Font {
        .montserratBold(size: 24)
    }
    
    static var montserratTitle2: Font {
        .montserratSemiBold(size: 22)
    }
    
    static var montserratTitle3: Font {
        .montserratSemiBold(size: 20)
    }
    
    static var montserratHeadline: Font {
        .montserratSemiBold(size: 16)
    }
    
    static var montserratBody: Font {
        .montserrat(size: 16)
    }
    
    static var montserratCallout: Font {
        .montserrat(size: 16)
    }
    
    static var montserratSubheadline: Font {
        .montserrat(size: 12)
    }
    
    static var montserratFootnote: Font {
        .montserrat(size: 12)
    }
    
    static var montserratCaption: Font {
        .montserrat(size: 8)
    }
}

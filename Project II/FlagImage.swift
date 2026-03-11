//
//  FlagImage.swift
//  Project II
//
//  Created by Leo Fablo Silalahi on 11/03/26.
//

import SwiftUI

struct FlagImage: View {
    var country : String
    
    var body: some View {
        Image(country)
            .clipShape(.capsule).shadow(radius:5)
            .scaledToFit()
        
        
    }
}

#Preview {
    FlagImage(country: "Estonia")
}

//
//  OnBoardingScreen.swift
//  FitnessGymApp
//
//  Created by Ceren Mutlu on 20.08.2025.
//

import SwiftUI

struct OnBoardingScreen: View {
     
    @State private var selectPage = 0
    @State var pageArr=[
        [
            "title":"Exercises",
            "subtitle":"Start your fitness journey",
            "image":"in_1"
        ],
        [
            "title":"Keep Eye On Health\nTracking",
            "subtitle":"An tracking calendar",
            "image":"in_2"
        ],
        [
            "title":"Check Your Progress",
            "subtitle":"An tracking calendar",
            "image":"in_3"
        ]
    ]
    
    var body: some View {
        
        ZStack(alignment: .center){
            TabView(selection: $selectPage.animation()){
                ForEach(0..<pageArr.count, id: \.self){
                    
                    index in
                    
                    let iObj = pageArr[index]
                    VStack{
                        Spacer()
                        
                        Text( iObj["title"] ?? "")
                            .multilineTextAlignment(.center)
                            .font(.customfont(.bold, fontSize: 24))
                        
                        Text( iObj["subtitle"] ?? "")
                            .multilineTextAlignment(.center)
                            .font(.customfont(.regular, fontSize: 14))
                        
                        HStack{
                            Image( iObj["image"] ?? "")
                                .resizable()
                                .scaledToFit()
                                .frame(width: .widthPer(per: 0.65))
                        }
                        .frame(width: .screenWidth, height: .screenWidth, alignment: .center)
                        Spacer()
                    }
                }
            }
            .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
            .overlay( HStack(spacing: 8){
                ForEach(0..<pageArr.count, id: \.self){
                    index in
                    
                    Capsule()
                        .fill(selectPage == index ? Color.primaryApp :Color.inActive)
                        .frame(width:8, height:8)
                }
            }.padding(.bottom,.heightPer(per: 0.2)),alignment : .bottom)
            
            VStack{
                HStack{
                    Spacer()
                    Button(action: {
                        
                    },label:{
                        Text("Skip")
                            .font(.customfont(.light, fontSize: 12))
                            .horizontal15
                            .vertical8
                    })
                    .foregroundColor(.secondaryText)
                    .background(Color.txtBG)
                    .overlay( RoundedRectangle(cornerRadius: 25.0).stroke(Color.board, lineWidth: 1) )
                    
                }
                Spacer()
                
                
                Button(action: {
                    
                },label:{
                    Text("Next")
                        .font(.customfont(.semiBold, fontSize: 15))
                        .horizontal15
                       
                })
                .foregroundColor(.btnPrimaryText)
                .frame(width: 150,height:50)
                .background(Color.primaryApp)
                .cornerRadius(25)
            }
            .horizontal15
            .topWithSafe
            .bottomWithSafe
        }
        .navHide
    }
}

#Preview {
    OnBoardingScreen()
}

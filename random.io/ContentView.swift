//
//  ContentView.swift
//  random.io
//
//  Created by 廖逸芃 on 2025/12/25.
//

import SwiftUI

struct ContentView: View {
  private let foods: [(name: String, image: String)] = [
    ("滷肉飯", "porkrice"),
    ("牛肉麵", "beefnoodle"),
    ("鹽酥雞", "friedchicken"),
    ("蚵仔煎", "oysteromelet"),
    ("臭豆腐", "stinkytofu"),
    ("珍珠奶茶", "bubbletea"),
    ("大腸包小腸", "sausage"),
    ("刈包", "guabao"),
    ("擔仔麵", "danzaimian"),
    ("雞排", "chickensteak"),
    ("麻辣火鍋", "hotpot"),
    ("壽司", "sushi"),
    ("拉麵", "ramen"),
    ("漢堡", "burger"),
    ("沙拉", "salad")
  ]
  
  @State private var pickedFood: (name: String, image: String)? = nil
  @State private var lastPickedIndex: Int? = nil
  
  var body: some View {
    ZStack {
      Image("foodbg")
        .resizable()
        .scaledToFill()
        .ignoresSafeArea()
        .opacity(0.5)
      
      VStack(spacing: 16) {
        Text("今天吃什麼？")
          .font(.largeTitle)
          .bold()
        
        if let pickedFood {
          Image(pickedFood.image)
            .resizable()
            .scaledToFit()
            .frame(maxHeight: 220)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .shadow(radius: 10)
          
          Text(pickedFood.name)
            .font(.system(size: 32, weight: .heavy, design: .rounded))
            .minimumScaleFactor(0.5)
            .multilineTextAlignment(.center)
            .padding(.horizontal, 16)
        } else {
          Text("按下「隨機決定」看看！")
            .font(.title2)
            .foregroundStyle(.secondary)
        }
        
        Button {
          pickRandomFood()
        } label: {
          Text("隨機決定")
            .font(.title2)
            .bold()
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
        }
        .buttonStyle(.borderedProminent)
        .padding(.horizontal, 24)
      }
      .padding(.vertical, 24)
    }
    .accentColor(
      Color(red: 1.0, green: 0.584, blue: 0.0)
    )
  }
  
  
  private func pickRandomFood() {
    guard !foods.isEmpty else { return }
    
    var newIndex = Int.random(in: 0..<foods.count)
    if let last = lastPickedIndex, foods.count > 1 {
      while newIndex == last {
        newIndex = Int.random(in: 0..<foods.count)
      }
    }
    
    lastPickedIndex = newIndex
    withAnimation(.spring(response: 0.35, dampingFraction: 0.75)) {
      pickedFood = foods[newIndex]
    }
  }
}

#Preview {
  ContentView()
}

//
//  ContentView.swift
//  AddressLabel
//
//  Created by Felipe Eduardo Campelo Ferreira Osorio on 22/01/26.
//


/// Challenge yourself - Format an address label.
/// Start an Xcode project named AddressLabel.
/// Use @State properties and text fields to collect the different elements of an address, like `city` and `country`.
/// Then display a complete formatted address at the top of the screen.
/// Customize the fonts, sizing, and colors of the intake form and address.


import SwiftUI

struct ContentView: View {
    
    // MARK: - Properties
    
    @State private var cityValue: String = ""
    @State private var countryValue: String = ""
    
    // MARK: - Body
    
    var body: some View {
        VStack(spacing: 8) {
            addressLabel
            Spacer()
            cityTextField
            countryTextField
        }
        .padding(.vertical, 32)
        .padding(.horizontal, 16)
    }
    
    // MARK: - ViewBuilder
    
    private var addressLabel: some View {
        VStack {
            Text("\(cityValue), \(countryValue)")
                .font(.largeTitle)
            
            Text("City, Country")
                .font(.footnote)
                .foregroundStyle(.gray)
        }
    }
    
    private var cityTextField: some View {
        TextField("City", text: $cityValue)
            .textFieldStyle(RoundedBorderTextFieldStyle())
    }
    
    private var countryTextField: some View {
        TextField("Country", text: $countryValue)
            .textFieldStyle(RoundedBorderTextFieldStyle())
    }
}

#Preview {
    ContentView()
}

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = WeatherViewModel()
    
    var body: some View {
        ZStack {
            LinearGradient(gradient: Gradient(colors: [Color.blue, Color.white]),
                           startPoint: .top,
                           endPoint: .bottom)
                .ignoresSafeArea()
            
            VStack(spacing: 30) {
                Text("Погода сьогодні")
                    .font(.system(size: 32, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.gray)
                    TextField("Назва міста (напр. Kyiv)", text: $viewModel.cityName)
                        .textFieldStyle(PlainTextFieldStyle())
                        .submitLabel(.search)
                        .onSubmit { viewModel.getWeather() }
                }
                .padding()
                .background(Color.white.opacity(0.9))
                .cornerRadius(15)
                .padding(.horizontal)
                
                VStack(spacing: 20) {
                    if viewModel.isLoading {
                        ProgressView()
                            .scaleEffect(1.5)
                    } else {
                        Text(viewModel.temperature)
                            .font(.system(size: 80, weight: .thin))
                        
                        Text(viewModel.description)
                            .font(.title2)
                            .italic()
                        
                        Text(viewModel.humidity)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 40)
                .background(RoundedRectangle(cornerRadius: 30).fill(Color.white.opacity(0.7)))
                .padding(.horizontal)
                
                Button(action: { viewModel.getWeather() }) {
                    Text("Оновити")
                        .fontWeight(.bold)
                        .frame(width: 200, height: 50)
                        .background(Color.orange)
                        .foregroundColor(.white)
                        .cornerRadius(25)
                }
                
                Spacer()
            }
            .padding(.top, 50)
        }
    }
}

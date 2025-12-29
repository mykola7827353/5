import Foundation
import Combine

class WeatherViewModel: ObservableObject {
    @Published var cityName: String = ""
    @Published var temperature: String = "--"
    @Published var description: String = "Введіть місто"
    @Published var humidity: String = "--"
    @Published var isLoading: Bool = false
    
    private let weatherService = WeatherService()
    
    func getWeather() {
        guard !cityName.isEmpty else { return }
        
        isLoading = true
        weatherService.fetchWeather(for: cityName) { [weak self] result in
            self?.isLoading = false
            switch result {
            case .success(let weather):
                self?.temperature = "\(Int(weather.main.temp))°C"
                self?.description = weather.weather.first?.description.capitalized ?? ""
                self?.humidity = "Вологість: \(weather.main.humidity)%"
            case .failure:
                self?.description = "Помилка: місто не знайдено"
            }
        }
    }
}

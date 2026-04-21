import SwiftUI

struct ContentView: View {
    
    @State private var temperature: Double = 0
    @State private var temperatureUnitFrom: UnitTemperature = .celsius
    @State private var temperatureUnitTo: UnitTemperature = .fahrenheit

    @State private var distance: Double = 0
    @State private var distanceUnitFrom: UnitLength = .meters
    @State private var distanceUnitTo: UnitLength = .kilometers

    @State private var volume: Double = 0
    @State private var volumeUnitFrom: UnitVolume = .liters
    @State private var volumeUnitTo: UnitVolume = .milliliters
    
    private let temperatureTypes: [UnitTemperature] = [.celsius, .fahrenheit, .kelvin]
    private let distanceTypes: [UnitLength] = [.millimeters, .centimeters, .meters, .kilometers, .inches, .feet, .yards, .miles]
    private let volumeTypes: [UnitVolume] = [.milliliters, .liters, .cups, .pints, .quarts, .gallons]
    
    private var convertedValue: Double {
        convert(temperature, from: temperatureUnitFrom, to: temperatureUnitTo)
    }
    
    private var convertedDistance: Double {
        convert(distance, from: distanceUnitFrom, to: distanceUnitTo)
    }

    private var convertedVolume: Double {
        convert(volume, from: volumeUnitFrom, to: volumeUnitTo)
    }

    private func convert<T: Dimension>(_ value: Double, from: T, to: T) -> Double {
        let input = Measurement(value: value, unit: from)
        let output = input.converted(to: to)
        return output.value
    }
    
    

    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Temperature conversion")) {
                    TextField("Temperature", value: $temperature, format: .number)
                        .keyboardType(.decimalPad)

                    Picker("From", selection: $temperatureUnitFrom) {
                        ForEach(temperatureTypes, id: \.self) { unit in
                            Text(unit.symbol).tag(unit)
                        }
                    }
                    
                    Picker("To", selection: $temperatureUnitTo) {
                        ForEach(temperatureTypes, id: \.self) { unit in
                            Text(unit.symbol).tag(unit)
                        }
                        
                    }
                    
                    HStack {
                        Text("Result")
                        Spacer()
                        Text("\(convertedValue, format: .number) \(temperatureUnitTo.symbol)")
                            .font(.headline)
                    }
                }
                
                Section(header: Text("Distance conversion")) {
                    TextField("Distance", value: $distance, format: .number)
                        .keyboardType(.decimalPad)

                    Picker("From", selection: $distanceUnitFrom) {
                        ForEach(distanceTypes, id: \.self) { unit in
                            Text(unit.symbol).tag(unit)
                        }
                        .pickerStyle(.segmented)
                    }

                    Picker("To", selection: $distanceUnitTo) {
                        ForEach(distanceTypes, id: \.self) { unit in
                            Text(unit.symbol).tag(unit)
                        }
                        .pickerStyle(.segmented)
                    }

                    HStack {
                        Text("Result")
                        Spacer()
                        Text("\(convertedDistance, format: .number) \(distanceUnitTo.symbol)")
                            .font(.headline)
                    }
                }

                Section(header: Text("Volume conversion")) {
                    TextField("Volume", value: $volume, format: .number)
                        .keyboardType(.decimalPad)

                    Picker("From", selection: $volumeUnitFrom) {
                        ForEach(volumeTypes, id: \.self) { unit in
                            Text(unit.symbol).tag(unit)
                        }
                    }

                    Picker("To", selection: $volumeUnitTo) {
                        ForEach(volumeTypes, id: \.self) { unit in
                            Text(unit.symbol).tag(unit)
                        }
                    }

                    HStack {
                        Text("Result")
                        Spacer()
                        Text("\(convertedVolume, format: .number) \(volumeUnitTo.symbol)")
                            .font(.headline)
                    }
                }
            }
            .navigationTitle("ConvertIt")
        }
    }
}

#Preview {
    ContentView()
}

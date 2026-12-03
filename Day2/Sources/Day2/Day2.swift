import ArgumentParser
import Foundation
import AoCLib
import RyNoUtils

@main
struct Day2: AsyncParsableCommand {
	@Option(name: .shortAndLong)
	var part: Int
	
	@Argument(completion: .file())
	var input: String
	
	mutating func run() throws {
		guard let inputUrl = URL(string: input) else {
			print("Invalid input path".addConsoleEffects(.foregroundColor(color: .fourBit(color: .red))))
			return
		}
		
		switch part {
			case 1:
				try part1(inputUrl: inputUrl)
			case 2:
				try part2(inputUrl: inputUrl)
			default:
				print("Invalid part. Must be \"1\" or \"2\".".addConsoleEffects(.foregroundColor(color: .fourBit(color: .red))))
		}
	}
	
	static let distanceDict: [Character: [Character: Int]] = [
		"r": ["r":6,"o":1,"y":2,"g":3,"b":4,"v":5],
		"o": ["r":5,"o":6,"y":1,"g":2,"b":3,"v":4],
		"y": ["r":4,"o":5,"y":6,"g":1,"b":2,"v":3],
		"g": ["r":3,"o":4,"y":5,"g":6,"b":1,"v":2],
		"b": ["r":2,"o":3,"y":4,"g":5,"b":6,"v":1],
		"v": ["r":1,"o":2,"y":3,"g":4,"b":5,"v":6],
	]
	
	static let idealDistancesDict: [Character: [Character]] = [
		"r": ["r", "v", "b", "g", "y", "o"],
		"o": ["o", "r", "v", "b", "g", "y"],
		"y": ["y", "o", "r", "v", "b", "g"],
		"g": ["g", "y", "o", "r", "v", "b"],
		"b": ["b", "g", "y", "o", "r", "v"],
		"v": ["v", "b", "g", "y", "o", "r"],
	]
	
	func calculateDistance(forProgram program: String) -> Int {
		let prgm = Array("r\(program)")
		
		var cursor = 0
		var sum = 0
		
		while cursor < prgm.count - 1 {
			//print("c: \(cursor), p[c]: \(prgm[cursor]), s: \(sum)")
			sum += Day2.distanceDict[prgm[cursor]]![prgm[cursor + 1]]!
			
			cursor += 1
		}
		
		return sum
	}
	
	func part1(inputUrl: URL) throws {
		let input = try AoCLib.loadInput(fromFile: inputUrl)
		
		let distance = calculateDistance(forProgram: input.trimmingCharacters(in: .whitespacesAndNewlines))
		
		print("result: \(distance)".addConsoleEffects(.foregroundColor(color: .fourBit(color: .green))))
	}
	
	func part2(inputUrl: URL) throws {
		let input = (try AoCLib.loadInput(fromFile: inputUrl)).trimmingCharacters(in: .whitespacesAndNewlines)
		
		var availableCommands = input.count
		
		//break input into an "inventory" of available commands
		var commandDict: [Character: Int] = [:]
		
		for char in Array(input) {
			commandDict.increment(char)
		}
		
		//start building new program
		var program = ""
		var currentLocation: Character = "r"
		
		while availableCommands > 0 {
			guard let idealDistances = Day2.idealDistancesDict[currentLocation] else {
				fatalError("Could not read ideal distances dictionary")
			}
			
			//print("loc: \(currentLocation), prg: \(program), left: \(availableCommands), \(commandDict)")
			
			for target in idealDistances {
				if let count = commandDict[target],
				   count > 0 {
					program += String(target)
					commandDict[target] = count - 1
					availableCommands -= 1
					currentLocation = target
					break
				}
			}
		}
		
		print("program: \(program)")
		
		let distance = calculateDistance(forProgram: program)
		print("result: \(distance)".addConsoleEffects(.foregroundColor(color: .fourBit(color: .green))))
	}
}

//roygbv

extension [Character: Int] {
	mutating func increment(_ char: Character) {
		if let count = self[char] {
			self[char] = count + 1
		}
		else {
			self[char] = 1
		}
	}
}

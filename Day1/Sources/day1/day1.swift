import ArgumentParser
import Foundation
import AoCLib
import RyNoUtils

@main
struct Day1: AsyncParsableCommand {
	@Option(name: .shortAndLong)
	var part: Int
	
	@Argument(completion: .file())
	var input: String
	
	mutating func run() throws {
		guard let inputUrl = URL(string: input) else {
			print("Invalid input path".addConsoleEffects(.foregroundColor(color: .fourBit(color: .red))))
			return
		}
		
		do {
			switch part {
				case 1:
					try part1(inputUrl: inputUrl)
				case 2:
					try part2(inputUrl: inputUrl)
				default:
					print("Invalid part. Must be \"1\" or \"2\".".addConsoleEffects(.foregroundColor(color: .fourBit(color: .red))))
			}
		}
		catch {
			var message: String
			
			if let error = error as? Day1.Error {
				message = error.message
			}
			else {
				message = "An unknown error has occurred"
			}
			
			print(message.addConsoleEffects(.foregroundColor(color: .fourBit(color: .red))))
		}
	}
	
	func getCountDict(fromInput inputLines: [String]) throws -> [Int: Int] {
		var idDict: [Int: Int] = [:]
		
		for line in inputLines {
			guard let id = Int(line) else {
				throw Error.couldNotParseID(id: line)
			}
			
			guard let count = idDict[id] else {
				idDict[id] = 1
				continue
			}
			
			idDict[id] = count + 1
		}
		
		return idDict
	}
	
	func part1(inputUrl: URL) throws {
		let inputLines = try AoCLib.loadInputLines(fromFile: inputUrl)
		
		let idDict = try getCountDict(fromInput: inputLines)
		
		let top3 = idDict.map { (id: $0.key, count: $0.value) }.sorted { $0.count > $1.count }[0...2]
		
		let multiplied = top3.reduce(1) { $0 * Int($1.id) }
		
		print("Result is \(multiplied)".addConsoleEffects(.foregroundColor(color: .fourBit(color: .green))))
	}
	
	func part2(inputUrl: URL) throws {
		let inputLines = try AoCLib.loadInputLines(fromFile: inputUrl)
		
		let idDict = try getCountDict(fromInput: inputLines)
		
		let top3 = idDict.map { (id: $0.key, count: $0.value) }.sorted { $0.count < $1.count }[0...2]
		
		let multiplied = top3.reduce(1) { $0 * Int($1.id) }
		
		print("Result is \(multiplied)".addConsoleEffects(.foregroundColor(color: .fourBit(color: .green))))
	}
	
	enum Error: Swift.Error {
		case couldNotParseID(id: String)
		
		var message: String {
			return switch self {
				case .couldNotParseID(let id):
					"Could not parse ID in input as Int (\(id))"
			}
		}
	}
}

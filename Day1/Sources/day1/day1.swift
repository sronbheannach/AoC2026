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
		guard (1...2).contains(part) else {
			print("Invalid part. Must be \"1\" or \"2\".".addConsoleEffects(.foregroundColor(color: .fourBit(color: .red))))
			return
		}
		
		
		
		print("day 1!")
	}
}

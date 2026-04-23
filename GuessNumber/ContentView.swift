import SwiftUI

struct ContentView: View {
    @State private var secretNumber = Int.random(in: 1...100)
    @State private var userGuess = ""
    @State private var resultMessage = "Start guessing!"

    var body: some View {
        VStack(spacing: 20) {
            Text("Guess the Number")
                .font(.largeTitle)
                .bold()

            Text("Enter a number between 1 and 100")
                .multilineTextAlignment(.center)

            TextField("Your guess", text: $userGuess)
                .keyboardType(.numberPad)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding(.horizontal)

            Button("Guess") {
                checkGuess()
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(10)
            .padding(.horizontal)

            Text(resultMessage)
                .font(.title3)
                .padding()

            Button("New Game") {
                newGame()
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color.green)
            .foregroundColor(.white)
            .cornerRadius(10)
            .padding(.horizontal)
        }
        .padding()
    }

    func checkGuess() {
        guard let guess = Int(userGuess) else {
            resultMessage = "Please enter a valid number."
            return
        }

        if guess < secretNumber {
            resultMessage = "Too low!"
        } else if guess > secretNumber {
            resultMessage = "Too high!"
        } else {
            resultMessage = "Correct! You guessed it!"
        }
    }

    func newGame() {
        secretNumber = Int.random(in: 1...100)
        userGuess = ""
        resultMessage = "New game started!"
    }
}

#Preview {
    ContentView()
}

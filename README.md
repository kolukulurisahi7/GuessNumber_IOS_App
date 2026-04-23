# GuessNumber iOS App

A simple **Guess the Number** iOS mobile application developed with **Xcode** using **SwiftUI**.

## Overview

This app generates a random number between **1 and 100**.  
The user enters a guess and taps the **Guess** button.  
The app then displays whether the guess is:

- Too low
- Too high
- Correct

The app also includes a **New Game** button to restart the game with a new random number.

## Features

- Simple and clean user interface
- Random number generation
- User input with text field
- Feedback message for each guess
- New Game reset button

## Tools and Technologies

- **Xcode**
- **Swift**
- **SwiftUI**
- **iOS Simulator**

## Project Structure

- `ContentView.swift` – main user interface and game logic
- `GuessNumberApp.swift` – app entry point
- `Assets.xcassets` – app assets
- `GuessNumberTests` – test folder
- `GuessNumberUITests` – UI test folder

## How to Run

1. Open the project in **Xcode**
2. Select an iPhone simulator
3. Click the **Run** button
4. Enter a number between 1 and 100
5. Tap **Guess** to check the result
6. Tap **New Game** to restart

## Sample App Flow

1. App opens with the message: **Start guessing!**
2. User enters a number
3. App responds with:
   - **Too low!**
   - **Too high!**
   - **Correct! You guessed it!**
4. User can start a new game by tapping **New Game**

## Purpose

This project was created as a simple mobile development assignment to compare app development on **iOS** and **Android** platforms.


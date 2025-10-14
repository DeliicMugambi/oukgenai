# Vowel Checker Advanced - Jac Program

## Overview

The **Vowel Checker Advanced** is an interactive vowel checking game built using the Jac programming language. This program combines traditional programming logic with Large Language Model (LLM) integration to provide intelligent hints and feedback during gameplay.

## What It Does

The program creates a vowel guessing game where:

1. **Vowel Detection**: Checks if input characters are vowels (a, e, i, o, u - both uppercase and lowercase)
2. **Position Analysis**: Determines the position of vowels in alphabetical order (a=1, e=2, i=3, o=4, u=5)
3. **Target Matching**: The game's target is the vowel 'u' (position 5)
4. **AI-Powered Hints**: Uses Google's Gemini AI to provide creative and fun hints when guesses are incorrect
5. **Multiple Test Cases**: Automatically tests with different characters ('a', 'b', 'e', 'z')

## Technologies Used

### Programming Language
- **Jac**: A modern programming language that supports:
  - Object-oriented programming with walkers and nodes
  - Built-in AI/LLM integration
  - Graph-based computation model

### AI/LLM Integration
- **byllm Library**: Python library for LLM integration
- **Google Gemini 2.0 Flash**: The AI model used for generating hints
- **LiteLLM**: Backend service for managing different LLM providers

### Core Dependencies
- **Python Libraries**:
  - `random`: For any randomization needs
  - `os`: For environment variable access
  - `byllm.llm`: For LLM model integration

## Program Architecture

### Core Components

1. **Walker: VowelChecker**
   - Main program logic handler
   - Contains the letter to be checked
   - Manages program flow between different states

2. **Node: check_turn**
   - Stores game configuration:
     - List of valid vowels
     - Vowel order for position checking
     - Target vowel ('u')

3. **AI Function: give_vowel_hint**
   - LLM-powered function that generates creative hints
   - Takes: current letter, target vowel, and position
   - Returns: AI-generated hint string

### Program Flow

```
Start → Create VowelChecker → Visit check_turn Node → 
Check if Vowel → Analyze Position → Generate AI Hint → End
```

## Setup Instructions

### Prerequisites
1. **Jac Runtime Environment**: Ensure Jac is installed and configured
2. **Python Environment**: Python 3.12+ with required packages
3. **API Access**: Valid Google Gemini API key

### Installation Steps

1. **Clone/Download** the program files to your local directory

2. **Install Dependencies**:
   ```bash
   pip install byllm litellm
   ```

3. **Configure API Key**:
   - Edit the `Vowel_checker-advance.jac` file
   - Replace `"your-api-key-here"` with your actual Gemini API key:
   ```jac
   glob api_key = "YOUR_ACTUAL_GEMINI_API_KEY";
   ```

4. **Run the Program**:
   ```bash
   jac run Vowel_checker-advance.jac
   ```

## Code Structure

### Key Code Sections

**Import Statements**:
```jac
import random;
import os;
import byllm.llm;
```

**AI Function Definition**:
```jac
def give_vowel_hint(letter: str, target_vowel: str, position: int) -> str by llm();
```

**Walker Definition**:
```jac
walker VowelChecker {
    has letter: str;
    can start with `root entry;
    can check_vowel with check_turn entry;
}
```

**Game Logic**:
- Vowel detection using list membership
- Position calculation using list indexing
- Conditional logic for hint generation
- AI-powered feedback system

## Example Output

When you run the program, you'll see output like:

```
'a' is a vowel!
'a' is too low in vowel order (position 1/5)!
Hint: Not quite! Remember, "U" is a bit of a loner - it almost always hangs out in the *middle* of words.

'b' is not a vowel.

'e' is a vowel!
'e' is too low in vowel order (position 2/5)!
Hint: Ah, so close! Your letter is a vowel, but it's not quite the *right* vowel for this spot. Think about vowels that like to hang out in the *middle* of words

'z' is not a vowel.
```

## Features

- ✅ **Multi-character Testing**: Tests multiple characters in one run
- ✅ **Case Insensitive**: Handles both uppercase and lowercase vowels
- ✅ **Position Awareness**: Knows vowel alphabetical positions
- ✅ **AI Integration**: Uses Google Gemini for intelligent hints
- ✅ **Error Handling**: Manages API authentication and connection issues
- ✅ **Modular Design**: Clean separation between game logic and AI features

## Troubleshooting

### Common Issues

1. **API Key Invalid**: 
   - Ensure your Gemini API key is valid and active
   - Check API key permissions and quotas

2. **Import Errors**:
   - Verify all dependencies are installed
   - Check Python environment activation

3. **Syntax Errors**:
   - Ensure proper semicolon placement in Jac syntax
   - Verify import statement formatting

### Dependencies Check
```bash
# Check if byllm is installed
pip show byllm

# Check Jac installation
jac --version
```

## Learning Objectives

This program demonstrates:

- **Jac Language Syntax**: Modern programming language features
- **AI Integration**: Practical LLM usage in applications
- **Graph-based Programming**: Walker-node interaction patterns
- **API Management**: External service integration
- **Error Handling**: Robust program design



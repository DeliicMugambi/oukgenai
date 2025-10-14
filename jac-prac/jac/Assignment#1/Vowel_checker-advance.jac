"""A Vowel Checking Game with LLM Hints"""

import random;
import os;
import byllm.llm;

# PUT YOUR GEMINI API KEY HERE:
glob api_key = "AIzaSyCwA0jiqIZGozaUPm452ryHgHBSzT64rUM";  # Replace with your actual API key

# glob llm = Model(model_name="gpt-4o",verbose=False);
 glob llm = byllm.llm.Model(model_name="gemini/gemini-2.0-flash", verbose=False, api_key=api_key);

"""Provide a fun hint about vowel position if guess is incorrect"""
def give_vowel_hint(letter: str, target_vowel: str, position: int) -> str by llm();

walker VowelChecker {
    has letter: str;

    can start with `root entry;
    can check_vowel with check_turn entry;
}

node check_turn {
    has vowels: list = ['a', 'e', 'i', 'o', 'u', 'A', 'E', 'I', 'O', 'U'];
    has vowel_order: list = ['a', 'e', 'i', 'o', 'u'];  # Order of vowels
    has target_letter: str = 'u';  # Target is 'u' - the last vowel
}

# Will run when in CLI mode (not in cloud)
 with entry:__main__ {
    root spawn VowelChecker('a');
    root spawn VowelChecker('b');
    root spawn VowelChecker('e');
    root spawn VowelChecker('z');
}

impl VowelChecker.start {
    if not [root --> (`?check_turn)] {
        next = root ++> check_turn();
    } else {
        next = [root --> (`?check_turn)];
    }
    visit next;
}

impl VowelChecker.check_vowel {
    if [-->] {
        visit [-->];
    } else {
        # Check if it's a vowel
        if self.letter in here.vowels {
            print(f"'{self.letter}' is a vowel!");
            
            # Only check position in vowel list for vowels
            current_vowel_pos = here.vowel_order.index(self.letter.lower());
            target_vowel_pos = here.vowel_order.index(here.target_letter.lower());
            
            if current_vowel_pos < target_vowel_pos {
                print(f"'{self.letter}' is too low in vowel order (position {current_vowel_pos + 1}/5)!");
                hint = give_vowel_hint(self.letter, here.target_letter, current_vowel_pos + 1);
                print(f"Hint: {hint}");
            } elif current_vowel_pos > target_vowel_pos {
                print(f"'{self.letter}' is too high in vowel order (position {current_vowel_pos + 1}/5)!");
                hint = give_vowel_hint(self.letter, here.target_letter, current_vowel_pos + 1);
                print(f"Hint: {hint}");
            } else {
                print(f"'{self.letter}' matches the target vowel '{here.target_letter}'!");
                success_hint = give_vowel_hint(self.letter, here.target_letter, current_vowel_pos + 1);
                print(f"Success: {success_hint}");
            }
        } else {
            print(f"'{self.letter}' is not a vowel.");
        }
        
        disengage;
    }
}

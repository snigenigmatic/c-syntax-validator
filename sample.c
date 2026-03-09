#include <stdio.h>
#include <stdlib.h>
#include <time.h>

int main() {
    // 1. Initialize random number generator using current time
    srand(time(0));

    // 2. Generate a random number between 1 and 100
    int target = (rand() % 100) + 1;
    int guess = 0;
    int attempts = 0;

    printf("=== Number Guessing Game ===\n");
    printf("I have picked a number between 1 and 100.\n");

    // 3. Start the game loop
    do {
        printf("Enter your guess: ");
        scanf("%d", &guess); // Read user input
        attempts++;

        if (guess > target) {
            printf("Too high! Try again.\n");
        } 
        else if (guess < target) {
            printf("Too low! Try again.\n");
        } 
        else {
            printf("SUCCESS! You got it in %d attempts.\n", attempts);
        }

    } while (guess != target); // Continue until the guess is correct

    return 0;
}

// File: process_mgmt.c
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/wait.h>

int main() {
    pid_t pid;
    int status;

    printf("[Before fork] Original Process PID: %d\n\n", getpid());

    // Create a child process
    pid = fork();

    if (pid < 0) {
        // Fork failed
        perror("Fork failed");
        exit(1);
    } else if (pid == 0) {
        // Child Process Block
        printf("--- [CHILD PROCESS] ---\n");
        printf("Child PID  : %d\n", getpid());
        printf("Parent PID : %d\n", getppid());
        printf("Child is now executing 'ls -l' using execlp()...\n\n");

        // Replace child process image with '/bin/ls' command
        execlp("/bin/ls", "ls", "-l", "process_mgmt.c", NULL);

        // If execlp returns, an error occurred
        perror("execlp failed");
        exit(1);
    } else {
        // Parent Process Block
        printf("--- [PARENT PROCESS] ---\n");
        printf("Parent PID : %d\n", getpid());
        printf("Spawned Child PID: %d\n", pid);
        printf("Parent is waiting for child process to complete...\n\n");

        // Wait for child process termination
        wait(&status);

        if (WIFEXITED(status)) {
            printf("\n--- [PARENT RESUMED] ---\n");
            printf("Child process (PID %d) terminated normally with exit status: %d\n",
                   pid, WEXITSTATUS(status));
        }
    }

    return 0;
}

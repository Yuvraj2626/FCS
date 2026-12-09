#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/wait.h>

int main()
{
    pid_t pid = fork();

    if (pid < 0) {
        perror("fork failed");
        exit(1);
    } else if (pid == 0) {
        printf("Child  : PID = %d, Parent PID = %d\n", getpid(), getppid());
        execlp("ls", "ls", "-l", NULL);
        perror("exec failed");
        exit(1);
    } else {
        printf("Parent : PID = %d, waiting for child %d\n", getpid(), pid);
        wait(NULL);
        printf("Parent : child %d has terminated\n", pid);
    }
    return 0;
}

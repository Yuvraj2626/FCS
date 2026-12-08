Lab11-12 - Fundamentals of Computer Science (26CSE0107)
Practical Title: Process Creation and Management using System Calls: fork(), exec(), and wait()

Objective:
To write and execute a C program in Linux demonstrating process creation and management using POSIX system calls fork(), exec(), and wait(), and to study Parent-Child process relationships (getpid(), getppid()).

Description:
Duplicates the calling process with fork(), replaces the child process image with '/bin/ls -l' using execlp(), and suspends the parent process with wait(&status) until the child terminates normally, preventing zombie processes.

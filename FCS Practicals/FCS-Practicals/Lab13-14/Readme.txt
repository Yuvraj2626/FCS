Lab13-14 - Fundamentals of Computer Science (26CSE0107)
Title: Process Management using fork(), exec() and wait()
Course Outcome(s): CO4

Aim:
To write a C program that creates and manages processes using the system calls fork(), exec() and wait(), and to study the parent-child relationship and process lifecycle in Linux.

Description:
Creates a child process with fork(), prints child and parent PIDs (getpid(), getppid()), replaces the child process image with 'ls -l' using execlp(), and synchronises parent execution with wait(NULL) to prevent zombie processes.

Result:
The parent created a child with fork(), the child ran ls -l through exec, and the parent waited for it to finish with wait().

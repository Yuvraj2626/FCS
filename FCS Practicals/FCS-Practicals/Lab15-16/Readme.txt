Lab15-16 - Fundamentals of Computer Science (26CSE0107)
Title: Memory Management Commands and Allocation System Calls
Course Outcome(s): CO2, CO4

Aim:
To use Linux memory management commands (free, vmstat) and to study memory allocation using the system calls malloc() and sbrk().

Description:
Monitors system memory using free (-h, -m), vmstat 2 5, and /proc/meminfo, and demonstrates dynamic heap allocation in C (memory.c) by comparing the program break via sbrk(0) before and after allocating 1000 integers with malloc().

Result:
Memory usage was observed with free and vmstat, and the program break was printed before and after a malloc() call.

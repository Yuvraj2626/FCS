Lab13-14 - Fundamentals of Computer Science (26CSE0107)
Practical Title: Linux Memory Management Commands (free, vmstat) and Memory Allocation System Calls (malloc, sbrk)

Objective:
To monitor system memory utilization in Linux using free and vmstat commands, and to implement dynamic heap memory allocation in C using malloc(), free(), and the low-level sbrk() system call.

Description:
Part A monitors RAM, swap, paging, and CPU stats using 'free -m' and 'vmstat 1 3'. Part B (memory_alloc.c) adjusts the program break by 4096 bytes using sbrk() and dynamically allocates/deallocates an integer array on the heap using malloc() and free().

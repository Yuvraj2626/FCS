// File: memory_alloc.c
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>

int main() {
    printf("=== 1. Low-Level Heap Management using sbrk() ===\n");
    void *initial_break = sbrk(0);
    printf("Initial Program Break (Heap End) : %p\n", initial_break);

    // Increment heap by 4096 bytes (1 page) using sbrk()
    void *prev_break = sbrk(4096);
    void *new_break = sbrk(0);
    printf("Previous Break returned by sbrk  : %p\n", prev_break);
    printf("New Program Break (+4096 bytes)  : %p\n\n", new_break);

    printf("=== 2. Dynamic Memory Allocation using malloc() & free() ===\n");
    int n = 5;
    int *arr = (int *)malloc(n * sizeof(int));
    if (arr == NULL) {
        perror("malloc failed");
        return 1;
    }

    printf("Memory allocated via malloc() at : %p\n", (void *)arr);
    printf("Storing and reading array elements:\n");
    for (int i = 0; i < n; i++) {
        arr[i] = (i + 1) * 10;
        printf("  arr[%d] = %d (Address: %p)\n", i, arr[i], (void *)&arr[i]);
    }

    // Free dynamically allocated memory
    free(arr);
    printf("\nMemory successfully deallocated using free().\n");

    return 0;
}

#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>

int main()
{
    void *before = sbrk(0);
    printf("Program break before malloc : %p\n", before);

    int *arr = malloc(1000 * sizeof(int));
    if (arr == NULL) {
        perror("malloc failed");
        return 1;
    }
    for (int i = 0; i < 1000; i++)
        arr[i] = i * i;

    void *after = sbrk(0);
    printf("Program break after malloc  : %p\n", after);
    printf("Bytes requested             : %zu\n", 1000 * sizeof(int));

    free(arr);
    return 0;
}

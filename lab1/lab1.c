#include<stdio.h>
int main()
{
    int N = 6;
    int a_n = 1;
    int a_n1 = 1;
    int result = 1;
    int num = N;
    for (int i = 1; i <= num; i++)
    {
        printf("N=%d\n", N);
        if (N == 1)
        {
            break;
        }
        if (N == 2)
        {
            break;
        }
        result = a_n + a_n1;
        a_n = a_n1;
        a_n1 = result;
        printf("a_n=%d, a_n1=%d, result=%d, n=%d\n", a_n, a_n1, result, N);
        N--;
    }
    printf("%d", result);
    getchar();
}
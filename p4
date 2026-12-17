#include <iostream>

using namespace std;

void findExtremes(int* a, int n, int** lo, int** hi) {
    *lo = a;
    *hi = a;

    for (int i = 1; i < n; i++) {
        if (a[i] < **lo) {
            *lo = &a[i];
        }
        if (a[i] > **hi) {
            *hi = &a[i];
        }
    }
}

int countBetween(int* a, int n) {
    int* lo;
    int* hi;
    findExtremes(a, n, &lo, &hi);

    int count = 0;
    for (int i = 0; i < n; i++) {
        if (a[i] > *lo && a[i] < *hi) {
            count++;
        }
    }

    return count;
}

int main() {
    int n;
    cin >> n;

    int a[100];
    for (int i = 0; i < n; i++) {
        cin >> a[i];
    }

    cout << countBetween(a, n) << "\n";
    return 0;
}

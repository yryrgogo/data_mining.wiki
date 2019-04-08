<!-- TOC -->

- [C++](#c)
    - [Hello, World](#hello-world)
    - [I/O](#io)
    - [配列](#配列)
    - [Vector](#vector)
    - [map](#map)
    - [string](#string)
    - [pair](#pair)
    - [iterator](#iterator)
    - [swap](#swap)
    - [vector sort](#vector-sort)
    - [配列sort](#配列sort)
    - [Max, Min](#max-min)
    - [Binary Search](#binary-search)
    - [cast](#cast)

<!-- /TOC -->


## C++ 
- 基本文法のおさらい

### Hello, World
```c++
#include <iostream>
#include <cstdio>

using namespace std;


int main() {
    cout << "Hello, World" << endl;
}
```

### I/O
```c++
#include <iostream>
#include <cstdio>
using namespace std;

int main() {
    int x;

    // C ver
    // printf("数字を入力してください: ");
    // scanf("%d", &x);
    // printf("%d\n", x);

    // C++ ver
    cout << "数字を入力してください: ";
    cin >> x;
    cout << x << "\n" << endl;
}
```

### 配列
```c++
#include <iostream>
#include <cstdio>
using namespace std;

int main() {
    int N;
    int array[N];

    N = 10;
    for (int i=0; i<N; ++i){
        array[i] = i*i;
        cout << array[i] << endl;
    }
    cout << array << endl;
}
```

### Vector
```c++
#include <iostream>
#include <vector>
using namespace std;

int main() {
    vector<int> vec;
    int N;
    cin >> N;

    int cnt;
    cnt = 0;
    for (int i=0; i<N; ++i) {
        vec.push_back(i);
        // cout << i << endl;
        cout << vec[i] << endl;
    }
}
```

### map
```c++
#include <iostream>
#include <map>
using namespace std;

int main() {
    map<char, int> mp;

    mp['a'] = 1;
    mp['b'] = 5;
    
    int N;
    N = mp['a'] * mp['b'];
    cout << N << endl;

    mp.insert(map<char, int>::value_type('c', 3));

    // mp.findはイテレータを返す
    if (mp.find('c') != mp.end())
        cout << mp['c'] << '\n';

    // Error
    // cout << mp.find('c') << endl
    // Error
    // cout << mp.end() << endl
}
```

### string
```c++
#include <iostream>
#include <string>
using namespace std;

int main() {
    string str;
    str = "this is a string";
    cout << str << endl;

    str[2] = 'a';
    str[3] = 't';

    if (str.length() >= 5) {
        cout << str << endl;
    }

    // 前方一致でindexを返す
    cout << str.find("s") << "  " << str.find("s") << endl;

    if (str.find("is") != string::npos){
        cout << str.find("is") << endl;
    }

    // よくわからん数字が帰ってくる
    cout << str.find("Hello") << endl;
}
```

### pair
```c++
#include <iostream>
#include <utility> // Header of pair
#include <vector>
using namespace std;

int main() {
    vector < pair<int, int> > vec;
    int n;
    cin >> n;

    for (int i; i < n; ++i) {
        int x, y;
        x = i;
        y = i*i;
        vec.push_back( pair<int, int> (x, y));
    }

    // // 各要素にはfirst, secondでアクセスする
    cout << vec[3].first << endl;
    cout << vec[3].second << endl;

    // pairにはpairを代入可能
    pair<int, int> p = vec.front();
    cout << p.first << ' ' << p.second << endl;
}
```

### iterator
```c++
#include <iostream>
#include <vector>
using namespace std;

int main() {
    int N;
    cin >> N;
    vector<int> vec;

    for (int i=0; i < N; ++i) {
        int x;
        x = i*2;
        vec.push_back(x);
    }

    // iterator of vector<T> is type vector<T>::iterator
    vector<int>::iterator begit = vec.begin(); // begin()はvectorの最初の要素を指すiteratorを返す
    vector<int>::iterator endit = vec.end(); // end()はvectorの終端位置を指すiteratorを返す
    // reverseしてアクセスしたい場合は, rbegin(), rend()を使う

    // 最初の位置を示すイテレータを進めて、最後の位置を示すイテレータと一致したらループを抜ける
    while (begit != endit) {
        cout << *begit << '\n'; // イテレータの指す要素は、ポインタのように*演算子でアクセスする
        begit++; // インクリメントすることで次の要素を指す
    }
}
```

### swap
```c++
#include <iostream>
#include <algorithm> // Header of swap
using namespace std;

int main() {
    int a = 1;
    int b = 5;
    cout << a << " " << b << endl;

    // 入れ替える
    swap(a, b);
    cout << a << " " << b << endl;
}
```

### vector sort 
- 配列との違いは、イテレータを渡すかポインタを渡すかの違いだけ
```c++
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;

int main() {
    int N;
    cin >> N;
    vector<int> vec;

    // Loop
    for (int i=0; i<N; ++i){
        int x;

        // if else
        if (i%2 == 0){
            x = i*i;
        }
        // ↑ここで;はいらないんだ
        else {
            x = i;
        };

        // vectorの末尾に追加
        vec.push_back(x);
        cout << vec[i] << ' ';
    }
    cout << endl;

    // Sort. ソートしたい範囲を示すイテレータをわたす
    sort(vec.begin(), vec.end());

    for (int i=0; i < vec.size(); ++i){
        cout << vec[i] << ' ';
    }
    cout << endl;
}
```

### 配列sort
```c++
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;

int main(){
    int N;
    cin >> N;
    int arr[N];
    vector<int> vec;
    sort(arr, arr + N);

    for (int i=10; i > 0; --i) {
        cout << i << ' ';
        arr[10-i] = i;
    };
    cout << endl;

    int cnt;
    cnt = 0;

    // ソート前の出力
    while (--N){
        cout << arr[cnt] << endl;
        cnt += 1;
    };

    cnt = 0;
    N = 10;

    // 先頭のポインタ, 先頭のポインタ＋要素数
    // 昇順ソート
    sort(arr, arr + N);
    // 降順ソート
    sort(arr, arr + N, greater<int>());
    // 昇順ソートの後にreverse（逆順にする）を使っても降順ソートできる

    // ソート後の出力
    while (--N){
        cout << arr[cnt] << endl;
        cnt += 1;
    };
}
```

### Max, Min
```c++
#include <iostream>
#include <algorithm>
using namespace std;

int main(){
    int a = max(1, 5);
    int b = min(1, 5);
    cout << a << b << endl;
}
```
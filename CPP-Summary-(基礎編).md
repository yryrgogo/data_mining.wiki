<!-- TOC -->

- [C++](#c)
    - [Binary Search](#binary-search)
    - [cast](#cast)
    - [substr, erase（文字列の一部取得、一部削除）](#substr-erase文字列の一部取得一部削除)
    - [文字列の文字を指定して削除](#文字列の文字を指定して削除)

<!-- /TOC -->


## C++
ちょっと調べないとわからないが, 基礎的なメソッド群

### Binary Search
```c++
#include <iostream>
#include <algorithm>
#include <vector>
using namespace std;

int main(void){

    int N;
    cin >> N;
    vector <int> vec;

    for (int i=0; i < N; ++i){
        int x;
        if (i%2==1){
            x = i;
        }
        else{
            x = i*i;
        };
        vec.push_back(x);
    };

    // 二部探索するので事前ソート必須
    // Asc Sort
    sort(vec.begin(), vec.end());
    // Desc Sort
    // sort(vec.begin(), vec.end(), greater<int>());

    int x;
    cin >> x;

    // binary_searchはbooleanを返す
    if (binary_search(vec.begin(), vec.end(), x)){
        cout << "I found " << x << endl;
    };

    // iteratorの作成
    // lower_boundは引数で指定された値"以上"の値が始めて現れた位置のイテレータを返す
    vector<int>::iterator lit = lower_bound(vec.begin(), vec.end(), x);
    // upper_boundは引数で指定された値を"超える"値が初めて現れた位置のイテレータを返す
    vector<int>::iterator uit = upper_bound(vec.begin(), vec.end(), x);

    // lower_boundのiteratorとupper_boundのiteratorは, <=と<の違いでズレが生じる。そのズレが出力される
    // よって、binary searchによって発見された値と次の値までの間に、いくつの値が存在するかが出力される
    if (lit != vec.end() && lit != uit){
        cout << uit - lit << endl;
        cout << *uit << *lit << endl;
    };
}
```

### cast
方法はいくつかある。なじみやすさではsto~かsscanf

```c++
#include <cstdio>
#include <iostream>
#include <string>
#include <typeinfo>

using namespace std;

int main(void){
    string a;
    a = '1';

    int b;
    // sscanf(a.c_str(), "%d", &b);
    // stoi: string->int
    // stol: string->long
    // stof: string->float
    // stod: string->double
    b = stoi(a);
    b *= 5;
    cout << b << endl;
    cout << typeid(b).name() << endl;
}
```


### substr, erase（文字列の一部取得、一部削除）
```c++
#include <iostream>
#include <string>
using namespace std;

int main(void) {
    string str("abcabcabc");

    // substrで一部文字を出力
    cout << str.substr(0, 3) << endl; // > abc

    // eraseで3文字目（a）から3文字（cまで）を削除
    str.erase(3, 3);
    cout << str << endl; // > abcabc
}

```


### 文字列の文字を指定して削除
```c++
#include <iostream>
#include <string>
#include <typeinfo>
using namespace std;

int main(void) {

    string ymd;
    ymd = "2017/04/20";

    // "/"を削除する
    // find_first_of("/")で"/"のpositionを取得し、それをループのスタート地点にする
    // 文字列の最後はnposになる？ので、その手前（=文字列の最後）までループする
    // ループに入る変数は"/"のindex(iterator)
    // "/"が存在する限り無限ループになる
    for(size_t c = ymd.find_first_of("/"); c != string::npos; c = ymd.find_first_of("/")){
        // "/"のindexがどうループしてるか見る
        cout << c << endl;
        // cに入っているindexから1文字を削除する（すなわち"/"）
        ymd.erase(c,1);
    };
```


```c++

```
AtCoder

```c++
// ABC 110
// maxがa~cのどれでも、特定せずにできる
int main(){
int a,b,c;
  cin>>a>>b>>c;
  int n = max({a,b,c});
  cout<<a+b+c+n*9<<endl;
}
```
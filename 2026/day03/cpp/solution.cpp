#include <bits/stdc++.h>
using namespace std;
int main(){
    vector<string> g;
    string s;
    while(getline(cin,s)){
        while(!s.empty()&&(s.back()=='\r'||s.back()==' '))s.pop_back();
        if(!s.empty())g.push_back(s);
    }
    int R=g.size(),C=0;
    for(auto&x:g)C=max<int>(C,x.size());
    for(auto&x:g)x.resize(C,'.');
    long long p1=0,p2=0;
    int M=max(R,C);
    auto in=[&](int r,int c){return r>=0&&r<R&&c>=0&&c<C;};
    for(int r=0;r<R;r++)for(int c=0;c<C;c++){
        if(g[r][c]!='#')continue;
        for(int a=1;a<M;a++){
            for(int b=0;b<M;b++){
                int r1=r+a,c1=c+b;
                if(!in(r1,c1))break;
                int r2=r+a-b,c2=c+b+a;
                int r3=r-b,c3=c+a;
                if(!in(r2,c2)||!in(r3,c3))continue;
                if(g[r1][c1]=='#'&&g[r2][c2]=='#'&&g[r3][c3]=='#'){
                    p2++;
                    if(b==0)p1++;
                }
            }
        }
    }
    printf("%lld\n%lld\n",p1,p2);
}

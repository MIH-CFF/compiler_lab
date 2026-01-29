/*
Author : Kirigaya Kazuto (MIH)
SAO is best anime excluding OG's. OG's are on a different level
*/
#include <bits/stdc++.h>
using namespace std;
#define ll long long int
#define pb push_back
#define mp make_pair
#define mod 1000000007
// file reading
ifstream inp("input.txt");
ofstream out("output.txt");

bool ischar(char c)
{
    if (c >= 'A' && c <= 'Z')
        return true;
    if (c >= 'a' && c <= 'z')
        return true;
    if (c >= '0' && c <= '9')
        return true;
    if (c == '_')
        return true;

    return false;
}
vector<string> sepWords(string s)
{
    vector<string> words;
    string word = "";
    ll j = 0;
    bool w = false;
    for (ll i = 0; i < s.size(); i++)
    {
        if (ischar(s[i]))
        {
            w = true;
            word += s[i];
        }
        else if (w && !ischar(s[i]))
        {
            w = false;
            words.pb(word);
            word = "";
        }
        else if (w)
            word += s[i];
        if (s[i] == '\\')
            i++;
    }
    if (w)
        words.pb(word);
    return words;
}

int main()
{
    ios_base::sync_with_stdio(false);
    cin.tie(NULL);
    cout.tie(NULL);

    string s = "", t;
    vector<string> words;
    ll lines = 0;
    while (getline(inp, t))
    {
        s.append(t);
        s.append("\n");
        lines++;
    }
    words = sepWords(s);
    out << "Characters: " << s.size() << endl;
    out << "Words: " << words.size() << endl;
    out << "Lines: " << lines << endl;
    return 0;
}
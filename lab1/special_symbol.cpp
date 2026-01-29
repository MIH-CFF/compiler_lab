/*
Author : Kirigaya Kazuto (MIH)
SAO is best anime excluding OG's. OG's are on a different level
*/
#include <bits/stdc++.h>
using namespace std;
#define ll long long int
// file reading
ifstream inp("input.txt");
ofstream out("output.txt");

int main()
{
    ios_base::sync_with_stdio(false);
    cin.tie(NULL);

    string s = "", line;
    while (getline(inp, line))
    {
        s += line;
        s += '\n';
    }

    string specials = "{}();,[].";
    vector<char> found;

    for (size_t i = 0; i < s.size(); ++i)
    {
        if (specials.find(s[i]) != string::npos)
        {
            found.push_back(s[i]);
        }
    }
    for (char c : found)
        out << c << " : Special symbol\n";

    return 0;
}
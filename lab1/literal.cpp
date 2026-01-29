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

void isStringLiteral(const string &s, size_t &i)
{
    size_t start = i;
    i++;
    while (i < s.size() && s[i] != '\"' && s[i] != '\n')
    {
        i++;
    }
    if (i >= s.size() || s[i] == '\n')
    {
        out << "\"" << " : Unterminated String Literal\n";
        return;
    }
    out << s.substr(start, i - start + 1) << " : Valid String Literal\n";
    return;
}

void isCharConstant(const string &s, size_t &i)
{
    size_t start = i;
    i++;

    if (i < s.size() && s[i] == '\'')
    {
        out << "\'\' : Empty Character Constant (Invalid)\n";
        i++;
        return;
    }
    int charCount = 0;
    while (i < s.size() && s[i] != '\'' && s[i] != '\n')
    {
        charCount++;
        i++;
    }

    if (i >= s.size() || s[i] == '\n')
    {
        out << "\'" << " : Unterminated Character Constant (Invalid)\n";
        return;
    }

    if (charCount == 1)
    {
        out << s.substr(start, i - start + 1) << " : Valid Character Constant\n";
    }
    else if (charCount > 1)
    {
        out << s.substr(start, i - start + 1) << " : Multiple Characters (Invalid)\n";
    }

    i++;
    return;
}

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

    for (size_t i = 0; i < s.size(); ++i)
    {
        if (s[i] == '\"')
        {
            isStringLiteral(s, i);
        }
        else if (s[i] == '\'')
        {
            isCharConstant(s, i);
        }
    }

    return 0;
}
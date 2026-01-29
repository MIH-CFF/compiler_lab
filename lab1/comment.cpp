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

    vector<string> singleComments;
    vector<string> multiComments;
    bool lexicalError = false;

    for (size_t i = 0; i < s.size(); ++i)
    {
        if (i + 1 < s.size() && s[i] == '/' && s[i + 1] == '/')
        {
            size_t start = i;
            i += 2;
            string com = "//";
            while (i < s.size() && s[i] != '\n')
            {
                com.push_back(s[i]);
                ++i;
            }
            singleComments.push_back(com);
        }
        else if (i + 1 < s.size() && s[i] == '/' && s[i + 1] == '*')
        {
            size_t start = i;
            i += 2;
            string com = "/*";
            bool closed = false;
            while (i < s.size())
            {
                if (i + 1 < s.size() && s[i] == '*' && s[i + 1] == '/')
                {
                    com.push_back('*');
                    com.push_back('/');
                    i += 1;
                    closed = true;
                    break;
                }
                else
                {
                    com.push_back(s[i]);
                    ++i;
                }
            }
            if (closed)
            {
                multiComments.push_back(com);
            }
            else
            {
                // unterminated comment
                lexicalError = true;
                // multiComments.push_back(com);
                break;
            }
        }
    }

    for (auto &c : singleComments)
        out << c << ": Single-line comment\n";

    for (auto &c : multiComments)
        out << c << " : Multi-line comment\n";

    if (lexicalError)
        out << "Lexical Error: Unterminated comment detected\n";

    return 0;
}
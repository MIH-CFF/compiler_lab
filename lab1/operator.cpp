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

    vector<string> found;

    for (size_t i = 0; i < s.size(); ++i)
    {
        // check two-char operators
        if (i + 1 < s.size())
        {
            string two = string() + s[i] + s[i + 1];
            if (two == "==" || two == "!=" || two == ">=" || two == "<=" || two == "&&" || two == "||")
            {
                found.push_back(two);
                ++i;
                continue;
            }
        }
        // single-char operators
        char c = s[i];
        if (c == '=' || c == '+' || c == '-' || c == '*' || c == '/' || c == '%' ||
            c == '>' || c == '<' || c == '!')
        {
            string one(1, c);
            found.push_back(one);
        }
    }

    for (auto &op : found)
        if (op == "+" || op == "-" || op == "*" || op == "/" || op == "%")
            out << op << " : Arithmetic Operator\n";
        else if (op == ">=" || op == "<=" || op == "==" || op == "!=" || op == ">" || op == "<")
            out << op << " : Relational Operator\n";
        else if (op == "||" || op == "&&" || op == "!")
            out << op << " : Logical Operator\n";
        else
            out << op << " : Assignment Operator\n";
    return 0;
}
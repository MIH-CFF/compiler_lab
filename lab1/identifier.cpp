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

vector<string> keywords = {"auto", "break", "case", "catch", "char", "class", "const", "continue", "default", "delete", "do", "double", "else", "enum", "extern", "float", "for", "friend", "goto", "if", "inline", "int", "long", "mutable", "namespace", "new", "operator", "private", "protected", "public", "register", "return", "short", "signed", "sizeof", "static", "struct", "switch", "template", "this", "throw", "try", "typedef", "union", "unsigned", "virtual", "void", "volatile", "while"};
bool ischar(char c)
{
    if (c == '(' || c == ')' || c == ' ' || c == '{' || c == '}' || c == ',' || c == ';' || c == '[' || c == ']' || c == '\n' || c == '\0')
        return false;

    return true;
}
bool isValidchar(char c)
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

bool checkKW(string s)
{
    for (auto &word : keywords)
    {
        if (word == s)
            return true;
    }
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
    while (getline(inp, t))
    {
        s.append(t);
        s.append("\n");
    }
    words = sepWords(s);
    for (auto &word : words)
    {
        if (!checkKW(word))
        {
            if ((tolower(word[0]) >= 'a' && tolower(word[0]) <= 'z') || word[0] == '_')
            {
                bool chk = true;
                for (ll i = 1; i < word.size(); i++)
                {
                    if (!isValidchar(word[i]))
                    {
                        chk = false;
                        break;
                    }
                }
                if (!chk)
                {
                    out << word << " : Invalid Identifier\n";
                }
                else
                {
                    out << word << " : Valid Identifier\n";
                }
            }
            else
            {
                out << word << " : Invalid Identifier\n";
            }
        }
    }

    return 0;
}
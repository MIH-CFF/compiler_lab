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

bool isValidIdentifierChar(char c)
{
    return (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') ||
           (c >= '0' && c <= '9') || c == '_';
}

bool isValidIdentifierStart(char c)
{
    return (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || c == '_';
}

void checkIdentifier(const string &word)
{
    if (word.empty())
        return;

    if (!isValidIdentifierStart(word[0]))
    {
        out << "Error: Invalid identifier '" << word << "'\n";
        return;
    }

    for (char c : word)
    {
        if (!isValidIdentifierChar(c))
        {
            out << "Error: Invalid character '" << c << "' in identifier " << word << "\n";
            return;
        }
    }
}

bool isInteger(const string &s)
{
    if (s.empty())
        return false;
    for (char c : s)
    {
        if (!isdigit(c))
            return false;
    }
    return true;
}

bool isFloat(const string &s)
{
    if (s.empty())
        return false;
    bool dotFound = false;
    bool eFound = false;
    for (char c : s)
    {
        if (c == '.')
        {
            if (dotFound)
                return false;
            dotFound = true;
        }
        else if (c == 'e' || c == 'E')
        {
            if (eFound)
                return false;
            eFound = true;
        }
        else if (!isdigit(c))
        {
            return false;
        }
    }
    return dotFound;
}

int main()
{
    ios_base::sync_with_stdio(false);
    cin.tie(NULL);

    string s = "", line;
    vector<string> lines;
    while (getline(inp, line))
    {
        lines.push_back(line);
        s += line + "\n";
    }

    for (size_t i = 0; i < s.size(); ++i)
    {

        if (isalnum(s[i]) || s[i] == '_')
        {
            size_t start = i;
            while (i < s.size() && (isalnum(s[i]) || s[i] == '_' || s[i] == '.' || s[i] == '@' || s[i] == '$' || s[i] == '#'))
                i++;
            string word = s.substr(start, i - start);
            if (!isInteger(word) && !isFloat(word))
            {
                checkIdentifier(word);
            }
            i--;
        }
    }

    for (size_t i = 0; i < s.size(); ++i)
    {
        if (s[i] == '"')
        {
            size_t start = i;
            i++;
            while (i < s.size() && s[i] != '\"' && s[i] != '\n')
                i++;
            if (i >= s.size() || s[i] == '\n')
            {
                string literalContent = s.substr(start + 1, i - start - 1);
                out << "Error: Unterminated string literal \"" << literalContent << "\n";
                if (i >= s.size())
                    break;
            }
        }
    }

    for (size_t i = 0; i < s.size(); ++i)
    {
        if (i + 1 < s.size() && s[i] == '/' && s[i + 1] == '*')
        {
            size_t start = i;
            i += 2;
            while (i + 1 < s.size() && !(s[i] == '*' && s[i + 1] == '/'))
                i++;
            if (i + 1 >= s.size())
            {
                out << "Error: Unclosed comment /*" << s.substr(start + 2) << "\n";
                break;
            }
            i += 2;
        }
    }

    return 0;
}
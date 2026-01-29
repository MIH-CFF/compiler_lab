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

vector<string> keywords = {"auto", "break", "case", "catch", "char", "class", "const", "continue", "default", "delete", "do", "double", "else", "enum", "extern", "float", "for", "friend", "goto", "if", "inline", "int", "long", "mutable", "namespace", "new", "operator", "private", "protected", "public", "register", "return", "short", "signed", "sizeof", "static", "struct", "switch", "template", "this", "throw", "try", "typedef", "union", "unsigned", "virtual", "void", "volatile", "while"};

vector<string> operators = {"+", "-", "*", "/", "%", "=", "==", "!=", ">", "<", ">=", "<=", "&&", "||", "!"};
vector<char> specialSymbols = {'{', '}', '(', ')', ';', ',', '[', ']', '.'};

struct Token
{
    string type;
    string lexeme;
};

vector<Token> tokens;
map<string, ll> tokenCounts = {
    {"keyword", 0},
    {"identifier", 0},
    {"operator", 0},
    {"constant", 0},
    {"special_symbol", 0},
    {"string_literal", 0},
    {"comment", 0},
    {"invalid", 0}};

bool isKeyword(const string &s)
{
    return find(keywords.begin(), keywords.end(), s) != keywords.end();
}

bool isOperator(const string &s)
{
    return find(operators.begin(), operators.end(), s) != operators.end();
}

bool isSpecialSymbol(char c)
{
    return find(specialSymbols.begin(), specialSymbols.end(), c) != specialSymbols.end();
}

bool isIdentifier(const string &s)
{
    if (s.empty())
        return false;
    if (!(isalpha(s[0]) || s[0] == '_'))
        return false;
    for (char c : s)
    {
        if (!(isalnum(c) || c == '_'))
            return false;
    }
    return true;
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

bool isStringLiteral(const string &s, size_t &i)
{
    if (s[i] != '"')
        return false;
    size_t start = i;
    i++;
    while (i < s.size() && s[i] != '"')
    {
        i++;
    }
    if (i >= s.size())
    {
        tokens.push_back({"invalid", "Unterminated string literal"});
        tokenCounts["invalid"]++;
        return false;
    }
    tokens.push_back({"string_literal", s.substr(start, i - start + 1)});
    tokenCounts["string_literal"]++;
    return true;
}

bool isComment(const string &s, size_t &i)
{
    if (i + 1 < s.size() && s[i] == '/' && s[i + 1] == '/')
    {
        size_t start = i;
        while (i < s.size() && s[i] != '\n')
            i++;
        tokens.push_back({"comment", s.substr(start, i - start)});
        tokenCounts["comment"]++;
        return true;
    }
    if (i + 1 < s.size() && s[i] == '/' && s[i + 1] == '*')
    {
        size_t start = i;
        i += 2;
        while (i + 1 < s.size() && !(s[i] == '*' && s[i + 1] == '/'))
            i++;
        if (i + 1 >= s.size())
        {
            tokens.push_back({"invalid", "Unterminated comment"});
            tokenCounts["invalid"]++;
            return true;
        }
        i += 2;
        tokens.push_back({"comment", s.substr(start, i - start)});
        tokenCounts["comment"]++;
        return true;
    }
    return false;
}

int main()
{
    ios_base::sync_with_stdio(false);
    cin.tie(NULL);

    string s = "", line;
    while (getline(inp, line))
    {
        s += line + "\n";
    }

    for (size_t i = 0; i < s.size(); ++i)
    {
        if (isspace(s[i]))
            continue;

        if (isComment(s, i))
            continue;

        if (s[i] == '"')
        {
            isStringLiteral(s, i);
            i++;
            continue;
        }
        if (i + 1 < s.size())
        {
            string twoCharOp = s.substr(i, 2);
            if (isOperator(twoCharOp))
            {
                tokens.push_back({"operator", twoCharOp});
                tokenCounts["operator"]++;
                i += 2;
                continue;
            }
        }

        string singleCharOp(1, s[i]);
        if (isOperator(singleCharOp))
        {
            tokens.push_back({"operator", singleCharOp});
            tokenCounts["operator"]++;
            i++;
            continue;
        }

        if (isSpecialSymbol(s[i]))
        {
            tokens.push_back({"special_symbol", singleCharOp});
            tokenCounts["special_symbol"]++;
            i++;
            continue;
        }

        if (isalnum(s[i]) || s[i] == '_')
        {
            size_t start = i;
            while (i < s.size() && (isalnum(s[i]) || s[i] == '_' || s[i] == '.'))
                i++;
            string word = s.substr(start, i - start);

            if (isKeyword(word))
            {
                tokens.push_back({"keyword", word});
                tokenCounts["keyword"]++;
            }
            else if (isIdentifier(word))
            {
                tokens.push_back({"identifier", word});
                tokenCounts["identifier"]++;
            }
            else if (isInteger(word) || isFloat(word))
            {
                tokens.push_back({"constant", word});
                tokenCounts["constant"]++;
            }
            else
            {
                tokens.push_back({"invalid", word});
                tokenCounts["invalid"]++;
            }
            i--;
        }
    }

    for (const auto &token : tokens)
    {
        out << "<" << token.lexeme << ", " << token.type << ">\n";
    }

    out << "\nToken Counts:\n";
    for (const auto &[type, count] : tokenCounts)
    {
        out << type << ": " << count << "\n";
    }

    return 0;
}
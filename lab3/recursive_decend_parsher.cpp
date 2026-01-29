/*
Grammar production rules
E  → T E'
E' → || T E' | @
T  → F T'
T' → && F T' | @
F  → ! F | ( E ) | i
*/
#include <bits/stdc++.h>
using namespace std;

string input;
int pos = 0;
char look_ahead;
void E();
void E_();
void T();
void T_();
void F();
void error()
{
    cout << "Syntax Error! Expression Rejected." << endl;
    exit(0);
}
char get_char()
{
    return input[pos++];
}
void match(char c)
{
    if (look_ahead == c)
    {
        look_ahead = get_char();
        cout << "Match " << c << endl;
    }
    else
    {
        error();
    }
    return;
}

void E()
{
    cout << "E = T E'\n";
    T();
    E_();

    return;
}
void E_()
{
    if (look_ahead == '|')
    {
        cout << "E'= || T E'\n";
        match('|');
        match('|');
        T();
        E_();
    }
    else
    {
        cout << "E'= @\n";
    }
    return;
}
void T()
{
    cout << "T = F T'\n";
    F();
    T_();

    return;
}
void T_()
{
    if (look_ahead == '&')
    {
        cout << "T' = && F T'\n";
        match('&');
        match('&');
        F();
        T_();
    }
    else
    {
        cout << "T' = @\n";
    }
    return;
}

void F()
{
    if (look_ahead == '!')
    {
        cout << "F = !F\n";
        match('!');
        F();
    }
    else if (look_ahead == '(')
    {
        cout << "F = (E)\n";
        match('(');
        E();
        match(')');
    }
    else if (look_ahead == 'i')
    {
        cout << "F = i\n";
        match('i');
    }
    else
    {
        error();
    }
    return;
}

int main()
{
    cout << "Enter logical expression (end with $): ";
    cin >> input;
    pos = 0;
    look_ahead = get_char();
    E();
    if (look_ahead == '$')
        cout << "Expression Accepted" << endl;
    else
        error();

    return 0;
}

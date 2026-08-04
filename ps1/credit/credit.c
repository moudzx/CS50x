#include <cs50.h>
#include <stdio.h>

int main(void)
{
    long card = get_long("Number: ");
    long n = card;
    int sum = 0;
    int digits = 0;
    int first_two = 0;

    while (n > 0)
    {
        int digit = n % 10;
        sum += digit;
        n /= 10;
        digits++;
    }

    n = card;

    // Get the first two digits
    while (n >= 100)
    {
        n /= 10;
    }
    first_two = n;

    n = card;
    int position = 0;

    // Luhn's algorithm
    while (n > 0)
    {
        int digit = n % 10;

        if (position % 2 == 1)
        {
            digit *= 2;

            if (digit >= 10)
            {
                digit = digit / 10 + digit % 10;
            }

            sum -= (n % 10);
            sum += digit;
        }

        n /= 10;
        position++;
    }

    if (sum % 10 != 0)
    {
        printf("INVALID\n");
    }
    else if ((digits == 15) && (first_two == 34 || first_two == 37))
    {
        printf("AMEX\n");
    }
    else if ((digits == 16) && (first_two >= 51 && first_two <= 55))
    {
        printf("MASTERCARD\n");
    }
    else if ((digits == 13 || digits == 16) && (first_two / 10 == 4))
    {
        printf("VISA\n");
    }
    else
    {
        printf("INVALID\n");
    }
}

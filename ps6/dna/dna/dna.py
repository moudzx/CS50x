
import csv
import sys


def main():

    # Check for command-line usage
    if len(sys.argv) != 3:
        print("Usage: python dna.py data.csv sequence.txt")
        sys.exit(1)

    # Read database file into a variable
    with open(sys.argv[1], "r") as file:
        database = list(csv.DictReader(file))

    # Read DNA sequence file into a variable
    with open(sys.argv[2], "r") as file:
        sequence = file.read().strip()

    # Find longest match of each STR in DNA sequence
    strs = database[0].keys()
    strs = list(strs)[1:]

    matches = {}

    for str_ in strs:
        matches[str_] = longest_match(sequence, str_)

    # Check database for matching profiles
    for person in database:
        match = True

        for str_ in strs:
            if int(person[str_]) != matches[str_]:
                match = False
                break

        if match:
            print(person["name"])
            return

    print("No match")


def longest_match(sequence, subsequence):
    """Returns length of longest run of subsequence in sequence."""

    longest_run = 0
    subsequence_length = len(subsequence)
    sequence_length = len(sequence)

    for i in range(sequence_length):

        count = 0

        while True:

            start = i + count * subsequence_length
            end = start + subsequence_length

            if sequence[start:end] == subsequence:
                count += 1
            else:
                break

        longest_run = max(longest_run, count)

    return longest_run


main()

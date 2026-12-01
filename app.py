import sys


def factorial(n):
    if n < 0:
        raise ValueError("n має бути невід’ємним")

    result = 1
    for number in range(1, n + 1):
        result = result * number
    return result


if __name__ == "__main__":
    print("Автор студент: Михайло Вахнюк")

    if len(sys.argv) > 1:
        n = int(sys.argv[1])
    else:
        n = int(input("Введи n: "))

    print(f"{n}! = {factorial(n)}")

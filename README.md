# Homework 3 - Going home bit by bit

**Authors**
 - Alexandru RĂDUȚĂ
 - Robert-Andrei POPESCU

**Team leader**
- Ilinca-Ioana STRUŢU
---

### DEADLINE SOFT: WIP 23:59
### DEADLINE HARD: WIP 23:59

---

### Time to go home with Eli and Edi

<div align="center">
    <img title="IDS" alt="IDS" src="./src/images/placeholder.png" width=auto height=auto>
</div>

**Eli reminds you that the homework should be solved on the PCLP2 virtual machine. Edi advises you that even if you are using a different system (native Linux, WSL, etc) you should still check your solution on the PCLP2 virtual machine**

---

It is time for our friends to continue their journey across europe. The 

## Task 1 - My Vector (?p)

### The Story

Task 1 story.

### Problem Statement

You have to implement the following structure and functions:

```c
struct vector {
	int *arr;
	int len;
	int cap;
}

struct vector *new_vector(int cap);
int set_element(struct vector *vec, int elem, int pos);
int get_element(struct vector *vec, int pos);
int push_element(struct vector *vec, int elem);
int pop_element(struct vector *vec);
void print_vector(struct vector *vec);
void free_vector(struct vector **vec);
```

The vector structure is composed of a pointer to a dynamically allocated array, the length of the array, and it's capacity. The functions have the following behaviour:

`new_vector`: Allocates a vector on the heap and returns it's address.

`set_element`: Sets the element elem at position pos, if the position is valid. Returns the position if the position is valid, or -1 otherwise.

`get_element`: Returns the element at position pos, if it exists, or -1 otherwise.

`push_element`: Inserts the element elem at the end of the array, and doubles the array capacity if necessary. Returns the position where the element was inserted.

`pop_element`: Returns the element at the end of the array, removes it from the array, and halves the capacity if possible. If the array has no elements, return -1.

`print_vector`: Prints the content of the vector to stdout.

`free_vector`: Frees the whole structure, including the internal array.


### Constraints

`get_element` should not return garbage values.

`set_element` cannot be used on a position if it holds a garbage value.

The error prone functions (`set_element`, `get_element` and `pop_element`) need to print to stdout their errors.

-1 will not be introduced, it is reserved for errors.

### Examples

``` c
v = new_vector(2) // returns v -> {([][]), 0, 2}
print_vector(v); // prints "{([][]), 0, 2}"
get_element(v, 1) // returns -1, prints "There is a garbage value at vector position 1"
set_element(v, 0, 1) // returns -1, prints "There is a garbage value at vector position 1"
pop_element(v) // returns -1, prints "The vector is empty"
push_element(v, 1) // returns 0
print_vector(v) // prints "{([1][]), 1, 2}"
push_element(v, 2) // retuns 1
print_vector(v) // prints "v -> {([1][2]), 2, 2}"
push_element(v, 3) // returns 2
print_vector(v) // prints "v -> {([1][2][3][]), 3, 4}"
set_element(v, 1, 1) // returns 1
print_vector(v) // prints "v -> {([1][1][3][]), 3, 4}"
get_element(v, 2) // returns 3
pop_element(v) // returns 3
print_vector(v) // prints "v -> {([1][1]), 2, 2}"
get_element(v, 2) // returns -1, prints "The vector does not have position 2"
free_vector(&v) // frees the vector and sets it as NULL
```

## Task 2 - Reverse Polish Notation (?p)

### The Story

Poland, duuuh.

### Problem Statement

Task 2 statement.

### Constraints

Task 2 constraints.

## Task 3 - Printing (?p)

### The Story

Germany - the first printing press.

### Problem Statement

You have to implement the following function:

```c
int my_printf(const char *format, ...);
```

Apart from the format, the function can take 0, 1 up to n extra arguments. The function will only use the `putc` external function, using other functions is prohibited.

### Constraints

The extra arguments can only be unsigned integers (`%lu`), chars (`%c`) and strings(`%s`).

## Task 4 - The Langford Sequence (?p)

### The Story

Plane back home, flight numbers maybe, they noticed that their flight number was 312132.

### Problem Statement

You have to implement 2 functions: `check_langford` and `generate_langford_sequences`.

### Subtask 1 - Checking the sequence

Firstly, you need to know if a sequence is a Langford sequence. For that you will need to implement the following function:

```c
int check_langford(int *sequence, int len);
```

The function takes two arguments, the first one is the sequence itself, and the second one is its length, and the functions returns 1 if the sequence is a Langford sequence and 0 otherwise.

### Subtask 2 - Generating the sequence

Now that you can check if a sequence is a Langford sequence, you will need to implement a function that generates them:

```c
int *generate_langford_sequences(int k, int *len);
```

The function takes two argument. That first argument is the order of the sequence, and the second argument is a pointer to an integer, which you need to set as the length of the generated sequence (it will be 2 * k if a sequence can be generated, or 0 otherwise). The function will return a langford sequence of order k. If there are multiple langford sequences generated, return the one that is bigger lexicographically (3 2 1 > 3 1 2).

### Constraints

## Checker

Checker usage.

## The adventure comes to an end

Ending text.

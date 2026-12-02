# Quiz Orbit — GATE CSE Daily CBT
## 2 December 2026 · Questions, detailed solutions and attempt review

**Quiz format:** 5 MCQs + 2 MSQs · 1 mark each · 7 marks total  
**Attempt result:** 2 correct, 5 incorrect · **Final score: 1.00 / 7**

### Marking calculation

- MCQs: Q1 and Q2 correct = +2.
- MCQs: Q3, Q4 and Q5 incorrect = −1/3 each = −1.
- MSQs: Q6 and Q7 incorrect = 0 each. GATE MSQs have no negative marking, but the complete correct set must be selected; there is no partial credit.
- **Total = 2 − 1 = 1 mark out of 7.**

---

## Q1 — Algorithms · Moderate · MCQ · 1 mark
**Source:** GATE 2021 CS Set 1, Q3  
**Question:** Consider f₁ = 10ⁿ, f₂ = n^(log n), and f₃ = n^(√n). Which option arranges these functions in increasing order of asymptotic growth rate?

**Options**
- (A) f₃, f₂, f₁
- (B) f₂, f₁, f₃
- (C) f₁, f₂, f₃
- (D) f₂, f₃, f₁

**Correct answer: (D) f₂, f₃, f₁**  
**Your answer:** f₂, f₃, f₁ — **Correct (+1)**

### Step-by-step solution
A useful way to compare complicated powers is to take logarithms. Taking base-2 logarithms:

- log f₁ = log(10ⁿ) = n log 10 = Θ(n)
- log f₂ = log(n^(log n)) = (log n)²
- log f₃ = log(n^(√n)) = √n log n

Now compare the three expressions:

1. (log n)² grows slower than √n log n, because log n / √n tends to 0.
2. √n log n grows slower than n, again because log n / √n tends to 0.

Therefore:
**(log n)² < √n log n < n**

Since logarithm is an increasing function, the original functions have the same ordering:
**f₂ < f₃ < f₁.**

**Why the other options are wrong**
- A reverses f₂ and f₃.
- B places f₁ before f₃, even though 10ⁿ grows faster than n^(√n).
- C places the exponential function f₁ first, but it grows the fastest.

**Concept to remember:** n^(log n) is super-polynomial but sub-exponential. It should not be casually described as an ordinary polynomial.

---

## Q2 — Compiler Design · Moderate · MCQ · 1 mark
**Source:** GATE 2021 CS Set 1, Q5  
**Question:** Consider the statements:
- S₁: Every SLR(1) grammar is unambiguous, but some unambiguous grammars are not SLR(1).
- S₂: For any context-free grammar, there is a parser that takes at most O(n³) time to parse a string of length n.

Which option is correct?

**Options**
- (A) S₁ is true and S₂ is false
- (B) S₁ is false and S₂ is true
- (C) S₁ is true and S₂ is true
- (D) S₁ is false and S₂ is false

**Correct answer: (C) Both statements are true**  
**Your answer:** Both S₁ and S₂ are true — **Correct (+1)**

### Step-by-step solution
**Statement S₁:** True. SLR(1) is a deterministic bottom-up parsing method. A grammar accepted by an LR parser has a unique parse for every valid string, so it is unambiguous. However, not every unambiguous grammar is SLR(1); SLR(1) is a stricter class.

**Statement S₂:** True. General context-free grammars can be parsed using algorithms such as CYK (Cocke–Younger–Kasami), which takes O(n³) time for a fixed grammar. Earley's algorithm also has an O(n³) worst-case bound.

Both statements are true, so option C is correct.

**Why the other options are wrong**
- A says S₂ is false, but a general CFG parser with an O(n³) bound exists.
- B says S₁ is false, but every SLR(1) grammar is unambiguous.
- D says both are false, while both statements are true.

---

## Q3 — Discrete Mathematics · Moderate · MCQ · 1 mark
**Source:** GATE 2021 CS Set 1, Q7  
**Question:** Let p and q be propositions:
- S₁: (¬p ∧ (p ∨ q)) → q
- S₂: q → (¬p ∧ (p ∨ q))

Which option correctly describes their tautology status?

**Options**
- (A) Both S₁ and S₂ are tautologies
- (B) S₁ is a tautology but S₂ is not a tautology
- (C) S₁ is not a tautology but S₂ is a tautology
- (D) Neither S₁ nor S₂ is a tautology

**Correct answer: (B) S₁ is a tautology but S₂ is not**  
**Your answer:** Neither S₁ nor S₂ is a tautology — **Incorrect (−1/3)**

### Step-by-step solution
First simplify the common expression:

¬p ∧ (p ∨ q)

Using distributive law:
= (¬p ∧ p) ∨ (¬p ∧ q)

But p and ¬p cannot both be true, so:
= False ∨ (¬p ∧ q)
= **¬p ∧ q**

Therefore:

**S₁ = (¬p ∧ q) → q**

An implication is false only when its left side is true and its right side is false. Here, whenever ¬p ∧ q is true, q is already true. So S₁ is always true: it is a tautology.

**S₂ = q → (¬p ∧ q)**

Take p = True and q = True:
- Antecedent q = True.
- Consequent ¬p ∧ q = False ∧ True = False.
- True → False = False.

So S₂ is not a tautology.

Hence option B is correct.

**Why the other options are wrong**
- A incorrectly calls S₂ a tautology.
- C incorrectly says S₁ is not a tautology.
- D incorrectly says S₁ is not a tautology.

**Your revision point:** In an implication P → Q, look for a case where P is true and Q is false. One such case is enough to prove it is not a tautology.

---

## Q4 — Algorithms · Easy · MCQ · 1 mark
**Source:** GATE 2021 CS Set 1, Q9  
**Question:** Consider the already sorted array [23, 32, 45, 69, 72, 73, 89, 97]. Which algorithm uses the least number of comparisons between array elements to sort it in ascending order?

**Options**
- (A) Selection sort
- (B) Mergesort
- (C) Insertion sort
- (D) Quicksort using the last element as pivot

**Correct answer: (C) Insertion sort**  
**Your answer:** Quicksort using the last element as pivot — **Incorrect (−1/3)**

### Step-by-step solution
The array is already sorted.

In insertion sort, each element after the first is compared with the element immediately before it. Since the array is already sorted, each comparison confirms that the element is in the correct place. No shifting is needed.

For 8 elements:
**Comparisons = n − 1 = 8 − 1 = 7.**

Compare the other algorithms:
- **Selection sort:** always makes n(n−1)/2 comparisons = 8×7/2 = 28.
- **Quicksort with last element as pivot:** on a sorted array, the last element is the largest. This creates highly unbalanced partitions and quadratic behaviour; for 8 elements, it makes 28 partition comparisons.
- **Mergesort:** still needs Θ(n log n) comparisons, which is more than the 7 comparisons made by insertion sort here.

Therefore insertion sort, option C, is the best choice.

**Why your selected option is wrong:** Choosing the last element as pivot is a bad choice for an already sorted array because it repeatedly produces partitions of sizes 7 and 0.

---

## Q5 — Data Structures · Easy · MCQ · 1 mark
**Source:** GATE 2021 CS Set 1, Q10  
**Question:** A binary search tree T contains n distinct elements, where n ≥ 2. What is the worst-case time complexity of picking an element in T that is smaller than the maximum element of T?

**Options**
- (A) Θ(n log n)
- (B) Θ(n)
- (C) Θ(log n)
- (D) Θ(1)

**Correct answer: (D) Θ(1)**  
**Your answer:** Θ(n log n) — **Incorrect (−1/3)**

### Step-by-step solution
We do not need to find the maximum by traversing the entire tree. We only need to pick any element that is smaller than the maximum.

Consider the root:

**Case 1: The root has a right child.**  
In a BST, every node in the right subtree is greater than the root. Therefore the root is definitely smaller than the maximum. We can simply pick the root.

**Case 2: The root has no right child.**  
Then the root itself is the maximum element. Since n ≥ 2, at least one other node exists. With no right subtree, that node must be in the left subtree; the root's left child exists and is smaller than the root (the maximum). Pick that left child.

In either case, we inspect only the root and at most one child. The number of operations does not grow with n.

Therefore the worst-case complexity is **Θ(1)**, option D.

**Why the other options are wrong:** Θ(log n), Θ(n), and Θ(n log n) all suggest that the work grows with the number of nodes. This task needs no tree traversal.

---

## Q6 — Theory of Computation · Moderate · MSQ · 1 mark
**Source:** GATE 2022 CS, Q23  
**Question:** Which statements are TRUE? Select all applicable options.

**Options**
- (A) Every subset of a recursively enumerable language is recursive.
- (B) If a language L and its complement are both recursively enumerable, then L must be recursive.
- (C) The complement of a context-free language must be recursive.
- (D) If L₁ and L₂ are regular, then L₁ ∩ L₂ must be deterministic context-free.

**Correct answers: (B), (C), (D)**  
**Your answer:** (A), (B), (D) — **Incorrect (0 marks; MSQ has no negative marking)**

### Step-by-step solution
**A — False.** A recursively enumerable language can have a subset that is not recursive. For example, Σ* is recursive enumerable, but it contains non-recursive subsets. So the claim that every subset must be recursive is too strong.

**B — True.** If both L and its complement are recursively enumerable, run their recognizers in parallel on the input. Every string is either in L or in its complement. Therefore one of the two recognizers must eventually accept. This gives a decision procedure, so L is recursive.

**C — True.** Every context-free language is decidable. A decidable language has a decider that always halts. To decide its complement, simply swap the accept and reject outcomes. Thus the complement is also decidable, and therefore recursive.

**D — True.** Regular languages are closed under intersection. Hence L₁ ∩ L₂ is regular. Every regular language is also deterministic context-free, so the statement is true.

The complete correct set is **B, C and D**.

**Your selection review:** You selected A, B and D. B and D were correct, but A was an extra incorrect choice and C was missed. MSQ requires the exact complete set for the mark.

---

## Q7 — Computer Organization and Architecture · Moderate · MSQ · 1 mark
**Source:** GATE 2022 CS, Q24  
**Question:** WB and WT are set-associative caches using LRU replacement. WB is write-back and WT is write-through. Which statements are FALSE? Select all applicable options.

**Options**
- (A) Each cache block in WB and WT has a dirty bit.
- (B) Every write hit in WB leads to a data transfer from cache to main memory.
- (C) Eviction of a block from WT will not lead to data transfer from cache to main memory.
- (D) A read miss in WB will never lead to eviction of a dirty block from WB.

**Correct answers: (A), (B), (D)**  
**Your answer:** A, B, C, D — **Incorrect (0 marks; MSQ has no negative marking)**

### Step-by-step solution
Recall the two cache policies:

- **Write-back (WB):** update the cache on a write hit. Main memory is updated later, usually when a modified (dirty) block is evicted.
- **Write-through (WT):** update both cache and main memory on every write.

Now evaluate each statement:

**A — False.** A write-back cache needs a dirty bit to track whether a block has been modified. A write-through cache keeps main memory updated on each write, so it does not need a dirty bit for this purpose. Therefore the claim that both have a dirty bit is false.

**B — False.** On a write hit in a write-back cache, the cache is updated, but main memory is not immediately updated. The transfer is deferred until write-back is required.

**C — True.** In a write-through cache, main memory already contains the latest data. Evicting a block therefore does not require a write-back transfer from cache to main memory. Since the question asks for FALSE statements, C must not be selected.

**D — False.** A read miss can cause the LRU block to be evicted. If that victim is dirty in a write-back cache, it must be written back before replacement. So it is not true that a read miss can never evict a dirty block.

Thus the false statements are **A, B and D**.

**Your selection review:** You selected all four options. C is actually true, so it should have been left unselected.

---

## Performance summary

| Subject | Result |
|---|---:|
| Algorithms | 1 correct / 2 attempted |
| Compiler Design | 1 correct / 1 attempted |
| Discrete Mathematics | 0 correct / 1 attempted |
| Data Structures | 0 correct / 1 attempted |
| Theory of Computation | 0 exact MSQ sets / 1 attempted |
| Computer Organization and Architecture | 0 exact MSQ sets / 1 attempted |

### Priority revision
1. **Discrete Mathematics:** implication, tautology, truth-table counterexamples, distributive law.
2. **Data Structures:** use BST ordering properties to avoid unnecessary traversal.
3. **Theory of Computation:** RE vs recursive, closure properties, decidability.
4. **COA:** write-back vs write-through, dirty bit, eviction behaviour.
5. **Algorithms:** best-case comparisons for sorting and asymptotic growth comparisons.

### Source verification
The question wording and answer keys were checked against the GATE papers and final answer keys:
- [Official GATE 2021 CS Set 1 question paper](https://gate2026.iitg.ac.in/doc/download/2021/cs_2021.pdf)
- [Official GATE 2021 CS answer key](https://gate2026.iitg.ac.in/doc/download/Answer_keys2021/cs_merged_2021.pdf)
- [Official GATE 2022 CS question paper](https://gate2026.iitg.ac.in/doc/download/2022/cs_2022.pdf)
- [Official GATE 2022 CS answer key](https://gate2026.iitg.ac.in/doc/download/Answer_keys2022/cs_2022.pdf)

**Important:** The score above is for this submitted 2 December quiz only. Earlier quiz attempts are not added into this daily score.

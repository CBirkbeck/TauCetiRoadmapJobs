# Review of SchnirelmannDensityAndAdditiveBases (pull request #6473 at 2aa6108)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement of the five layers was recomputed at its degenerate values and against its own Checks, the locators into Nathanson's arXiv paper were read at the text, the one supplier citation (SieveMethodsAndPrimePatterns §1.6) states exactly the bound that 4.1 uses, and `Suggested.lean` elaborates with `sorry` as its only warning. There is one small correction (a sentence of the description that the head no longer supports) and one format note, neither blocking. Two points are left for the human reviewers: the locators into Nathanson's book could not be read, and the Lean file was not compared with the author's own public formalisation that the README names.

## C01 — The description says the README follows the names and statement shapes of the open Mathlib pull request; the README at this head says the opposite

The description's sentence "The README cites it and follows its names and statement shapes where they differ" was written for the first commit. At the head, the entry under "Prior work" (README line 498) says that the Mathlib pull request "is not a supplier: the targets are 3.2 and 3.3 as stated here", and that the names would be aligned only after a merge. A reader of the description would expect the Lean names of 3.2 and 3.3 to be Mathlib's proposed ones. Text that would be right: "The README lists it under Prior work. It is not a supplier: 3.2 and 3.3 are stated independently of it."

## N01 — The "Prior work" entry on Mathlib speaks about the future and carries a pull-request number

README lines 498–500 say what will happen "if it is merged" and cite the proposal by number, so the sentence will be out of date whichever way that proposal goes. A timeless form would be: "A proof of Mann's theorem has been proposed to Mathlib under the title 'feat(Combinatorics/Schnirelmann): prove Mann's theorem'. It is not a supplier: the targets are 3.2 and 3.3 as stated here."

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 (and Conventions, "Representations") | SieveMethodsAndPrimePatterns §1.6, `SieveApplications.twin_goldbach_upper` | yes, README on main line 1451 and its `Suggested.lean` line 187 | yes | second conjunct: even `N ≥ 4`, count over `Icc 2 (N−2)` of `p`, `N−p` prime, bound `C·N/log²N·∏_{odd p∣N}(p−1)/(p−2)`; same filter as `primePairCount` |

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 `mem_nsmul_insert_zero_iff` | `h=0`; `A=∅, h=2` | `h=0`: LHS `n∈{0}`, RHS empty multiset, `n=0`. `A=∅`: `2•{0}={0}`, RHS only empty multiset | holds | none |
| 0.1 basis contains 0, 1; monotone in order | `h=0`; `A={1}`; `A=ℕ∖{1}` | `0•A={0}≠ℕ`; `h•{1}={h}`; `1∉h•(ℕ∖{1})` | holds | none |
| 0.2 `schnirelmannDensity_pos_iff` | `ℕ∖{1}`; `{0,1}`; odd numbers | `A(n)=n−1≥n/2`, `σ=0` (1 missing); `A(n)/n=1/n→0`; `σ=1/2`, `c=1/2` | holds, both directions | none |
| 1.1 gap count | `n=0`; `A={0}`; gap sum | `0≥0`; `B(n)≥σ(B)n`; `Σ(a_{i+1}−a_i−1)=n+1−(k+1)=n−A(n)` | holds | none |
| 1.2 Schnirelmann's inequality and product form | odd numbers; `{0}∪{1 mod 3}`; empty family | `3/4` vs `σ(A+B)=0` (no 0); `5/9 ≤ 2/3`; `1−0 ≤ 1` | holds; `0∈A,B` needed | none |
| 1.3 basis theorem | `k=0`; `σ=1/3`; squares with 0 | `1≤1/2` false; `(2/3)²=4/9≤1/2`, order 4; `A(n)≤√n`, `σ=0`, order 4 | holds; converse false as stated | none |
| 2.1 consecutive elements | `{0,2,3}`; `{0,2}`; `{0}` | `h=1,v=2`; all sums even, `d=2` violates hypothesis; `d=2∣0` violates hypothesis | holds | none |
| 2.2 every large integer | `ℕ∖{1}`; `{0,2,3}`; route bound | `N₁=2`, `1∉h•A`; `k•A` finite; `B(n)=(h₀•A)(n+v)−(h₀•A)(v)≥(k•A)(n)−v`, `n≥mv ⇒ n∈(mh₀)•A` | holds | none |
| 3.1 Dyson, full rank | `A₁=A₂=ℕ, γ=2`; `{0,2}` twice, `n=2`; empty family | `2m≥2m` but `n<2n`; at `m=1` `0<γ`, sumset count `1<2`; forces `γ≤0`, `0≥γn` | holds; `γ≤1` and all `m≤n` needed | none |
| 3.2 Mann, two sets and families | `{0}∪{1 mod 3}`; odd numbers; empty family | `2/3 = σ(A+B)` (count of non-multiples of 3, inf at `n=3`); `1` vs `0`; `min(1,0)=0=σ({0})` | holds | none |
| 3.3 order and sharpness | `h=0`; `m=1`; general `m` | `0≥1` false; `1∉0•ℕ={0}`; sum of `j≤h<m` nonzero terms `≡ j mod m`, `=m` forces `j=0`, sum `0≠m` | holds | none |
| 3.4 Mann's fundamental theorem | `A={0,1}, B={0,1,4}, n=5`; `A=B={0}` | `C∩[1,5]={1,2,4,5}`, missing `3`: `(1+1)/3=2/3 ≤ 4/5`; all-`m` minimum `3/5`; `m=1` forces `γ≤0` | holds | none |
| 4.1 `primePairCount`, uniform sieve bound | `n=4,5,6,8,10,11`; `n=0`; `n<4` or odd | `1,2,1,2,3,0`; empty product `1`; `r≤2`, product `≥1`, `N/log²N ≥ e²/4` | holds | none |
| 4.2 mean value | `a=0`; `N=0`; `a(2)=1, N=2` | `N=N`; `0=0`; `1+2=3 ≤ 2√e≈3.297` | holds | none |
| 4.3 second moment | `a(3)`; `N=5` | `(2·3−3)/1=3`, `1+3=4=(2/1)²`; `r(4)²+r(5)²=5` | holds | none |
| 4.4 `Q+Q` has positive lower density | all primes; `Q={2}`; `x=0,1` in Lean | `π(x)≥x log2/log x` for `x≥4`; `Q(x)=1` fails for every `c>0`; `c·x/log x = 0` by division by zero, harmless | holds | none |
| 4.5 dense sets of primes | odd primes without 0; primes above `y` | `h•Q` has parity of `h`; no `n∈[1,y]` is a sum, so `N₁` depends on `Q` | holds | none |
| 4.6 Schnirelmann's theorem | `n=0,1`; the set `{0,1}∪(P+P)` at `n=3`; small `n` | `n=1` not a sum, excluded by `n≥2`; `A(3)/3=1/3` (2, 3 missing); `⌊n/2⌋≤N₁` primes | holds | none |

- Downstream use: Schnirelmann's theorem on primes (`exists_card_primes_sum_eq`), 4 clauses: bound `H` → 4.6; multiset of naturals, its cardinality and sum → Mathlib `Multiset`; primality → `Nat.Prime`; range `n ≥ 2` → 4.6 Check.
- Downstream use: Mann's theorem (`min_one_schnirelmannDensity_add_le`), 3 clauses: density → Mathlib `schnirelmannDensity`; sumset → pointwise `Set` addition; `0 ∈ A`, `0 ∈ B` → hypotheses of 3.2.
- Source locators checked against the text: 6 in the layers and 4 in the References, all into Nathanson's arXiv paper version 4 (§2 pp. 2–4; Theorem 1 p. 4; Theorem 2 p. 4; Theorem 4 p. 5; NathansonDyson lines 59–250), each supporting the statement as written.
- Library declarations opened at the pin: 18 (`Mathlib/Combinatorics/Schnirelmann.lean` for the density lemmas and `add_eq_univ_of_one_le_schirelmannDensity_add_schnirelmannDensity`; `Chebyshev.pi_ge_of_four_le` in `Mathlib/NumberTheory/Chebyshev.lean`; `Set.nsmul_subset_nsmul_right`, generated from `Set.pow_subset_pow_right` in `Mathlib/Algebra/Group/Pointwise/Set/Basic.lean`, resolves with `#check`, as do the others).
- Cross-roadmap citations resolved: 1 supplier citation (table above); the three roadmaps named in the scope section exist on main and own what the text says they own.
- Dependency check: `depcheck: 38 roadmaps, 135 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap is not yet in the merge order and is placed after SieveMethodsAndPrimePatterns.
- Elaboration: `Suggested.lean` elaborates, 25 `sorry` warnings and nothing else; no section variables, so no binder can be lost. One-tactic probe: none of the 25 theorems closes with `simp`, `rfl`, `infer_instance` or `aesop`; `two_nsmul_eq_univ_of_half_le` closes from the Mathlib lemma after `two_nsmul`, and its docstring already marks it as a check.
- Duplication: no roadmap on main or open, and no Tau Ceti or Mathlib declaration at the pins, states Schnirelmann's inequality, Mann's or Dyson's theorem, or the theorems on primes.
- Automatic checks: all passed at this head.

Overlap check: read CircleMethodThreePrimes (on main and its open revision), SieveMethodsAndPrimePatterns; nothing shared (the three-primes theorem is owned by the former, the sieve bound for `r(n)` by the latter and cited from §1.6).

Source independence: 11 passages compared with 1 source (Nathanson's arXiv paper), none shared; largest share Nathanson's *Classical Bases*, 9 of 15 locators in the layers, text and table of contents not readable; contents compared with the arXiv paper (its §§2–8): independent. By the README's own locators only Layers 1 and 4 draw on the book (its Sections 7.4 and 7.5), and that order is forced by 4.5 needing 2.2 and 1.3.

Research link: The headline targets are Schnirelmann (1933), Mann (1942) and Dyson (1945); Nathanson's 2024 exposition (arXiv:2407.12253, read) places them at the origin of the Dyson transform and Kneser's theorems, and 4.5 is Nathanson (1987) as the README cites it. Rests on the README and that paper.

## Not verifiable

- Nathanson, *Additive Number Theory: The Classical Bases*, Chapter 7 (Lemma 7.5, Theorems 7.5–7.10, Lemma 7.7, the notes on p. 208, cited in 1.2, 1.3 and 4.3–4.6): the publisher's page is paywalled and no legal copy was found; the statements themselves were checked by computation and, for 1.2, 1.3 and 4.6, against the arXiv paper.
- Nathanson, *A generalization of the Goldbach-Shnirel'man theorem* (1987): the journal's page refused the request; cited by the README only through the book.
- Schnirelmann (1933), Mann (1942), Artin–Scherk (1943), Dyson (1945): listed as originals without locators; not opened.

## Source issues

- **Misprint** in Nathanson, *Additive number theory and the Dyson transform* (arXiv:2407.12253v4) at §3, definition of a Dyson triple, condition (ii), and proof of Corollary 2, printed pp. 6–7: the source says the index `ℓ` runs over `1, …, n − 1`; it should be `1, …, h − 1`, as in its equation (7); affects nothing.
- **Misprint** in Nathanson, *Additive number theory and the Dyson transform* (arXiv:2407.12253v4) at the proof of Theorem 2, printed p. 4: the source says `B(M) ≥ βm`; it should be `B(m) ≥ βm`; affects nothing.

## For the human reviewers

- **Not tested.** Nathanson's *Classical Bases* carries the largest share of the locators (9 of 15 in the layers) and could not be read: wording and arrangement were not compared with it.
- **Licence.** README line 494 names the author's own repository `sthubbar/goldbach-lean` (Apache 2.0) with Lean proofs of the same theorems; `Suggested.lean` was not compared with it, nor with the open Mathlib proposal the description mentions.

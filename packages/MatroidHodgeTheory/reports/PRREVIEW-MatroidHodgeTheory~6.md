# Review of MatroidHodgeTheory (pull request #5471 at 88ee5be)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 83 changed lines since `d39b787`. The new §3.3 and the changed sentence of §3.2 were checked in full: the free-coextension rank formulas, the Whitney pairing, the coefficient identity, the Tutte comparison and the endpoint cases were recomputed and are correct, and Adiprasito–Huh–Katz Theorem 9.9(3) supports the statement. Changes are needed for one reason: the new headline theorem, log-concavity of the independent-set numbers of every finite matroid, is statable at the pins and `Suggested.lean` does not state it. There are also one small correction and four format notes; nothing new is left for a human to decide beyond the two standing points.

## R01 (P2) — The independent-set log-concavity theorem of §3.3 is statable at the pinned Mathlib and is absent from `Suggested.lean`

§3.3 adds a headline theorem (AHK Theorem 9.9(3), the Mason–Welsh conjecture): `i_(k−1)(M)·i_(k+1)(M) ≤ i_k(M)²` for every finite matroid and every `k ≥ 1`. `Suggested.lean` is the roadmap's acceptance test and already states the sibling result `charPoly_log_concave`; without the new statement, the finished roadmap is not tested against the result this change is made for. §3.3 itself says "Existing Suggested.lean is unchanged" (line 413), and the module docstring does not name the theorem as not statable.

It is statable with one simple definition on native carriers. The following elaborates against the pinned Mathlib in the file's own context (`variable {E : Type*} [Fintype E]`), with `sorry` the only warning:

```lean
/-- Number of independent sets of size k. -/
def indepCount (M : Matroid E) (k : ℕ) : ℕ := by
  classical
  exact ((Finset.univ : Finset E).powerset.filter
    (fun I : Finset E => M.Indep (I : Set E) ∧ I.card = k)).card
theorem indepCount_log_concave (M : Matroid E) (k : ℕ) (hk : 1 ≤ k) :
    indepCount M (k - 1) * indepCount M (k + 1) ≤ indepCount M k ^ 2 := by
  sorry
```

The smallest change: add the count and the theorem (names of the author's choosing) to `Suggested.lean` with docstrings, name them in §3.3, and add the theorem to the list of stated targets in "Checks and native signatures" (line 435). The free coextension, its rank identities and the coefficient bridge can stay README targets.

## C01 — §3.3 offers "an existing free-extension carrier" as an alternative, and neither pinned library has one

In the bridge paragraph (line 354), "or compare an existing free-extension carrier if it has the required laws" reads as if a carrier might be available. At the pins there is none: Mathlib's `Mathlib/Combinatorics/Matroid` and Tau Ceti's `TauCeti/Combinatorics/Matroid` contain no free extension or coextension (searched by object: "free extension", "coextension", `freeExtension`). An implementer would look for it and find nothing. Say that no such carrier exists at the pins, so that the direct rank-function construction through MatroidOptimization §3.1 is the route; or drop the clause.

## N01 — The closing lines of §3.3 narrate the state of the submission

"its full text has not been qualified in this submission", "Existing Suggested.lean is unchanged; these new constructions and proofs remain unimplemented and UNRUN" and "not a completed native result attributed to a retrieved Lenz theorem body" (lines 407–414) describe this pull request, not the mathematics, and will be false or meaningless after it merges. A timeless form: "Source: AHK Theorem 9.9(3) and its proof, p. 60, which cites Brylawski and Lenz for the coefficient identity; the route above is self-contained."

## N02 — Missing spaces in the new source line

"Theorem9.9(3)", "p.60", "Mathematics51(2013),543–545" and "DOI10.1016/j.aam.2013.07.001" (lines 406–412) would read "Theorem 9.9(3)", "p. 60", "Mathematics 51 (2013), 543–545", "DOI 10.1016/j.aam.2013.07.001".

## N03 — The foundations table does not list what §3.3 newly consumes

§3.3 uses MatroidOptimization §3.1 and TuttePolynomialAndArrangements §§1.1 and 1.5; the table at the top (lines 12–14) names only MatroidOptimization §§4.1–4.4 and TuttePolynomialAndArrangements §§2.1–2.2. Adding the three sections to those rows would keep the table complete.

## N04 — Brylawski is cited by name only

§3.3 says AHK cites "Brylawski and Lenz" and gives Lenz's full reference but none for Brylawski. AHK's entry is Thomas Brylawski, *The broken-circuit complex*, Transactions of the American Mathematical Society 234 (1977); adding it (as a reference AHK gives, not one read here) would complete the line.

## Previous findings

- The previous review (of pull request #4869, at `5dc5fc9`) had no finding, small correction or format note open; nothing to repair.

## Supplier citations of the changed section

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.3 | MatroidOptimization §3.1 | yes, on main: "The characterization of rank functions" | yes | a function on finite sets is a matroid rank iff bounded by cardinality, monotone and submodular; exactly what the direct construction of N needs |
| 3.3 | TuttePolynomialAndArrangements §1.1 | yes, on main | yes | the rank generating function `T_M(x,y)`; at `y=1` only independent sets survive |
| 3.3 | TuttePolynomialAndArrangements §1.5 | yes, on main | yes | `T_M(2,1)` is the number of independent sets, which is `I_M(1)` |
| 3.3 | TuttePolynomialAndArrangements §2.1 | yes, on main | yes | Whitney's form `χ_M(q)=Σ_A (−1)^|A| q^(r(E)−r(A))`, the sum the pairing is done in |

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| `rk_N(X)=min(|X|,rk_M(X)+1)` for `N=(M*+p)*`, `X⊆E` | general, from dual rank `|X|−rk(M*+p)+rk((E∖X)∪p)` | `|X|−(n−r)+min(n−|X|−r+rk_M(X)+1, n−r) = min(rk_M(X)+1,|X|)` | agrees | none |
| `rk_N(X∪{p})=rk_M(X)+1` | general | `|X|+1−(n−r)+(n−|X|−r+rk_M(X)) = rk_M(X)+1` | agrees | none |
| `rk(N)=r+1`, N loopless even when M has loops | loop `e` of M; `p`; M = loop ⊕ coloop | `rk_N({e})=min(1,0+1)=1`; `rk_N({p})=0+1=1`; loop becomes parallel to `p` | agrees | none |
| M free ⇒ N free on `E⊔{p}` | M free on n elements | `rk(M*)=0`, `p` a loop of `M*+p`; `rk_N(X)=|X|`, `rk_N(X∪p)=|X|+1` | agrees | none |
| Pairing: dependent X cancels, independent X gives `(−1)^|X|(t−1)t^(r−|X|)` | general | dependent: both exponents `r−rk_M(X)`; independent: `t^(r+1−|X|)−t^(r−|X|)` | agrees | none |
| `χ_N(t)=(t−1)Σ(−1)^k i_k(M)t^(r−k)` | `U_(1,2)`; loop ⊕ coloop; empty ground set; rank 0 with n loops | `N=U_(2,3)`: `t²−3t+2=(t−1)(t−2)`; `t²−2t+1=(t−1)(t−1)`; `t−1`; `N=U_(1,n+1)`: `t−1` | agrees with `i=(1,2)`, `(1,1)`, `(1)`, `(1)` | none |
| Log-concavity `i_(k−1)i_(k+1)≤i_k²`, all `k≥1` | `1≤k<r` from §3.2 on N (rank `r+1`); `k≥r` | `k≥r`: `i_(k+1)=0`, left side 0 | agrees; §3.2's range `1≤k<r` is exactly what is needed | none |
| `T_M(x,1)=Σ i_k (x−1)^(r−k)`, `I_M(1)=T_M(2,1)` | `U_(2,4)` | `(x−1)²+4(x−1)+6 = x²+2x+3 = T(x,1)` from `x²+2x+y²+2y`; `T(2,1)=11=1+4+6` | agrees | none |
| Control `U_(r,n)`: `i_k=C(n,k)`, `0≤k≤r` | `U_(2,3)` against the README's own `U_(3,4)` check | `N=U_(3,4)`, `μ=(1,3,3)=(C(3,0),C(3,1),C(3,2))` | agrees with the Check at line 421 | none |
| Changed sentence of §3.2 (independent-set result is downstream via §3.3) | dependency direction | §3.3 needs §3.2; §3.2 needs nothing of §3.3 | agrees | none |
| Headline in Lean (R01) | scratch statement elaborated at the pins | `∀ {E} [Fintype E] (M : Matroid E) (k : ℕ), 1 ≤ k → indepCount M (k−1) * indepCount M (k+1) ≤ indepCount M k ^ 2` | statable; absent | R01 |

- Source locators checked against the text: 1 in AHK arXiv v2, Theorem 9.9(3) and the third paragraph of its proof, printed p. 60 (AHK lines 2692–2707): the statement is for an arbitrary matroid, and the proof cites Brylawski [Bry77] and Lenz [Len12] for the coefficient identity with "another matroid". Lenz's bibliographic data (volume 51, 2013, pp. 543–545, the DOI) agree with AHK's bibliography (AHK line 2788) and with the publisher's Crossref record.
- Seeded sample: only 3.3 and the last sentence of 3.2 fall in changed text; 1.1–3.1 are untouched and unaffected.
- Library: Mathlib `Mathlib/Combinatorics/Matroid` and Tau Ceti `TauCeti/Combinatorics/Matroid` searched for a free extension or coextension and for independent-set counts by size: none. `Matroid.Indep` and `Matroid.dual` are used as the statement needs them.
- Cross-roadmap citations resolved: 4 (table above), all on main.
- Duplication: no roadmap on main or open pull request states independent-set log-concavity, the free coextension or the `T_M(x,1)` expansion; TuttePolynomialAndArrangements §1.5 owns `T_M(2,1)` and is cited for it.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `TauCetiRoadmap/MatroidHodgeTheory/Suggested.lean` elaborates with six `sorry` warnings and nothing else; it is unchanged from the merge base. No `set_option`, no sorry'd data. Automatic checks: all passed; no file outside the folder changes.
- Record: no layer or item of the README at the merge base is removed or retitled; §3.3 is a new id. Pull request text: title and description agree with this head (README-only revision of a roadmap on main, one section added).

Overlap check: read MatroidZetaFunctions, MatroidOptimization, TuttePolynomialAndArrangements (main), MatroidKazhdanLusztigPolynomials and MatroidIntersectionCohomology (open); nothing shared with the change: rank-function characterization is MatroidOptimization §3.1, the Tutte and Whitney polynomials TuttePolynomialAndArrangements §§1.1, 1.5, 2.1, and the free coextension and independent-set numbers have no other owner.

Source independence: changed passages only; 6 passages of §3.3 compared with 1 source (AHK Theorem 9.9 and its proof), none shared (AHK gives the bridge in one sentence, the README's route is its own); largest share AHK, every theorem locator of the README; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The headline targets are the main theorems of Adiprasito–Huh–Katz (2018): Hard Lefschetz and Hodge–Riemann for matroid Chow rings, the Heron–Rota–Welsh log-concavity (Theorem 9.9(1)–(2)) and, with this change, the Mason–Welsh log-concavity of independent-set numbers (Theorem 9.9(3)). Rests on the README's source section and the arXiv v2 text read.

## Not verifiable

- Lenz's paper and Brylawski's paper: not read (the README cites AHK for the statement and says it does not rely on Lenz's text); whether their construction is the free coextension used here was not checked. The route was verified by computation instead.
- The description's statements about an external cross-review and the hosted build run: no record of them is in the repository.

## Source issues

- none

## For the human reviewers

- Scope/arrangement: the roadmap rests on one source, AHK (arXiv:1511.02888v2); §3.3 adds its Theorem 9.9(3) with a proof route the README writes out itself. Standing point from the earlier review.
- Credit: the README's last section credits "Original drafting assistance: **sol 6.1**" (`TauCetiRoadmap/MatroidHodgeTheory/README.md` line 454); whether such a credit belongs in a roadmap is a project decision.

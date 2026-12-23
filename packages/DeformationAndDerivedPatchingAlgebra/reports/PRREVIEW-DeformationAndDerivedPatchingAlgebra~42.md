# Review of DeformationAndDerivedPatchingAlgebra (pull request #8265 at 7d47d0b)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 21 changed lines since `cf28db7`. The change adds one section as a supplier addition, §7.11 (the length test for freeness, with its local and algebra forms). I recomputed its three statements, its route and its six Checks on the instances in the table, opened the eight Mathlib declarations its needs line names at the pin, and checked that neither Mathlib nor Tau Ceti nor another roadmap already states it. Nothing in it is false, and it is placed and numbered by the rule. Accepted, with two small corrections and one format note (none blocking); nothing is left for a human to decide.

## C01 — The finite case of the algebra form is already in Tau Ceti, and the section does not name it

An implementer of the algebra form, and the consumer that uses it for finite-dimensional modules, would not see that this case is already proved. Tau Ceti's `TauCeti.finrank_eq_length_mul_finrank_residueField` (`TauCeti/RingTheory/Length.lean`) gives `dim_k M = length_B(M)·[κ(B):k]` for a local `k`-algebra `B`, read through `toNat` and `finrank`. With `k→A/m` bijective, this is the statement that "the length of a finite-dimensional module is its dimension, and `length_A(A)=dim_k(A)`". The `ℕ∪{∞}` form for every module, which the fifth Check guards, is not in the library, so the section stays. Would you name the Tau Ceti theorem in the route of the algebra form, or on the needs line, as its finite case?

## C02 — #3027 also changes this README, its head conflicts with this one there, and the description gives no order

The conflict does not involve §7.11. A three-way merge over `main` of this head's README and #3027's README goes through without conflict. #3027 changes nothing in Layer 7, and its text is older than `main` (for example, it lacks §§4.8–4.9). One sentence in the description would settle it, for example: "#3027 also changes this README; it is rebased on `main` after this pull request, and it does not touch the end of Layer 7."

## N01 — Untouched text: §2.5's needs line (line 433) cites the SchemeAndStackFoundations §§4.3–4.4 "contracts above", but the supplier contracts are below

The previous review raised this already. "below" would be accurate. It goes in a separate pull request, because a supplier addition changes no old line.

## Previous findings

The previous review (of pull request #6704, at `2e1b24c`) had no finding.
- C01 (Mathlib commit `1b1ccf4`): repaired on `main`. The README now says "At Mathlib `9a422c5b…`" (From Mathlib), and `Suggested.lean` line 31 says "Mathlib 9a422c5b…", which is the pin.
- N01 (lettered §3.12a): not repaired, and it should no longer be. §3.12a is now on `main`, and a published id keeps its number.
- N02 (§2.5 "contracts above"): not repaired. It is untouched text, carried as N01 above.
- N03 (#3027 also adds a §3.12a): #3027's head still carries §3.12a with its older route. That is part of C02.
- The question on Fulton, Appendix A, is about untouched text and stays open.

## Verified sound

| Statement | Instances tried | Computed left side | Computed right side | Result |
|---|---|---|---|---|
| §7.11 bound and equality case | `A=k[ε]/ε²`, `M=k`, `n=1` | `length M=1`; kernel `(ε)`, length 1 | `1·2=2`; family not a basis | `1<2`, holds |
| same | `A=ℤ/9`, `M=ℤ/9×ℤ/3`, `n=2` | length 3; kernel `0×3ℤ/9`, length 1 | `2·2=4` | `3<4`, kernel `4−3=1`, holds |
| same, equality | `A=ℤ/9`, `M=(ℤ/9)²`, standard pair | length 4, kernel 0 | `4`; basis | holds |
| same, redundant family | `A=ℤ/9`, `M=A²`, three generators `e₁,e₂,e₁+e₂` | length 4, kernel length 2 | `3·2=6`; dependent | `4<6`, holds |
| same, repeated generator | `M=A`, family `(1,1)` | `length A` | `2·length A`; equal iff `A=0` | dependent unless `A=0`, where it is a basis: holds |
| same, `n=0`; zero ring | `M=0`; `A=0` | 0; 0 | `0`; `0`; empty family / every family a basis | holds |
| finite length needed (Check 3) | `A=ℤ`, `M=ℤ×ℤ/2` | `⊤` | `2·⊤=⊤` | equality without a basis; hypothesis needed, Check true |
| local form | `A=k[ε]/ε²`, `M=A×k` | `ρ=dim(k×k)=2`, length 3 | `2·2=4`; not free | holds |
| local form, `p=2` | `A=ℤ/4`, `M=ℤ/2`; `M=(ℤ/4)³` | `ρ=1`, length 1; `ρ=3`, length 6 | `2`, not free; `6`, free of rank 3 | holds |
| local form, lifts | `A=M=ℤ/9`, elements 4 and 3 | class of 4 is 1, a residue basis; 4 is a unit | 3 has class 0, not a lift of a basis | 4 is a basis: holds |
| algebra form | `A=k[ε]/ε²`, `M=A` and `M=k` | lengths 2 and 1 | dimensions 2 and 1 | holds |
| algebra form, inseparable residue model | `A=𝔽_p[x]/(x^p)`, `M=A` | length `p` (chain `(x^i)`) | `dim=p` | holds |
| residue degree needed (Check 4) | `𝔽₄` over `𝔽₂` | `length_𝔽₄(𝔽₄)=1` | `dim_𝔽₂=2` | hypothesis excluded; Check true |
| `ℕ∪{∞}` reading (Check 5) | `A=k`, `M=k^(ℕ)` | `length=⊤` | `rank=ℵ₀`, `toENat=⊤`; `finrank=0` | holds; `finrank` would be wrong |
| route: a map from a field is local | `k→A`, `A≠0`; `k→0` | `a≠0` is a unit in `k` | in the zero ring `0` is a unit, so the map is not local | "nonzero" needed and present (local rings are nonzero) |
| route: restriction of scalars | `IsLocalRing.length_restrictScalars k A M` | `length_k M` | `length_A M·length_k(A/m)=length_A M·1` | matches the route |
| consumer use, RankTestsAndBlockApproximationPartII 2.3(a) | `A_(2,2)=k[x,t]/(x²,t²)`, `J=A_(2,2)`, `r=1` | `dim J=4`, `dim J/𝔪J=1` | `mB·1=4`: free of rank 1 | the local form and the algebra form cover the use |
| consumer use, RankTestsAndBlockApproximationPartII 2.5 | `J=A_(4,4)` over `A_(2,2)` through `x²,t²`, `dim V=4` | `length J=dim J=16` | `4·length A_(2,2)=4·4` | equality, so a basis: the first statement covers it |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.11 | Mathlib `Module.length_eq_add_of_exact` | yes, `Mathlib/RingTheory/Length.lean` | yes | additivity on `0→K→A^n→M→0`, lengths in `ℕ∞` |
| §7.11 | Mathlib `Module.length_pi` | yes, same file | yes | `length(ι→M)=card ι·length M` |
| §7.11 | Mathlib `Module.length_eq_zero_iff` | yes, same file | yes | length 0 iff subsingleton |
| §7.11 | Mathlib `Module.length_of_free_of_finite` | yes, same file | yes | needs `StrongRankCondition`, which holds for nonzero commutative rings |
| §7.11 | Mathlib `IsLocalRing.map_mkQ_eq_top` | yes, `Mathlib/RingTheory/LocalRing/Module.lean`, namespace `IsLocalRing` | yes | Nakayama for finite `M` |
| §7.11 | Mathlib `IsLocalRing.length_restrictScalars` | yes, `Mathlib/RingTheory/LocalRing/Length.lean` | yes | needs a local map `k→A`, which holds |
| §7.11 | Mathlib `Module.length_eq_rank`, `Module.length_eq_finrank` | yes, `Mathlib/RingTheory/Length.lean` | yes | over a division ring |

§7.11 cites no other roadmap. The change adds no line to this roadmap's lists.

- Locators: §7.11 has no source line, and its route is derived in full from the Mathlib declarations on its needs line. Of the 15 seeded targets, only §7.11 is in changed text, and it carries no locator. The README flags no locator as unverified. I read Stacks Lemmas 10.52.3 (tag 00IV) and 10.52.12 (tag 02M0) at their tags for the scope check.
- Library declarations opened at the pins: the eight above; Tau Ceti `TauCeti.finrank_eq_length_mul_finrank_residueField` (C01), `Module.length_eq_rank_mul_length_of_free` and `TauCeti/RingTheory/Length/Free.lean` (not the criterion). A probe file stated the three forms of §7.11 against `import Mathlib`, and `exact?` closed none of them.
- Duplication: no roadmap on `main` or in an open pull request states the length criterion (searched by the bound, by "free exactly when … length" and by the Mathlib names); §7.5's freeness criteria (flat implies free over a nilpotent maximal ideal; Kaplansky) are different statements.
- Record against `main`: 0 headings removed and 1 added (§7.11, the next free id after §7.10, at the end of Layer 7, before its Examples); 0 layers removed or retitled; 0 old lines changed; 0 Lean declarations removed, added or restated. Line 1285's "Boxer–Calegari–Gee–Pilloni, §7.11" names that source's section, so it gives no reason to skip the id.
- Dependency check: `depcheck: 96 roadmaps, 417 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against cf28db735f91 (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed. Elaboration of the unchanged `Suggested.lean`: 18 `sorry` warnings and nothing else.
- Pull-request text against this head: "Supplier additions: `TauCetiRoadmap/DeformationAndDerivedPatchingAlgebra` … new sections at the end of a layer … nothing else in those folders changes" agrees with the head (one section, README only). "Freeness of corners reuses the length test of DeformationAndDerivedPatchingAlgebra" also agrees. Files changed outside this folder are all in folders this pull request owns.
- Overlaps: no cited id is dropped by an open pull request, none is defined only by a revision, and no other pull request adds an id here; #3027 is C02.
- Filed text: none found.

Overlap check: read LocalGaloisDeformationRings, DirectSummandsAndBigCohenMacaulay and DeformationAndDerivedPatchingAlgebraPartII (on `main`), and ArithmeticGaloisDuality, IntegralClosureOfIdealsAndReductionsPartII, ReducibilityIdealsAndUltrafilterPatching and PadicFamilies (open); also ZeroDimensionalIdeals, the other supplier of this pull request. Nothing is shared: none states a length criterion for freeness, and the consumer's §7.11 citation matches this section's statement clause by clause.

Source independence: 4 passages compared (§7.11's statement, its local and algebra forms, its route, its Checks) with 2 sources (Stacks §10.52, Lemmas 10.52.3 and 10.52.12; the docstrings of Mathlib's `RingTheory/Length` and `LocalRing/Length`), changed passages only; none shared beyond forced phrases ("length is additive"); §7.11 cites no source, so there is no largest share. The arrangement was not compared, since no layer was added, removed or reordered.

Research link: the roadmap is the commutative algebra of Taylor–Wiles–Kisin patching (Calegari–Geraghty 2018; Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin 2016, in its references). §7.11 is the finite-length count behind freeness of finite-level modules (Stacks 00IV with Nakayama), used by RankTestsAndBlockApproximationPartII §§2.3 and 2.5. This rests on the README's Summary and references.

Scope: mainstream mathematics — headlines rest on Schlessinger, Trans. AMS 130 (1968); Kisin, Ann. of Math. 170 (2009); Calegari–Geraghty, Invent. Math. 211 (2018) (venues as the README's references give them). The added §7.11 is the classical finite-length freeness criterion, from Stacks Lemmas 10.52.3 and 10.52.12, read at tags 00IV and 02M0; nothing of the author's own.

## Filed text

Filed text: none found.

## Not verifiable

- No single refereed statement of the combined criterion was located: Stacks §10.52 states its ingredients (additivity and the residue-degree length formula), not the criterion itself, and Gee's patching notes (arXiv:2202.05818v2) do not state it. The route derives it in full from Mathlib, so nothing rests on the missing locator.

## Source issues

- none

## For the human reviewers

- none

# Review of DeformationAndDerivedPatchingAlgebra (pull request #8265 at 0391487)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 21 changed lines since `cf28db7`. The change is one added section, §7.11 (the length test for freeness, with its local and algebra forms), a supplier addition for RankTestsAndBlockApproximationPartII; this folder is unchanged since the head the previous review read. I recomputed the three statements, the route and the six Checks on the instances in the table, opened the eight Mathlib declarations of its needs line at the pin, and confirmed that no roadmap, Mathlib or Tau Ceti already states the criterion. Nothing in it is false and it is placed and numbered by the rule. Accepted, with one small correction and one format note, neither blocking; nothing is left for a human to decide.

## C01 — The finite case of the algebra form is already in Tau Ceti, and the section does not name it

An implementer of the algebra form, and the consumer that uses it only for finite-dimensional modules, would not learn from §7.11 that this case is proved. Tau Ceti's `TauCeti.finrank_eq_length_mul_finrank_residueField` (`TauCeti/RingTheory/Length.lean`) gives `dim_k M = length_B(M)·[κ(B):k]` for a local `k`-algebra `B`, read through `toNat` and `finrank`; with `k→A/m` bijective that is "length is dimension" for modules of finite length, and `length_A(A)=dim_k(A)`. The `ℕ∪{∞}` form for every module, which the fifth Check guards, is not in the library, so the section stays as it is. Would you name the Tau Ceti theorem in the route of the algebra form, or on the needs line, as its finite case?

## N01 — Untouched text: §2.5's needs line (README line 433) cites the SchemeAndStackFoundations §§4.3–4.4 "contracts above", but the supplier contracts stand below the layers

"below" would be accurate. It belongs in a separate pull request, since a supplier addition changes no old line.

## Previous findings

The previous review (at `7d47d0b`) had no finding. Its C01 (the Tau Ceti finite case) is not repaired and is C01 above. Its C02 (no stated order against #3027) is settled: the description's shared-folders paragraph now names #3027 for this folder and says the second to merge is rebased onto the first; a three-way merge of #3027's README with this head's over `main` still goes through cleanly, and #3027 does not touch Layer 7's end. Its N01 is untouched text and is N01 above.

## Verified sound

| Statement | Instances tried | Computed left side | Computed right side | Result |
|---|---|---|---|---|
| §7.11 bound and equality case | `A=k[ε]/ε²`, `M=k`, `n=1` | `length M=1`; kernel `(ε)`, length 1 | `1·2=2`; family not a basis | `1<2`, holds |
| same | `A=ℤ/9`, `M=ℤ/9×ℤ/3`, `n=2` | length 3; kernel `0×3ℤ/9`, length 1 | `2·2=4` | `3<4`, `4−3=1`, holds |
| same, equality | `A=ℤ/9`, `M=(ℤ/9)²`, standard pair | length 4, kernel 0 | 4; a basis | holds |
| same, redundant family | `A=ℤ/9`, `M=A²`, `e₁,e₂,e₁+e₂` | length 4, kernel length 2 | `3·2=6`; dependent | `4<6`, holds |
| same, repeated generator | `M=A`, family `(1,1)` | `length A` | `2·length A`; equal iff `A=0` | dependent unless `A=0`, where it is a basis: holds |
| same, `n=0`; zero ring | `M=0`; `A=0` | 0; 0 | 0; 0; empty family, every family a basis | holds (Check 6 true) |
| finite length needed (Check 3) | `A=ℤ`, `M=ℤ×ℤ/2` | `∞` | `2·∞=∞` | equality without a basis: hypothesis needed, Check true |
| local form | `A=k[ε]/ε²`, `M=A×k` | `ρ=2`, length 3 | `2·2=4`; not free | holds |
| local form, `p=2` | `A=ℤ/4`, `M=ℤ/2`; `M=(ℤ/4)³` | `ρ=1`, length 1; `ρ=3`, length 6 | 2, not free; 6, free of rank 3 | holds |
| local form, `ρ=0` | `M=0` over any local `A` | length 0 | `0·length A=0`; free of rank 0 | holds |
| local form, lifts | `A=M=ℤ/9`, elements 4 and 3 | class of 4 is 1, a residue basis; 4 a unit | 3 has class 0, not a lift | 4 is a basis: holds |
| algebra form | `A=k[ε]/ε²`, `M=A`, `M=k` | lengths 2, 1 | dimensions 2, 1 | holds |
| algebra form, char `p` | `A=𝔽_p[x]/(x^p)`, `M=A` | length `p` (chain `(x^i)`) | `dim=p` | holds |
| residue degree needed (Check 4) | `𝔽₄` over `𝔽₂` | `length_𝔽₄(𝔽₄)=1` | `dim_𝔽₂=2` | hypothesis needed; Check true |
| `ℕ∪{∞}` reading (Check 5) | `A=k`, `M=k^(ℕ)` | `length=∞` | rank `ℵ₀`, in `ℕ∪{∞}` it is `∞`; `finrank=0` | holds; the natural-number reading would fail |
| route: field map is local | `k→A`, `A≠0`; `k→0` | nonzero `a∈k` is a unit | into the zero ring 0 maps to a unit | "nonzero" needed and present (local rings are nonzero) |
| route: restriction of scalars | `IsLocalRing.length_restrictScalars` for `k→A` | `length_k M` | `length_A M·length_k(A/m)=length_A M·1` | matches the route |
| consumer use, RankTestsAndBlockApproximationPartII 2.3(a) | `A_(2,2)=k[x,t]/(x²,t²)`, `J=A_(2,2)`, `r=1` | `dim J=4`, `dim J/𝔪J=1` | `mB·1=4` | free of rank 1; local and algebra forms cover the use |
| consumer use, RankTestsAndBlockApproximationPartII 2.5 | `J=A_(4,4)` over `A_(2,2)` via `x²,t²`, `dim V=4` | `length J=dim J=16` | `4·length A_(2,2)=16` | equality, so a basis: first statement covers it |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.11 | Mathlib `Module.length_eq_add_of_exact` | yes, `Mathlib/RingTheory/Length.lean` | yes | additivity on `0→K→A^n→M→0` |
| §7.11 | Mathlib `Module.length_pi` | yes, same file | yes | `length(A^n)=n·length A` |
| §7.11 | Mathlib `Module.length_eq_zero_iff` | yes, same file | yes | length 0 iff the module is trivial |
| §7.11 | Mathlib `Module.length_of_free_of_finite` | yes, same file | yes | free of finite rank |
| §7.11 | Mathlib `IsLocalRing.map_mkQ_eq_top` | yes, `Mathlib/RingTheory/LocalRing/Module.lean` | yes | Nakayama for finite `M` |
| §7.11 | Mathlib `IsLocalRing.length_restrictScalars` | yes, `Mathlib/RingTheory/LocalRing/Length.lean` | yes | needs the local map `k→A` |
| §7.11 | Mathlib `Module.length_eq_rank`, `Module.length_eq_finrank` | yes, `Mathlib/RingTheory/Length.lean` | yes | over a field |

§7.11 cites no other roadmap. The change adds no line to this roadmap's lists.

- Locators: §7.11 has no source line; its route is derived in full from the eight Mathlib declarations of its needs line. Of the 15 seeded targets none lies in changed or affected text; the README flags no locator as unverified.
- Library declarations opened at the pins: the eight above (all present under those names) and Tau Ceti `TauCeti.finrank_eq_length_mul_finrank_residueField` (C01).
- Duplication: no roadmap on `main` or at an open head states the length criterion; §7.5's freeness criteria are different statements. The consumer cites §7.11 at its README lines 188, 195, 242, 247, 260, 823 and under its supplier contracts, each for the first statement, the local form or the algebra form as stated here.
- Record against `main`: 0 headings removed, 1 added (§7.11, the next free id after §7.10, at the end of Layer 7 before its Examples); 0 layers removed or retitled; 0 old lines changed; 0 Lean declarations changed. The folder is identical at `7d47d0b` and at this head.
- Dependency check: `depcheck: 143 roadmaps, 713 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against cf28db735f91 (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed. Elaboration of the unchanged `Suggested.lean`: 18 `sorry` warnings and nothing else.
- Pull-request text against this head: "Supplier additions: `TauCetiRoadmap/DeformationAndDerivedPatchingAlgebra` … new sections at the end of a layer … nothing else in those folders changes" and "Freeness of corners reuses the length test of DeformationAndDerivedPatchingAlgebra" agree with the head. No file changes outside the pull request's three folders. This head merges cleanly with `main`, which since the merge base changed only the folder's progress and status files.
- Overlaps: no cited id is dropped by an open pull request, none is defined only by a revision, no other pull request adds an id here; #6810 merges cleanly; #3027 as under Previous findings.
- Filed text: none found.

Overlap check: read DirectSummandsAndBigCohenMacaulay, HilbertModularVarietiesAndShimuraCurvesPartII, CompletedCohomologyPartII (on `main`), GL2ModularityLifting, LocalGaloisDeformationRings, and ZeroDimensionalIdeals (the other supplier of this pull request); nothing shared: none states a length criterion for freeness.

Source independence: 4 passages compared (§7.11's statement, its local and algebra forms, its route, its Checks) with 2 sources (Stacks §10.52, Lemmas 10.52.3 and 10.52.12; the docstrings of Mathlib's length files), changed passages only; none shared beyond forced phrases; §7.11 cites no source, so there is no largest share. Arrangement not compared: no layer added, removed or reordered.

Research link: the roadmap is the commutative algebra of Taylor–Wiles–Kisin patching (Calegari–Geraghty 2018; Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin 2016, in its references). §7.11 is the finite-length count behind freeness of finite-level modules, used by RankTestsAndBlockApproximationPartII §§2.3 and 2.5. Rests on the README's Summary and references.

Scope: mainstream mathematics — headlines rest on Schlessinger, Trans. AMS 130 (1968); Kisin, Ann. of Math. 170 (2009); Calegari–Geraghty, Invent. Math. 211 (2018) (venues as the README's references give them). The added §7.11 is the classical finite-length freeness criterion, from Stacks Lemmas 10.52.3 and 10.52.12, read at tags 00IV and 02M0; nothing of the author's own.

## Filed text

Filed text: none found.

## Not verifiable

- No single refereed statement of the combined criterion was located: Stacks §10.52 states its ingredients (additivity, the residue-degree length formula), not the criterion itself. The route derives it in full from Mathlib, so nothing rests on the missing locator.

## Source issues

- none

## For the human reviewers

- none

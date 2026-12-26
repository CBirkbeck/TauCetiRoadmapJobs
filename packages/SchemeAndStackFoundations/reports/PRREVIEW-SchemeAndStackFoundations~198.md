# Review of SchemeAndStackFoundations (pull request #7916 at 2334ce6)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 64 changed lines since `ef0d3d9`. The change is one supplier addition, §1.34 (Galois gerbs with smooth kernel in positive characteristic) at the end of Layer 1, with two reference entries; KottwitzGerbsAndGlobalIsocrystals §8.1 cites it. I recomputed the definition, its four statements and its five Checks, read both sources at the cited locators, and opened the library names at the pins. Everything holds and there is no finding. Accepted with three small corrections, none blocking: two other open pull requests insert a §1.33 at the same place, so the texts conflict; the Flicker–Scheiderer–Sujatha locators stand in the new section alone; the roadmap's own lists do not record the new consumer or the two Tau Ceti declarations. Nothing is left for a human to decide.

## C01 — Two other open pull requests insert a section after §1.32 too, and their heads conflict with this one

#6898 adds "§1.33 Good moduli spaces" and #7182 adds "§1.33 Tensor products of quasi-coherent modules on stacks", both directly after §1.32, where this pull request puts §1.34. A trial merge of this head with the head of #6898 stops with a content conflict in `TauCetiRoadmap/SchemeAndStackFoundations/README.md`; the same is reported for #7182. The ids do not collide (this one took 1.34), so no citation of §1.34 has to move: whichever pull request merges later is rebased and keeps both sections, each under its id. The description does not say this; one sentence there naming the two pull requests and that the later one rebases would do.

## C02 — The Flicker–Scheiderer–Sujatha locators are given in §1.34 alone

§1.34 (lines 4614–4616) cites Flicker–Scheiderer–Sujatha 1998, §§1.1–1.4, §1.7 (iii) and §§1.18–1.19. Neither this README before the change nor the README of KottwitzGerbsAndGlobalIsocrystals gives these locators; the consumer cites only Kottwitz 2014, §§2.1–2.3, pp. 7–8, which does cover the second half of the citation. A section added to a supplier is meant to cite locators one of the two READMEs already carries.

I read the arXiv version at each place and the locators are right: (1.1)–(1.4), printed pp. 4–5, define semilinear automorphisms of a smooth group over `k^s` and their action on points and on the coordinate ring; (1.7)(iii), p. 6, is the open-stabilizer condition on the coordinate ring for linear groups in every characteristic; (1.18)–(1.19), p. 9, are the topological extensions of `Gal(k^s/k)` by the discrete group of `k^s`-points. So nothing in §1.34 is unsupported. The smallest change is a reference entry for the paper, with these locators, in the consumer's README, where its §8.1 uses §1.34.

## C03 — The roadmap's lists do not record the new consumer or the two Tau Ceti declarations §1.34 needs

`## Downstream consumers` has no sentence for KottwitzGerbsAndGlobalIsocrystals, which cites §§1.24, 1.25, 1.34, 2.11 and 2.16 (its §§1.1–1.2, 2.1–2.2 and 8.1), and `## Exact supplier contracts` does not name `TauCeti.smoothCommHopfAlgProperty` and `TauCeti.smoothCommHopfAlgProperty_of_charZero`, which occur in §1.34 only. A reader of those lists therefore does not learn who uses §1.34 or what it takes from the library. A new paragraph at the end of the consumers ("KottwitzGerbsAndGlobalIsocrystals §§1.2 and 8.1 use the Galois gerbs of §§1.25 and 1.34 …") and a line under the Tau Ceti contracts would record both, without touching an old line.

## Previous findings

The previous AI review of this folder read another pull request (#9165, §0.32) and raised no finding; its §0.32 is not at this head. Its C01 (an id shared with other open pull requests) has a counterpart here in C01, for the place after §1.32 and not for an id.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.34 definition of `GaloisGerb` (three conditions) | `k' = k`; `k'/k` finite; kernel `𝔾_m`, `𝔾_a`, `μ_n`, `μ_p` | `k' = k`: `E = H(k)` acting by inner automorphisms; finite: kernel open in `E`, `E` discrete, chart on `U = 1` with trivial stabilizer condition | determines the object | none |
| 1.34 "smoothness replaces characteristic zero" | char 0 against `TauCeti.smoothCommHopfAlgProperty_of_charZero` | declaration: `[Field k] [CharZero k]`, `[Algebra.FiniteType k H]` gives `Algebra.Smooth k H`; so §1.25's kernels are the smooth ones | true | none |
| 1.34 `neutral` | `H₀` smooth over `k`, `k'/k` infinite | each point of `H₀(k')` lies over a finite subextension, stabilizer open, so `H₀(k') ⋊ Γ` is a topological group with discrete kernel; chart `U = Γ`; tensors finite sums, stabilizers open | holds | none |
| 1.34 `splitting_field_extension` | `(h, 1)` with `h ∈ H(k')` | acts on `O(H) ⊗ k''` by `Int(h) ⊗ 1`; as element of `H(k'')` by `Int(h)`: equal, so `(h⁻¹, (h,1))` acts trivially and the push-out acts; `H ⊗ k''` smooth | holds | none |
| Check 1 (`μ_n`) | `n = pm`; `p ∤ n` | `x^n − 1 = (x^m − 1)^p`, nilpotent `x^m − 1 ≠ 0`; for `p ∤ n` derivative `n x^(n−1)` is a unit mod `x^n − 1`, étale | true, both directions | none |
| Check 2 (`μ_p`) | `k^s` | `x^p = 1` iff `(x − 1)^p = 0` iff `x = 1`: `μ_p(k^s) = 1`, only extension is `Γ` | true | none |
| Check 3 (`𝔽_{q²}((t))/𝔽_q((t))`, `𝔾_m`) | `(xj)²` | `x·(j x j⁻¹)·j² = x x̄ t`; `v(x x̄) = 2v(x)` even, `v(t) = 1`, so `≠ 1`; `t` fixed by the involution, `j²` acts trivially on `k'[x^{±1}]`; also for `q` even | true: gerb, not neutral | none |
| Check 4 (`𝔾_a`, finite `k'/k`) | semilinear Hopf automorphisms of `k'[x]` | primitive elements `Σ a_i x^(p^i)`, invertible only `c x`; `c_{στ} = c_σ σ(c_τ)`; `c_σ = b/σ(b)`, `y = bx` fixed; `H²(Γ, k') = 0` (normal basis) | true | none |
| Check 5 (`k' = k`) | `Γ = 1` | `E = H(k)`, discrete, action inner | true | none |
| consumer use, KottwitzGerbsAndGlobalIsocrystals §8.1 | `K/F` finite, `X` finitely generated without `p`-torsion | `D_X ⊗ K` smooth of multiplicative type; §1.34 for finite `k'/k` is an abstract extension with an action on `K[X]`, kernel acting trivially: Kottwitz's (2.1) | covered | none |
| sampled target 1.1 etc. (fifteen seeded targets) | — | all fifteen lie in text the change neither edits nor cites nor contradicts; §1.34 rests on §§1.24–1.25 only | not re-read in a review of the change | none |

Supplier citations of the changed section. §1.34 cites no other roadmap; its own sections and library names are:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.34 | §1.24 (own) | yes | yes: `SemilinearAut`, linear algebraic groups, continuous semilinear actions, for any Galois `k'/k` with no characteristic hypothesis | |
| 1.34 | §1.25 (own) | yes | yes: `TopologicalExtension`, `LocalSplitChart`, morphisms, conjugacy, `splitting_field_extension`; only `GaloisGerb` itself assumes characteristic zero there | |
| 1.34 | Tau Ceti `TauCeti.smoothCommHopfAlgProperty`, `TauCeti.smoothCommHopfAlgProperty_of_charZero` | yes (`TauCeti/Algebra/AlgebraicGroup/Smooth/CommHopfAlgCat.lean`, `…/Smooth/CharZero.lean`) | yes: `Algebra.Smooth R H` as an object property; Cartier's theorem for finite type over a field of characteristic zero | |
| 1.34 | Mathlib `GroupExtension`, `krullTopology`, `Algebra.Smooth` | yes (`GroupTheory/GroupExtension/Defs.lean`, `FieldTheory/KrullTopology.lean`, `RingTheory/Smooth/Basic.lean`) | yes | |

- Placement and form: §1.34 follows §1.32 and precedes Layer 1's Examples; main has no §1.33 or §1.34, and 1.33 is the id two other open pull requests take (C01). No old line changes; the four added list lines are two reference entries, each true (titles, arXiv ids and the note on numbering agree with the texts read) and each for a source §1.34 cites. No statement, instruction or gap in them. No record line on the new section; no Lean declaration added (§1.25 is specified in the README only, and §1.34 says the same of itself).
- Source locators checked against the text: 6 (Flicker–Scheiderer–Sujatha (1.1)–(1.4), (1.7)(iii), (1.18)–(1.19); Kottwitz 2014 §§2.1, 2.2, 2.3 at printed pp. 7–8). Each supports what it is cited for; Kottwitz's linear algebraic groups are smooth by his §2.3, his `K/F` finite and band of multiplicative type by §2.1.
- Library declarations opened at the pins: 5, in 5 files (table above).
- Duplication: a search of the roadmaps on main and at the open heads for Galois gerbs finds them in SchemeAndStackFoundations §1.25 and in this pull request's new roadmap only; the pinned Tau Ceti has no Galois gerb. The positive-characteristic notion has no other owner.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 164 roadmaps, 911 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against ef0d3d9e98b3 (CYCLE, UNRESOLVED and HELD block)`. No fingerprint of an existing unit changes; no gap introduced.
- Elaboration: `lake env lean` on `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` gives 66 `declaration uses sorry` warnings and no error. The file is unchanged since the merge base, so no signature was compared anew and the one-tactic probe was not repeated.
- Pull request's text: its sentences on this folder hold at this head (one section and two references added; existing sections keep text and identifiers; §1.25 is characteristic zero only; the sources of §1.34). The record at the merge base is kept: 0 lines removed, no layer or item changed. Nothing changes outside the two folders.
- Downstream use: the notion of a Galois gerb for a finite Galois extension in characteristic `p` with smooth kernel of multiplicative type (KottwitzGerbsAndGlobalIsocrystals §8.1), 4 clauses: finite Galois `K/F` → §1.34 (any Galois `k'/k`); smooth kernel `D_X ⊗ K` → §1.34 with §1.24; abstract extension → §1.34's finite case; semilinear action on `K[X]` → §1.34, second condition.
- Filed text: none found.

Overlap check: read the scope of PurityForFlatCohomology, VirtualFundamentalClassPartII and EtaleCohomologyFoundations; nothing shared with §1.34. KottwitzGerbsAndGlobalIsocrystals owns gerbs from factor sets with a band of multiplicative type and cites §§1.25 and 1.34 for the general notion; its scope says it does not own gerbs with nonabelian kernel.

Source independence: changed passages only. 6 passages compared (the three conditions, the paragraph on smoothness, `neutral`, `splitting_field_extension`, Check 3, Check 4) with 2 sources (Flicker–Scheiderer–Sujatha §1; Kottwitz 2014 §2); none shared: the section states its conditions on the coordinate ring where the first source works with cocycles and kernels, and no run of more than four words agrees. Largest share in the changed text: Flicker–Scheiderer–Sujatha, 3 of 4 locators. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: per the README's Summary this roadmap is the general algebraic geometry the arithmetic roadmaps stand on; §1.34 puts the Galois gerbs of Langlands–Rapoport, as Kisin 2017 uses them, in characteristic `p`, where Kottwitz 2014 builds `B(F,G)` for function fields and Flicker–Scheiderer–Sujatha 1998 treat nonabelian `H²`. Rests on the README and both texts read.

Scope: mainstream mathematics — the added §1.34 is stated in Flicker–Scheiderer–Sujatha, J. AMS 11 (1998) (venue as the README gives it; text read on arXiv) and, for finite extensions, in Kottwitz's arXiv preprint 1401.5728, which counts beside that refereed paper and Kisin, J. AMS 30 (2017); no cited author matches the pull request's author; it adds a definition one section above §1.25.

## Filed text

Filed text: none found.

## Not verifiable

- The head of #7182 is not among the checkouts a trial merge can reach; its §1.33 heading was read, and its conflict with this head is as the overlap listing reports it, not re-run.
- The journal page of Flicker–Scheiderer–Sujatha was not opened; volume and pages are the README's.

## Source issues

- none

## For the human reviewers

- none

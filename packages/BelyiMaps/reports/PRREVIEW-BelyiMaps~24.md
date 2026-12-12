# Review of BelyiMaps (pull request #5319 at 7352636)

**Verdict:** accepted

**Summary.** An incremental re-review of the 33 lines changed since `7550235`, with the pull request's title and description. The previous review had no finding, and its one small correction is repaired: the FuchsianOrbifolds and ModularForms §10B rows now name Tau Ceti revision `2fd255d997f4`. The other changes are correct: the citations of PolynomialGaloisGroupsPartIII now name Layers 1.3 and 1.4, which is where `main` states the rows and their completeness; 11.1 lists 10.5 among its prerequisites, and 10.5 no longer carries a sentence about Layer 11 in its prerequisites; a sentence of 9.1 moved out of its prerequisites line. Accepted, with one small correction, on the description, and no format note. Nothing is left for a human to decide.

## C01 — The description still says that BelyiMaps cites PolynomialGaloisGroupsPartIII Layer 1.3 alone, gives as the cause of a dropped dependency a pair of Needs lines that `main` no longer has, and does not mention the changes to 9.1, 10.5 and 11.1

A reader of the description would look for completeness of the transitive-group rows in Layer 1.3, where it no longer is. On `main`, PolynomialGaloisGroupsPartIII states the rows in §1.3 and their completeness and pairwise nonconjugacy in §1.4, and the head cites "Layers 1.3 and 1.4" in the list of what remains (line 83), in the supplier row (line 590) and in 1.6 (lines 1013, 1029, 1033). The description says "BelyiMaps on PolynomialGaloisGroupsPartIII Layer 1.3", "PolynomialGaloisGroupsPartIII Layer 1.3 states them and BelyiMaps now cites it", and "rest on PolynomialGaloisGroupsPartIII Layer 1.3". Write "Layers 1.3 and 1.4" in the three places.

Its paragraph on cycles says "PolynomialGaloisGroupsPartIII §1.2 and §1.3 name each other in their Needs lines on `main`". On `main` now the Needs line of §1.2 names 1.3 and that of §1.3 names no section of the roadmap (the generator input, Mathlib and Tau Ceti only), so the stated cause is gone; the count of dropped dependencies it reports was not recomputed here. Drop the paragraph or restate it for this `main`.

The description is silent on three changes of this head: 11.1 now lists 10.5 among its prerequisites; 10.5 says that 11.1 takes the same conjugation at the constant field `ℚ̄`, and its prerequisites line no longer carries a sentence about Layer 11; and the sentence of 9.1 that the supplier items have no premise in Layers 9.2–14 moved from its prerequisites line into the paragraph above it. One sentence in the BelyiMaps note would cover them.

## Previous findings

The previous review, of `7550235`, had no finding; its one small correction is accounted for here.

- C01 (previous) — repaired: "Riemann–Hurwitz is FuchsianOrbifolds Layer 5 item 3, with no declaration at Tau Ceti revision `2fd255d997f4`" (line 581); the ModularForms §10B row (line 582) has the same wording. No "at the pin" remains in either row.

## Verified sound

| statement | instances tried | values computed (README / other side) | result | change |
| --- | --- | --- | --- | --- |
| Degrees 6 to 11 rest on PolynomialGaloisGroupsPartIII Layers 1.3 and 1.4 (lines 83, 590, 1013, 1029, 1033) | counts per degree; where completeness is stated | README `16, 7, 50, 34, 45, 8`, completeness up to conjugacy / §1.3 same six counts; §1.4 labelled classification and class counts `1, 1, 2, 5, 5, 16, 7, 50, 34, 45, 8` | agrees | none |
| Untouched citations of Layer 1.3 alone (lines 233, 294, 1003, 5385, 5526, 5599, 5663) | what each uses | each uses the reference family or a row of it / the rows are §1.3 | agrees; none uses completeness | none |
| Riemann–Hurwitz and the §10B chain have no declaration at `2fd255d997f4` (lines 581, 582) | file tree of both revisions under `TauCeti/Analysis/Complex/RiemannSurface` | README none / `2fd255d`: 0 files named for genus, cohomology, Serre or Riemann–Roch; pin `f98bd9c`: `BelyiPair/Genus.lean`, `Cohomology/…`, `Divisor/Cohomology/…` | agrees for the revision named | none |
| 10.5: the conjugate pair, structure map precomposed with `σ⁻¹`; 11.1 the same at `ℚ̄` (lines 4196–4200, 4377–4380) | `σ = 1`; composition `σ, τ`; the wrong variant, precomposition with `σ` | `σ = 1`: the same pair. `σ·(τ·x)`: `a∘τ⁻¹∘σ⁻¹ = a∘(στ)⁻¹`, a left action; with `σ` instead: `a∘τ∘σ`, a right action. Tau Ceti `AlgebraicBelyiPair.conj (σ : k ≃+* k')` is one definition for both constant fields | agrees | none |
| 10.5, the moduli field of a pair against Köck (seeded target) | (1.4), (1.5), (1.6) Lemma, (2.1) Definition | README three statements, `M(F,t) ⊇` moduli field of `F` / `koeck-belyi` lines 115–117, 139–140, 146–149, 257–270: the same three lemmas, `M(X) ⊆ M(X,t)`, the square with `Proj(σ)` | source supports the statement | none |
| 11.1 Prerequisites gain 10.5 (line 4392) | direction of the edge | 10.5 needs Layer 9.1 and Mathlib only; no line of 10.5 needs Layer 11 | no cycle | none |
| 9.1: supplier items have no premise in Layers 9.2–14 (lines 3528–3529) | Needs line of AlgebraicCurves 12B | its Needs: Layers 0, 2, 3, 4–5, §7.1, §8.1 item 2 of AlgebraicCurves; BelyiMaps named only as a consumer | agrees | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `7550235`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| What remains (line 83) | PolynomialGaloisGroupsPartIII Layers 1.3 and 1.4 | yes, `### 1.3` and `### 1.4` on `main` | yes: rows through degree 11 in 1.3; completeness and nonconjugacy in 1.4 | — |
| What Tau Ceti supplies, row of line 590 | PolynomialGaloisGroupsPartIII Layers 1.3 and 1.4 | yes | yes, as above; counts agree | — |
| 1.6, text, Prerequisites and *Tau Ceti:* line (lines 1013–1036) | PolynomialGaloisGroups Layer 6; PolynomialGaloisGroupsPartIII Layers 1.3 and 1.4 | yes; yes | yes | — |
| What Tau Ceti supplies, row of line 581 | FuchsianOrbifolds Layer 5 | yes, Layer 5 with §5.3 on `main` | yes: Riemann–Hurwitz for finite holomorphic maps of compact surfaces | — |
| What Tau Ceti supplies, row of line 582 | ModularForms §10B | yes, `### 10B` on `main` | yes: Čech cohomology of compact Riemann surfaces and the chain after it | — |
| 9.1, closing paragraph and Prerequisites (lines 3521–3535) | AlgebraicCurves Layers 0, 6, Layer 8 item 2, Layer 12 items 12B.0a, 12B.0b, 12B.0d | yes, on `main` | yes: regular constants, whole-model regularity, characteristic-zero finite maps | — |
| 9.1C, text and Prerequisites (lines 3473–3536) | AlgebraicCurves Layers 0 and 6, Layer 8 item 2, Layer 12 items 12B.0a, 12B.0b, 12B.0d | yes, on `main`: `## Layer 0`, `## Layer 6`, item 2 of §8.1, and the three bold items of Layer 12 | yes: item 2 and 12B.0a give the fraction-field maps, `Frac(K ⊗[k] F) ≃ K(t) ⊗[k(t)] F` for a separating `t`, `[F : k(t)] = [F_K : K(t)]` and scalar stability of regular extensions (whence `F` is algebraically closed in `Frac(F ⊗[k] L)` for algebraically closed `k`); 12B.0b gives smooth, geometrically integral models and their base change; 12B.0d gives preservation of every geometric ramification index with no new branch values for algebraically closed characteristic-zero constants | the fixed-`t` Hom comparison stays in 9.1C, as 12B.0d itself says |

- Diff since `7550235` read in full: 7 hunks of `README.md` (16 insertions, 17 deletions); `Suggested.lean` unchanged. No layer, heading, statement or declaration added, removed or reordered; no gap token or contract.
- Source locators checked against the text: 4, all of Köck (`koeck-belyi`, arXiv version 2).
- Library checked at the pin: `TauCeti.AlgebraicBelyiPair.conj` and `IsoClass.conj` (`TauCeti/FieldTheory/FunctionField/Belyi/GaloisAction.lean`); the file trees of `2fd255d997f4` and of the pinned `f98bd9c`.
- Cross-roadmap citations resolved against `main` (`b2673f0`): 7 (table above). PolynomialGaloisGroupsPartIII at this head is identical to `main`.
- Title and description read against the head: C01. Its other sentences on BelyiMaps (the two supplier rows now stated of `2fd255d`, the three passages on degree 6 at `f98bd9c`, the docstring line of `Suggested.lean`) agree with the head.
- Automatic checks: all of the worker's passed; its one note, on `import Mathlib`, is not a remark. `Suggested.lean` elaborates with `sorry` as the only warning (lines 113, 128).
- Dependency check output: `depcheck: 36 roadmaps, 154 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- The three-dot diff against `main` outside the pull request's ten roadmap folders is empty. Of the fifteen seeded targets, one ("The moduli field of a pair") lies in a changed passage and was checked; the other fourteen do not.

Overlap check: read NoncongruenceModularForms, GroupActionsOnRiemannSurfaces (both on `main`) and ProfiniteArithmetic (Completed); nothing shared: each names BelyiMaps as a supplier or consumer only, and the sections of BelyiMaps they cite (Layers 5–6, 8.4, 8.6, 9.1, 9.5, 10.7, 11.3–11.6, 12.7, 13.1) keep their ids.

Source independence: changed passages only. 7 changed passages compared with 1 source (Köck, for the two sentences of 10.5): none shared; the other six name library revisions, roadmap sections and sections of this README. Largest share of the README's locators: Girondo–González-Diez (about 20 mentions). Contents not compared, since the diff adds, removes or reorders no layer.

Research link: per the README's overview and References, Layers 10–13 are Belyi's theorem (Köck 2004's proof), the faithful Galois action on dessins, Fried's branch-cycle lemma (1977) and the outer Galois action on π₁ of the thrice-punctured line (Deligne 1989; Szamuely 2009 §4.7); Layer 14 gives the semantics of the LMFDB Belyi database (Musty–Schiavone–Sijsling–Voight 2019). Rests on the README.

## Not verifiable

- The file contents of Tau Ceti at `2fd255d997f4` could not be read (only its file tree is held locally), so the two rows on Riemann–Hurwitz and the §10B chain were checked by file names there, not by a search for declarations.
- The description's count of dependencies dropped for a cycle was not recomputed.
- Köck's numbering was read in the arXiv version; the published pages (Beiträge Algebra Geom. 45) were not compared.
- The other *Tau Ceti:* names of the README were not rechecked at `2fd255d997f4` in this re-review.

## Source issues

- none

## For the human reviewers

- none

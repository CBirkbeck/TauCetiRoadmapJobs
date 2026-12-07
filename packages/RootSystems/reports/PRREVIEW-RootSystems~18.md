# Review of RootSystems (pull request #4172 at 1218a13)
Folder: `TauCetiRoadmap/RepresentationTheory/RootSystems/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 18 changed lines since `f141f54`. The change moves the sign dichotomy of the standard roots and the simple-reflection permutation of the positive roots out of §1.1 into a new §1.5. This breaks the §1.1 ↔ §1.2 cycle without dropping a statement, and both moved statements are true on every instance tried. There are no findings; there is one small correction (the new §1.5 carries no source locator) and one format note, neither blocking. Nothing is left for a human to decide.

## C01 — The new §1.5 states two theorems without a source locator

On `main` these two clauses sat in §1.1, whose orbit paragraph cites Humphreys §5.4, pp. 111–113 for "sign claims". In §1.5 (README lines 293–300) they carry no locator at all, so a reader who wants to check the permutation statement against a source has nothing to open. It is the only section of Layer 1 without one. Davis does not cover it either: Appendix D.3, pp. 446–447 defines roots and their positivity but states neither clause (davis08 lines 17876–17904). A repair would add a locator to the §1.5 paragraph. That could be the one §1.1 already gives for sign claims, or whichever locator the author holds for "a simple reflection permutes the positive roots other than its own". I could not open Humphreys (uncertified), so I am not proposing a specific page.

## N01 — §1.5 has no Check

Every other section of Layer 1 has Checks, and §1.5 has none. One Check that would exercise both clauses and the norm-1 step, in I₂(5) with φ = (1+√5)/2: the positive roots are α₁, α₂, φα₁+α₂, α₁+φα₂ and φα₁+φα₂. Then s₁ swaps α₂ with φα₁+α₂ and α₁+φα₂ with φα₁+φα₂, and sends α₁ to −α₁. The root φα₁+φα₂ has norm φ²(2−φ) = 1.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §1.5: every standard root is positive or negative | A₂; I₂(5); infinite dihedral; rank one; empty I; I = ℕ all entries 2 | A₂: ±α₁, ±α₂, ±(α₁+α₂). I₂(5): five positive roots listed in N01 and their negatives. Infinite dihedral: ±((k+1)α₁+kα₂), ±(kα₁+(k+1)α₂). Rank one: ±α. Empty I: no roots. ℕ: ±αₙ | Pass |
| §1.5: sᵢ permutes Φ⁺ ∖ {αᵢ} | A₂; I₂(5); infinite dihedral; rank one | A₂: s₁ swaps α₂ and α₁+α₂, and α₁ ↦ −α₁. I₂(5): swaps as in N01. Infinite dihedral: s₁(k+1,k) = (k−1,k) for k ≥ 1, s₁(k,k+1) = (k+2,k+1). Rank one: Φ⁺∖{α} = ∅ | Pass |
| §1.5: a root supported at i alone is ±αᵢ | cαᵢ; infinite dihedral α₁+α₂ | B(cαᵢ,cαᵢ) = c² = 1 gives c = ±1. α₁+α₂ is positive with norm 0, so it is not a root (the §1.1 Check) | Pass |
| §1.1 *Needs:* without §1.2 | remaining bullets and Checks of §1.1 | They use only positivity arithmetic, the reflection formula and form preservation (norm 1). No sign clause is left in §1.1, and the dependency check reports 0 problems | Pass |
| Layer 1 Examples sentence (changed) | I₂(5); infinite dihedral | 2cos(π/5) = 1.618 = (1+√5)/2, and the Gram entry −φ/2 is irrational, so §1.4 fails. 2B = [[2,−2],[−2,2]] is integral, so §1.4 holds. §§1.1–1.5 are five sections | Pass |
| `geometric_sign_criterion` (§1.2, cited by §1.5; seeded 1.2) | A₂, w = s₁s₂ | ρ(w)α₁ = α₂ is positive and ℓ(ws₁) = 3. ρ(w)α₂ = −α₁−α₂ is negative and ℓ(ws₂) = 1 | Pass |
| `rankTwo_nonnegative` (§1.2; seeded 1.2) | A₂, k = 0..3; m = 0, k = 1, 2 | Even k: S(k+1), S(k); odd k: S(k), S(k+1). This gives (1,0), (1,1), (0,1), then (0,−1) at k = m. For m = 0: (1,2), (3,2), equal to direct sⱼαᵢ, sᵢsⱼαᵢ | Pass |
| §1.1 positivity (seeded 1.1) | αᵢ; 0; αᵢ−αⱼ | αᵢ is positive. 0 has no positive coefficient. Coefficients (1,−1): neither sign is positive | Pass |
| `geometric_faithfulness` (§1.3, cited by the Examples sentence; seeded 1.3) | infinite dihedral | ρ((s₁s₂)ⁿ)α₁ = (2n+1,2n): (1,0), (3,2), (5,4), pairwise distinct, with Gram determinant 0 | Pass |

- **Record.** I compared the README at the merge base with the head. Both have six layers, none removed or retitled. The one bullet that left §1.1 is restated in §1.5 with its statement intact, and §1.1 keeps its id and subject. The previous review had no findings to check.
- **Sources.** I checked 3 locators in the changed or affected passages: Humphreys §5.4 for §§1.1–1.2 and the §5.4 Corollary for §1.3. Humphreys is uncertified and was not opened. I read Davis Appendix D.3 (davis08 lines 17876–17904) as a possible locator for §1.5; it states neither clause. The seeded targets outside the change (§§2.1, 3.2–3.4, 4.1–4.3, 5.1–5.3, 6.1–6.2) are untouched text and were not re-checked.
- **Library.** I opened `TauCeti/GroupTheory/Coxeter/Geometric.lean` at the pin (`geometricForm` at 125, `geometricReflection_apply` at 168, `geometricRepresentation` at 479, `geometricForm_geometricRepresentation` at 490). The pinned Tau Ceti has no positivity, sign or permutation result for geometric roots, so §1.5 is not already proved there.
- **Citations of RootSystems elsewhere.** EnriquesSurfaces (main) §5.2 and its Dependencies cite RootSystems §§1.1–1.4 and name §1.2 for the sign criterion. LogCalabiYauPairs (open, new) cites §§1.1–1.3 for the sign theorem it uses in §7.6. Neither uses the clauses that moved to §1.5, so no citation breaks. The five other open pull requests that change RootSystems carry the same §1.5 text and merge cleanly with this one.
- **Automatic checks.** I reran the gate at this head: every check reports 0 except the one for changes outside the folder, which lists 41 files. All of them are in the 40 other roadmap folders this pull request revises. `git diff --stat` excluding those folders is empty. Dependency check: `depcheck: 50 roadmaps, 245 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line.
- **Elaboration.** `lake env lean` on `Suggested.lean` exits 0 with 15 `declaration uses sorry` warnings and nothing else. The diff does not touch the Lean file, so its signatures and the earlier one-tactic probe stand.
- **PR text.** I read the title and the sentences of the description about RootSystems against the head ("`RootSystems`: §1.5, signs of the standard roots"; existing sections keep their numbers; no statement added or dropped). None is contradicted.
- Overlap check: read RootSystemsPartII, ReflectionInvariantTheory, OrthogonalTamagawaAndLatticeMass, ReductiveGroups (main and open heads), KacMoody; nothing shared. A search of main and the open heads for the permutation and sign-dichotomy statements finds only this roadmap's text.

Source independence: changed passages only; 3 passages compared (the §1.5 paragraph, its *Needs:* line, the Layer 1 Examples sentence) with 1 readable source (davis08 Appendix D.3), none shared; largest share humphreys90, 13 of about 48 source mentions in the body; arrangement not compared (no layer added, removed or reordered).

Research link: Layer 1's sign and faithfulness theorems for arbitrary Coxeter systems are the inputs used by EnriquesSurfaces, for the T246 reflection group and Cossec–Dolgachev's congruence kernels, and by LogCalabiYauPairs, for the Weyl group of Gross–Hacking–Keel's moduli of log Calabi–Yau surfaces (Theorem 3.2). The roadmap's own sources are Humphreys 1990 and Davis 2008. This line rests on the README's summary and those consumers' READMEs.

## Not verifiable

- humphreys90: settled as uncertified, so the Humphreys §5.4 locators of §§1.1–1.3 and a possible locator for §1.5 were not opened.
- The 15 admitted theorems of `Suggested.lean` were elaborated, not proved.

Automatic checks set aside as false positives: the check for changes outside the folder, run on this folder alone, lists the 41 files of the other roadmap folders that this pull request revises as its own.

## Source issues

- none

## For the human reviewers

- none

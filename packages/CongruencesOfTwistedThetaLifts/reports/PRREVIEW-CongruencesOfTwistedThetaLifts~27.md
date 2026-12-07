# Review of CongruencesOfTwistedThetaLifts (pull request #3533 at 2580282)
Folder: `TauCetiRoadmap/ShortGRH/CongruencesOfTwistedThetaLifts/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 5 lines changed since `619b15a`, together with a check of the pull request's title and description against this head. The one changed passage, in the paragraph *In standard terms* of 3.1, now covers the trivial twist `e = 0` and is correct, and the description now states what this roadmap changes (the definitions of 1.2 (1) and 1.3 (3), the retitled 8.1, the new *Needs* entries and the Tau Ceti contract), each sentence agreeing with the head. There are no findings and no small corrections; one format note is carried over, not blocking. For the humans only the scope question of earlier reviews remains.

## N01 — In 1.2 (3), line 350, "the form, with the sign `s(z)/z`" uses the wrong word: "with the quotient `s(z)/z` (not its inverse)" would say what is meant.

## Previous findings

The previous report had no findings (R); its remarks are accounted for here.

- C01 — repaired: "the coefficients are the Tate twists `(O/ℓ^ν)(−e)`, `0 ≤ e < t′`. For `e = 0` every coboundary is `0`. For `e ≠ 0` the coboundaries vanish at the tame generators …" (3.1, lines 864–870).
- C02 — repaired: the description has a paragraph "CongruencesOfTwistedThetaLifts defines conjugate self-duality and lift trace as the standard notions", and its second paragraph says this roadmap takes the step "for two notions".
- N01 — not repaired: line 350 still reads "the form, with the sign `s(z)/z`"; raised again as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 3.1 *In standard terms*, range of `e` | 4.4 (b) "`e < t′`"; 3.7 (1) `ξ_0 = 1`; 6.5 via 4.4 (b) | uses run over `0 ≤ e < t′`; text now says `0 ≤ e < t′` | agrees | none |
| 3.1, `e = 0` | trivial module `O/ℓ^ν`, coboundary `g ↦ (g − 1)m` | `(1 − 1)m = 0` for every `g`, `m` | "every coboundary is `0`" true | none |
| 3.1, `e ≠ 0`, vanishing of coboundaries | `(χ^e(g) − 1)m` at `τ_j`, at `φ_j ∈ G_ν` | `χ(τ_j) = 1` gives `0`; `χ^e(φ_j) ≡ 1 mod ℓ^ν` gives `0` in `O/ℓ^ν` (4.1 (a)) | true | none |
| 3.1, "for `e ≠ 0` … `χ^e` is not `1`" at `a = g₀` | 4.1 (3): `4(χ(a)^e − 1)²` divides `ℓ^h` for `0 < e < t′`; `e = 0` | `χ(a)^e − 1 ≠ 0` for `0 < e < t′`; for `e = 0` it is `0`, values at `a` defined on classes | restriction to `e ≠ 0` is right | none |
| 4.4 (b), cited by the passage | `e = 0` | hypothesis "`(χ(g₀)^e − 1)` kills `z(g₀)`" is empty; bound uses `Sha_0(O, ν)` (inertia condition) | consistent with the passage | none |
| Description, paragraph on this roadmap | 1.2 (1) line 322 ff.; 1.3 (3); 8.1 heading; *Needs* of 1.1, 1.2, 1.3, 4.4, 6.2, 6.5; contract | each has GaloisRepresentationsOfUnitaryEigenforms §2.1 (1.2 also §8.4); 4.4 has CrystallineRepresentationsAndKisinModules §4.2 (c); contract has the Tau Ceti name | every sentence agrees with the head | none |
| Description, "What does not change" for this folder | headings and Lean declarations against the merge base | 1 heading retitled (8.1, same number), 0 layers removed or added, 0 declarations changed | agrees | none |

The rows of the previous review for untouched statements stand as in that review, of `619b15a`.

- Change since `619b15a`: 3 insertions and 2 deletions, all in the paragraph *In standard terms* of 3.1; no statement, *Needs* line, heading or Lean line changed; the sampled sections (1.1, 1.2, 1.5, 2.2, 2.3, 2.5, 4.3, 5.3, 6.7, 7.1, 7.2, 8.3, 8.4, 8.7, 8.8) do not fall in it.
- Sections opened for the changed passage: 3.1 (3)–(7), 3.7, 4.1 (1)–(3) and (a), 4.4 (a), (b), 6.5.
- Title and description read against the 43 hunks of the folder's change against `main`; no sentence contradicted. The description is cut after "How it was checked"; what follows was not read.
- Source locators: none in the changed passage.
- Dependency check: `depcheck: 51 roadmaps, 252 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` (unchanged: a docstring and an empty namespace) ends with no output; no declaration to probe. The automatic checks all passed.
- Changes outside the folder: none outside the ShortGRH family; the 15 files changed since `619b15a` in sibling folders belong to roadmaps this pull request revises.

Overlap check: read SelmerBoundsForAnticyclotomicTwists, GaloisRepresentationsOfUnitaryEigenforms, the ShortGRH index and CrystallineRepresentationsAndKisinModules; nothing shared (the change adds no object).

Source independence: changed passages only; 1 passage (the 3.1 paragraph) compared with 0 sources, as it carries no locator and restates the roadmap's own 4.1 and 4.4; largest share of the locators [ShortProof], a code repository, not in the cache; largest published share BellaicheChenevier2009; no layer added, removed or reordered, so contents not compared.

Research link: 6.5 is Ribet's method bounded by Selmer lengths, after Bellaïche–Chenevier (2009) and Urban (2001); 2.1 and 8.1 compare with the conjugate self-duality of Galois representations of unitary groups (Chenevier–Harris 2013); 2.8 rests on Mínguez's explicit Howe correspondence (2008). Rests on README 2.1, 2.8, 6.5, 8.1 and BellaicheChenevier2009 §1.5.

## Not verifiable

- [ShortProof], the Lean repository the README follows: not in the sources cache, so the changed passage was not compared with it.
- The part of the description after the cut of the quoted text ("How it was checked" onwards) was not read.

## Source issues

- none

## For the human reviewers

- Scope (unchanged by this pull request): the README's main reference is [ShortProof], a Lean repository at a fixed commit (README References), and its Summary opens with the Riemann hypothesis for Dirichlet `L`-functions.
- Not tested: the wording of the changed passage was not compared against [ShortProof], the source with the largest share of the locators, because it is not in the sources cache.

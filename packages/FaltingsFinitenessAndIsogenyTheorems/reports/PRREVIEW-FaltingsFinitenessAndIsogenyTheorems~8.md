# Review of FaltingsFinitenessAndIsogenyTheorems (pull request #4656 at a7a9df2)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `ffd6ddd`. Accepted: no finding. The change replaces five citations "PadicPeriodRings §2" by "PadicPeriodRings §§2.1–2.8", and at this head those are exactly the eight sections of that roadmap's Layer 2, with `tateSen_character` stated in §2.8 under the hypotheses the three consuming targets (R28.2.5, R28.2.7, R28.2.9) meet; no statement, layer or Lean declaration of this folder changes. There is one small correction (a sixth citation of the same section was left in the old form), not blocking, and nothing for a human to decide beyond the two points carried from the earlier review.

## C01 — The supplier contract still cites "PadicPeriodRings §2" while the five other citations now read "§§2.1–2.8"

In the Exact supplier contracts, the PadicPeriodRings bullet (line 2546) reads "§2 `tateSen` and `tateSen_character`". The pull request changes the same citation at lines 659, 712, 767, 792 and 2383 and leaves this one, so the README now names one place in two ways, and the description's sentence that supplier-contract prose was updated too does not hold for this folder. At this head PadicPeriodRings has no section numbered 2: it has "Layer 2: Tate–Sen over arbitrary perfect residue fields" with sections 2.1 to 2.8, and the theorem with its character criterion is stated in §2.8 (whose prerequisites are §§2.1–2.7). Writing "§§2.1–2.8" here as well (or "§2.8" in all six places, which is where the statement is) makes them agree.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| Citation "PadicPeriodRings §§2.1–2.8 `tateSen_character`" (R28.2.5, R28.2.7, R28.2.9, Dependencies of R28.2, scope) | supplier README at this head; its `Suggested.lean`; README at the merge base | Layer 2 has sections 2.1–2.8 and no others; criterion stated in §2.8 part 3, declared in Lean; at the merge base it was in "§2" | resolves; subject unchanged |
| Hypothesis of the criterion against its use in R28.2.7 and R28.2.9 | characters `D → ℤ_l^×`, `l` odd and `l = 2`; `K = ℚ_l` and `K_{v_i}` finite over `ℚ_l` | supplier asks image finite or with an open subgroup `≅ ℤ_p`: a closed subgroup of `ℤ_l^× = μ × (1+qℤ_l)` is finite or meets `1+qℤ_l` in a copy of `ℤ_l` of finite index; residue field finite, so perfect | hypothesis met |
| Direction used in R28.2.9 ("`χ·χ_0^{−Σ m_i d_i}` has finite image on inertia") | `η = χ_0` on `G_{ℚ_l}`; unramified `η` with `η(Frob) = 1 + l` | inertia image `ℤ_l^×`, infinite, `H⁰(C(1)) = 0`; inertia image trivial, `H⁰` one-dimensional, a nonzero invariant gives `C ≅ C(η)` | both directions as the supplier states them |
| "Finite image becomes trivial after `⊗ C`" (R28.2.5 route) | `U` with `D_i` acting through a finite quotient | supplier §2.8 part 1 (`C^{G_L} = L`) with finite Galois descent; `C_i^{h−h_i}` | supplied inside the cited range |
| Supplier contract bullet (line 2546) | head of PadicPeriodRings | "§2" there is "Layer 2"; five sibling citations say "§§2.1–2.8" | C01 |
| Record of the roadmap | layers and headings at the merge base against the head | 6 layers, 0 removed, 0 retitled, 0 added; 0 Lean declarations changed | kept |

- Earlier review (of this folder at an earlier pull request): it was accepted with no finding; its small correction on the multiple of `h_st` in the scope paragraph is repaired in the text on `main` ("a fixed positive multiple of `h_st` … `12` for `g = 1`"). Its three format notes concern untouched text and were not re-read against the sources this round.
- Seeded sample (arithmetic closed-orbit adapter, integral idempotents, canonical polarization without a curve point): all three lie in R28.5.12 and R28.5.14, untouched and unaffected by the change; not re-checked. The diff changes no source locator.
- Cross-roadmap citations resolved: the five changed ones and the contract bullet, against PadicPeriodRings at this head (README Layer 2, §§2.1–2.8, and `tateSen_character` in its `Suggested.lean`); the other roadmaps of this pull request that cite the same criterion (FieldOfNorms, CyclotomicClassGroupsAndStickelberger) use the same form.
- Dependency check: `depcheck: 51 roadmaps, 244 edges, 0 problem(s)`; no UPWARD or CYCLE line. PadicPeriodRings is on `main` and is revised by this same pull request.
- Elaboration of `Suggested.lean`: `sorry` the only warning (10 theorems); the file is unchanged since the merge base, so the one-tactic probe and the signature comparison of the earlier review stand (the elaborated signatures show no lost binder).
- Automatic checks: all passed. Changes outside the folder are all in roadmap folders this pull request owns; none elsewhere.
- Description read against the head: it says the affected citations across the roadmaps are updated, which covers this folder's change; the one sentence the head does not bear out is in C01.
- Downstream use: not repeated (a review of a change; no statement changed).

Overlap check: read ArakelovGeometryAndAbelianHeights, NeronModelsAndSemistableAbelianVarieties, AbelianSchemesAndArithmeticModuli; the change moves no object; the shared height package (stable and relative heights, isogeny formula, finiteness over `K̄`) is owned by ArakelovGeometryAndAbelianHeights and cited here, and the descent to `K`, the determinant argument and the Tate and Shafarevich theorems are owned here, as both scope sections say.

Source independence: changed passages only: 5 passages compared, all section references to another roadmap with no prose from any source, none shared; no layer added, removed or reordered, so the arrangement was not compared again (largest share of locators faltings-1983, as in the earlier review).

Research link: The headline targets are the theorems of Faltings 1983 (with the 1984 erratum) as presented by Deligne 1985 and Milne 2008; the README's consumers use them for modularity of elliptic curves and GL₂-type abelian varieties and for the Lawrence–Venkatesh method. Rests on the README's references and consumer list.

## Not verifiable

- Milne's *Abelian varieties* (the source of the three sampled targets) is not among the texts available this round; the sample lies in untouched text and was not re-checked.
- Ownership against the open pull requests was checked only for the Tate–Sen criterion (one owner, PadicPeriodRings); the four open pull requests listed as overlapping this one conflict in other folders, not in this one.

## Source issues

- none

## For the human reviewers

- Arrangement (untouched, carried from the earlier review): the layers run in the order of Faltings 1983 §§2–6, not one to one; the earlier review judged the order forced by the proofs.
- Licence (untouched): the README's Provenance section describes the Apache-2.0 formalization AxiomMath/Mordell and says nothing is taken from it; that repository was not opened.

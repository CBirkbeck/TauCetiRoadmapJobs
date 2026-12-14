# Review of ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties (pull request #3027 at 7a67de5)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `f0da4ff`: the three `*Needs:*` lines of 8.5, 8.19b and 8.19c now cite ImaginaryQuadraticClassNumber §3.1 where they said H3.1. The section exists under that number on `main` and states what each of the three lines uses. There is no finding. Accepted with two format notes (one carried over, one about the supplier contract that still says H3.1), neither blocking. Two facts are left for the human reviewers, as before.

## N01 — Where `*KNOWN*` and `*NEW*` became `*Sources:*`, the qualifiers they carried still read as if they were sources

Carried over; the text is unchanged. "*Sources:* (this form; …" in 8.14, "(statement; …" in 8.14a and 8.14b, "*Sources:* ingredients (…" in 8.13, 8.18, 8.18c, 8.18e and 8.19a′. Dropping "this form;", "statement;" and "ingredients" would fix these.

## N02 — The supplier contract for ImaginaryQuadraticClassNumber still writes H3.1

The three `*Needs:*` lines now say §3.1, but the entry under "From TauCetiRoadmap.ImaginaryQuadraticClassNumber" (line 3044) still opens "H3.1 (the CM dictionary …". Both labels resolve (that roadmap's Convention 9 maps H3.1 to §3.1), so nothing is broken; writing §3.1 there too would make the README cite the section one way.

## Previous findings

The previous report had no finding (no R01); its format note is accounted for here.

- N01 — not repaired: the qualifiers stand as before (N01 above).

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 8.5 `*Needs:*`: ImaginaryQuadraticClassNumber §3.1, "the CM dictionary and the class-group action on CM `j`-values" | `D = −4`; `D = −15` | §3.1: lattices with ring `O_f` ↔ `Pic(O_f)`; `H_K = K(j(τ_D))`. `D = −4`: `h = 1`, `j(i) = 1728 ∈ ℚ`. `D = −15`: `h = 2`, `j = (−191025 ± 85995√5)/2`, two conjugates over `K`, `K(j) = K(√5)` | as cited | none |
| 8.19b `*Needs:*`: "the field case, `F₁ = ℚ(j)` with the `q`-expansion principle for coefficient subfields, is … §3.1" | weight 0, `f = P(j)` | §3.1 names `coeffSubfield`, `laurentQExpansion_injective` and `TauCeti.ModularGroup.coeffSubfield_cuspDatumInfty_bot` (`F₁ = ℚ(j)`): rational `q`-coefficients force `P ∈ ℚ[j]` | as cited | none |
| 8.19c `*Needs:*`: §3.1, "the CM dictionary" | `ℤ + ℤτ_D` | §3.1: `ℤ + ℤτ_D` has endomorphism ring `𝒪_K`; `τ_(−3)` has minimal polynomial `X² − 3X + 3`, lattice `ℤ[(1+√−3)/2]`, `j = 0` | as cited | none |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `f0da4ff`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.5 | ImaginaryQuadraticClassNumber §3.1 | yes, on `main` (heading "3.1 Modular functions and the imaginary-quadratic CM dictionary") | yes | changed citation; former label H3.1 is mapped to §3.1 by that roadmap's Convention 9 |
| 8.5 | ComplexMultiplicationAndExplicitReciprocityPartII §4.6 | yes | yes: `h_Falt(E, Φ)` for `E` imaginary quadratic, the Chowla–Selberg case | untouched |
| 8.5 | ArakelovGeometryAndAbelianHeights §2.9 | yes ("Elliptic curves: the Faltings height from the discriminant and the periods") | yes | untouched |
| 8.19b | ImaginaryQuadraticClassNumber §3.1 | yes | yes (`F₁ = ℚ(j)`, the `q`-expansion principle) | changed citation |
| 8.19b | LFunctions Layers 2, 5, 6 | yes (partial zeta functions; finite-order Hecke L-functions; Grössencharacters) | titles agree with the glosses; contents as in the earlier rounds | untouched |
| 8.19b | IntegralIwasawaTheory §6.0 | yes ("Totally real special values and integral smoothed distributions") | title agrees; contents as in the earlier rounds | untouched |
| 8.19b | EllipticCohomology Layer 1 | yes ("Algebraic moduli and its formal neighbourhoods") | title agrees; contents as in the earlier rounds | untouched |
| 8.19b | ModularCurvesPartII §§1.4a, 5.6 | yes (quasi-periods and Legendre's relation; the cyclic modular polynomial) | titles agree with the glosses | untouched |
| 8.19b | ModularForms §10D | yes | yes: the complex Tate curve `E_z ≅ ℂˣ/q^ℤ` and the division values at `1/N` are stated there | untouched |
| 8.19c | ImaginaryQuadraticClassNumber §3.1 | yes | yes | changed citation |
| 8.19c | ComplexMultiplicationAndExplicitReciprocity §§2.2, 2.3 | yes ("Reflex ideals, torsion and polarization"; "Level functions, stabilizers and relative fields") | titles agree with the glosses; contents as in the earlier rounds | untouched |

- Cross-roadmap citations resolved: 3 changed (read in full at §3.1 of ImaginaryQuadraticClassNumber, which this pull request does not change and which equals `main`); 12 untouched ones of the same three `*Needs:*` lines found by heading, two of them (ModularForms §10D, ComplexMultiplicationAndExplicitReciprocityPartII §4.6) read for content.
- Source locators: none in the changed lines. Seeded sample: 8.5 and 8.19c fall in the changed passages, only in their `*Needs:*` lines, checked above; the other thirteen targets are untouched.
- Record: against `main` the folder removes no heading, layer or Lean declaration (0 headings removed, 0 declarations removed or restated; one layer, kept).
- Changes outside the folder: every folder the pull request changes against `main` is one of its own roadmap folders or a family index; nothing else.
- Automatic checks: all passed. Dependency check: `depcheck: 29 roadmaps, 146 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean`: only the `sorry` warning (line 68). The file is unchanged since `f0da4ff`.
- Description read against this head (as far as the text supplied shows it): nothing contradicted; the change removes or renumbers no section, changes no declaration and adds no supplier.

Overlap check: read HeightsForLogSingularMetrics, GluedTargetAndDivisionInequality and ProjectiveModelsAndPeriodBoundsOnShimuraVarieties (on `main`) as in the previous review; the change adds no object; nothing shared. The one open pull request listed as touching this pull request (#4629) conflicts in another folder of it, BaseChangeAndGaloisRepresentationsForUnitaryGroups, not in this one.

Source independence: changed passages only. 3 passages (the three citation labels) compared with 0 sources: they hold no prose taken from a source; largest share [FormalProof], as in the previous review. Arrangement not compared: the change adds, removes or reorders no layer.

Research link: 8.5 is the Chowla–Selberg formula (Chowla–Selberg 1967), read as a Faltings height (Colmez 1993). 8.14–8.19 bring Bost's slope method (Bost 1996), arithmetic Hilbert–Samuel and successive minima (Gillet–Soulé 1992, Zhang 1995, Bost–Gillet–Soulé 1994) and Mumford's proportionality (1977) to unitary Shimura varieties; Bruinier–Howard (2021) is the exact formula for `GU(n − 1, 1)`. Rests on the README's References.

## Not verifiable

- The pull request's description was supplied in a shortened form; the part not shown was not read against this head.
- Yuan's published version (Compositio Math. 157, 2021), Goldstein (1981–1982), Böcherer (2006), Weissauer (1986), Katz (1976, 1978): not opened, as in earlier rounds; no changed passage rests on them.

## Source issues

- none

## For the human reviewers

- Scope: of the 30 sections, 15 are labelled "particular to this proof", 14 "adapted from" and one (8.5) "published". The proof is the formal proof of GRH for Dirichlet L-functions announced on 20 November 2026 (README References), which has not been refereed.
- Licence: the repository of [FormalProof] carries no licence. The README cites its file paths and declaration names only and copies no code; whether citing it in this way needs anything more is for a human to read.
- Decisions of the human reviewers for this pull request: neither was needed for this folder, which removes no layer, section or declaration against `main`.

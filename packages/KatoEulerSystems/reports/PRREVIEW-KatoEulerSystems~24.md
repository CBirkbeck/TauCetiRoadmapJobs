# Review of KatoEulerSystems (pull request #3027 at 61d121e)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 139 lines changed since `dd70a50` finds no defect that blocks. Every one of those lines is text of `main` that the branch merged (the convention paragraphs of 0.2, 2.3 and 3.3, three supplier-contract paragraphs, a file path, the import of `Suggested.lean`, and the generated `STATUS.md` and `PROGRESS.md`); the pull request's own change to this folder is still exactly §4.1a with its Dependencies entry and its two References, as accepted before. There is one small correction (a one-line merge conflict with another open pull request, with no stated order) and one format note carried from the previous review; nothing is left for a human to decide.

## C01 — The Dependencies line of Layer 4 conflicts with the open pull request "Give Kato's explicit reciprocity law its own roadmap layer" (#5337), and neither description says which merges first.

Whichever of the two merges second cannot merge as it stands. A trial merge of the two heads conflicts in `TauCetiRoadmap/KatoEulerSystems/README.md` in one hunk only, the first line under `### Dependencies` of Layer 4: this pull request inserts `5.1` into the list of `AutomorphicGaloisRepresentations` sections (line 1662), while #5337 replaces `PadicFamilies` §4.0.3 by `§4.2b` on the same line. §4.1a itself merges cleanly (it lands between 4.1 and 4.2 of the merged text), and #5337 drops no id this pull request cites.

The repair is one sentence in the description: the second of the two to merge takes `main` first and keeps both edits on that line (`Layer 2; §4.2b; AutomorphicGaloisRepresentations §§1.5–1.6, 4.8, 5.1, 7.2, 7.5; …`).

## N01 — Untouched text: in "From EtaleCohomologyFoundations and Polylogarithms" (line 3314), `ClassicalAlgebraic.finiteTrace` is in code font, but no declaration of that name exists at the pins.

EtaleCohomologyFoundations §0.8 gives it as a proposed name, so a reader who searches the libraries finds nothing. Writing it in prose ("the finite trace of EtaleCohomologyFoundations §0.8") would do; it is text of `main` and can go in a separate pull request.

## Previous findings

- The previous review (of `dd70a50`) had no finding (no R item) and no small correction.
- N01 of the previous review — not repaired: "the trace `ClassicalAlgebraic.finiteTrace` of a finite locally free map on abelian étale sheaves" (line 3314, untouched text of `main`); carried as N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 0.2 convention paragraph (merged from `main`): σ acts by left multiplication on the column `(e₁,e₂)ᵗ`, rows change by `(α,β)σ` | `σ = [[a,b],[c,d]]`, point `αe₁ + βe₂` | `(α,β)σ(e₁,e₂)ᵗ = (aα + cβ)e₁ + (bα + dβ)e₂`; the statement of 0.2 below it has `(aα + cβ, bα + dβ)` | agree | none |
| 3.3 descent paragraph (merged from `main`): `σ_a G(χ̄°) = χ(a) G(χ̄°)`, `G ≠ 0` | χ trivial; χ the odd character mod 4; general primitive | trivial: `c = 1`, `G = 1`, line `F·[f]`; mod 4: `G = i − (−i) = 2i`, `σ₃(2i) = −2i = χ(3)·2i`; general: `Σ χ̄°(x)ζ_c^(ax) = χ°(a)G`, and the absolute value squared of G is c | true | none |
| 2.3 coefficient paragraph (merged from `main`): `W = (Sym^(k−2)ℤ_p²)^∨` | against the domain of fullLevelZeta in the same section; against the supplier | 2.3: domain `Sym^(k−2)(ℤ_p²)^*`; CompletedCohomologyAndLocalGlobalCompatibility §2.6 names the same lattice and `W^can = κ*W`; §4.7 exports (1_Em)–(2_Em) | consistent | none |
| 4.1a statement (the pull request's own change, text identical to `dd70a50`) | locator reread | BrownGhate2003 line 1245 (Theorem 3.3.1): `p ∤ N`, the place ordinary, the local algebra a matrix algebra; lines 1243–1244: Ribet, Theorem 6, for `k = 2` | as README | none |
| Dependencies of Layer 4: `AutomorphicGaloisRepresentations` §5.1 | resolved on `main`; trial merge with #5337 | §5.1 "Ordinary refinement and the fixed lattice" exists; one conflict hunk on this line, none elsewhere | resolves; C01 | none |
| Headlines `ellipticCyclotomicFiniteGeneration`, `ellipticCharacterPoints_finite` | elaborated types after the import change | binders `1 ≤ m`, `NeZero m`, `IsCyclotomicExtension {m} ℚ K`, `Differentiable ℂ F`, `F 1 ≠ 0` present; only the import path changed | as before | none |

The rows of the previous review for untouched statements stand as in that review, of `dd70a50`.

Supplier citations of the changed passages:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | ModularCurvesPartII §5.15 | yes, "Level maps between coarse curves" | yes: right action of the normaliser on frames, with the adjugate convention of that roadmap's conventions | text of `main` |
| 2.3 | CompletedCohomologyAndLocalGlobalCompatibility §2.6 | yes | yes: Nakamura's source-normalized W and tower, `W^can = κ*W`, the lattice `(Sym^(k−2)ℤ_p²)^∨` | text of `main` |
| 2.3 | CompletedCohomologyAndLocalGlobalCompatibility §4.7 | yes | yes: the source forms (1_Em)–(2_Em) | text of `main` |
| 3.3 | ModularForms §8.0 | yes | yes: arithmetic forms on μ_N-marked curves over a characteristic-zero field | text of `main` |
| 3.3 | ModularForms §10D | yes | yes: `v_ζ : (E,α) ↦ (E,α(ζ))` and `v_ζ∘u_μ = u₁` | text of `main` |
| 3.3 | ModularCurvesPartII §9.2 | yes, "Diamond operators" | yes: `v_ζ` intertwines the diamond operators after adjoining ζ | text of `main` |
| 3.3 | ModularCurves §5.1a | yes | yes: `Y_μ(N)` | text of `main` |
| 3.3 | ModularSymbolsPadicLFunctions §0.7 | yes | yes: period symbols and pairing | text of `main`, citation unchanged |
| 0.2 | ModularCurvesPartII §5.12 | yes, "The cyclotomic structure of `X_H`" | yes: the Weil-pairing map `det` to the cyclotomic integers and `e_n((P,Q)ᵗ·g) = e_n(P,Q)^(det g)` | untouched *Needs:* line |
| 0.2 | ModularCurves §5B | yes: the supplier's table of former numbers maps Layer 5B to §5.2, "Full ordered bases and fixed pairing" | yes: full level structures as ordered bases with fixed Weil pairing | untouched *Needs:* line; the former id stays valid through that table |
| 0.2 | PadicFamilies §4.0.1 | yes, "Geometric classes, moments and norm relations" | yes: the theta unit with smoothing parameter c and its isogeny (multiplication) norm identity | untouched *Needs:* line |
| 2.3 | PadicFamilies §4.0.1 | yes | yes: the ordered Beilinson symbols, their Chern moment map, finite-étale transfers, the `p`-level trace relation and the conductor norm factors | untouched *Needs:* line |
| 2.3 | ModularCurvesPartII §§9.1–9.2, 14.1 | yes: "Compactified Hecke degeneracy maps", "Diamond operators", "Geometric weight coefficient systems" | yes: the two degeneracy maps and their degrees, the diamond operators, `Sym^r` of `R¹f_*` with integral lattices and duals kept | untouched *Needs:* line |
| 2.3 | SelmerIwasawaCohomology §§3.1, 3.5 | yes: "Iwasawa cohomology", "Universal norms are unramified away from `p`" | yes: Iwasawa cohomology as a corestriction limit for finite-type lattices; norm-compatible classes unramified at `ℓ ≠ p` | untouched *Needs:* line |
| 3.3 | PadicFamilies §4.0.1 | yes | yes: the theta units, Siegel units by torsion evaluation and their Tate `q`-expansion normalisation | *Needs:* line changed only by the items put before it |
| 3.3 | AutomorphicGaloisRepresentations §§1.2, 1.5 | yes: "Parabolic realisations", "Rank-two newform realisation" | yes: the parabolic Betti and de Rham realisations with their comparison, and the rank-two factor of a newform with coefficient descent | *Needs:* line, citation unchanged |
| 4.1a | AutomorphicGaloisRepresentations §5.1 | yes | yes, as in the previous review | the pull request's own |

- The folder at this head equals the folder on `main` (`d39b787`) plus the pull request's change, and that change is line for line the one read at `dd70a50` (55 insertions, 1 deletion in `README.md`); `Suggested.lean`, `STATUS.md` and `PROGRESS.md` are `main`'s.
- Source locators checked against the text: 2 (BrownGhate2003 Theorem 3.3.1 and its reference to Ribet's Theorem 6). The seeded sample (0.3, 0.4, 3.1, 4.1a, 4.2, 4.6, 5.2, 5.3, 5.6, 6.4, 6.5, 7.2, 7.4, 7.6, 7.9) meets the changed passages nowhere; 4.1a, the pull request's own section, is unchanged since the previous review, which read it in full.
- Library declarations opened at the pin: `WeierstrassCurve.pointGaloisAction` in `TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/Galois/Basic.lean`, the path the README and the import now give.
- Cross-roadmap citations resolved: 17 (the table above), all on `main`.
- Record against the merge base: 8 layers at the merge base and at the head, same ids and titles; §4.1a is the only new id.
- Overlap check: read ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII, BeilinsonFlach; nothing shared. The open revision #5337 of this roadmap adds a Layer 3a and conflicts in one line (C01); it neither owns nor drops §4.1a.
- Dependency check: `depcheck: 37 roadmaps, 182 edges, 0 problem(s)`; no UPWARD or CYCLE line; no supplier added or dropped by the pull request in this folder.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: two `declaration uses sorry` warnings (lines 50 and 75), nothing else. Pull-request text: its sentences on this folder ("KatoEulerSystems §4.1a in 13.1", among the five sections added to suppliers of BernoulliBoundsForClassGroupEigenspaces, and "its 14.1 of KatoEulerSystems §7.9") agree with the head.

Source independence: changed passages only; 3 passages compared with 1 source (BrownGhate2003 Theorem 3.3.1 and the lines before it, against 4.1a), none shared; the other changed passages are `main`'s convention paragraphs, which cite no source text. Largest share Kato2004, as on `main`; arrangement not compared, since no layer is added, removed or reordered.

Research link: §4.1a is the splitting theorem of Brown–Ghate (2003), and of Ribet (1981) in weight two, for the endomorphism algebra of a modular motive at ordinary places; with 4.1 (Momose 1981, Ribet 1985, Loeffler 2017) it gives the admissibility hypothesis of Kato (2004), Theorems 12.4 and 14.2. Rests on the README and the sources read.

## Not verifiable

- Ribet, Math. Ann. 253 (1980), Theorem 5.1, and Momose 1981, Theorem 4.1: not opened; the README cites them "as stated in Brown–Ghate, Theorem 2.3.6" (as in the previous review).

## Source issues

- **Misprint** in BrownGhate2003 at Example 4.3.4, p. 1674: the source says the square of the fifth coefficient of the weight-three level-38 form is −8; it should be `a₅ = −1` (so `a₅² = 1`), −8 being `a₃²`; affects nothing.

## For the human reviewers

- none

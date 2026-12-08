# Review of TensorMoritaAndCentres (pull request #4743 at b07963f)

**Verdict:** accepted

**Summary.** Accepted: no finding, new or carried over. This is an incremental re-review of the 61 lines changed since `41d4f08`; they repair both small corrections and all four format notes of the previous review (library attributions, supplier section numbers on the *Needs:* lines, the `C` of the function-algebra Check, the module docstring), and change no mathematical statement. There is one format note, not blocking; three points are left for the human reviewers.

## N01 — "coequalizers" on the *Needs:* line of 0.1 has no section of its own

The *Needs:* line of 0.1 (line 48) cites FiniteTensorAndExactModuleCategories §§0.2, 1.2 "for exact tensoring, coequalizers and algebra modules". §0.2 is tensor exactness and §1.2 is algebra-object modules; the coequalizers come from the finite abelian structure of that roadmap's §0.1. Adding §0.1 to the list would make the three items and the three sections correspond.

## Previous findings

- C01 — repaired: "`Bimod.tensorBimod` and `Bimod.monBicategory` from `Mathlib/CategoryTheory/Monoidal/Bimod.lean`. `TauCeti/CategoryTheory/Monoidal/Bimod.lean` supplies `Bimod.monoidalCategory`"; contracts cite `TauCeti/CategoryTheory/Monoidal/Mod/Bimodule.lean`. All three resolve at the pins.
- C02 — repaired: the docstring no longer cites PivotalSpherical 11.6 or a ledger; it ends "the headlines cannot be stated before those constructions".
- N01 — repaired: "PivotalSpherical §6.4 is the split semisimple Deligne product owner"; the authorship paragraph now ends "Drafting was AI-assisted."
- N02 — repaired: *Needs:* lines of 0.1, 0.2, 1.1, 1.2 cite §§0.2, 1.2; §§3.2, 2.2; §§0.3, 2.2; §3.2. References give "[CSZ] … Theorem 7.1", and the last two entries are no longer bullets.
- N03 — repaired: "For `C=Rep(G)`, `D=Vec_G`, the forgotten function algebra is already a simple algebra object under the regular action."
- N04 — repaired: the docstring says "The roadmap and source/API contracts are in `README.md`" and names "the double-dual theorem of 1.2" beside 2.2 and 3.3.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| Check 4, second sentence (changed) | `C=Rep(G)`, `D=Vec_G`; control `C=Vec_G` | `Fun(G)` under translation: ideals are functions vanishing on `S⊆G`, stable iff `S=∅` or `G`; dim `|G| = FPdim(Vec_G)`. Control: `k^G` in degree `e`, `|G|` unit factors | true with the `C` now stated; the old reading excluded | none |
| 0.1 and contracts: `Bimod.monoidalCategory` "under coequalizer and tensor-preservation hypotheses" | Tau Ceti file at the pin | instance on `Bimod R R` under `HasCoequalizers C` and `PreservesColimitsOfSize.{0,0}` of `tensorLeft X`, `tensorRight X` | README wording matches the instance's binders | none |
| 0.2 *Needs:* §§3.2, 2.2 "reconstruction and exactness of module functors" | supplier at its open head | §3.2: `M ≌ RightMod_C([m,m])` under right-exact `[m,-]` and generator; §2.2: additive module functor with exact source is exact | each section states what it is cited for | none |
| 1.1 *Needs:* §§0.3, 2.2 "module adjoints" | supplier at its open head | §0.3: right-exact linear functors of finite categories have right adjoints; §2.2: module structures on adjoints, unit/counit module transformations | supported | none |
| 3.3 simple ⇒ exact, [CSZ] Theorem 7.1 (reference entry changed) | CSZ line 843; `A=k[ε]/(ε²)` in `Vec` | Thm 7.1: exact ⇔ `Rad=0` ⇔ no nonzero nilpotent ideals ⇔ finite product of simple algebras. `(ε)` nilpotent, `A`-mod not semisimple, so not exact: consistent | locator right | none |

Rows for the untouched statements stand as in the previous review, of `41d4f08`.

- Source locators checked against the text: [CSZ] Theorem 7.1 (CSZ line 843). The [OU] and [EGNO] locators in the changed lines are unchanged in number (only the arXiv version and link were added) and stand as read in the previous review.
- Seeded sample: 0.1, 0.2, 1.1, 1.2 fall in changed passages (their *Needs:* lines) and were checked there; 2.1–3.3 are untouched apart from Check 4 and the reference entries.
- Library declarations opened at the pins: `Bimod.tensorBimod`, `Bimod.monBicategory` (`Mathlib/CategoryTheory/Monoidal/Bimod.lean`); `Bimod.monoidalCategory` (`TauCeti/CategoryTheory/Monoidal/Bimod.lean`); `toBimod`, `fullyFaithfulToBimod` (`TauCeti/CategoryTheory/Monoidal/Mod/Bimodule.lean`).
- Cross-roadmap citations resolved: FiniteTensorAndExactModuleCategories §§0.2, 0.3, 1.2, 2.2, 3.2 at its open head (a new folder; it names this roadmap only as a consumer of its §0.4); PivotalSpherical §6.4 on main.
- Dependency check output: `depcheck: 49 roadmaps, 186 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` elaborates with no message (no declaration, so no one-tactic probe and no `#check` comparison). Nothing changed outside the folder.
- Pull request text read against this head: the supplier, its sections, the four sources, the three files and the statement that `Suggested.lean` states no theorem all agree with the head; nothing to correct.
- Overlap check: read FiniteTensorAndExactModuleCategories, TensorGroupActionsAndEquivariantization, ConcreteFusionCategories (scope and supplier sections at their open heads); nothing shared: the finite Deligne product and general Frobenius–Perron theory are owned by FiniteTensorAndExactModuleCategories and cited here; the other two consume this roadmap (§§0.1–0.2, 1.1–1.2, 2.1–3.2, all present at this head) and own equivariantization and the concrete pointed, Tambara–Yamagami and group-theoretical classifications.
- Source independence: changed passages only; 4 passages compared with 2 sources (CSZ, EGNO), none shared; largest share EGNO as before; no layer added, removed or reordered, so the arrangement was not compared again.
- Research link: Layer 3 is the centre criterion of [EGNO] Theorem 8.12.3, whose converse is proved as in Ostrik–Utiralova (2026, Corollary 5.14) from the simple-algebra theorem of Coulembier–Stroiński–Zorman (2025); Layer 2.1 is the balanced product of Douglas–Schommer-Pries–Snyder (2014). Rests on the sources read.

## Not verifiable

- The description's account of earlier elaboration runs elsewhere ("OD jobs targets-01/targets-02") cannot be checked from the repository; the file was elaborated again here at the pins.

## Source issues

- **Error** in EGNO at the proof of Theorem 8.12.3, printed pp. 223–224: the source says the category of `L`-modules in `C` is exact because it is exact over `C ⊠ C^op`; it should not restrict exactness to one factor, which fails in general; affects the proof; corrected in print at the authors' list of corrections (entry for pp. 223–224), which refers to Ostrik–Utiralova, arXiv:2602.10519, Corollary 5.14 and Remark 5.15.
- **Misprint** in EGNO at the proof of Theorem 7.16.6, printed p. 168: the source says Proposition 7.16.5(i) gives the dimension of `I(1)`; it should be 7.16.5(ii); affects nothing; corrected in print at the authors' list of corrections (entry for p. 168).
- **Misprint** in OU at Corollary 5.14: the source says the algebra `Δ` in the unbraided category is indecomposable commutative exact; it should be an indecomposable exact algebra, as in Theorem 5.13; affects nothing.

## For the human reviewers

- [DSPS], [CSZ] and [OU] are cited in their arXiv versions only; [OU] (arXiv:2602.10519v2, 2026) is a preprint, and the converse of the headline criterion rests on it and on [CSZ].
- The README's opening (lines 17–20) and the description credit a named person and an AI drafting tool; whether such a paragraph belongs in a roadmap is yours to decide.
- `Suggested.lean` states no theorem: every headline needs the dual tensor category or the general Frobenius–Perron dimension, neither at the pins; the acceptance test is therefore empty until the supplier's and this roadmap's carriers exist.

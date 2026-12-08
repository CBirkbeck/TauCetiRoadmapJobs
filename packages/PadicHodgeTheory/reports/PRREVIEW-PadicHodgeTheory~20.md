# Review of PadicHodgeTheory (pull request #4656 at cfef960)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `dbc05b1`. The previous report had no finding, small correction or format note. The change makes §0.3 import the unique `K₀`-algebra lift `K̄→B_dR⁺` from PadicPeriodRings §3.1 instead of constructing it, and adds the matching clause to the supplier contract; PadicPeriodRings §3.1 at this head states that lift with uniqueness, finite-extension compatibility and Galois equivariance, so both citations resolve. No finding, no small correction and no format note; one more movement of ownership is noted for the human reviewers.

## Previous findings

- none: the previous report (of `dbc05b1`) carried no finding, small correction or format note.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §0.3 (line 87): the unique `K₀`-algebra lift `K̄→B_dR⁺` of `K̄⊂C`, `G_K`-equivariant, compatible with finite extensions, supplied by PadicPeriodRings §3.1 | `K=ℚ_p(√p)`, `K₀=ℚ_p`, all `p` including 2; `g(√p)=−√p`; `K=K₀`; wrong model `√p↦[(p^♭)^{1/2}]` | `P=X²−p`, `P′(√p)=2√p≠0` in `C`: one root in `B_dR⁺` over `√p`; `g∘s∘g⁻¹` is a `K₀`-lift, so equals `s`; wrong model squares to `[p^♭]≠p` (`ξ=[p^♭]−p≠0`) | holds; uniqueness forces equivariance and restriction to each finite `L`; supplier §3.1 states exactly these clauses |
| Supplier contract (line 1515): "§3.1 also supplies the unique `K₀`-algebra lift `K̄→B_dR⁺`, compatible with finite extensions and the Galois action" | PadicPeriodRings §3.1 at this head, against §§3.2, 3.3, 7.1 | §3.1 constructs the lift, proves inclusion compatibility, restriction to `K`, `G_K`-equivariance, theta identity; §§3.2–3.3 do not; §7.1 only uses it | the section states what is cited |

The rows for untouched statements stand as in the previous review, of `dbc05b1`.

Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, CohomologyComparisons; as in the previous review, the stable-period-line classification is owned by PadicPeriodRings §7.2 and the full logarithm on `K̄ˣ` by §0.5 here; the algebraic-closure lift `K̄→B_dR⁺` now has the single owner PadicPeriodRings §3.1 (this roadmap's §0.3 and ShortGRH/CrystallineRepresentationsAndKisinModules line 2659 both cite it there); nothing else shared.

Dependency check output: `depcheck: 48 roadmaps, 199 edges, 0 problem(s)`; no UPWARD or CYCLE line.

Source independence: changed passages only; 2 passages read (the import sentence of §0.3 and the added clause of the supplier contract), neither carries a source locator or wording a source could share, so 0 sources compared anew; largest share BC, about 33 of the README's locators, FO next with about 28 and not readable; contents not compared, since no layer is added, removed or reordered.

Research link: The README's summary and sources place the roadmap in Fontaine's period-ring theory and the comparison theorems: Scholze's de Rham comparison for rigid spaces, the crystalline and semistable comparisons (Tsuji; Colmez–Nizioł), Colmez–Fontaine's weakly admissible ⇒ admissible, and Coleman–Iovita's criterion for good reduction of abelian varieties. Rests on the README.

- Source locators checked against the text: none; the diff changes no locator (BC Lemmas 4.4.10, 4.4.12 beside the changed sentence are untouched) and the seeded sample falls in no changed passage.
- Library declarations opened: none; no Lean changed.
- Cross-roadmap citations resolved: 2, both PadicPeriodRings §3.1 (README lines 87 and 1515), read at this head.
- Merge base against head: 10 layers at both, no heading removed or added, no Lean declaration changed; the folder differs from the previous head in README lines 87 and 1515 only.
- Automatic checks: all passed on this head; elaboration of `Suggested.lean` exits 0 with `sorry` (line 70) the only warning.
- Changes outside the folder: the pull request's change against main touches 50 files, all in roadmap folders that are its own; the other files that differ from `dbc05b1` come from merging main.
- Pull request text: read against this head; its sentence that the algebraic-closure lift "is supplied in §3.1; PadicHodgeTheory retains the full logarithm and its branch comparisons" matches lines 87 and 89; no sentence contradicted.

## Not verifiable

- Fontaine, *Le corps des périodes p-adiques* (Astérisque 223), Theorem 4.2.4, p. 86, and §§4.3.2–4.3.3, pp. 87–89, cited in §0.5: no legal copy found (as in the previous review); not touched by this change.
- Fontaine–Ouyang, *Theory of p-adic Galois representations*: no legal copy found; its locators (none in the changed passages) were not checked.

## Source issues

- none

## For the human reviewers

- **Decision applied.** The two changed citations of PadicPeriodRings (§3.1, README lines 87 and 1515) were checked against its new numbers (decision of 2026-12-08): §3.1 states the algebraic-closure lift; no old number was asked back.
- **Scope of the record.** At the merge base §0.3 constructed the lift `K̄→B_dR⁺` by Hensel lifting; at this head (line 87) it is imported from PadicPeriodRings §3.1, as §§3.1, 3.5 and 0.5 already import their moved routes. The statement stays.
- **Not tested.** Fontaine–Ouyang, the second most cited source (about 28 locators against Brinon–Conrad's 33), could not be read legally; wording was compared with Brinon–Conrad only.

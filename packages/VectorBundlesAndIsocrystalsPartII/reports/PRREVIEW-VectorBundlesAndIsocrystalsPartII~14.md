# Review of VectorBundlesAndIsocrystalsPartII (pull request #7285 at c60d14a)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `d021023`. The four changed lines (the proof route and `*Needs:*` line of §5.5, the Dependencies of Layer 5, and the LocallyAnalyticDistributions bullet of the scope section) replace "§§0.0–0.3 and Layer 1" by "§§0.0, 0.1, 0.2 and 0.3"; each was read against LocallyAnalyticDistributions at this head and against the mathematics of §5.5, and the narrowed sections do supply everything the example uses. There is no finding; one small correction (the supplier-contract paragraph still names Layer 1) and one format note on untouched text, neither blocking. Nothing is left for a human to decide.

## C01 — The supplier contract for LocallyAnalyticDistributions still says that Layer 1 supplies the function and distribution spaces

The last sentence of `### From TauCetiRoadmap.LocallyAnalyticDistributions` (line 1229) reads "Sections 0.1 and 0.3 and Layer 1 supply locally analytic functions, continuous functions, distributions, measures and their analytic-stage and strong dual topologies over `ℚ_p`." After this change no `*Needs:*` line, no Dependencies paragraph and no scope bullet of the roadmap cites Layer 1, so a reader of the contracts finds a supplier that nothing consumes, and the description's sentence "It updates the supplier summaries to match the individual targets" does not hold for this paragraph.

The sentence was already imprecise: Layer 1 of LocallyAnalyticDistributions is the unbounded Amice transform and the operations on distributions, and none of the listed objects is stated there (`LA` and `C⁰` with their topologies are in §0.1, the strong dual as the projective limit of the Banach-stage duals in §0.3, *Strong duality for analytic compact-type spaces*). "Sections 0.1 and 0.3 supply …" makes the paragraph agree with the changed lines.

## N01 — Untouched text: `README.md`, §2.15 (line 502), the locator "Theorem 9.8 proof, p.57"

The rest of the README writes "Corollary 3.18 and proof, p. 18" and "proof of Lemma 3.26, pp. 19–20"; "(the presentation used in the proof of CN25, Theorem 9.8, p. 57)" would match. For a separate pull request.

## Previous findings

- none: the previous review of this folder had no finding and no small correction open. Its format note on the locator of §2.15 stands in untouched text and is N01 above.

## Verified sound

| Statement | Instances tried | Computed value | Comparison value | Result | Change |
| --- | --- | --- | --- | --- | --- |
| §5.5 (changed route and `*Needs:*`): `X = [LA(ℤ_p,ℚ_p) → C(ℤ_p,ℚ_p)]`, `Hom(X,ℚ_p) = 0`, `Ext¹(X,ℚ_p) = D/Mes` | Apply `Hom(−,ℚ_p)`; test distribution `f ↦ f′(0)`; `J = id` | `Hom(X,ℚ_p) = ker(Mes → D) = 0` (a measure zero on the dense `LA` is zero); `Ext¹ = coker(Mes → D)` since `Ext¹(C⁰,ℚ_p) = 0` | CN25 Remark 4.8(ii) (CN25 line 1044–1052, printed p. 22): same four-term sequence, same value | Agree | none |
| §5.5: `D/Mes ≠ 0` | `f_n = p^n·(x/p^(2n))·1_(p^(2n)ℤ_p)` | `‖f_n‖_sup = p^(−n) → 0`, `f_n′(0) = p^(−n)`, of norm `p^n → ∞`: `δ₀′` is not a measure | LocallyAnalyticDistributions Layer 0 Examples: derivative at zero is a distribution, not a bounded measure | Agree | none |
| §5.5: zero is dense in `D/Mes`, from §§0.2 and 0.3 alone (no Layer 1) | A continuous functional on `D` vanishing on every `δ_a` | By strong biduality (§0.3) it is some `f ∈ LA` with `f(a) = 0` for all `a`, so `f = 0`; Hahn–Banach over `ℚ_p` (§0.2) gives density of the span of Dirac measures | Via Layer 1 (Amice): polynomials in `T` are dense in `R⁺` and are bounded; same conclusion, not needed | Layer 1 not needed | none |
| §5.5 Check: `J = id_(C⁰)` gives `X = 0` | `J = id` | `Hom = ker(id) = 0`, `Ext¹ = coker(id) = 0` | Check says `X = 0` | Agree | none |
| Layer 5 Dependencies and scope bullet (changed) | Every `*Needs:*` line of Layer 5 and of the README citing LocallyAnalyticDistributions | Sections cited across the README: 0.0, 0.1, 0.2, 0.3 only; Layer 1 on no `*Needs:*` line at this head | Changed lines list §§0.0, 0.1, 0.2 and 0.3 | Agree; contract paragraph lags (C01) | C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §5.5 | LocallyAnalyticDistributions §0.0 | yes | yes: NACvx, strict derived category, *Left hearts and strict exactness* | used for the left-heart cokernel |
| §5.5 | LocallyAnalyticDistributions §0.1 | yes | yes: *The locally analytic topology is finer*: `LA ⊂ C⁰` continuous, dense, inductive-limit topology strictly finer (so `J` is not strict) | closed subfield `L ⊆ ℂ_p`, covers `ℚ_p` |
| §5.5 | LocallyAnalyticDistributions §0.2 | yes | yes: *Strict sequences and left-heart extensions*, *Extensions of Banach spaces*, *Splitting under spherical completeness or separability*, Hahn–Banach | gives `Ext¹(C⁰,ℚ_p) = 0` over spherically complete `ℚ_p` |
| §5.5 | LocallyAnalyticDistributions §0.3 | yes | yes: *Strong duality for analytic compact-type spaces*: strong dual is the projective limit of the Banach-stage duals, biduality, finite `K/ℚ_p` | the topology on `D` the route names |
| Layer 5 Dependencies | LocallyAnalyticDistributions §§0.0, 0.1, 0.2 and 0.3 | yes | yes, as the four rows above | no Layer 5 section cites anything else of that roadmap |

- Source locators read: 1 (CN25 Remark 4.8(ii), printed p. 22, the locator of the changed section). The README flags no locator as unverified; no target of the seeded sample lies in the changed or affected passages.
- Cross-roadmap citations resolved: 4 sections of LocallyAnalyticDistributions at this head (the pull request changes only Dependencies and consumer lines of that folder; §§0.0–0.3 are as on `main`).
- Record: 7 layers at the merge base and at the head, same ids and titles; no heading and no Lean declaration added, removed or restated.
- Dependency check: `depcheck: 52 roadmaps, 184 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against d02102314ffe (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed. Elaboration of `Suggested.lean` (unchanged): two `sorry` warnings (lines 62 and 83), nothing else; the three elaborated signatures agree with the README as before.
- Pull request text against this head: the title and the first paragraph describe this folder's change (whole-layer citation narrowed); no section, headline or declaration is removed and no supplier is added or dropped. One sentence does not hold for this folder's contract paragraph (C01). The pull request changes nothing outside the eight folders named as its own.
- `metadata.toml`: `core = true`, unchanged.

Overlap check: read CstConjectureForDaggerVarieties, PadicHodgeTheory, PadicPeriodRings and VectorBundlesAndIsocrystals; nothing shared that the change touches (the left heart, `LA`, `C⁰`, `D` and `Mes` are owned by LocallyAnalyticDistributions and cited). One other open pull request changes this roadmap (the bump of the Tau Ceti pin); the two heads merge cleanly. No open pull request drops an id this roadmap cites, and this pull request drops none.

Source independence: changed passages only; 2 passages (the route sentence and the scope bullet) compared with 1 source, CN25 Remark 4.8(ii), none shared; largest share CN25 (about 70 mentions in the README); no layer added, removed or reordered, so contents not compared.

Research link: Layers 0–1 are Fontaine's almost `C_p`-representations (Fontaine, 2003); Layers 2–6 are the Topological Vector Spaces, quasi-Banach–Colmez spaces and period-valued height of Colmez–Nizioł (2025), built for their `C_st`-conjecture. Rests on the README Summary and CN25, §4.

Scope: mainstream mathematics — the change adds no section, target or source. Headline notions: Fontaine, Presque `C_p`-représentations, Documenta Math. Extra Volume Kato (2003), venue read on the paper's first page; Colmez (2002) and Fargues–Fontaine (Astérisque, 2018) as the README gives them, not re-verified; Colmez–Nizioł (2025) is a preprint resting on these.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none

# Review of BreuilKisinModules (pull request #4656 at 30a5c54)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 39 changed lines since `e13c39f`. The change replaces the old PadicPeriodRings section numbers by the new ones in fourteen places of the README and one line of the `Suggested.lean` docstring; each new citation was read against PadicPeriodRings at this head, and the conventions that pass through them (the branch `log π = 0`, the sign and scale of the monodromy, the semistable and crystalline predicates, `A_max`) were recomputed against the suppliers as they are at this head. No stated result changes and nothing is false or unowned, so the folder is ready for a human's approval. There is one small correction and one format note, neither blocking, and one question; nothing is left for a human to decide.

## C01 — The narrowed *Needs:* lines of 3.1 and 6.3 no longer reach the embedding `K ⊗_{K₀} B_st → B_dR` that both statements use

An implementer who reads the *Needs:* line of 3.1 or 6.3 is no longer sent to the section that fixes the filtration those statements are about. The statement of 3.1 takes "the filtration of `K ⊗_{K₀} B⁺_st` of *Conventions*", and 6.3 identifies `D_K ≅ D_dR(V)` by "the embedding `K ⊗_{K₀} B_st → B_dR` of *Conventions*"; *Conventions* (line 116) and the supplier contract (line 1318) place that embedding in PadicPeriodRings §§5.4–5.5. Before the change both lines cited the old §4.1, which contained it. Now 3.1 (line 460) lists `§§4.1–4.3, 5.1, 5.5, 6.1–6.2`, without §5.4 and without the de Rham ring of §§3.1–3.3, and 6.3 (line 1057) lists `§§3.1–3.3, 4.1–4.3, 5.1`, without §§5.4–5.5. The *Dependencies* of Layer 3 (line 585) and of Layer 6 (line 1073) omit §5.4 in the same way.

Smallest repair: add `5.4` (and `3.1–3.3`) to the PadicPeriodRings list of 3.1 and of the Layer 3 *Dependencies*, `5.4–5.5` to that of 6.3, and `5.4` to the Layer 6 *Dependencies*. The line of 6.1 (line 1001) has the same kind of omission (`B⁺_cris` is §5.1 and `log[π♭] ∈ B_st` is §5.5, while it lists §§4.1–4.3 only), but there the old line, `§3`, already omitted them, so the change did not introduce it.

## N01 — Form of the new lines

The rewritten sentence under *From Mathlib* (line 1259) writes its mathematics outside code spans and in notation the README does not use elsewhere ("every K of the Conventions", "K→Cp" for `K → ℂ_p`), and "the Conventions" does not say whose (this README's and the supplier's agree, so nothing is lost). Five rewritten README lines (1073, 1259, 1317, 1318, and 369) run to 118–146 characters where the file wraps near 110, and line 14 of the `Suggested.lean` docstring is 117 characters.

## Questions for the author

- *Conventions* and the supplier contract cite PadicPeriodRings §§5.4–5.5 for the embedding `K ⊗_{K₀} B_st → B_dR`. At this head §5.4 states the injectivity of `K ⊗_{K₀} B_max⁺ → B_dR⁺` and the crystalline tensor embedding, and §5.5 the injective `B_st → B_dR` for a chosen branch with its change of branch; the injectivity of the tensor map from `K ⊗_{K₀} B_st` (the transcendence of the logarithm over `Frac(K ⊗ B_cris)`) is used in PadicPeriodRings §7.3 with §§5.4–5.5 as its *Needs:* but is written as a target only in PadicHodgeTheory §0.5. Is §5.5 meant to own it for every `K`? The same sentences stood in the old §4.1, so the citation here is a faithful renumbering; what I could not settle is which roadmap is intended to prove the tensor statement outside finite `K/ℚ_p`.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Old → new numbering of PadicPeriodRings | every citation the diff changes (14 README places, 1 docstring line) | old §1.1–1.2 → 1.1–1.2; §1.5 → 3.1–3.3; §3 → 4.1–4.3; §4.1 → 5.1–5.6; §4.2 → 6.1–6.3; §4.3 → 7.1–7.4; all cited ids are headings at this head | holds; C01 for two narrowed lists |
| *Conventions*: `A_cris`, `B⁺_cris`, `B_st` | each carrier against its section | `A_cris`: completed envelope, §4.3 and §5.1; `B⁺_cris = A_cris[1/p]`: §5.1; `B_st = B_cris[u]`: §5.5 | holds |
| *Conventions*: branch `log π = 0` (line 116) | `K = ℚ_p`, `π = p(1 + p)`, `e = 1` | `log π = 0` gives `log_K(p) = −log(1 + p) ≠ 0`; branches differ on `y₁` by `log(1 + p)·y₀`, as the last Check of 3.2 says; §5.5 supplies the change of branch | holds |
| *Conventions*: monodromy against §5.5 and PadicHodgeTheory §0.5 | `u = log[p♭]`, `log[π♭]` | `N_p(u) = −1`, `u ≡ e·log[π♭]` mod `B_cris`, so `N_p(log[π♭]) = −1/e`; README's `N = −e·N_p` gives `N(log[π♭]) = 1`; `Nφ = pφN` kept | holds |
| 2.2 (*Needs:* changed) | `T = ℤ_p(1)`; `T = ℤ_p` | `D_dR = K·t^{−1}`, `Ξ = ξ^{−1}(T ⊗ B⁺_dR)`; `D_dR = K`, `Ξ = B⁺_dR`; crystalline ⇒ de Rham is §7.3, `D_dR` §6.1 | holds |
| 3.1, 6.3 (*Needs:* changed) | sections the statements use | filtration of `K ⊗ B⁺_st`: pullback along the embedding of §§5.4–5.5 into `B_dR` of §§3.1–3.3; lists give 5.5 only (3.1), neither (6.3) | C01 |
| 3.3 (*Needs:* changed) | `A_cris`, `B⁺_cris`, `log[π♭]`, `D_st` | §4.3 and §5.1; §5.1; §5.5; §§6.1–6.2: the old `§§3, 4.1–4.2` renumbered exactly | holds |
| 4.3 (*Needs:* changed): `A_max` | `K = ℚ_p`, `E = u − p`; general `E` | §5.2: completion of `A_inf[I/p]`, `I = ker θ`; `ι₀(E) ≡ [π♭]^e` mod `p`, of valuation `1`, generates `I`; `ξ = [p♭] − p` for `ℚ_p`; same ring, injects in `B⁺_dR` | holds |
| 5.3 (*Needs:* changed): semistable by dimension | `V = 0`; `ℚ_p(1)`; ramified finite-order character | `α_st` bijective, `0 = 0`; `D_st = K₀t^{−1}`, `1 = 1`; `D_st = 0 ≠ 1`, `α_st` not onto; §7.3 proves predicate ⟺ dimension equality for finite-dimensional continuous `V` | holds |
| 6.1 (*Needs:* changed) | old `§3` | old §3 is the divided-power envelope, now §§4.1–4.3; `B⁺_cris`, `B_st` reached through PadicHodgeTheory §0.5 as before | holds; noted in C01 |
| *From Mathlib* (line 1259) | `K = Frac W(𝔽_p(s)^perf)` | topology §3.2, Galois action §3.1 for every `K`; this `K` has no valued embedding in `ℂ_p` (§2.1, Checks), so the comparison clause is rightly conditional | holds; form N01 |
| Docstring of `Suggested.lean`, bullet on §1.2 | `B_st`, `D_st`, predicate | §5.5; §6.1; §7.3; pinned Tau Ceti has no `ACris`, `BCris` or representation-theoretic semistable predicate (search of the pinned tree) | holds |
| Declared gaps | both slugs | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.15 still prints `x ↦ c_E Eφ(x)`; PadicHodgeTheory §0.6 still opens "For finite `K/ℚ_p`" | both still real |

- Previous review (of the pull request that added the roadmap): no findings; its small corrections C02–C06 are repaired in the text on `main` ("in the basis `s(d_j)`" in 5.5; "Du–Liu do not state (c), which is proved here" in 7.3; "`τ` moves `s(y₁)` by `−t·s(y₀)`" and "for `x ∈ 1 ⊗ D`" in Layer 3; "`τ` is taken to be the topological generator of `Gal(L/K(μ_{p^∞}))`" in *Conventions*; "`φ^{−1}(μ) ↦ 0`" in 4.2). Its C01 concerned the description of that earlier pull request.
- Record: the README at the merge base and at the head have the same 7 layers and the same headings; no layer, item or Lean declaration removed, renumbered or retitled.
- Cross-roadmap citations resolved at this head: all 14 changed PadicPeriodRings citations (sections 1.1, 1.2, 2.1, 3.1–3.3, 4.1–4.3, 5.1, 5.2, 5.4, 5.5, 6.1, 6.2, 7.1–7.3 opened and read); the unchanged citations of PadicHodgeTheory §§0.5, 0.6, 3.5, FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.1, R07.4.1, R07.4.13, R07.4.15, R07.4.16, R07.4.18, R07.4.19, R07.4.31, AInfCohomology §AI.0.2 and PadicLocalLanglandsForGL2Qp §0.2 re-read where the pull request edits those roadmaps: no heading of theirs changes and each still says what this README takes from it.
- Source locators: the changed passages contain none. Of the seeded sample, the targets whose *Needs:* lines changed (2.2, 3.1, 3.3, 6.1, 6.3) had their locators re-opened: BMS2018 Lemma 3.23 (line 1320), Remark 4.29 (line 2073), Proposition 4.34 (line 2148); Liu2018 Lemma 3.1.1 (line 346), Lemma 3.1.3 (line 416), Proposition 4.2.1 (line 712).
- Automatic checks: all passed. Dependency check: `depcheck: 45 roadmaps, 200 edges, 0 problem(s)`, no UPWARD or CYCLE line. The pull request's other changes all lie in the roadmap folders it names as its own.
- Elaboration: `lake env lean` on `TauCetiRoadmap/BreuilKisinModules/Suggested.lean` exits 0 with no output. The file declares nothing (its docstring says why none of the six headline theorems is statable at the pins), so the `#check` comparison and the one-tactic probe have nothing to test; the change touches one docstring line only.
- Pull request text: the paragraph on this roadmap ("Updated that newly merged roadmap's old PadicPeriodRings references … including its docstring and supplier contract. Its explicit monodromy and logarithm-branch conversions are retained. … Documentation only.") agrees with the diff: only citations, one supplier sentence and one docstring line change, and the *Monodromy* and *filtration of `D_st`* conventions are word for word those of `main` apart from the section numbers.
- Overlap check: read PrismaticCohomologyPartIII, CohomologyComparisons, PrismaticCohomologyPartIV and ShortGRH/CrystallineRepresentationsAndKisinModules at this head; nothing shared. The change adds no object; period carriers, functors and predicates stay with PadicPeriodRings (its *Scope and ownership*), cited.

Source independence: changed passages only: 15 changed passages (14 in the README, 1 in the docstring) compared; they are lists of section numbers and one sentence on Mathlib's carriers, with no source locator and no prose from a source, none shared. Largest share DuLiu2026, 31 of about 115 source citations. Contents not compared: the diff adds, removes and reorders no layer.

Research link: Layers 5 and 7 are Liu's classification of semistable lattices by `(φ, Ĝ)`-modules (Liu 2010) in Du–Liu's prismatic form and Du–Liu's log-prismatic F-crystal equivalence (2026), the semistable analogue of Bhatt–Scholze (2023); Layer 6 is Liu's independence of the uniformiser (2018). Rests on the README Summary and its References.

## Not verifiable

- Breuil1997 and Liu2007 are recorded as uncertified and were not opened; no changed passage cites them.
- The downstream-use check belongs to a full review and was not repeated; the change alters no statement.

## Source issues

- none

## For the human reviewers

- none

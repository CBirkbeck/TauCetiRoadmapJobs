# Review of SelmerBoundsForAnticyclotomicTwists (pull request #3533 at 803f4cc)
Folder: `TauCetiRoadmap/ShortGRH/SelmerBoundsForAnticyclotomicTwists/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has 0 changed lines since `67bfd4d`, so this round read the pull request's title and description against this head and checked that the supplier sections the roadmap cites, several of which changed in the same pull request, still say what it takes from them. Accepted: there is no finding. There is no small correction and there are four format notes, three carried and one new, none blocking. One question goes to the author about the part of the description that was not available to this review, and two facts are left for the human reviewers.

## N01 — The overview writes `W(ℂ_p^♭)` where the overview's prime is `ℓ`

In the overview (`README.md`, line 31) the ambient module is `W(ℂ_p^♭) ⊗ L`, while every other sentence of the overview speaks of the prime `ℓ`; `p` is introduced only in the Conventions. Writing `W(ℂ_ℓ^♭)`, or adding "(with `p = ℓ`)", would keep the overview readable cold. Carried.

## N02 — The *Needs* lines of 3.3a and 3.7 still introduce `N(L)` by its values in `𝒦₀`

The *Needs* line of 3.3a (line 926: "and `N(L)` the `Λ[[z]]`-module of the `x ∈ N_A(L)` with `μ(x) ∈ 𝒦₀`") and that of 3.7 (line 1084) read as the definition of `N(L)`. CrystallineRepresentationsAndKisinModules §5.6 defines `N(L)` by Kisin's functor and at this head adds that it is not to be defined a second time by forms; §5.8 proves the description. The sentences are true; "which is, by §5.8, the module of the `x` …" would match the supplier. Carried.

## N03 — The *Origin* lines of 4.4 and 6.1 cite Bloch and Kato (1990) without a locator

In `README.md`, 4.4 (line 1196) and 6.1 (line 1545). Carried; CrystallineRepresentationsAndKisinModules §4.2 gives the locator of the dimension formula, which 4.4 could repeat.

## N04 — 2.3 could name the class group it defines

`Cl_Q` of 2.3 (line 443) is the class group of `U(1)` of level `Q` of IdelicReciprocityCountsAndCyclotomicClassGroups §7.1, written with finite ideles; NormsOfThetaLiftsAndExchangeIdentities §6.1 says so at this head, and 2.3 does not. A clause in 2.3 naming §7.1 (b) would also give the finiteness of `Cl_Q`, which the group ring `ℤ̄_ℓ[Cl_Q]` uses silently. For a later revision of this text; the definition is unchanged and correct.

## Questions for the author

- The description available to this review stops inside its section on CrystallineRepresentationsAndKisinModules, and up to there it does not name this folder. Does the remainder say what the pull request changes here: the valuation `v` is now the `ℓ`-adic valuation where main cuts it off at `0`, the Gauss valuation is taken from Mathlib, and the citations of that roadmap's Layer 7 become citations of its §§1.5, 3.1, 3.4, 3.5, 3.7 and 4.1? If not, one sentence would do. I could not read the text after the cut.

## Previous findings

The previous review (of `67bfd4d`) had no finding and no small correction. Its three format notes:

- N01 — not repaired: "Both are submodules of `W(ℂ_p^♭) ⊗ L`" (line 31); N01 above.
- N02 — not repaired: "and `N(L)` the `Λ[[z]]`-module of the `x ∈ N_A(L)` with" (line 926; likewise line 1084); N02 above.
- N03 — not repaired: "adapted from the dimension formula of Bloch and Kato (1990)" (line 1196; likewise line 1545); N03 above.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 2.3 `Cl_Q` against the class group of level `Q` of IdelicReciprocity §7.1, which Norms §6.1 identifies with it at this head | projection of `U(1)(𝔸_E)` to finite parts; `E = ℚ(i)`, `Q = ∅` | kernel of `U(1)(𝔸) → Cl_Q` is rational points · `U(1)_Q` (no condition at infinity): same group. `ℚ(i)`: `y = a·u`, so `y/ȳ` trivial; order `1` divides `h_E = 1` | agrees |
| 6.1: continuity of potentially crystalline actions, cited as Crystalline §3.5 (g), after that roadmap regained its Layer 7 | §3.5 (g) and §7.2 (e) at this head | same statement; the proof route of 7.2 reads "(a)–(e) are 3.5 (c)–(g)", so 7.2 (e) is 3.5 (g) | citation stands |
| Description: Layer 7 of Crystalline "keeps all six sections and 29 lettered statements" | headings and letters of Layer 7 at this head | 7.1: 7; 7.2: 7; 7.3: 4; 7.4: 5; 7.5: 3; 7.6: 3; total `29` in six sections | true |
| Description: "now covers the 25 roadmaps of the family" | folders of `TauCetiRoadmap/ShortGRH/` | 30 entries, 5 of them index files: `25` | true |
| Conventions: `v_ρ` additive by `Polynomial.gaussNorm_mul` (cited text; pins unchanged) | `g = ℓ + Y`, `h = 1 + ℓY`, `ρ = 1/2` | `v_ρ(g) = 1/2`, `v_ρ(h) = 0`; `gh = ℓ + (1+ℓ²)Y + ℓY²`: `min(1, 1/2, 2) = 1/2` | true |

The rows for the untouched statements stand as in the previous review, of `67bfd4d`.

- Supplier sections cited by this roadmap and re-resolved at this head: CrystallineRepresentationsAndKisinModules §§1.3, 1.5 (e), 2.3, 2.4, 3.1, 3.4 (g)–(j), 3.5 (d)–(h), 3.6 (c), 3.7 (g), (h), 4.1 (d)–(f), 4.2, 4.3, 5.6–5.9 (all present, with the titles this README quotes); IdelicReciprocityCountsAndCyclotomicClassGroups §§5.2, 7.4, 9.1; GaloisRepresentationsOfUnitaryEigenforms §9.2; NormsOfThetaLiftsAndExchangeIdentities §§2.5, 2.7, 4.2, 6.1. The changes to these roadmaps since `67bfd4d` (the restored Layer 7, the definition of `N(L)` in §5.6, a rewrapped proof in §5.2 of IdelicReciprocity, the class group in §6.1 of Norms) alter no statement cited here.
- Library declarations opened at the pin: `PadicAlgCl.norm_extends` (`Mathlib/NumberTheory/Padics/Complex.lean`), `Polynomial.gaussNorm`, `Polynomial.gaussNorm_mul` (`Mathlib/RingTheory/Polynomial/GaussNorm.lean`). The manifest and toolchain are unchanged since `67bfd4d`.
- Dependency check: `depcheck: 51 roadmaps, 252 edges, 0 problem(s)`; no UPWARD, no CYCLE.
- Elaboration of `Suggested.lean` with `lake env lean`: no output, exit 0. The file declares nothing (its docstring names both headlines as not statable and says which carriers are missing), so there is no `#check` comparison and no one-tactic probe.
- Record against main: 0 headings removed or added, 0 layers removed or retitled, 0 Lean declarations changed; 227 changed lines in `README.md`.
- Title and description against this head, as far as quoted: "value-field module" occurs 0 times here; no section of this folder is removed or renumbered; no supplier roadmap is added or dropped (the new citations are further sections of roadmaps cited on main, and three Mathlib declarations); the *In standard terms* paragraph of 4.8 names 6.3 and its *Needs* line does not, as the description says of such paragraphs. No sentence contradicted.
- Changes of the pull request outside the family's folders and index: none.
- Overlap check: read CongruencesOfTwistedThetaLifts, CrystallineRepresentationsAndKisinModules, IdelicReciprocityCountsAndCyclotomicClassGroups; `N(L)` is owned by CrystallineRepresentationsAndKisinModules §5.6 and cited here, the localisation `𝒩(L)` is owned here (3.3a), characters coming from `U(1)` are owned by GaloisRepresentationsOfUnitaryEigenforms §9.2 and cited here, the class group of `U(1)` of level `Q` is stated by IdelicReciprocityCountsAndCyclotomicClassGroups §7.1 and written again in 2.3 with finite ideles (N04); nothing else shared.

Source independence: changed passages only: 0 passages changed since `67bfd4d`, so none compared; largest share [ShortProof], as in the previous reviews; no layer added, removed or reordered, so contents not compared.

Research link: Layers 2–5 bound twisted Selmer groups for the congruence argument of CongruencesOfTwistedThetaLifts; Layer 6 restates them for Bloch–Kato Selmer groups (Bloch–Kato 1990), now through the Breuil–Kisin module of Kisin (2006) as CrystallineRepresentationsAndKisinModules §5.6 defines it. Rests on the README's overview and references.

## Not verifiable

- The description after the point where the copy given to this review is cut (inside its section on CrystallineRepresentationsAndKisinModules): not read.
- Bloch–Kato (1990), cited without a locator in 4.4 and 6.1: not opened.
- The seeded sample (1.1, 2.3, 3.1, 3.3–3.6, 4.3, 4.4, 4.6–4.8, 5.3, 6.3) falls in no changed passage; its locators were not opened again this round.

Automatic checks set aside as false positives: when I ran the checks myself without telling them which sibling folders belong to the pull request, the check for changes outside the folder listed the other 24 roadmaps of the family and their index; they are the pull request's own, and the worker's run, which knows this, passed every check.

## Source issues

- none

## For the human reviewers

- Status: the description says the pull request "stays a draft" until the identifications of the other roadmaps move into the sections that introduce the objects; this folder keeps its Layer 6 (Comparison with the standard theory) and cites Layer 10 of GaloisRepresentationsOfUnitaryEigenforms.
- Scope: most locators of `README.md` point into [ShortProof], an unrefereed Lean repository at a pinned commit; wording and arrangement were not compared with it this round, the folder being unchanged.

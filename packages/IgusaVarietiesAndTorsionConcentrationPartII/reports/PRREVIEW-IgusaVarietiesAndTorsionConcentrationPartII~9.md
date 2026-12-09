# Review of IgusaVarietiesAndTorsionConcentrationPartII (pull request #4856 at 0383a67)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 34 changed lines since `6efc72c`. The folder is identical to the one the previous review read, so the same change was checked again from the text: the replacement of the declared gap on the auxiliary character `ϖ` by citations of EndoscopicTransferAndUnitaryTraceComparison §6.30 (added by this pull request), and the sentence that assigns part (a) of the gap on the unitary torus to §6.30(a). Both citations are supported by §6.30 as it stands at this head, and there is no finding. Two small corrections and one format note remain from the previous review, none blocking: the scope paragraph and the *Needs:* line of §11.9 do not yet reflect that §6.30 supplies part (a); the description now states a merge order for two of the eight open pull requests that rewrite the same lines of this README, but not for the other six. Nothing is left for a human to decide beyond the final approval.

## C01 — Scope and ownership still counts part (a), the Hecke character of `F`, as missing from the suppliers, and §11.9 does not cite §6.30

A reader of the scope paragraph is told that part (a) of the third gap is still missing, while the contract it summarises says §6.30 supplies it; an implementer of §11.9 finds no section named for the `ϖ` its transfers are normalised by.

The contract for gap:unitary-torus-igusa-trace (Exact supplier contracts, line 719) ends "§6.30 (a), applied to the CM extension F/F⁺, states (a); this contract is for the rest: (b) and (c)". That is correct: with `K = F`, §6.30(a) gives `ϖ` trivial on the units outside the places above the places of `F⁺` ramified in `F`, and each of those lies above a rational prime ramified in `F`, hence in `Σ⁺_bad ⊂ Σ⁺` as §11.9 defines them. But the paragraph of Scope and ownership that this pull request rewrites (line 665) still says "Three supplier statements are needed beyond what the suppliers state" and then "It has three parts: a Hecke character `ϖ` of `F` … (part (a), the form of EndoscopicTransferAndUnitaryTraceComparison §6.3 for `F/F⁺`)". The *Needs:* line of §11.9 (line 604) cites "EndoscopicTransferAndUnitaryTraceComparison §§6.3, 6.25, 8.21 (gap:unitary-torus-igusa-trace)" without §6.30.

A repair would replace "It has three parts: a Hecke character `ϖ` of `F` restricting to the quadratic character of `F/F⁺` (part (a), the form of EndoscopicTransferAndUnitaryTraceComparison §6.3 for `F/F⁺`), Shin's stable Igusa trace identity …" by "Its part (a), a Hecke character `ϖ` of `F` restricting to the quadratic character of `F/F⁺`, is EndoscopicTransferAndUnitaryTraceComparison §6.30(a) for `F/F⁺`; the gap asks for Shin's stable Igusa trace identity …", and add §6.30 to the *Needs:* line of §11.9.

## C02 — Six open pull requests rewrite lines of this README that this pull request also changes, and the description gives no order for them

The description now settles #4628 ("Whichever of the two merges second merges `main` in and resolves those files, keeping both edits") and #4629 ("This pull request is rebased on #4629 before either merges"), both naming this README. For #4172, #4186, #4189, #4349, #4355 and #4396 it gives an order only for CongruenceSpectralGap, while saying of the rest: "The new units sit at the ends of layers or groups, away from existing text." In this README the change rewrites existing lines (534, 538 and 665), and those six heads change the same lines, where they renumber AutomorphicGaloisRepresentationsPartII AG2.2 «The Caraiani–Scholze discrete normalization».

One sentence would settle it, for example: "In IgusaVarietiesAndTorsionConcentrationPartII the change rewrites lines of §11.5 and of Scope and ownership that #4172, #4186, #4189, #4349, #4355 and #4396 also edit; whichever of a pair merges second gets `main` merged in and keeps both changes on those lines."

## N01 — Untouched text: README, throughout: locators give line numbers of a text extraction

52 lines of the README cite sources by line numbers of a text extraction that a reader of the published papers cannot resolve, for example "CS17 line 3987" in the Conventions and "Shin11 line 3470" in the contract bullet for §6.30. Each already has its theorem and printed page beside it, so the line numbers can simply be dropped, in a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| Conventions (line 37), Layer 9 opening (line 282): in Case 2 a `ϖ` ramified only in `Spl_{F/F⁺}` exists by §6.30 | Case 2 datum; `𝒦 = ℚ(i)`, `F⁺ = ℚ(√5)` | §6.30(c): `Ram_ℚ(ϖ) = S₀`; `e` multiplies in `ℚ ⊂ 𝒦 ⊂ F`, so `S₀ ⊂ Ram(F) ⊂ Spl ∩ S`. Second: `5 ≡ 5 mod 8`, 2 inert; not Case 2 | supported |
| §8.1 Check (line 81): no `ϖ` for `ℚ(√5)·ℚ(i)` | `v | 2` in `F⁺` | `F⁺_v = ℚ₂(√5)` unramified; `F⁺_v(i)` ramified, so `v` not split, `2 ∉ Spl`; `ω₂` has kernel `1 + 4ℤ₂` on `ℤ₂^×`, so `2 ∈ Ram(ϖ)` always | Check true; agrees with §6.30's second Check |
| §11.5 steps 3 and 5 (lines 534, 536), §11.5 statement (line 528): `ϖ` unramified above `q` | `q ∉ S ∪ {ℓ}` | `Ram_ℚ(ϖ) ⊂ S`, so `q ∉ Ram_ℚ(ϖ)`: one `ϖ` serves every `q`; `S′_fin = S ∪ {p}` | true |
| Contract bullet for §6.30 (line 717): `Ram ⊂ Spl`, `Ram ∩ D = ∅` for every finite `D` disjoint from `S` | `D = ∅`; `D = {q}` | `Ram ∩ D ⊂ S ∩ D = ∅` in both; archimedean exponent: §6.30(c) allows every odd `m` | true; matches §6.30(c) last sentence |
| Contract for unitary-torus-igusa-trace (line 719): §6.30(a) for `F/F⁺` states (a) | `F = ℚ(ζ₈)`, `F⁺ = ℚ(√2)` | `R = {(√2)}`, above 2, ramified in `F`: `R ⊂ Σ⁺_bad`. General: `v ∈ R` lies above a prime ramified in `F` | true; §6.30 is for any CM `K/K⁺` |
| §6.30(a) itself (supplier, same pull request): character well defined on `HU` | `x = κu`, `x ∈ 𝔸_{K⁺}^×`, `u` a unit off `R`, trivial at ∞ | `κ` real at every complex place, so `κ ∈ K⁺`; `u = x/κ ∈ 𝔸_{K⁺}^×`, `ω(x) = ω(u) = 1` | route sound |
| Overview (lines 13, 15), Scope (line 665): three gaps and their ordinals | gap slugs in the contracts | 3 slugs: division-algebra (1st), unitary-discrete-local-comparison (2nd, second statement for §11.9), unitary-torus (3rd) | counts agree; Scope's part (a) out of date (C01) |
| §11.6 (line 544); *Needs:* of §§9.1, 11.4, 11.5; dependencies of Layers 9 and 11 | the six lines | each reads "§§6.3, 6.30" or names §6.30 | consistent |
| Headline theorems §8.8(a), (b) (`Suggested.lean` lines 89, 104) | file at merge base and head | 0 diff lines; elaborates with two `sorry` warnings only | unchanged |

- Previous review (at 34bb553): no finding. Its remarks at this head: C01 not repaired (lines 665 and 604 unchanged); C02 partly repaired (the description now orders #4628 and #4629, not the other six); N01 not repaired (untouched text). The folder has no diff between 34bb553 and this head, nor has EndoscopicTransferAndUnitaryTraceComparison.
- Record against the merge base: the heading lists of the two READMEs are identical (4 layers, no heading removed, renamed or added); the change replaces text inside 17 lines. `Suggested.lean` is unchanged, so the one-tactic probes were not repeated.
- Supplier sections opened at this head (4): EndoscopicTransferAndUnitaryTraceComparison §6.30 (statement, hypotheses, route, three Checks), §6.3, §1.8; this roadmap's §8.1 (Case 2) and §11.9 (`Σ⁺_bad`). The removed slug auxiliary-character-finite-avoidance occurs nowhere under `TauCetiRoadmap/` at this head.
- Source locators checked against the text (4): Shin11 Lemma 7.1, p. 1722 (Shin11 lines 3470–3474: `Ram_ℚ(ϖ) ⊂ Spl`, no avoidance); CS17 §5.1 conditions (1)–(3) and footnote 27, p. 730 (CS17 lines 3258–3266, 3293); CS17 Theorem 6.3.1(1), p. 757 (CS17 lines 4384–4393). All agree.
- Seeded sample: §§11.4 and 11.6 contain changed lines (a *Needs:* entry and one clause on where `ϖ` comes from), covered by rows 1, 3 and 8. The other 13 targets lie in text whose statements the change does not alter.
- Dependency check: `depcheck: 47 roadmaps, 192 edges, 0 problem(s)`; no UPWARD or CYCLE line. EndoscopicTransferAndUnitaryTraceComparison is on `main`; §6.30 arrives in this pull request.
- Automatic checks: all passed at this head. Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings (lines 89, 104) and nothing else.
- Description against the head: "README files only (37); no Lean file changes" and the entry for gap:unitary-torus-igusa-trace under "Gaps that stay declared" agree with this folder; no supplier is added or dropped here.

Overlap check: read IgusaVarietiesAndTorsionConcentration, EndoscopicTransferAndUnitaryTraceComparison, AutomorphicGaloisRepresentationsPartII. The `ϖ` of Case 2 and of §11.9(a) is owned by EndoscopicTransferAndUnitaryTraceComparison §§6.3 and 6.30 and only cited here; the change moves no other object, and nothing else is shared anew. No open pull request drops an id this README cites; eight conflict textually (C02).

Source independence: changed passages only; 6 passages compared with 2 sources (CS17, Shin11), none shared beyond notation and the forced phrase "unramified outside the places above `S ∪ {ℓ}`" (CS17 Theorem 6.3.1(1)); largest share of locators CS17; no layer added, removed or reordered, so the contents were not compared again.

Research link: Layers 8–11 prove Caraiani–Scholze 2017, Theorems 1.1 and 6.3.1, on the generic part of the cohomology of compact unitary Shimura varieties; §11.9 is the genericity input of Liu–Tian–Xiao–Zhang–Zhu 2022 for Rankin–Selberg motives. Rests on the README's references and on CS17 as read.

## Not verifiable

- The proof of [Shin-BCU] Proposition 1.4, cited by part (c) of gap:unitary-torus-igusa-trace: not opened; part (c) is unchanged.
- The description's counts over the whole pull request (53 gaps, 55 units, 26 consumers): they concern other folders and were not checked here.

## Source issues

- **Misprint** in CS17 at Theorem 5.5.7, p. 747: the source says base change away from `p` is applied to the `S`-unramified Igusa class; it should be base change away from `S`, as the proof uses; affects nothing.

## For the human reviewers

- none

# Review of AutomorphicGaloisRepresentationsPartII (pull request #4656 at a7a9df2)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `ffd6ddd`. Accepted: the four rewritten citations of PadicPeriodRings (lines 112, 119, 172, 3990) were read against that roadmap's README at this head and each new id carries the object the sentence names; the Hodge–Tate sign convention of the passage was recomputed on the Tate line against the renumbered supplier sections; the seeded sample was read in AHTW although it lies outside the change. There is no finding; one small correction and two format notes, all on untouched text, do not block. Two facts are left for the humans.

## C01 — Untouched text: the AHTW page numbers in the sources of "P-ordinary arithmetic block comparison" and "Bounded boundary comparison and degree shifting" are one more than the numbers printed on the pages

A reader who opens the preprint at the pages given lands one page late. In arXiv:2607.11763v1 the running heads give: Assumption 5.2.6 on p.73, Lemma 5.2.7 on p.74, Proposition 5.2.8 on p.75, Theorem 5.2.9 on p.76 and Remark 5.2.10 on p.77 (the README, line 2907, has pp.74–78); Lemma 5.4.12 on p.96 with its proof and the paragraph after it on p.97 (line 2865 has p.97); Theorem 5.4.13(1)–(4) on pp.97–98 (lines 2865 and 2944 have pp.98–99); Lemma 5.4.18 with its proof on pp.103–106 (lines 2866, 2907 and 2944 have pp.104–107). The same shift holds for Remark 3.3.14 and Theorem 3.3.17, printed pp.38–39 (line 2778 has pp.39–40). The citations of pp.5–6, 11–12 and 17–19 are right: the printed number and the position in the file agree up to p.23 and differ by one from p.24 on. This replaces the remark of the previous review on line 2865, which also counted by position. The lines are untouched by this pull request and may be repaired separately.

## N01 — Untouched text: after "Throughout this target," the next word is lowercased even when it is a name

Lines 963 ("mantovan’s"), 1064 ("shin"), 1375 and 1900 ("cH"), 1469 and 1479 ("hLTT") and 1973 ("aG2.1a") should read Mantovan’s, Shin, CH, HLTT and AG2.1a.

## N02 — Untouched text: "LanglandsParameterStacks LP1.7–LP1.8 and LP4.1–LP4.3" (lines 2390, 2460, 4025) uses a prefix that roadmap's headings do not carry

On main its headings are `### 1.7`, `### 1.8` and `### 4.1`–`### 4.3`. Writing `LanglandsParameterStacks §§1.7–1.8 and 4.1–4.3` would let the citation resolve.

## Previous findings

- none: the previous report (of another pull request's head, `dcf512e`) had no finding. Its remarks, all on text this pull request does not touch: C01 (the page of AHTW Lemma 5.4.12) is not repaired and is restated above as C01 with the printed page numbers; N01 and N02 are not repaired and are carried above.

<details><summary>What was checked</summary>

- The diff since the merge base is four lines of `README.md` that replace `PadicPeriodRings §§4.1–4.3` (once `§§4.2–4.3`) by the section ids of the reorganised PadicPeriodRings; no heading, statement, source locator or Lean declaration changes. The README has no other citation of PadicPeriodRings, and `Suggested.lean` has none.
- Each new id was opened in `TauCetiRoadmap/PadicPeriodRings/README.md` at this head and compared with §§4.1–4.3 of that README at the merge base.
- The other roadmap folders the pull request changes were compared heading by heading with the merge base: only PadicPeriodRings (57 heading lines) and NoncommutativeAndEquivariantIwasawa (2), which this README does not cite, differ; the changed sentences of PadicHodgeTheory §§3.1–3.5 were read.
- The seeded sample lies outside the changed passages; its AHTW locators and hypotheses were nevertheless read in the preprint.
- The automatic checks all pass on this head. The dependency check reports no upward or cyclic supplier. `Suggested.lean` is unchanged and elaborates with `sorry` as its only warning.
- The title and description were read against the head: they describe the PadicPeriodRings reorganisation and say that the affected citations across the roadmaps are updated, which is what this folder's change is.

</details>

## Verified sound

| Statement (head line) | Instance tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| *Needs:* of arithmetic p-adic monodromy and of finite-coefficient periods: PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 (112, 172) | each id against base §§4.1–4.3 | base 4.1 carriers → head 3.1 `B_dR`, 5.1 `B_cris`, 5.5 `B_st`, 5.6 topologies; base 4.2 → 6.1–6.3; base 4.3 → 7.1–7.4; all 16 headings exist | same objects, new ids |
| "invariant functors and dimension predicates of §§6.1–6.3, 7.1–7.4, carrying the commuting `E`-action" (119) | `E/ℚ_ℓ` finite, `V` finite-dimensional | 6.1 defines `D_cris, D_st, D_dR`; 6.1 and 6.2 keep a commuting action of any `ℚ_p`-algebra; 7.2 bounds; 7.3 dimension-equality predicates | resolves |
| Supplier contract: "supply `B_cris, B_st, B_dR` and their actual invariant functors and admissibility predicates" (3990) | the three rings, the predicates | rings at 5.1, 5.5, 3.1; functors 6.1; `IsCrystalline` and the semistable and de Rham predicates at 7.3 | resolves |
| Convention `HT(ε)=−1`, label `h` counts `gr^h D_dR`, negative of the supplier's label (121–123; Check, 163) | Tate line `ℚ_p(1)` | PadicPeriodRings §7.3: period `t⁻¹`, jump −1, `φ=p⁻¹σ`; PadicHodgeTheory §3.2: weight +1, jump −1; here label −1, Frobenius `ℓ⁻¹` | agree: −1 = −(+1) |
| Check: Tate-curve extension semistable, not crystalline (165) | rank 2, `N≠0` | `dim D_st=2`; §6.2 gives `D_cris=D_st^{N=0}`, dimension 1 < 2; §7.3 equality fails | consistent with the cited sections |
| Check: trivial `E`-line gives `D_dR=K⊗E`, jump 0 (161) | `V=E` trivial | §7.4 Check: trivial representation has `D_dR=K`; commuting `E` gives `K⊗_{ℚ_ℓ}E`; `t⁰` has jump 0 | agree |
| Sample: bounded boundary comparison and degree shifting (2868–2907) | AHTW Lemma 5.2.7, Proposition 5.2.8; `F⁺=ℚ(√5)`, `p=29` | source: `(T_n² p^{N₂} J_m)^{N₁}=0`, `N₁` from `n,F`, `N₂` from `n,F,a,λ,L`, sum over `S_p−{a,b}` > `[F⁺:ℚ]/2`; `11²=5+4·29`, `12²=−1+5·29`; empty sum 0 > 1 false | statement supported; page numbers: C01 |
| Sample: P-ordinary arithmetic block comparison (b) (2821–2838) | AHTW Theorem 5.4.13; `n=1` | source: `d=n²[F⁺:ℚ]`, semisimple over `T̃_a[1/p]`, `ρ̃_f` to `GL_{2n}`, `ρ₁` sub of weights `{λ_{τ,1}+n−1>…>λ_{τ,n}}`; `n=1`: `ρ₁` a character of weight `λ_{τ,1}` | statement supported; page numbers: C01 |
| Condition at `v∉S` replaced by "S contains no `l`-adic place" (2876–2880) | `l` with Frobenius complex conjugation, not below `S` | printed condition needs an `l`-adic place in `S`: none; `l` inert in every imaginary quadratic subfield: second alternative fails too | printed condition unsatisfiable; README's correction right |
| `hlttFactorSeparation` (`Suggested.lean` 42), unchanged | `G` trivial, `D={1}` | `μ(1)=1` has finite order, so the hypothesis on `D` fails: instance excluded, not a counterexample | unchanged; elaborates |
| `infinitelyManyDecomposedGenericPrimes` (`Suggested.lean` 89), unchanged | elaborated type | 8 instance binders and `0<n` present in the elaborated type; no binder lost | unchanged; elaborates |

- Source locators checked against the text: 9 in AHTW (5.2.6–5.2.10, 5.4.12, 5.4.13, 5.4.18, 1.2.1); statements right, 6 page ranges shifted by one (C01).
- Library declarations opened: 0 new (no Lean line changed).
- Cross-roadmap citations resolved: 4 changed citations, 16 section ids of PadicPeriodRings at this head; PadicHodgeTheory §§3.2–3.5 reread; LanglandsParameterStacks §§1.7–1.8, 4.1–4.3 on main (N02).
- Record: no heading, layer or item of this README changed; all 10 layers of the merge base remain.
- Automatic checks: all pass. Dependency check output: `depcheck: 51 roadmaps, 266 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicGaloisRepresentationsPartII/Suggested.lean` gives `sorry` warnings at lines 42 and 89 and nothing else.
- Open heads: this roadmap's README at the heads of #3925, #4172, #4628 and #4629 has the same four lines with the old ids, so they merge with this change without losing it.
- Overlap check: read ModularityAndLanglandsExtensions, IgusaVarietiesAndTorsionConcentration, PotentialAutomorphyInfrastructurePartII, PotentialAutomorphyInfrastructure; nothing shared. The change adds no object; the period rings and functors it cites are owned by PadicPeriodRings.

Source independence: changed passages only. 4 passages compared (the four rewritten citation lines, which are lists of section ids) with 0 sources, none shared; the two sample passages were also set beside AHTW §§5.2 and 5.4, none shared; largest share ACC+, 28 of 151 source parentheticals; no layer added, removed or reordered, so contents not compared.

Research link: the roadmap constructs the Galois representations of regular algebraic cuspidal `GL_n` representations over CM and totally real fields and their local–global compatibility: Harris–Lan–Taylor–Thorne, Chenevier–Harris, Shin, Caraiani, Varma, ACC+ (2023), AHTW (2026). Rests on the README's summary and bibliography and on AHTW §§1.2, 5.2, 5.4.

## Not verifiable

- Hevesi's Corollary 4.25, Theorem 4.27, Lemma 4.28 and Remark 4.29, and ACC+ Theorems 2.3.3, 2.3.5 and 2.3.7 with their journal pages: not opened in this round (the sample lies outside the changed passages).
- The description's statements about its own validation runs (the topic and whitespace checks, the roadmap reader): not rerun here.

## Source issues

- **Misprint** in AHTW at Proposition 5.2.8, condition 1, printed p.75 (repeated in Theorem 5.4.13, printed p.97): the source says that for `v∉S` of residue characteristic `l`, `l` is unramified in `F` and `S` contains an `l`-adic place, or `l` splits in an imaginary quadratic subfield; it should be that `S` contains no `l`-adic place; affects a stated result.

## For the human reviewers

- **Record.** The four citations follow the pull request's renumbering of PadicPeriodRings, where ids 3 and 4 of the README on main change subject (§3 principal envelope → Layer 4; §4 → Layers 3, 5–7). If those ids are restored, these four lines change again.
- **Merge order.** Other open pull requests that change this roadmap (#4172, #4355, #4396, #4628, #4629 and others) conflict with this one in other folders' files; the description names them and states no order. This folder's file merges cleanly.
- **Scope.** The comparisons at the coefficient prime in Layer AG2.6 rest on AHTW, arXiv:2607.11763v1 (July 2026), which the README's bibliography calls an unrefereed preprint.

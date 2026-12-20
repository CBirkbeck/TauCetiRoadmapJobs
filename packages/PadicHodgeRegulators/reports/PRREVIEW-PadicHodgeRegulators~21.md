# Review of PadicHodgeRegulators (pull request #7286 at a284af5)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `d021023`. The change replaces six citations of "ColemanPowerSeries Layers 1–2" (two *Needs* lines, two Dependencies paragraphs, the supplier contract) by citations of ColemanPowerSeries §§1.101, 2.29, 2.35, 2.42 and 3.47; each cited section exists on `main` and states what §§2.2, 2.4 and 8.21 use, and the worked values of those sections were recomputed. No finding; two small corrections and one format note, all in untouched text and none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: `TauCetiRoadmap/PadicHodgeRegulators/README.md` §§1.1–1.3 name the subspace `H¹_e` in two ways

§§1.1–1.2 (lines 99, 102, 127) write blochKatoHe, while §1.3 (lines 155, 157) and line 330 write blochKatoE, so the logarithm of §1.3 reads as defined on a different subspace from the image of the exponential of §1.2. One name in all six places would remove the doubt. For a separate pull request; this one did not write it.

## C02 — Untouched text: `TauCetiRoadmap/PadicHodgeRegulators/README.md` §1.4 says "p-adic field" where the general base is meant

The paragraph "Definition on the general base" (line 176) begins "Let `K` be a p-adic field", a term the Conventions do not define and which line 582 uses for finite extensions of ℚₚ. "Let K be a general base as above", as §§1.1, 1.2 and 1.7 write, says what is meant. For a separate pull request.

## N01 — Untouched text: the Conventions, the ownership paragraph and the supplier contract cite PadicPeriodRings §§5.1–5.6 while the *Needs* lines cite §§5.1, 5.5–5.6

README lines 25, 2453 and 2473 against lines 51, 111, 136, 202; the range is wider than what the layers use, not wrong.

## Previous findings

The previous review of this folder read another pull request (since merged) and had no finding. Of its remarks in text this change does not touch: its C01 (the ownership sentence on §§1.0–1.4 and 1.7) no longer applies, the sentence is gone from the head; its C02, C03 and N02 stand and are C01, C02 and N01 above; its N01 was not re-examined.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.2 | ColemanPowerSeries §1.101 | yes, `### 1.101 The Coleman power-series equivalence` | yes: `U∞ ≃ {F : N(F)=F}`, evaluation `u_n`, uniqueness | gives `f_u` of (v) |
| §2.2 | ColemanPowerSeries §2.29 | yes, `### 2.29 Logarithmic derivative on norm-fixed units` | yes: `u ↦ Δu` into `ψ=1` | gives `Δ(f_u)` of (v) |
| §2.2 | ColemanPowerSeries §2.42 | yes, `### 2.42 Equivariance of Coleman interpolation` | yes: series of `a·u` is `f_u(Y^a−1)` | gives the change `ε ↦ ε^a` of (v) |
| §2.2 | PhiGammaModulesAndIwasawaCohomology §§5–6; LocallyAnalyticDistributions §3.3 | yes (Layers 5, 6; `### 3.3 The Mellin transform of distributions`) | unchanged items of the line | not re-read |
| §2.4 | ColemanPowerSeries §§1.101, 2.29, 2.42 | yes | yes: `f_u` with `N(f_u)=f_u`; `Δf_u ∈ ψ=1`; §2.2(v) | as above |
| §2.4 | ColemanPowerSeries §2.35 | yes, `### 2.35 Norm-fixedness of the cyclotomic unit series` | yes: for `a∈ℕ` a p-adic unit the series `((1+T)^a−1)/T` is norm-fixed | used by the Check with `a=1+p` |
| §2.4 | PhiGammaModulesAndIwasawaCohomology §§5.1–5.7; LocalGaloisGroups Layer 7 | yes (`### 5.1`–`### 5.7`; completed roadmap, `## Layer 7`) | unchanged items of the line | not re-read |
| §8.21 | ColemanPowerSeries §3.47 | yes, `### 3.47 Finite-flat transport of the entire sequence` | yes: for `A` finite free over `ℤ_p`, odd `p`, `0→A(1)→A⊗U∞,1→A⊗Λ(G)→A(1)→0` exact | `A=O_E` for `V=E(1)`; kernel = Tate tower, cokernel = first moment |
| §8.21 | LocallyAnalyticDistributions §§1.4–1.5, 3.3 | yes (`### 1.4`, `### 1.5`, `### 3.3`) | unchanged items of the line | not re-read |

| Statement | Instances tried | Values computed on the two sides | Result / change |
|---|---|---|---|
| §2.2(v), `f^{ε'}_u(π_{ε'}) = f^ε_u(π_ε)`, against §2.42 | `ε'=ε^a`, `π_{ε'}=(1+π)^a−1` | `u_n=f^{ε'}(ζ_n^a−1)=σ_a(f^{ε'}(ζ_n−1))`, so `f^{ε'}=f^ε_{σ_a⁻¹u}=f^ε_u((1+T)^{1/a}−1)`; composing with `π_{ε'}` gives `f^ε_u(π)` | agrees with §2.42's substitution rule |
| §2.2(v), `Δ(f^{ε'}_u)⊗e'_1 = Δ(f^ε_u)⊗e_1` | `∂'=a⁻¹∂`, `e'_1=a e_1` | factor `a⁻¹·a=1` | holds; matches the Check of §2.4 |
| §2.4, `Δf_u ⊗ v₁ ∈ ψ=1`, `ψy=y` for `y=(log f_u)d₁` | `N(f)=f`, `φ(d₁)=p⁻¹d₁` | `ψ(log f)=p⁻¹log N(f)=p⁻¹log f`; `ψ(y)=p·p⁻¹·y=y` | holds; needs norm-fixedness (§1.101) and §2.29 |
| §2.4 Check, `a=1+p` | `f=((1+π)^a−1)/π` | `Δf=(1+π)[a(1+π)^{a−1}/((1+π)^a−1)−1/π]=a(1+π)^a/((1+π)^a−1)−(1+π)/π` | as printed; `a∈ℕ`, unit: §2.35 applies |
| §2.4, Tate-root system | `f=1+π` | `Δf=(1+π)/(1+π)=1`; nonzero, so `h_Iw(v₁)≠0` is consistent | holds |
| §8.21, `∂((1−φ/p)log f_u)=(1−φ)Δf_u` | `∂φ=pφ∂` | `∂ log f=Δf`; `∂(φ/p)log f=φ∂ log f=φΔf` | holds |
| §8.21 Checks, `f₆` at `p=5` | `a=6, b=15, c=40` | `Δf₆(0)=15/6=5/2`; `(c+b)/a−(b/a)²=55/6−25/4=35/12`; `(1−5)·35/12=−35/3`; `(6²−1)/12=35/12`; mass `(1−1/5)log₅6=(4/5)log₅6` | all as printed |
| §8.21, Tate tower killed; moment cokernel (§3.47) | `f=1+π`; `δ_1−δ_{−1}` | `(1−φ/p)t=t−t=0`; mass `0`, first moment `1−(−1)=2≠0`, so the cokernel is the moment, not the augmentation | agrees with §3.47 and its layer's Example |

- Change: 6 lines replaced in `TauCetiRoadmap/PadicHodgeRegulators/README.md` (lines 377, 453, 470, 1747, 1783, 2485); no heading, statement, source locator or Lean declaration changed; nothing outside the folder.
- Cross-roadmap citations resolved on `main` (`18206f1`): the 5 ColemanPowerSeries sections, read in full; ColemanPowerSeries is unchanged between the merge base and `main`, is earlier in the merge order, and does not name this roadmap (0 occurrences), so the supply runs one way. The principal subgroup and the Tate tower that §§2.4 and 8.21 mention are ColemanPowerSeries Layer 0 (§§0.156, 0.176), which the former "Layers 1–2" did not cite either; they come through the needs of the cited sections.
- Source locators checked against the text: 0. No target of the seeded sample (1.2, 1.5, 1.7, 1.11, 4.4, 5.6, 7.4, 7.11, 8.4, 8.12, 9.12, 9.14, 9.18, 9.29, 9.31) lies in a changed or affected passage; the README flags no locator as unverified.
- Record: 10 layers at the merge base, none removed, retitled or added; no item removed.
- Library declarations opened: none (no Lean change). Elaboration of `TauCetiRoadmap/PadicHodgeRegulators/Suggested.lean`: `sorry` warnings at lines 48, 86, 107 only. No `#check @name` comparison was needed.
- Automatic checks at this head: all pass. Dependency check: `depcheck: 52 roadmaps, 201 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against d02102314ffe (CYCLE, UNRESOLVED and HELD block)`.
- Title and description against the head: "In §§2.2 and 2.4, cite the specific results on interpolation, logarithmic derivatives, norm-fixedness of the cyclotomic unit series and equivariance" (§§1.101, 2.29, 2.35, 2.42: yes; §2.2 omits 2.35, which it does not use); "In §8.21, cite §3.47" (yes); "Update the dependency summaries and supplier contract" (lines 470, 1783, 2485: yes). No section, headline or supplier is removed, so nothing is left unstated.

Overlap check: read ColemanPowerSeries (the five cited sections, its scope and its consumers), PhiGammaModulesAndIwasawaCohomology and PadicHodgeTheory (headings of the cited layers); nothing shared: the Coleman series, the logarithmic derivative and the principal sequence are owned by ColemanPowerSeries and cited here, and the Kummer comparison of §2.4 and the regulator comparison of §8.21 are owned here. No other open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 6 passages (the changed citation lines) compared with 0 sources: they add only cross-roadmap section numbers and short descriptions of the roadmap's own, none shared; largest share LLZ2011 as counted in earlier reviews; no layer added, removed or reordered, contents not compared.

Research link: The Bloch–Kato exponential and Kato's dual exponential (Bloch–Kato 1990; Kato 1993) feed the K₃ regulator comparison of Huber–Kings 2011 and Besser–de Jeu 2003, used by Garoufalidis–Scholze–Wheeler–Zagier 2024, and the Perrin-Riou regulators of Lei–Loeffler–Zerbes 2011 and Loeffler–Zerbes 2014; README summary and references.

Scope: mainstream mathematics — the change adds no section, target or source. Headlines: Huber–Kings, J. Inst. Math. Jussieu 10 (2011); Besser–de Jeu, Ann. Sci. ENS 36 (2003); Lei–Loeffler–Zerbes, Algebra & Number Theory 5 (2011), read on the version of record; the first two venues from the README's references, texts read as arXiv preprints.

## Not verifiable

- none in the changed passages. LZ2014 Section 6.4.2 (the locator of §8.21) and Remark 4.16 (§2.2) are untouched and were not re-read.

## Source issues

- none

## For the human reviewers

- none

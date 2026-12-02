# Review of PadicPeriodRings (pull request #3429 at 17964de)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 26 changed lines since `059d4e2`. The change adds the maximal period rings `A_max`, `B_max⁺`, `B_max` to §4.1, with two Checks, a source line, and one clause each in the opening summary and the scope paragraph; every added statement was recomputed (including `p = 2` and `K = K₀`) and holds, and the ownership move from PadicHodgeTheory §0.5 to this roadmap goes in the right direction. No finding; three small corrections (the new Colmez citation names one paper and gives the section numbers of another; one new Check points at a theorem this roadmap does not state; one remark on untouched text) and no format note. Nothing is left for a human to decide.

## C01 — The maximal-period source line gives the title of one Colmez paper and the locator of another, and neither paper is in the References

A reader who opens the paper named in the source line of §4.1 (`TauCetiRoadmap/PadicPeriodRings/README.md`, line 437), "Théorie d'Iwasawa des représentations de de Rham d'un corps local", finds no §8.5, no Remark 8.13 and no Proposition 8.14: that paper is numbered by chapters I–IX, and its treatment of `B_max` is §III.2, pp. 24–25 of the author-posted copy (Colmez98 lines 1236–1269). The locator "§8.5, pp. 60–62, Remark 8.13 and Proposition 8.14" is that of Colmez, *Espaces de Banach de dimension finie* (2002), author-posted copy: §8.5 begins at the foot of p. 61 (Colmez02 line 2605), Remark 8.13 and Proposition 8.14 are on p. 62 (lines 2636 and 2656), and the `θ_v` expansion the proof uses is on p. 60. PadicHodgeTheory §0.5 cites the same numbers and lists that paper in its references.

The two texts also support different parts of the paragraph. *Espaces de Banach* §8.5 gives the definition of `A_max` as a separated `p`-adic completion, the extension of `φ`, `K⊗_{K₀}B_max⁺ ≅ B_max,K⁺` and the injectivity into `B_dR⁺`, over exactly this roadmap's class of `K` (its §8.1). It does not mention `A_cris`. The inclusions `φ(B_max) ⊆ B_cris ⊆ B_max`, the Banach norm on `B_max⁺` and the independence of the kernel generator are in *Théorie d'Iwasawa* §III.2, pp. 24–25 (stated there over `ℂ_p`; the computation is the same for `C_K`).

Smallest change: write the line as "Colmez, Espaces de Banach de dimension finie, §8.5, pp. 61–62 (Remark 8.13, Proposition 8.14; `θ_v` on p. 60), for the carriers and the injectivity into `B_dR⁺`; Colmez, Théorie d'Iwasawa des représentations de de Rham d'un corps local, §III.2, pp. 24–25, for `φ(B_max) ⊆ B_cris ⊆ B_max` and the Banach structure", and add both papers to `## References` with the copies whose pagination is used.

## C02 — The new Check on `φ(B_max) ⊆ B_cris ⊆ B_max ⊆ B_dR` speaks of "the two crystalline-period predicates", but this roadmap defines one

In the Checks of §4.1 (lines 452–453) the second half reads "the two crystalline-period predicates are compared by a theorem, not by identifying `B_cris` and `B_max` as rings". §4.3 defines a single crystalline predicate, by `B_cris`; no section here defines a `B_max` predicate or states the comparison, so a reader cannot tell which theorem is meant or where it is. The comparison is CrystallineRepresentationsAndKisinModules §7.2 (its `MaxAdmissible` condition against the predicate of §4.3 here).

Either name it ("the `B_max`-admissibility condition of CrystallineRepresentationsAndKisinModules §7.2 is compared with the predicate of §4.3 by a theorem there, not by …") or drop the second half and keep the chain of inclusions, which is the part that tests the carriers.

## C03 — Untouched text: the module docstring of `Suggested.lean` still attributes the completed maximal unramified extension to LocalFieldsRamification

In `TauCetiRoadmap/PadicPeriodRings/Suggested.lean`, module docstring, lines 28–30, the completed maximal unramified extension over an arbitrary perfect residue field is said to be consumed "from LocalFieldsRamification (README §0.3)". README §0.3 and the supplier table give it to RamificationOfCompleteDiscretelyValuedFields §4a.3; LocalFieldsRamification is the finite-residue-field supplier. This pull request did not write the sentence; it is for a separate change.

## Questions for the author

- Where is the injectivity of Frobenius on `B_max` (§4.1, lines 419–420) stated? I did not find it at either Colmez locator of C01. It is true (`φ` carries `A_max` isomorphically onto the completion of `A_inf[[p^♭]^p/p]`, which still embeds in `B_dR⁺`), but the paragraph gives it neither a locator nor a route; one clause would do.

## Verified sound

| Statement | Instances | Left side computed | Right side computed | Result / change |
| --- | --- | --- | --- | --- |
| `A_cris→A_max` sends `γ_n(ξ)` to `(p^n/n!)(ξ/p)^n` (§4.1 and Check) | `p=2`: `n=2,4`; `p=3`: `n=3` | `ξ²/2`, `ξ⁴/24`, `ξ³/6` | `(4/2)(ξ/2)²`, `(16/24)(ξ/2)⁴`, `(27/6)(ξ/3)³`; coefficients `2`, `2/3`, `9/2` in `ℤ_p` since `v_p(n!) ≤ (n−1)/(p−1) < n` | Equal and integral; no change |
| `ξ ∈ pA_max`; `θ(ξ/p)=0`, `θ:A_max→O_C` | `ξ=[p^♭]−p` | `ξ = p·(ξ/p)`; `θ(ξ/p) = θ(ξ)/p = 0` | `θ(A_inf[ξ/p]) = O_C`, `p`-adically continuous, extends to the completion | Holds; excludes `A_cris` in place of `A_max` only together with PadicHodgeTheory's `ξ∉pA_cris` |
| `φ(A_max) ⊆ A_cris` | `x=[p^♭]/p`, `p=2,3`, `n=1,2` | `φ(xⁿ)=[p^♭]^{pn}/pⁿ = ((pn)!/pⁿ)γ_{pn}([p^♭])` | `v_2(2!)=1≥1`, `v_2(4!)=3≥2`, `v_3(3!)=1≥1`, `v_3(6!)=2≥2`; in general `v_p((pn)!) ≥ n` | Holds; `φ(t)=pt` gives `φ(B_max)⊆B_cris`; Colmez98 line 1254 |
| `A_max` independent of the kernel generator | `ξ' = uξ`, `u∈A_inf^×`; `[p^♭] = ξ+p` | `A_inf[ξ'/p] = A_inf[ξ/p]` | `A_inf[[p^♭]/p] = A_inf[ξ/p+1]` | Equal; Colmez98 lines 1240–1243 |
| Galois action jointly continuous for the `p`-adic topology of `A_max` | `g↦g[ε]`; contrast with `A_inf` | `[ε]−1∈ξA_inf⊆pA_max`, so `[ε]^{p^m}−1=(1+pa)^{p^m}−1∈p^{m+1}A_max` | on `A_inf`: `[ε]^a−[ε]∈pA_inf` iff `a=1`, stabiliser `ker χ` not open | Continuous on `A_max`, not on `p`-adic `A_inf`; statement is about `A_max`; no change |
| `K⊗_{K₀}B_max⁺→B_dR⁺` injective | `K=K₀`; `K/K₀` finite totally ramified, arbitrary perfect `k` | Colmez02 §8.1 hypotheses: char 0, complete discrete valuation, perfect residue field (lines 2354–2356) | README conventions: the same class of `K` | Same generality; Colmez02 line 2656 |
| Source line of §4.1 | title against locator | "Théorie d'Iwasawa…": chapters I–IX, `B_max` in §III.2, pp. 24–25 | §8.5, Rem. 8.13, Prop. 8.14: Colmez02 pp. 61–62 | Mismatch: C01 |
| Check "two crystalline-period predicates" | §4.3 | one predicate (dimension equality for `B_cris`) | comparison lives in CrystallineRepresentationsAndKisinModules §7.2 | C02 |

- Previous review (of an earlier pull request's head): accepted with no findings, so none to re-check; its one remark on untouched text is C03 here.
- Source locators checked against the text: 1 line (4 locators: §8.5, pp. 60–62, Remark 8.13, Proposition 8.14) in 2 author-posted texts, Colmez02 lines 2354–2364, 2524–2671 and Colmez98 lines 1225–1272; the sources service recorded both in the package manifest. The untouched Brinon–Conrad and Fontaine locators of §4.1 were not reopened.
- Library declarations opened: `Mathlib/RingTheory/Perfectoid/BDeRham.lean:75,88` (`BDeRhamPlus`, `BDeRham`); a search of the pinned Mathlib `RingTheory`, `NumberTheory` and all of the pinned Tau Ceti finds no `A_max`, `B_max`, `A_cris` or `B_cris` carrier, so nothing is restated.
- Cross-roadmap citations resolved: PadicHodgeTheory §0.5 (heading at its line 176 at this head; it now consumes §4.1's carriers and keeps the ramified ring and logarithms); CrystallineRepresentationsAndKisinModules §§1.3, 7.2 consume §4.1 and §4.3 and ask of §4.1 only what it states. The merge base's PadicHodgeTheory §0.5 defined `A_max`; the move is from a later roadmap to an earlier one.
- Record: 0 headings and 0 Lean declarations removed or changed; no layer or item of the README at the merge base is removed or renumbered.
- Automatic checks: all passed. Dependency check output: `depcheck: 42 roadmaps, 349 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. No change of this pull request lies outside the roadmap folders named as its own.
- Elaboration of `Suggested.lean` (unchanged by this pull request): exit 0, 14 `sorry` warnings and nothing else. The one-tactic probe and the `#check @name` comparison were not rerun, since no declaration changed; the earlier comparison stands.
- Pull-request text: title and description agree with the head for this folder (carriers, structure maps and comparison embeddings placed in §4.1; PadicHodgeTheory §0.5 updated to consume them); no removed section, declaration or supplier to report.

Overlap check: read PadicHodgeTheory, FiniteFlatGroupsAndIntegralPadicHodgeTheory, RamificationOfCompleteDiscretelyValuedFields, CrystallineRepresentationsAndKisinModules and ShortGRH/SelmerBoundsForAnticyclotomicTwists; `A_max`, `B_max⁺`, `B_max` and their structure maps: owner PadicPeriodRings §4.1 (PadicHodgeTheory §0.5 keeps the ramified ring `B_max,K⁺` and the logarithm theory; CrystallineRepresentationsAndKisinModules keeps the `B_max`-admissibility conditions). None of the 34 open heads supplied mentions these carriers; the other `A_max` on main (the RiemannHypothesisForDirichletLFunctions family) is an unrelated numerical constant.

Source independence: changed passages only: 6 passages (summary clause, maximal-periods paragraph, source line, two Checks, scope clause) compared with 2 sources (Colmez02 lines 2605–2671, Colmez98 lines 1236–1269), none shared beyond the definition and formulas the mathematics forces; locator shares not recounted and contents not compared, since no layer is added, removed or reordered.

Research link: the period rings of Fontaine (Astérisque 223, 1994) and the fundamental sequence of Colmez–Fontaine (2000), as in the README's sources; `B_max` is the variant Colmez (1998, 2002) uses in place of `B_cris`, with the same crystalline periods (Colmez98 lines 1245–1259). Rests on the README's references and the two texts read.

## Not verifiable

- The untouched locators of §4.1 into Brinon–Conrad and Fontaine were not reread in this review of the change; they stand as in the earlier reviews.

## Source issues

- **Misprint** in Colmez02 at Remark 8.13, printed p. 62: the source says the natural continuous map into `B_dR⁺` starts from `K⊗_{K₀}B_max ≅ B_max,K⁺`; it should be `K⊗_{K₀}B_max⁺ ≅ B_max,K⁺`, as two lines earlier; affects nothing.

## For the human reviewers

- none

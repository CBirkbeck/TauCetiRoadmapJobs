# Review of AnalyticNumberTheoryPartI (pull request #7026 at 4bedce6)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `3102341`. I checked the corrected conductor clause of §2.7 and the route sentence beside it on four quadratic extensions, against ClassFieldTheory §§7.2, 11.3 and 13.1 as they are on `main`. I also checked the sections and roadmaps that use §2.7, and the sampled §2.16. The corrected statement is true where the old one (conductor `D_(E/F)`) failed, for example for `ℚ(i)/ℚ`. It now also agrees with ExplicitNumberFields §0.4, which consumes §2.7. There are no findings. Accepted, with one small correction and one format note, both on untouched text and neither blocking. Nothing is left for a human to decide.

## C01 — Untouched text: two places still write `f_η=D_(E/F)` for what §2.7 now calls the finite part of the conductor

§2.7 now says that the conductor of `η` has finite part `D_(E/F)` and an infinite part. The ClassFieldTheory supplier contract (README line 3493, "for quadratic `E/F`, `f_η=D_(E/F)`") and the *Needs:* line of §2.31 (line 1801, "the quadratic conductor `f_η=D_(E/F)`") still equate the conductor with `D_(E/F)`. That holds for the ideal-valued Artin conductor. It fails for ClassFieldTheory §13.1's `abelianConductor`, which carries the real places. For `ℚ(i)/ℚ`, §13.1's own Check gives `(4)·∞`, while `D = (4)`. Writing "the finite part `f_η` of the conductor of `η` is `D_(E/F)`" in both places would match §2.7 and §2.22, which already says "finite conductor `𝔣_η`".

## N01 — Untouched text: the ClassFieldTheory supplier contract (line 3493) does not name §11.3, which §§2.7, 2.17a and 2.22 cite for `η_{E/F}`

## Verified sound

| statement | instances | values on each side | result | change |
| --- | --- | --- | --- | --- |
| §2.7 conductor clause | `F=ℚ`, `E=ℚ(i)` | finite part `(4)`; real place complexifies; `Cl_(4)(ℚ)=(ℤ/4)ˣ/{±1}=1`, `Cl_(4)∞(ℚ)≅ℤ/2` carries `χ₋₄` | new wording true, old "conductor `D_(E/F)`" false | none |
| §2.7 conductor clause | `F=ℚ`, `E=ℚ(√2)` | `D=(8)`, both embeddings real, no infinite part; `Cl_(8)=(ℤ/8)ˣ/{±1}={1,3}`, `χ₈(3)=−1` | true | none |
| §2.7 conductor clause | `F=ℚ(√2)`, `E=ℚ(ζ₈)` | `N D_(E/F)=256/8²=4`, `D_(E/F)=(2)`; `Cl_(2)(F)=(𝒪/2)ˣ/⟨−1,1+√2⟩=1`; with both real places order `2·4/4=2` | true only with infinite part | none |
| §2.7 conductor clause, mixed signature | `F=ℚ(√2)`, `E=F(√√2)` | `√2↦1.414`: real place splits, `η_v=1`; `√2↦−1.414`: complexifies, `η_v=sign` | one real place in conductor; "every real place" would be false | none |
| §2.7 factorization (unchanged identity) | `F=ℚ(√2)`, `E=ℚ(ζ₈)`: `(√2)`, `(3)`, `𝔭∣7` | `ζ_E`: `1−T`, `(1−T)²`, `1−T²`; `ζ_F·L_f`: `(1−T)·1`, `(1−T)(1−T)`, `(1−T)(1+T)` with `η=0,1,−1` | agree | none |
| §2.7 route: finite conductor from §13.1 | `ℚ(i)/ℚ`, characters `1, η` | `v_2(relDiscr)=2=0+2`, the `η`-term the 2-exponent of `abelianConductor ℚ ℚ(i)` | finite part `=D_(E/F)` | none |
| §§2.22, 2.22a (cite §2.7, use `𝔣_η`) | `ℚ(ζ₈)/ℚ(√2)`; `ℚ(i)/ℚ` | `Q=8·4=32=256/8`; `ℓ₀+ℓ₁=−log4+γ+log2π=γ+log(π/2)` | agree with the new wording | none |
| §2.16 (sampled; cites §2.7) | `D=−4`, `D=−3` | `Λ_std(1)=(4/π)(π/4)=1`, `Λ_std(0)=(2/√π)√π·½=1`; `(3/π)·π/(3√3)=1/√3`, `√(3/π)√π·⅓=1/√3` | Check true | none |
| Contract `f_η=D_(E/F)` (C01) | `ℚ(i)/ℚ` | Artin ideal conductor `(4)=D`; §13.1 `abelianConductor` `(4)·∞≠(4)` | true only as finite part | C01 |
| ExplicitNumberFields §0.4 (consumer) | CM `K/K⁺`, `ℚ(i)` | consumer: infinite part every real place of `K⁺`, `4·∞`; new §2.7: CM complexifies every real place | agree (old wording disagreed) | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.7 | ClassFieldTheory §11.3 | yes, on `main` and at this head (`R27` anchor resolves) | yes: `η_{E/F}` with local components `η_v` of §7.2, the sign where `E_v≅ℂ`, trivial where `E_v` splits | gives the infinite part |
| §2.7 | ClassFieldTheory §11.1 | yes | yes: `globalArtinMap`, Artin–Hecke reading | unchanged |
| §2.7 | ClassFieldTheory §13.1 | yes (`R28` anchor resolves) | yes: `count_relDiscr_eq_finsum_abelianConductor_exponent`, product half, for `ψ∈{1,η}` | the "finite conductor" of the route |
| §2.7 | GlobalNumberFields Layer 9 | yes, Completed (`R19` anchor resolves) | yes: `HeckeCharacter`, finite conductor ideal, least ray conductor modulus | unchanged |
| §2.7 | §2.18a | own section | ramified induction formula | unchanged |

- Source locators checked against the text: 2 (Gross–Zagier [71], Chapter IV §4, p. 282, proof of (4.1), lines 2248–2260; §5, p. 290, after (5.4), line 2550; Chapter IV begins p. 267). Neukirch [98] is not readable (below).
- Record: the merge-base README has 4 layers, and this head removes or retitles none. §2.7 keeps its id and subject. This head's README equals that of the open revision of the same repair (#6714), blank lines aside.
- Cross-roadmap citations resolved: ClassFieldTheory §§7.2, 11.1, 11.3, 13.1 (on `main` and at this head), GlobalNumberFields Layer 9, ExplicitNumberFields §0.4, AnalyticNumberTheoryPartII §5.7a and line 835 (consumers of §2.7). The sections citing §2.7 were read for conductor use: §§2.16, 2.17, 2.17a, 2.22, 2.22a, 2.30, 2.31, 2.39, 2.48.
- Library: the changed lines name no declaration. The eight Lean names the citation resolver could not find (`atkinson_formula`, `mean_square`, `pnt_iff_integerCount`, …) are declared in this roadmap's `Suggested.lean` (lines 973–1085), so they are not missing.
- Automatic checks: all passed. One form note (bare `import Mathlib`) needs no remark.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AnalyticNumberTheoryPartI/Suggested.lean` exits 0 with 63 warnings, all `declaration uses 'sorry'`, and no other diagnostics. The pull request changes no declaration (the worker's signature dump shows no lost binder).
- Dependency check: `depcheck: 41 roadmaps, 144 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file outside the pull request's listed folders changes.

Overlap check: read ZerosOfLFunctions, SieveMethodsAndPrimePatterns, AnalyticNumberTheoryPartII and ExplicitNumberFields (RieszSumsOverPrimesAndExceptionalZeros is not on `main`; its open head was not needed for this change). The one object the change touches, the conductor of the quadratic character `η_{E/F}`, is owned by ClassFieldTheory (§11.3 for the character, §13.1 for conductor–discriminant) and consumed here. ExplicitNumberFields and AnalyticNumberTheoryPartII consume §2.7, and nothing is shared. The other open pull requests that change this folder (#3027, #5417, #6696, #6714) merge cleanly with this head in it, and none drops an id this README cites.

Source independence: changed passages only. Two changed sentences were compared with ClassFieldTheory §§11.3 and 13.1, and with Gross–Zagier [71] for the affected §2.16; none is shared beyond notation. The changed lines add no locator, so no source has a share. Neukirch [98], the one source §2.7 cites, could not be read. Contents were not compared, since no layer is added, removed or reordered.

Research link: §2.7's factorization gives `L_f(1,η)=κ_E/κ_F` (§2.17a), the quadratic case of the bound on `L(1,ρ)` in the proof of Corollary 3.3 of Tsimerman (2018), p. 384, the step behind André–Oort for `A_g`. Rests on the README's §2.17a and `tsimerman2018`, pp. 383–384.

Scope: mainstream mathematics — a correction adding no target. §2.7 is class field theory of quadratic extensions; its consumers cite Tsimerman, Annals of Mathematics 187 (2018), and Gross–Zagier, Inventiones Mathematicae 84 (1986), venues read on their first pages; the central exclusion theorem rests on 2026 preprints, with refereed literature for its notions.

## Not verifiable

- Neukirch [98], Chapter VII §10, Definition (10.1) and the corollary on `ζ_L` (§2.7): a Springer book whose publisher page sits behind a login; no legal copy is in the sources cache or among the operator's local texts.

## Source issues

- none

## For the human reviewers

- none

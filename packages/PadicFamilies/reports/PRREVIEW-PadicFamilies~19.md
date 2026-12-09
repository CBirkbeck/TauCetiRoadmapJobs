# Review of PadicFamilies (pull request #4458 at 4cdc0a8)

**Verdict:** accepted

**Summary.** An incremental re-review of the 21 lines changed since `14ff4c5`. The one finding of the previous review is repaired: §0.18 now writes the nebentypus as `ψε₂` and the parity relation as `ψ(−1)ε₂(−1)=(−1)^k`, and the new citations of Ghate–Kumar and Kumar for dyadic control were read at their locators and support what §0.18 takes from them. No finding remains; there is one small correction (the conflict with another open revision of this README is still not mentioned in the description) and no format note. One question of scope is left for the human reviewers.

## C01 — Another open revision changes the same lines of §§4.1–4.2, and the description still states no order

Pull request #3027 rewrites the dependency lines that close §4.1 and §4.2 (it drops "ModularCurves §5.1a; ModularCurvesPartII §§13.2, 13.4" from both), and this pull request edits the same two lines (README lines 2360 and 2386) to add §0.18; the two heads conflict in `TauCetiRoadmap/PadicFamilies/README.md`. The description names #4371 only. One sentence saying which of the two is rebased on the other would do; the merged lines should carry both the §0.18 references and whatever #3027 settles for the modular-curve citations.

## Previous findings

- R01 — repaired: §0.18 now reads "Write the classical nebentypus as `ψε₂` … impose the classical parity relation `ψ(−1)ε₂(−1)=(−1)^k`", with `condExponent₂ ε₂` for the level and the weight-three level-7 form added as a Check.
- C01 — repaired: §4.6 now says "For `p≥5` this is … [KLZ], Theorem 8.2.3. At `p=3` prove it by the same local argument", and names the standing `p≥5` hypothesis of KLZ §7.2.
- C02 — repaired: the description now says "PadicFamilies §4.6 states its existing unramified regulator for odd primes and treats `p=2` in a separate comparison in that section."
- C03 — not repaired: the description still names #4371 only; written again as C01.
- N01 — repaired: the Check now names 15a1 (`a₂=−1`, levels 30 and 60) beside 11a1.
- Question 1 (a source for rational control at `p=2`) — answered: §0.18 cites Ghate–Kumar, Theorems 3.1 and 8.1 and Proposition 9.2, and Kumar, Theorems 5.2–5.3; all read.
- Question 2 (convention of the unramified quotient in §4.2) — answered: the dyadic paragraph now identifies the quotient on the covariant Tate module and dualises to the `α̃` submodule, as the section's own route does.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.18 parity `ψ(−1)ε₂(−1)=(−1)^k` | `η(z)³η(7z)³`, `N₀=7`, `k=3`; 15a1, `k=2` | `ψ(−1)=χ₋₇(−1)=−1`, `ε₂=1`: −1=(−1)³. 15a1: `ψ=ε₂=1`: 1=(−1)² | true | none |
| §0.18 Check: weight-three form | `q∏(1−qⁿ)³(1−q^{7n})³` | coefficient of `q²` is −3, a 2-adic unit; character `χ₋₇` odd | true | none |
| §0.18 Check: 15a1 and 11a1 | `#E(𝔽₂)` | 15a1: 4 points, `a₂=−1`, levels `2·15=30`, `4·15=60`; 11a1: 5 points, `a₂=−2` | true | none |
| §0.18 level `r≥max(2,condExponent₂ ε₂)` | cond exponents 0, 2, 3 | tower `r`=2, 2, 3; minimal classical `r`=1, 2, 3; smaller only for 0 | consistent | none |
| §0.18 use of Ghate–Kumar Thm 8.1 | source p. 12 and §8 set-up, p. 11 | `h⁰(N,𝒪_K)⊗Λ_P/P ≅ h⁰_k(Φ²_r,ε,K)`, `Φ²_r=Γ₁(4N)∩Γ₀(2^r)`, `ε` on `Γ/Γ_r`, `u↦u^kε(u)`, `K`-coefficients; proof uses freeness needing `N>1` | agrees (rational, `N₀>1`, `k≥2`, `r≥2`) | none |
| §0.18 use of Ghate–Kumar Thm 3.1, Prop 9.2 | source pp. 3, 14 | 3.1(1): `V⁰_r ≅ (V⁰)^{Γ_r}`, `r≥2`; 3.1(2): free for `N>1`; 9.2: no ordinary Λ-adic eigenform of tame level 1 | agrees | none |
| §0.18 use of Kumar Thms 5.2–5.3 | arXiv v1, p. 8 | 5.2: `W^ord/a_r W^ord ≅ (Γ₁(N2^r)^ab⊗ℤ₂)^ord`, `r≥2`; 5.3: `W^ord` free of finite rank over `Λ` | agrees | none |
| §4.2 dyadic paragraph | against §4.2's route and Check | covariant étale quotient with `U_p`-Frobenius ↦ after dual/twist the unramified `α̃` submodule `F⁺` before the cyclotomic twist | consistent with the section | none |
| §4.6 scope of the KLZ citation | `p=3`, `p≥5` | KLZ Thm 8.2.3 under standing `p≥5`; at `p=3` the README now asks for the local argument (`ψ=1` comparison, `1−φ` sequence) | consistent | none |

The rows for untouched statements stand as in the previous review, of `14ff4c5`.

- Source locators checked against the text: 6 (Ghate–Kumar Theorem 3.1 p. 3, Theorem 8.1 p. 12 with its set-up on p. 11, Proposition 9.2 p. 14, its Definition 2 for the character convention; Kumar Theorems 5.2 and 5.3, p. 8). The seeded sample (§§0.1, 0.5, 0.6, 0.7, 0.10, 0.12, 1.1, 1.11, 1.12, 2.8, 3.6, 5.3, 5.8, 5.12) lies outside the changed passages, except §0.18, which was checked in full.
- Bibliographic data: Kumar's article confirmed in Crossref (Int. J. Number Theory 9 (2013), no. 6, 1605–1618).
- Library declarations opened: none; the change is to the README only and no Lean statement is touched.
- Cross-roadmap citations: the changed passages add none; BeilinsonFlach at this head still cites §§0.18, 4.1–4.2, 4.6 for what they state.
- Record kept: no layer or item added, removed or renumbered by the change; two reference entries added.
- Dependency check output: `depcheck: 36 roadmaps, 174 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/PadicFamilies/Suggested.lean`: three `sorry` warnings (lines 58, 94, 120), nothing else.
- Changes outside the folder: only the three other roadmap folders this pull request owns.

Overlap check: read ModularSymbolsPadicLFunctions, OrdinaryAutomorphicFormsAndModularityLifting, AutomorphicGaloisRepresentations; nothing shared (as in the previous review: none owns an ordinary Hecke tower or control theorem at `p=2`).

Source independence: 4 passages compared with 3 sources (changed passages only: Ghate–Kumar, Kumar, KLZ), none shared; largest share bellaiche09, 39 of 225 locators at the previous head (five locators added since, none to it); contents not compared (no layer added, removed or reordered).

Research link: Hida (1986) and Emerton–Pollack–Weston (2006) for ordinary families and their period modules, Buzzard (2007) and Bellaïche (2012) for eigenvarieties and critical L-functions, Ochiai (2005) and Kings–Loeffler–Zerbes (2017) for the Galois and regulator layer; from the README's summary and references, with Ochiai and KLZ read.

## Not verifiable

- The published pagination of Ghate–Kumar (TIFR Studies in Mathematics 22, pp. 231–261) was not confirmed; the README's locators are to the author's PDF, which was read.
- Kumar's theorem numbers were read in arXiv v1; the journal version was not opened.

## Source issues

- none

## For the human reviewers

- Scope: in §0.18 the rational Hecke-algebra control is now cited (Ghate–Kumar Theorem 8.1); the integral control errors, the étale moment comparison and the dyadic paragraphs of §§4.1, 4.2, 4.6 remain targets with no source. The description says the text was drafted with an AI system and self-checked.

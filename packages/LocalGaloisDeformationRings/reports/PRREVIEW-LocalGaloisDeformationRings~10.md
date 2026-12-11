# Review of LocalGaloisDeformationRings (pull request #5289 at 463f53a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 55 changed lines since `e63e000`. I checked the three added sections (6.36, 6.37, 8.20) and the six added list lines against BHHMS23, LLHLM23 and GHLS17 at the locators they give, recomputed the label convention for `s_τ`, the Frobenius rule for `N_∇`, the Checks and the weight signs of 8.20, resolved every cited section of FiniteFlatGroupsAndIntegralPadicHodgeTheory at this head, ran the dependency check and elaborated the unchanged `Suggested.lean`. The previous review's finding on 6.37 and its corrections on 6.36 and 8.20 are repaired, and no new finding arises; the finding on the global proof of 8.20 is deferred and stands. Accepted, with one small correction on untouched text and no format note; nothing is left for a human to decide.

## C01 — Untouched text: README.md, §§0.2 and 0.4 and Layer 0's Dependencies: the dependency lines do not name the two suppliers of the general-base period sentences

The text of 0.2 (lines 1187–1189) takes the period rings from PadicPeriodRings §§6.1–6.3 and 7.3 and the potentially semistable periods from NoncommutativeAndEquivariantIwasawa §F.6.4, but neither roadmap appears in the *Needs:* line of 0.2 (line 1202), in that of 0.4 (line 1286) or in Layer 0's Dependencies (line 1297). A reader who follows the dependency lines misses two suppliers. Adding them there would make the lines agree with the text. This pull request did not write these lines; the remark is for a separate one.

## Deferred findings

- D01 — stands

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 6.36 label convention for `s_τ` | `n=3`, `f=3`, `s=((23),(12),(123))` | BHHMS23 product `s₀s₂s₁`: `1→2→3→1`, order 3. Relabel `j↦−j`: tuple `((23),(123),(12))`, `s₀s₁s₂` the same 3-cycle. Unrelabelled `s₀s₁s₂`: identity | Pass |
| 6.36 same type in both labellings | general `f` | BHHMS23 `α′_j=s₁⁻¹⋯s_j⁻¹(μ_j+η)`; LLHLM23 `α_j=s_{f−1}⁻¹⋯s_{f−j}⁻¹(μ_{f−j}+η)`; equal under `s_{f−j}↔s_j`; both `a(0)=Σp^jα_j` | Pass |
| 6.36 transformation law | `β₁=β₂D` | `φ(φ*β₁)=β₂^{(j′+1)}D^{(j′+1)}C₁=β₂^{(j′+1)}C₂φ(D^{(j′)})`, so `C₂=D^{(j′+1)}C₁φ(D^{(j′)})⁻¹`, as stated | Pass |
| 6.36 Check 1 | `n=1`, Frobenius `(v+p)²` | `|λ|=2`: unit quotient, in; `λ=(1)`: quotient `v+p`, constant term `p`, not a unit: out | Pass |
| 6.36 Check 2 | `n=2`, `λ_j=(1,0)` | `diag(v+p,1)`: det `(v+p)`, in; `(v+p)·1₂`: det `(v+p)²`, out, type `(1,1)` | Pass |
| 6.36 criterion against minors alone | `(v+p)²·1₂`, `h=3`, `λ_j=(3,0)` | minors: `(v+p)⁰` and `(v+p)⁴`, divisible by `(v+p)³`; determinant condition fails (`4≠3`); Hodge type `(2,2)≰(3,0)` | Pass; source error |
| 6.36 residue fields | 6.9, Conventions | 6.9 uses `W(k)` for `K`; Conventions call the residue field of `𝒪` `k`; 6.36 now names both | Pass |
| 6.37 Frobenius rule | `f(u′)` | `N_∇φf=−p(u′)^pλφ(f′)`; `φN_∇f=−(u′)^pφ(λ)φ(f′)`; `λ=(E/p)φ(λ)` gives ratio `E` | Pass |
| 6.37 Check | `h=0,1` | `λ^{1−h}∈{λ,1}`, both in `𝒪^rig_Λ` | Pass |
| 6.37 supplier inputs | §§R07.4.10, R07.4.14, R07.4.28 | criterion "`N_∇` preserves `𝓜`" is R07.4.10; restriction full faithfulness R07.4.14 (applied over `L′`); descent dictionary R07.4.28 | Pass |
| 8.20 weight signs | `n=1`, `λ=(−1)`; `n=2`, `λ=(a,b)` | GHLS17: `ε` has `λ=(−1)`; README `+1` convention: weight `+1`. `n=2`: `{a+1,b}` becomes `−(a+1)<−b`, as stated | Pass |
| 8.20 range of `p`, `n` | `p=2,3`; `n=1,2,p` | extended FL needs `n≤p`; `p≠n` gives `n<p`; `p=2` leaves `n=1`; `n≥2` gives `p` odd, `p∤2n` | Pass |
| 8.20 against GHLS17 | Theorem D, §§1.2.1–1.2.4 | `σ(τ)` not unique, one fixed; weights `λ_{κ,i}+n−i`; `HT(ε)=−1`; extended FL `≤p−n`; lift of `a`: all match | Pass |
| 8.20 ring of 3.4 | 3.4 at this head | 3.4 has the potentially crystalline quotient (`N=0`) for `τ` and a labelled Hodge type; 8.20 names it with negated weights | Pass |
| Headlines (unchanged) | elaboration | three `sorry` warnings, lines 64, 103, 124; nothing else | Pass |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.36 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.2 | yes | yes: Kisin modules of finite `E`-height | |
| 6.36 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.5 | yes | yes: étale `φ`-modules and `G_{K∞}` | |
| 6.36 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.36 | yes | yes: Kisin modules with coefficients | |
| 6.36 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.39 | yes | yes: finite-coefficient realization | |
| 6.37 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.1 | yes | yes: `λ`, `N_∇`, Kummer frame | |
| 6.37 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.6 | yes | yes: `D↦𝓜(D)` | |
| 6.37 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.10 | yes | yes: essential image iff `N_∇` preserves `𝓜` | |
| 6.37 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.14 | yes | yes: restriction to `G_{K∞}` fully faithful on crystalline representations | used over `L′` |
| 6.37 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.28 | yes | yes: representations semistable over `F` and filtered modules with descent data | |
| 8.20 | none outside this roadmap (3.1, 3.4) | — | — | global inputs: D01 |

- **Previous review, finding by finding.** R01 — not repaired: deferred (D01). R02 — repaired: 6.37's *Needs:* line now reads "§§R07.4.1, R07.4.6, R07.4.10, R07.4.14, R07.4.28", and the Dependencies sentence lists the same. C01 — repaired: 6.36 fixes "`s_τ=s₀s_{f−1}⋯s₁` as in BHHMS23, §2.3" and gives LLHLM23's labelling. C02 — repaired: "such a representation need not be unique, and one is fixed". C03 — repaired: 8.20 gives the weights in the `HT(ε)=+1` normalization and names the ring of 3.4. C04 — not repaired, untouched text: C01 above. N01 — repaired: 6.36 and 8.20 say which residue field `k` is.
- **Source locators checked against the text (9):** BHHMS23 §2.3, Definition 2.3.1 and Remark 2.3.2 (p. 14; lines 612–652), §3.1.1 (p. 19; line 846); LLHLM23 Example 2.4.1 (p. 33; lines 1522–1535), Remark 5.1.7 (pp. 75–76; line 3437); GHLS17 Theorem D (p. 4; line 174), §1.2.1 (p. 5; line 202), §1.2.2 (line 217), §1.2.4 (p. 6; line 254), Theorem 3.1.5 (p. 21; line 1041). All correct. Of the seeded sample only 8.20 lies in changed text.
- **Cross-roadmap citations resolved (9):** FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.1, .2, .5, .6, .10, .14, .28, .36, .39 at this head.
- **Added list lines (6):** the Dependencies sentence equals the union of the two *Needs:* lines; the downstream-consumers sentence and the four reference entries are unchanged since the previous review, which checked them against the consumer and the arXiv versions.
- **Record.** 55 insertions, 0 deletions; no heading or id removed or renumbered; no record line, gap wording or hidden text in the added lines.
- **Dependency check:** `depcheck: 28 roadmaps, 135 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- **Automatic checks and elaboration:** every check passed; `lake env lean` on the unchanged `Suggested.lean` gives three `sorry` warnings and nothing else. Nothing changes outside the pull request's own roadmap folders.
- **The pull request's text:** the table row "§§6.36, 6.37, §8.20", the note on the determinant in §6.36 and "whose proof is global" for §8.20 agree with this head. The one-tactic probe, the signature comparison and the downstream-use check were not repeated: no declaration changed.

Overlap check: read PotentialAutomorphyInfrastructurePartII, LocalGaloisDeformationRingsPartII, GlobalGaloisDeformations, GL2ModularityLifting, PotentialModularityAndCompatibleSystems; Kisin modules with tame descent and the monodromy criterion are owned here (6.9, 6.36, 6.37) and consumed by LocalGaloisDeformationRingsPartII; the global inputs of 8.20 are PotentialAutomorphyInfrastructurePartII's (D01). No open pull request drops an id cited here or changes this folder.

Source independence: changed passages only; 4 passages compared with 3 sources (BHHMS23, LLHLM23, GHLS17), none shared beyond forced phrases of at most 9 words ("is regular of Hodge type … and has inertial type"); largest share of the added locators LLHLM23, 10 of 21; no layer added, removed or reordered, so contents not compared.

Research link: the roadmap builds the local deformation rings used in modularity lifting and patching, after Kisin (2008) and Le–Le Hung–Levin–Morra (2023); the added sections feed Breuil–Herzig–Hu–Morra–Schraen's (2023) Gelfand–Kirillov dimension work through LocalGaloisDeformationRingsPartII. Rests on the README's summary and its source lines.

## Not verifiable

- none

## Source issues

- **Error** in BHHMS23 at §3.1.1, p. 19: the source characterizes membership of `Y^{≤λ,τ}(R)` by divisibility of the `i×i` minors of `A^{(j)}` alone, `1≤i≤n`; it should also require the determinant to be `(v+p)^{|λ_j|}` times a unit, as LLHLM18 Proposition 4.18 does (`(v+p)²·1₂` passes for `λ_j=(3,0)`); affects a stated result.

## For the human reviewers

- none

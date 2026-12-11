# Review of SchemeAndStackFoundations (pull request #5331 at 5797591)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 258 changed lines since `1345a6e`. The change adds seven units (§§0.31, 1.31, 1.32, 2.25, 4.23, 4.24, 4.25), three list paragraphs and three references. I recomputed every statement and Check, read each of the eleven source locators in its source (Stacks 0AH2, 0AH3, 09XI; Bouthier–Česnavičius v4; Česnavičius–Scholze v3; Bégueri; Raynaud), and opened each cited section and library declaration at the pins; the dependency check and the elaboration of `Suggested.lean` are clean. No statement is false or unsupported, so no finding remains. The earlier review of this same head had no finding either; its three small corrections and one format note still apply and are repeated below, none blocking. Nothing is left for a human to decide.

## C01 — Five *Needs:* lines omit a section their unit uses

An implementer who builds a unit from its *Needs:* line cannot evaluate its Checks, or form its coefficient sheaf, from what the line lists.

- The second Check of §0.31 (line 2653) uses §0.13's *henselization_recognition*; the line (2646) lists §0.12 and §0.21 only.
- The first Check of §1.31 (line 4374) uses §0.14's *henselian_smooth_lifting*; the line (4370) lists §0.2a and §§1.18–1.20.
- The Checks of §1.32 (line 4409), §4.24 (line 8826) and §4.25 (line 8853) use §2.11's `fppf_kummer_sequence`; none of the three lines (4404, 8818, 8846) lists §2.11.
- §2.25 (line 6503) and §4.25 (line 8840) apply §2.9a's *Scheme.fppfSheafLift* to "the abelian sheaf of points" of a commutative group scheme, and their lines (6515, 8846) cite nothing that gives that sheaf; §§1.32 and 4.24 cite §1.13's *GroupSpace.ofGroupScheme* and §1.15 for it.

Smallest change: add §0.13, §0.14 and §2.11 to the respective lines, marked "(for the Checks)", and §1.13 to the lines of §§2.25 and 4.25.

## C02 — §1.32 asserts bijectivity on `H¹` for smooth affine `G`, while the cited theorem gives it for smooth quasi-affine `G`

The sentence at line 4401, "In degree one, bijectivity is asserted for smooth affine `G` only (the `μ_p` Check below)", reads as if affineness were needed, but `μ_p` is affine: that Check separates smooth from non-smooth, not affine from quasi-affine. BC22, Theorem 2.1.6 (p. 8; BC22 lines 313–316) concludes `H¹(A, G) ≅ H¹(A/I, G)` for every quasi-affine smooth `A`-group, and part (a) (p. 7; BC22 line 307) gives injectivity for every smooth quasi-separated one. The unit already states surjectivity for quasi-affine `G`, so the wider bijectivity costs nothing, and the consumer's smooth affine case is contained in it. Smallest change: in the first bullet replace "smooth and affine" by "smooth and quasi-affine", and at line 4401 write "bijectivity is asserted for smooth `G` only". If affine is kept on purpose, say that the source proves the quasi-affine case.

## C03 — The new Downstream consumers paragraph does not name the section that cites §2.25

At line 9825 the use of §2.25 is credited to FlatCohomologyOfHenselianAndCompleteRings "through the Bégueri resolution that its §§1.2 and 1.5 import", without saying where that resolution is stated. The section that cites §2.25 is PrismaticCohomologyPartIII §6.36 (its *Needs:* line and its proof route, at this head), and this README names PrismaticCohomologyPartIII nowhere, so a reader cannot find the consumer. A wording that would be right: "PrismaticCohomologyPartIII §6.36 uses the fppf-local splitting of §2.25 for the local surjectivity of the coboundary in the Bégueri resolution; FlatCohomologyOfHenselianAndCompleteRings §§1.2 and 1.5 import that resolution."

## N01 — BC22, Proposition 2.1.4 and its proof stand on p. 7 alone (BC22 lines 283–298); §1.31 (line 4367) cites pp. 7–8.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §0.31 *IsGRing.regularAlgebraMap_adicCompletion_of_ideal* | Stacks 0AH2 read; `J = 0`; `ℤ`, `(p)` | 0AH2: G-ring, any ideal, `A → A^∧` regular. `J = 0`: identity. `ℤ → ℤ_p`: generic fibre `ℚ_p` over `ℚ`, char 0 | holds | none |
| §0.31 *IsGRing.henselization* | Stacks 0AH3 read; `I = 0` | 0AH3: henselization of a G-ring along any ideal is a G-ring. `I = 0`: `R^h = R` | holds | none |
| §0.31 *IsGRing.henselization_adicCompletion*, Checks | `(ℤ, (p))`; `(ℤ[t], (t))` | `ℤ[1/f]` étale with `ℤ/p` unchanged, so `R^h = ℤ_(p)^h`; fibres `ℚ_p`, `𝔽_p`. `ℤ[t]^h/(t) = ℤ` not local; completion `ℤ[[t]]` | holds | C01 |
| §1.31 *Stacks.henselian_essSurj* | BC22 Prop. 2.1.4; `(ℤ, 5ℤ)`; `B𝔾_m/ℤ_p` | Source: any henselian pair, smooth, quasi-affine diagonal. `2² + 1 = 5 ≡ 0`, `2` unit mod 5, no map `ℤ[1/2] → ℤ`. Kernel `1 + pℤ_p ≠ 1` | holds | N01 |
| §1.32 three bullets (sampled) | BC22 Thm 2.1.6; `μ_p/ℤ_p`; `μ_2/ℤ_3`; `11 ∈ ℤ_(5)` | `ℤ_p^×/p ≅ ℤ/p`, `𝔽_p^×/p = 0`. `ℤ_3^×/□ = 𝔽_3^×/□ = {±1}`. `11 ≡ 1 mod 5`, `√11 ∉ ℚ` | holds; narrower than source in `H¹` | C02, C01 |
| §2.25 *extGm_locallySplit* | R70 Lemme 6.2.2; BG80 Prop. 2.2.1; cocycle `a^{ij}` on `ℤ/2` | Raynaud: sheaf `Ext¹(M, 𝔾_m) = 0`, `M` finite flat lfp. Associativity at `(1,1,1)`: `a = a`. `(c,1)² = (c²a, 0)`; splits iff `a` a square | holds | C01 |
| §4.23 root condition | Stacks 09XI (5); pin statement of the root criterion | `(1,x)(1,y) = (1, x+y+xy)`; polynomial value at `(1,y)` lies in `0 ⊕ B′`, where `ℤ ⊕ B′ → B` is injective | matches | none |
| §4.23 *completion_cauchyNet_quotient* | BC22 (2.1.15.1); products of nets | Cauchy and null are tail conditions, so nets and germs give the same quotient. `c·d` Cauchy: `c(K₀)J″ ⊆ J`, `J₁J′ ⊆ J` | holds | none |
| §4.23 *henselian_algebraization*, Checks | BC22 Thm 2.1.15 (b); `ℤ_(3)`, `3ℤ_(3)`; coarse `(A, I)`; `R[t]^h[1/t]` | `T² − T − 3`: disc `13`, unit at 3, irrational roots, two roots in `ℤ_3`. Coarse: `B̂ = A/I`. `1 ∉ tR[t]^h` since `R ≠ 0` | holds | none |
| §4.24 *Torsor.adicCompleteEquiv*, *adicComplete_exact* | CS (5.6.4.3), (5.6.4.4); `μ_p/ℤ_p`; `ℤ_(p)` | `μ_p(ℤ/p^n) = 1 + p^{n−1}ℤ/p^n`, transitions trivial, `lim¹ = 0`; `H¹ = ℤ/p` at every level `n ≥ 2` and in the limit. `ℤ_(p)^×/p` infinite | holds | C01 |
| §4.24 group structure on torsor classes | `NonabelianH1.mk_mul_mk`, `mulEquivSheafH`, `ModuleTower.limOne` at the pin | `mulEquivSheafH : NonabelianH1 (…F) ≃* Multiplicative (H F 1)`; `limOne` is the quotient by the range of the shift | holds | none |
| §4.25 *henselian_punctured_H2_injective* | BC22 Cor. 2.3.5 (c)(ii); CS Cor. 5.6.13; `ℤ_(3) → ℤ_3`, `μ_3`; `I = 0` | Invariants `1/3 − 1/3 = 0`, 3-torsion, `0` at `3`: nonzero class killed. `I = 0`: `R ≅ R′`, bijective | holds | C01 |
| Layer 1 and Layer 4 Dependencies paragraphs | needs of §2.9a, §2.5, §2.9, §2.1 | §2.9a needs §2.5, §2.9; those need §2.1, §0.23a, §0.4: no Layer 1 section | true | none |
| Downstream consumers paragraph | consumer *Needs:* lines at this head | §1.2: 1.31, 1.32. §1.3: 4.24. §2.2: 0.31, 1.31, 1.32. §2.3: 4.23. §2.6: 4.25. §2.25 only in PrismaticCohomologyPartIII §6.36 | true; one consumer unnamed | C03 |
| Headline theorems / `Suggested.lean` | not changed by the pull request | 66 `sorry` warnings, no other message, exit 0 | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.31 | §0.12 (henselization of a pair), §0.21 (*IsGRing.of_finiteType*, `excellent_examples`) | yes | yes | |
| §0.31 (Check) | §0.13 *henselization_recognition* | yes | yes | not in *Needs:* (C01) |
| §1.31 | §0.2a *IsQuasiAffineHom*, §§1.18–1.19, §1.20 `SmoothLocal` | yes | yes | |
| §1.31 (Check) | §0.14 *henselian_smooth_lifting* | yes | yes | not in *Needs:* (C01) |
| §1.32 | §1.13 *GroupSpace.ofGroupScheme*, §1.15 `torsorClasses`, *Torsor.baseChange*, §2.9a *Scheme.fppfSheafLift* | yes | yes | |
| §1.32, §4.24, §4.25 (Checks) | §2.11 `fppf_kummer_sequence` | yes | yes | not in *Needs:* (C01) |
| §2.25 | §2.9 `Gm`, §2.9a | yes | yes | sheaf of points uncited (C01) |
| §4.23 | §0.14 *henselian_pair_characterisations*, *henselian_finiteEtale_equivalence* | yes | yes | |
| §4.24 | §1.13, §1.15 `IsTorsor`, §1.16 `pushforwardTorsor`, §2.3 `equivSheafH` | yes | yes | |
| §4.25 | §2.9a | yes | yes | sheaf of points uncited (C01) |
| Downstream consumers | FlatCohomologyOfHenselianAndCompleteRings §§1.2, 1.3, 2.2, 2.3, 2.6 | yes | each *Needs:* line names the unit | |
| Downstream consumers | PrismaticCohomologyPartIII §6.36 (unnamed) | yes | cites §2.25 | C03 |

- Source locators read in the text: all 11 of the changed passages (Stacks 0AH2, 0AH3, 09XI; BC22 Prop. 2.1.4, Thm 2.1.6, §§2.1.12–2.1.15, Cor. 2.3.5 (c); CS Lemma 5.6.4 with its proof, Cor. 5.6.13; BG80 Prop. 2.2.1; R70 Lemme 6.2.2). Printed pages agree with the README except N01.
- Library declarations opened at the pins: Tau Ceti `Henselization.algebra`, `extended`, `completionEquiv` (`AdicCompletion I R ≃ₐ[R] AdicCompletion (extended I) (algebra I)`), `Excellence.IsGRing`, `Excellence.RegularAlgebraMap`, `henselianRing_iff_forall_exists_isRoot_X_pow_mul_X_sub_one_add`, `Sheaf.NonabelianH1.mk_mul_mk`, `mulEquivSheafH`, `equivSheafH`, `ModuleTower.limOne`.
- Cross-roadmap references resolved at this head: FlatCohomologyOfHenselianAndCompleteRings §§1.2, 1.3, 2.2, 2.3, 2.6 and PrismaticCohomologyPartIII §6.36. No new unit cites another roadmap in its *Needs:* line.
- Dependency check output: `depcheck: 28 roadmaps, 135 edges, 0 problem(s)`; no UPWARD or CYCLE line. Changes outside the folder are only in the four other folders this pull request owns.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: 66 `sorry` warnings, nothing else.
- Record: 0 deletions; no layer, unit or heading of the README at the merge base is removed or retitled. The pull request's description agrees with the head for this folder (seven units, the skipped numbers 1.26–1.30, 2.24, 4.21–4.22, the stated order against the two open pull requests whose heads conflict with this one).
- Earlier review of this head: no finding to repair; its C01–C03 and N01 are unchanged and restated above.
- Overlap check: read ModularCurves, FunctorOfPoints, PurityForFlatCohomology (main), StackPointsAndResidualGerbes, VirtualFundamentalClassPartII (open); the list by results is empty; nothing shared. The first two statements of §0.31 are what GeometryOfNumbersAndQuadraticArithmeticPartII on main still declares as a gap against this roadmap; the owner is §0.31.
- Source independence: 16 passages compared (11 statements at their locators, 5 Checks and remarks against the neighbouring examples of the sources) with 5 sources, changed passages only; longest shared run 6 words ("be a map of Noetherian rings", CS Cor. 5.6.13, forced by the hypothesis); largest share BC22, 4 of 11 locators; no layer added, removed or reordered, so the arrangement was not compared.
- Research link: the units are the henselian-invariance, algebraization and adic-continuity inputs that Bouthier–Česnavičius (BC22, §§2.1, 2.3) and Česnavičius–Scholze (2019, §5.6) prove and use for flat cohomology and its purity; rests on the README's Downstream consumers paragraph and on the sources read at their locators.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none

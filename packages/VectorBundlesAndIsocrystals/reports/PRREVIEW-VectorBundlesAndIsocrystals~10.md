# Review of VectorBundlesAndIsocrystals (pull request #4629 at ff785d3)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 210 changed lines since `66d1f26`. Checked: the 28 headings given section ids, the three units moved within their layers, every rewritten *Needs:* line, the 13 new section-level *Needs:* lines, the two pointer sentences, the fifteen sampled sections against their sources, the build and the dependency check. One finding: the new section lines make §6.1 and §4.2 need all of Layer 5 while Layer 5 has units that need units of both, a cycle in the stated needs that in §6.1 comes from where the section is cut. There are two small corrections (one on untouched text), no format notes, and one question; nothing is left for a human beyond the final approval.

## R01 (P2) — §6.1 and §4.2 now need all of Layer 5, but Layer 5 has units that need theirs, so the stated needs have a cycle

The sections exist so that work and goals can be ordered by their *Needs:* lines, and the repository README rules out a section that needs, directly or through others, a section that needs it. As written, §6.1 and §4.2 cannot start until Layer 5 is finished, and Layer 5 cannot be finished until they are. Every consumer that cites §6.1 (AdmissiblePairsAndPadicHodgeStructures, BunGAndNewtonStrata, VStackSheavesAndLisseCategories) inherits the cycle.

§6.1 now ends with "*Needs:* §§2.1, 2.2, 2.4, 4.1 and 4.2; Layer 5; …" (line 1662). Its unit *Slope-dependent cohomology vanishing* needs Layer 5's *Small-slope resolutions of positive bundles* and *Étale positive-slope presentations* (line 1660). Both of those need §6.1's *Relative HN filtration and pro-étale splitting* (lines 1159, 1169). Layer 5's own Dependencies name "the family HN and cohomology targets of Layer 6" (line 1614). So §6.1, as now cut, can go neither before nor after Layer 5's positive presentations, however the citation is written. On main, Layer 6's Dependencies kept this order with "with the construction order above" (line 2025), and *How to read the build* step 4 (line 24) puts family HN before the positive presentations. The new line drops that qualifier. §4.2 ends with "Layer 5" (line 998), but its units use only *The fundamental untilt sequence and degree-one divisors* (line 972), whose chain reaches only §§0.5 and 2.1. Meanwhile Layer 5's *Small-slope resolutions* (line 1159), *Quaternion presentation of negative Banach–Colmez space* (line 1240) and *Banach–Colmez morphism calculus* (line 1516) need §4.2's classification, its Hom/Ext calculus or its stable-bundle endomorphism comparison.

The repair the repository README gives for two sections that each use part of the other would work here:
- Keep in §6.1 the three units that stand on their own. They use only Layer 5's *Ordinary Banach–Colmez properness*, which needs nothing from Layers 4 or 6.
- Put *Slope-dependent cohomology vanishing* in a new section at the end of Layer 6 (§6.8), with its own *Needs:* line, and update the two citations of it as §6.1 in VStackSheavesAndLisseCategories (lines 383 and 391).
- In the *Needs:* lines of §4.2 and of the reduced §6.1, cite only the Layer 5 units they use. Layer 5 has no section ids, so a citation that tooling can read would need ids on at least its first two blocks, *Basic section sheaves, Lubin–Tate geometry and projectivization* and *Ordinary projectivized properness*, which need only Layers 0–3. Otherwise the units could be named by title without "Layer 5".

## C01 — §6.4's opening paragraph still introduces the two-out-of-three theorem and the Tate-curve example, which now stand in §6.5

A reader of §6.4 is told to add KL Hypothesis 8.6.1 "for the two-out-of-three theorem" and that the Tate-curve p-monodromy example separates the purity notions (line 1776). Both units, *Pure modules in short exact sequences* and *Local purity without global pure models*, moved to the end of §6.5 (lines 1867–1881). Nothing becomes false, because the moved unit states Hypothesis 8.6.1 itself, but the paragraph now describes units that are not in its section. The fix would be to move those three sentences (from "For the two-out-of-three theorem" to "inferred just from the sheaf example") to §6.5's opening paragraph (line 1804), or to say there that these units are in §6.5.

## C02 — Untouched text: Layer 5's Dependencies (line 1614) name Layers 1–3 and Layer 6 but not Layer 4, though its units use §§4.1–4.3

*Small-slope resolutions of positive bundles* uses §4.2's classification and Hom/Ext calculus (line 1159). *Étale positive-slope presentations* uses §4.1's base change of the HN filtration (line 1169). *The tilted coherent heart* uses §4.3's coherent sheaves (line 1412). So a reader of the layer-level line misses a whole layer of inputs. A separate pull request could add Layer 4 to that line.

## Questions for the author

- Layer 5 is longer than the 8,000-character threshold the description uses, but it kept unnumbered blocks while Layer 0's blocks were numbered. Was that deliberate? Its blocks use one another: *Dimension and the abelian BC category* (line 1316) needs *Le Bras equivalence* of the next block, whose *Curvature* (line 1381) needs the earlier block. This bears on how R01 can be repaired, and the description does not say why the layer was left as it is.

## Previous findings

The previous review of this folder was of another pull request (#5289), which adds units to Layer 5. It had no finding. Its small correction and two format notes concern the units that pull request adds (*Bounded period targets of BC maps*, *Countable inverse systems of BC objects*) and the *Needs:* line of *VS Hom vanishing from torsion period modules*. This head has neither added unit, and that *Needs:* line (line 1544) is as on main, so none of the three applies here.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §6.1 section *Needs:* (line 1662) | chain from its fourth unit | Slope-dependent vanishing → Small-slope resolutions (1159) → Relative HN (1634, in §6.1); Layer 5 deps cite Layer 6 family HN | cycle | R01 |
| §4.2 section *Needs:* (line 998) | units' own needs; Layer 5 back-edges | only Layer 5 unit used: fundamental untilt sequence → 1088 → 1072 → 1062, reaching §§0.5, 2.1; back: 1159, 1240, 1516 need §4.2 | cycle via whole-layer citation | R01 |
| Other 11 section *Needs:* lines (§§3.1–3.3, 4.1, 4.3, 6.2–6.7) | union of each section's unit needs, mapped to ids | e.g. §6.6 = §§0.4, 0.5, 2.2, 2.4, 3.1, 3.3, 4.2, 6.2, 6.3 from its 8 units; §6.5 = §§6.2, 6.4 + PHT §7.5, ΦΓ §§0.4, 1.0b, 1.5, P3 | each complete; no other back-edge | none |
| Rewritten unit *Needs:* (about 40 lines) | each replaced anchor → section holding it | "[Relative analytic quotient]" → §0.4 (line 91); "[Annular quasi-Stein cohomology]" → §0.2; "[Coefficient extension …]" → §1.3 | all correct; 109 in-page links resolve | none |
| Moved: *Independence of the ample line bundle* (now §3.3) | `O(1)` vs `O(2)` on `X_C`; `O`, `O(−1)` | `Proj ⊕H⁰(O(2n))` is the Veronese of `Proj ⊕H⁰(O(n))`, same Proj; `O(−1)` has no sections, fails generation | holds; its need *Affine nonvanishing loci* (line 900) now precedes it | none |
| Moved: *Local purity without global pure models* (now §6.5) | lattice `p^nℤ_p` under monodromy p; KL Ex. 8.5.17 | `p^nℤ_p ↦ p^{n+1}ℤ_p`; `x∈p^mW(S) ⇒ x∈p^{m+1}W(S)` for all m forces x=0 | agrees with source pp. 174–175; its needs now precede it | none |
| Moved: *Pure modules in short exact sequences* (now §6.5) | `M₁=0`; `M₂=0`; slopes 0 and 1/2 | `M≅M₂`; `M=M₁`; mixed slopes give no single `(c,d)`; zero module pure of every slope | holds; KL Lemma 8.6.3 p. 176 under Hyp. 8.6.1 | C01 |
| Pointer "Proj ampleness of §3.3" (line 1967) | where Proj ampleness is defined | *Tensor global ampleness* is §3.3 (line 845); §3.1 has none | correct | none |
| Pointer "§6.2's pure-model trivialization" (line 1810) | where KL Prop. 7.3.6 unit is | *Pro-étale trivialization of pure models*, line 1702, in §6.2 | correct | none |
| Headline `dieudonneManinEqualChar` (unchanged) | rank 0; `D(1,2)`; `D(2,2)` | 0 blocks, slopes ∅; one block, {1/2}; gcd 2 not coprime, so two `D(1,1)`: {1,1} | unchanged; elaborates | none |
| 0.1 coefficient rings | ghost `w₁`; FF Lem. 1.2.1, Déf. 1.2.2, Lem. 1.2.3 | `w₁=x₀^q+πx₁`; at `ℚ_p` equals `x₀^p+px₁`; source pp. 5, 6, 7 | locators hold | none |
| 0.2 relative annuli | Frobenius on `[x]`; FS §II.1 | `|φ[x]|_ρ=|x|^{qρ}`, `|π|` fixed; §II.1 begins p. 47 | holds; CS pages see below | none |
| 0.3 integral period domain | SW §12.3 | §12.3 "shtukas with no legs…integral Robba ring" printed p. 103; `Y_[0,∞)` keeps π=0 | holds | none |
| 0.5 Cartier divisors | `ξ` vs `uξ`; FS Def. II.1.19, Prop. II.1.21 | same ideal; both on p. 56 | holds | none |
| 0.6 completed local rings | length of `B_dR⁺/t^m`; CN §3.2.1 | m, and 0 at m=0; §3.2.1 on p. 14 | holds | none |
| 0.7 rank-one twists | sections of `O(1)` | multiplier `π^{-1}`, sections `φf=πf`; FF Prop. 8.2.6 p. 237; FS §II.2 p. 57 | holds | none |
| 1.3 coefficient extension | unramified degree 2 | Pull `D(−1,1)`: `Φ²e=π^{-2}e`, slope −2; Ind rank 2, slope −1/2; FF p. 238 | holds | none |
| 2.2 standard twist cohomology | λ=0 on two points; FS Prop. II.2.5 | `E²`; (iv) has `x₁…x_r` with λ=r/s, as README's d; p. 62 | holds | none |
| 3.2 Robba topology | `Φ(ae)=πφ(a)e` | `e∈Γ₁`; `(Φ−π⁻¹)e=(π−π⁻¹)e≠0`; KL Def. 6.3.5 p. 139, Thm 6.3.14 p. 142, Def. 6.3.18 p. 143 | holds | none |
| 3.3 tensor ampleness | zero bundle; KL 8.8.2–8.8.9 | `0^{⊗n}⊗G=0` for n≥1, so N=1; Def. 8.8.2–Lemma 8.8.4 p. 180, Cor. 8.8.5 p. 181, 8.8.7–8.8.9 p. 182 | holds | none |
| 4.3 coherent sheaves | `O_x/t_x²`; CN Thm 3.9(iii) | degree 2; (iii) on p. 15; FF Thm 8.6.1 p. 248 | holds | none |
| 6.2 pure models | a=1, `R=F×F`, `Φe=(1,p⁻¹)e` | fibre slopes 0 and 1 (KL slope of `p^b` is −b); KL 7.1.1 p. 145 … 7.4.4 p. 152 | holds | none |
| 6.4 ring/sheaf comparisons | `φ^d e=pe` | KL slope −1/d; Rem. 8.5.10 p. 172, Lem. 8.5.11 p. 173 | holds | C01 |
| 6.5 twisted local systems | (c,d)=(1,2), cyclic `τ` | `τ²=p⁻¹`, `pτ²=1`, slope 1/2; KL Thm 8.5.3 p. 169 … Lem. 8.6.3 p. 176 | holds | none |
| 6.7 integral boundary | `G=GL_n` | recovers integral local systems; SW Prop. 22.3.2 p. 209, 22.6.1 p. 213, Thms 19.5.1–2 pp. 178–179 | holds | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.1 | LocalFieldsRamification Layer 2 | yes: completed roadmap on main | partly: unramified extensions and Frobenius are its scope and Tau Ceti record (its README lines 50, 185); its Layer 2 is Hasse–Arf | untouched *Needs:* line, as on main |
| §0.1 | ReductiveGroupsPartII §RG2.0.4 | yes | yes: `Ĕ`, completion of the maximal unramified extension, with arithmetic Frobenius | heading gained its id only |
| §0.1 | AdicSpacesPartII §§R0.1, R0.3 | yes | yes: ring-level completion inputs; completed tensor product | as above |
| §0.2 | PadicHodgeTheory §7.5 | yes | yes: p-typical relative analytic periods and chartwise curves | link to §0.1 re-pointed; citations as on main |
| §0.2 | AdicSpacesPartIII §§R3.1–R3.5 | yes | yes: associated sheaf, Kiehl glueing, quasi-Stein spaces, bundles on sheafy Tate affinoids | as above |
| §0.2 | AdicSpacesPartII §§R0.3–R0.5 | yes | yes: completed tensor products, spectral seminorm and uniform completion, Banach modules | as above |
| §0.2 | PerfectoidSpaces Layers P1–P3 | yes | yes: perfectoid Tate rings and tilts, perfectoid spaces, almost purity | as above |
| §0.2 | SchemeAndStackFoundations §§2.2, 2.5 | yes | yes: Leray and Čech spectral sequences; Godement resolutions, Grothendieck vanishing | as above |
| §0.3 | PadicHodgeTheory §7.5 | yes | yes | link re-pointed; citations as on main |
| §0.3 | AdicSpaces Layers 0–4 | yes: completed roadmap on main | yes: Huber rings, valuation spectra, rational localisation, sheafiness, for glueing charts | as above |
| §0.3 | AdicSpacesPartIII §R3.5 | yes | yes: bundles on sheafy Tate affinoids | as above |
| §0.3 | PerfectoidSpaces P3 | yes | yes: almost purity and the étale site | as above |
| §0.3 | DiamondsAndVStacks D2–D3 | yes | yes: pro-étale and v-topologies; effective descent | as above |
| §0.4 | PadicHodgeTheory §7.5 | yes | yes | link re-pointed; citations as on main |
| §0.4 | AdicSpaces §6 | yes: Layer 6, the adic Fargues–Fontaine curve | yes: the fixed-field specialization | as above |
| §0.4 | DiamondsAndVStacks D3–D4 | yes | yes: effective descent; diamonds and small v-stacks, for quotient descent | as above |
| §0.5 | PadicHodgeTheory §7.5 | yes | yes | link re-pointed; citations as on main |
| §0.5 | PerfectoidSpaces §§P1.16–P1.22 | yes | yes: degree-one primitive ideals, `θ`, untilts along primitive ideals and their classification, marked untilts | as above |
| §0.5 | FarguesFontaineDiamonds Layer F4 | yes, on main and at this head | yes: marked untilts as analytic Cartier divisors | as above |
| §0.5 | AdicSpacesPartII §R0.8 | yes | yes: closed subspaces and the diagonal | as above |
| §0.5 | DiamondsAndVStacks D2–D4 | yes | yes | as above |
| §0.6 | PrismaticCohomologyPartIII §7.0 | yes | yes: the absolute specialization (graded prismatic square, filtered Frobenius bundles) | link re-pointed; citations as on main |
| §0.6 | PadicHodgeTheory §§7.5, 0.2–0.3 | yes | yes: relative periods; theta ideal, de Rham filtration, topologies and Fontaine's `t` | as above |
| §0.6 | AdicSpacesPartII §R0.1a | yes | yes: adic rings of finite ideal type, for completion | as above |
| §0.6 | PadicPeriodRings §§3.1–3.3 | yes | yes: de Rham completion, its topology, logarithmic period and associated graded | as above |
| §0.7 | AdicSpacesPartIII §R3.5 | yes | yes: bundles on sheafy Tate affinoids | links re-pointed; citation as on main |
| §0.8 | PrismaticCohomologyPartIII §7.0 | yes | yes | links re-pointed; citations as on main |
| §0.8 | PadicHodgeTheory §7.5 | yes | yes | as above |
| §0.8 | SchemeAndStackFoundations §0.3 | yes | yes: Proj and the relative Proj | as above |
| §0.8 | AdicSpacesPartIII §§R3.1–R3.5 | yes | yes | as above |
| §1.1 | LocalFieldsRamification layer 2 | yes: completed roadmap on main | partly: as for §0.1 | untouched *Needs:* line, as on main |
| §1.1 | ReductiveGroupsPartII §RG2.0.4 | yes | yes: `Ĕ` and `σ`, extending the unramified Frobenius | link re-pointed; citations as on main |
| §1.1 | PadicDifferentialEquationsAndRigidCohomology §§RD.1.27, RD.1.32 | yes, on main and at this head | yes: standard modules `M_{c,d}`; Dieudonné–Manin over a complete DVF with algebraically closed residue field | as above |
| §1.1 | CrystallineCohomology §CR.4.7 | yes | yes: slope decomposition of Mathlib's `WittVector.Isocrystal`, Hom vanishing between slopes | as above |
| §1.3 | LocalFieldsRamification layer 2 | yes: completed roadmap on main | partly: as for §0.1 | untouched *Needs:* line, as on main |
| §1.3 | SchemeAndStackFoundations §§1.1, 1.24 | yes | yes: descent of quasi-coherent modules; semilinear Galois descent | link re-pointed; citations as on main |
| §2.1 | PrismaticCohomologyPartIII §7.0 | yes | yes | links re-pointed; citations as on main |
| §2.1 | AdicSpacesPartIII §§R3.1–R3.5 | yes | yes | as above |
| §2.1 | SchemeAndStackFoundations §§0.3–0.4, 1.1, 1.24, 2.2, 2.5, 2.18, 3.3–3.4 | yes | yes: Proj, direct images, descent, spectral sequences, vanishing, derived QCoh, curve degrees, Picard | as above |
| §2.1 | AlgebraicVectorBundles L0A–L0C | yes: its README maps these labels to its Layers 1–3 | yes: pullback, flat base change, determinant of finite locally free sheaves | as above |
| §2.1 | PadicHodgeTheory §§7.5, 7.6 | yes | yes: relative periods; relative period cohomology, for the derived Frobenius comparison | as above |
| §2.1 | DiamondsAndVStacks D2 (D2.7, D2.8) | yes | yes: v-descent of functions; higher v-acyclicity | as above |
| §2.3 | AdicSpacesPartIII §§R3.1–R3.5 | yes | yes | links re-pointed; citations as on main |
| §2.3 | PerfectoidSpaces P1–P3 | yes | yes | as above |
| §2.3 | PrismaticCohomologyPartIII §7.0 | yes | yes | as above |
| §2.3 | SchemeAndStackFoundations §§0.3–0.4, 2.18, 3.3–3.4 | yes | yes: Proj, direct images, derived QCoh, curve degrees, Picard groups | as above |
| §2.4 | SchemeAndStackFoundations §§0.3–0.4, 2.18, 3.3–3.4 | yes | yes: degrees of vector bundles on curves; Picard groups | links re-pointed; citations as on main |
| §3.1 | PrismaticCohomologyPartIII §7.0 | yes | yes: absolute Proj curve, bundle and Robba comparisons | already cited by its units on main |
| §3.1 | AdicSpacesPartIII §§R3.1–R3.5 | yes | yes: associated sheaves, acyclicity, bundles on sheafy Tate affinoids | as above |
| §3.1, §3.2, §3.3, §4.2, §4.3 | SchemeAndStackFoundations §§0.3–0.4, 2.2, 2.5, 2.18, 3.3–3.4 | yes | yes: Proj, direct images, Čech/Leray, Godement and Grothendieck vanishing, derived QCoh, curve degrees, Picard | as above |
| §3.2 | PrismaticCohomologyPartIII §7.0 | yes | yes | as above |
| §4.2 | DiamondsAndVStacks D3.10, D6.9 | yes | yes: locally profinite torsors; seminormal rigid full faithfulness | as above |
| §4.2 | PerfectoidSpaces Layer P1 | yes | yes: perfectoid Tate rings, untilts | as above |
| §4.3 | AdicSpacesPartIII §R3.8 | yes | yes: finite locally free traces | as above |
| Layer 5, *Basic section sheaves, Lubin–Tate geometry and projectivization* | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.2.25–R07.2.28 | yes | yes: Tate module sheaf and universal cover; rigidity up to isogeny; Dieudonné theory of de Jong and of Scholze–Weinstein | links to §0.5 re-pointed; citations as on main |
| Layer 5, *Basic section sheaves, Lubin–Tate geometry and projectivization* | ClassFieldTheory Layer 8 | yes | yes: local existence and the local class-field correspondence | as above |
| Layer 5, *Basic section sheaves, Lubin–Tate geometry and projectivization* | DiamondsAndVStacks D0 (D0.26), D5 (D5.12) | yes | yes: 2-fibre products and quotient stacks; relative representability | as above |
| Layer 5, *Absolute spaces, divisors and negative examples* | DiamondSixOperations S4, S5 | yes | yes: smoothness criteria and permanence; smoothness of the ball and of profinite quotients, for `W∖{0}` and `Div^d` | link to §0.5 re-pointed; citations as on main |
| Layer 5, *Absolute spaces, divisors and negative examples* | DiamondsAndVStacks D3.10, D5 (D5.11, D5.12) | yes | yes: locally profinite torsors; spatial v-sheaf criterion; relative representability | as above |
| Layer 5, *Sympathetic algebras and the classical category* | DiamondsAndVStacks D3, D6 (D6.5) | yes | yes: effective descent; the étale-site comparison | link re-pointed; citations as on main |
| Layer 5, *Curvature, the tilted coherent heart and HN invariants* | DiamondsAndVStacks D3, D5 (D5.12) | yes | yes | link re-pointed; citations as on main |
| Layer 5, *Curvature, the tilted coherent heart and HN invariants* | PadicHodgeTheory §§0.2–0.5, 2.2 | yes | yes: period rings, `t`, crystalline and semistable periods; horizontal de Rham sheaves | as above |
| Layer 5, *Curvature, the tilted coherent heart and HN invariants* | SchemeAndStackFoundations §§0.3–0.4, 2.18, 3.3–3.4 | yes | yes | as above |
| §6.1, §6.7 | DiamondsAndVStacks D3.10 | yes | yes | as above |
| §6.2, §6.4, §6.5 | PadicHodgeTheory §7.5 | yes | yes: relative analytic periods and chartwise curves | as above |
| §6.3 | PadicDifferentialEquationsAndRigidCohomology §§RD.2.3, RD.2.4 | yes | yes: special above generic polygon; common filtration | as above |
| §6.5 | PhiGammaModulesAndIwasawaCohomology §§0.4, 1.0b, 1.5 | yes | yes: finite local-system descent, field slopes and pure local systems, global pure modules | as above |
| §6.5 | PerfectoidSpaces Layer P3 | yes | yes: almost purity, étale site | as above |
| §6.7 | ReductiveGroups Layer 1; ReductiveGroupsPartII §§RG2.3.1, RG2.3.7 | yes | yes: comodules; smooth affine models; Lang's theorem | as above |

- Source locators checked against the text: 76. They are KL arXiv v5 (46: §§2.4, 6.3, 7.1, 7.3, 7.4, 8.2, 8.5–8.8, printed page = file page), FS author copy (7, with the SHA-256 the README records), SW author copy (9, printed = file page − 10), FF author copy (8, printed = file page − 60), CN arXiv v4 (2), CS arXiv v1 (2, numbers only) and Kedlaya arXiv v4 (2, numbers only).
- Record: 7 layers at the base and at the head, none retitled. The 127 unit headings are identical as sets. The body is unchanged apart from the two pointer sentences and one anchor link. The 28 renamed headings changed only by the added id. No roadmap on main or in an open pull request links to an anchor of this README.
- Library: Mathlib `CategoryTheory.Equivalence` (`Mathlib/CategoryTheory/Equivalence.lean`) and `Submodule` (`Mathlib/Algebra/Module/Submodule/Defs.lean`), named in the new lines, exist at the pin. `Suggested.lean` is unchanged since the merge base.
- Cross-roadmap citations resolved: 25 supplier sections in the new section lines, and 56 citations in the unchanged *Needs:* lines of the sections that gained an id or a re-pointed link (table above), all found on main (AdicSpaces and LocalFieldsRamification under `Completed/`). One, LocalFieldsRamification Layer 2 in §§0.1, 1.1 and 1.3, is untouched text: that layer is now Hasse–Arf, and the unramified theory it is cited for is in that roadmap's Tau Ceti record. This change creates no supplier edge that the units did not already have.
- Automatic checks: the worker's all passed. A rerun here, without the list of the pull request's other folders, reports only their files. All 81 changed top-level folders (and 9 nested ones) are folders the pull request owns, and nothing changes outside `TauCetiRoadmap/`. Dependency check: `depcheck: 35 roadmaps, 158 edges, 0 problem(s)`, with no UPWARD or CYCLE line. It does not see R01, which is internal to this roadmap.
- Elaboration of `TauCetiRoadmap/VectorBundlesAndIsocrystals/Suggested.lean`: one warning, `declaration uses sorry` at line 81. The elaborated signatures of the 4 declarations show no lost binder. The file is unchanged, so the one-tactic probe was not rerun.
- Section-level graph computed from all *Needs:* lines, with each Layer 5 block as a node: the only strongly connected component through new text runs through §6.1, §4.2, §4.3 and Layer 5's blocks. Without the 13 new lines, §6.1 and Layer 5's positive presentations still form one, because of where §6.1 is cut.
- Overlap: #5289 adds a block to Layer 5 whose units cite no renamed anchor. The description's shared-folder paragraph orders the two pull requests.

Overlap check: read VectorBundlesAndIsocrystalsPartII, RelativeFarguesFontaine, RelativeFarguesFontainePartII, CstConjectureForDaggerVarieties and PadicHodgeTheory (their opening statements and their citations of this roadmap); nothing shared, since the change adds no object and only numbers, moves and re-cites units this roadmap already owns.

Source independence: changed passages only. 5 passages were compared with 2 sources: the three moved units against KL Ex. 8.5.17–8.5.18, KL Lemma 8.6.3, FS Rem. II.2.8 and KL Cor. 8.8.9, and the two pointer sentences. They share nothing beyond formulas (`x₂=pσ_q(x₁)`) and forced terms. The largest share is FS, with 43 of 157 linked locators. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2–6 are the vector-bundle, Banach–Colmez and family foundations of Fargues–Scholze's geometrization of local Langlands (2021, Ch. II) and of Fargues–Fontaine's classification (Astérisque 406, 2018). Layer 5's classical category is that of Colmez–Nizioł's C_st-conjecture paper. This rests on the README's summary and references and on FS Ch. II.

## Not verifiable

- CS printed pages 682–683 (§0.2): the Annals host is in no licence class; Proposition 3.3.1 and Theorem 3.3.4 were checked by number in arXiv:1511.02418v1, whose pagination differs.
- Ked journal pages 498–499 (§1.3): the journal host is in no licence class; Theorem 4.5.7 and Remark 4.5.8 were checked by number in arXiv:math/0504204v4.

## Source issues

- **Misprint** in KL at Example 8.5.17, printed p. 174: the source says the substitution T ↦ q²T is a map from B₂ to B₁; it should be a homomorphism from B₁ to B₂ (a map of spaces from the circle |T|=1 to |T|=ω²), since 1/T would otherwise go to an element of norm ω⁻⁴; affects nothing.

## For the human reviewers

- none

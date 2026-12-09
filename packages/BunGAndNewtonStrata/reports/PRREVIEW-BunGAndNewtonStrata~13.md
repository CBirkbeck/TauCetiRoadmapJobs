# Review of BunGAndNewtonStrata (pull request #5059 at 55cb48f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 105 changed lines since `b1afaa5`. I checked the four new sections §§1.46–1.49 and the sentences the change appends elsewhere in the README. Every statement and Check was computed on worked cases (GL₂ and D^×, SL₂, PGL₂, GL₄, the ramified norm-one torus over ℚ₃, a torus), and every new locator was read in HKW22, FU25, Kot14 and H26. The mathematics holds, and the cocycle convention of §1.47 matches EndoscopicTransferAndUnitaryTraceComparison §1.14 with no sign flip. Nothing is removed or renumbered. Accepted, with five small corrections and one format note, none blocking. The corrections are: an out-of-date sentence opening Layer 1; two source lines that do not point to where their statements are; a parabolic fact §1.49 takes on although suppliers on main state most of it; an unneeded p-adic hypothesis; and the description's silence on eight conflicting open pull requests. Nothing is left for a human to decide.

## C01 — The sentence that opens Layer 1 no longer describes how the layer ends

A reader who uses the layer's opening summary to find the new material is not pointed to it. The sentence "The layer ends with torus-special pairs, abelianized classes and the z-extension and centralizer comparisons" (Layer 1 introduction, line 182) now precedes a layer whose last four sections are §§1.46–1.49: the relative invariant, its comparison with Galois cohomology of tori, the weight fibres and the Levi subgroups of a basic inner form. A possible repair is to append "…, and with the relative invariant of stably conjugate elements, its comparison with Galois cohomology of tori, its weight fibres and the Levi subgroups of a basic inner form (§§1.46–1.49)".

## C02 — The source lines of §1.46 and §1.49 do not say where their statements are

The source line of §1.46 (line 1043) cites only HKW22 Definition 3.2.2, which defines the invariant. The other parts are elsewhere:

- Part 1 is HKW22 Lemma 3.2.1.
- The independence claims of part 2 are HKW22 Fact 3.2.3.
- Injectivity in part 3 is HKW22 Remark 3.2.5.
- Surjectivity in part 3 is FU25 Lemma 4.2.7, pp. 24–25. FU25 states it for elliptic g; the outline here proves the general case.

All three HKW22 items are on p. 14 (HKW22 lines 620, 633 and 649).

The source line of §1.49 (line 1106) cites H26 Theorem 1.4(i), p. 3, and §2.4, p. 12. Both places only use "the Levi subgroup corresponding to M" (H26 lines 116 and 527) and an injection of Levi classes (H26 line 588). Nothing there constructs `b_M` or the isomorphism of part 3. As §1.42 does for GLX, a possible wording is "H26 uses this correspondence in Theorem 1.4(i), p. 3, and §2.4, pp. 11–12; the statement and its proof are derived here".

In the References (line 1940), Definition 3.2.2 and Remark 3.2.5 are both on p. 14, not pp. 14–15.

## C03 — §1.49 takes on proving that a parabolic subgroup is its own normalizer, although suppliers on main state it for every Tits system

The proof outline (line 1098) says that proving this fact "is part of this target", so an implementer would prove it again. Two roadmaps on main already supply most of it:

- LieGroupsPartII §6.1 shows that in any Tits system, g P_J g⁻¹ = P_J forces g ∈ P_J.
- ReductiveGroups Layer 7, "Bruhat decomposition", makes `(G(k), B(k), N(k), S)` a Tits system. Over `L̄` this gives the statement on points.

What remains is to identify `P*(L̄)` with the standard parabolic of that Tits system and to pass to the scheme normalizer, which is smooth in characteristic 0. A possible repair is to cite those two sections and keep only the rest in the target, together with the rational conjugacy of rational parabolics to standard ones, which no roadmap on main states. The description's "two facts about parabolic subgroups that no roadmap states" would then name only that one fact.

## C04 — §§1.46, 1.47(1) and 1.48 assume `E` p-adic although neither their statements nor their routes need it

The roadmap's scope is every nonarchimedean local field. Its Conventions say a statement carries "p-adic `E`" when it needs it. Neither the statements nor the routes of these sections need it:

- Their routes use ReductiveGroupsPartII §RG2.1.1, which gives `H¹(L,T)=1` and `H¹(E^ur,T)=1` also for imperfect fields, by Borel–Springer.
- §§1.12 and 1.36 are stated for every local field.
- FU25 works over any nonarchimedean local field (FU25 line 306).

As written, a consumer in equal characteristic cannot use these sections. The statements are true as they stand, so this is an offer:

- Drop "p-adic" in §§1.46, 1.47(1) and 1.48.
- Keep it in §1.47(2) and §1.49, where EndoscopicTransferAndUnitaryTraceComparison §§1.3 and 1.14, ReductiveGroups Layer 6A and the non-reductive case of §RG2.1.1 need characteristic 0.
- Define "strongly regular" (centralizer a maximal torus) in §1.46 itself, rather than through the characteristic-0 §1.3 of EndoscopicTransferAndUnitaryTraceComparison.
- Limit the `b=1` remark of §1.46 to p-adic `E`.

## C05 — The description does not say how this pull request is ordered against the eight open pull requests that conflict with it in this README

The heads of #4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629 all conflict with this head in `TauCetiRoadmap/BunGAndNewtonStrata/README.md`. For instance, #4628 rewrites the ReductiveGroupsPartII bullet of the supplier contracts (line 1783 at the merge base), to which this pull request appends a sentence. None of them uses the ids 1.46–1.49, so only the text conflicts. Yet "The new units sit at the ends of layers, away from existing text" reads as if nothing conflicts. A possible addition: "the sentences appended to the Layer 1 dependencies, the downstream consumers and the supplier contracts conflict with the open tree-wide edits of this README; whichever merges second is rebased on the first."

## N01 — Two *Needs:* lines omit sections that their Checks cite

The Checks of §1.46 cite §§1.11, 1.36 and 1.38 and EndoscopicTransferAndUnitaryTraceComparison §1.14, none of which its *Needs:* line (line 1045) lists. The Checks of §1.47 cite §1.42 and EndoscopicTransferAndUnitaryTraceComparison §1.2, which its *Needs:* line (line 1064) does not list. List them, or mark them "(Checks only)".

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §1.46(1) conjugator over `L` | SL₂, elliptic T; G=T | Transporter is a right `T_L`-torsor; `H¹(L,T)=1` (RG2.1.1) gives `y∈G(L)`; for G=T, y=1 | holds |
| §1.46(2) `t∈T(L)`, independence | general g′ | `g′bσ(g′)⁻¹=b`, `σ(g)=g` give `gtg⁻¹=t`; y↦ys gives `s⁻¹tσ(s)`; y↦jy leaves t; matches HKW22 Def 3.2.2, Fact 3.2.3 | holds |
| §1.46(3) fibre bijection | PGL₂, κ(b)=1, elliptic T | `j=y″y′⁻¹` has `jbσ(j)⁻¹=b`; `g′=ygy⁻¹` has `g′bσ(g′)⁻¹=ytσ(y)⁻¹=b`; PGL₂: `X_*(T)_Γ=ℤ/2≅π₁`, one class over each basic class | holds |
| §1.46 transport to `b′=hbσ(h)⁻¹` | general | `(hy)⁻¹·hbσ(h)⁻¹·σ(hy)=y⁻¹bσ(y)` | holds |
| §1.46 Checks | GL_n; SL₂ elliptic; GL₂/D^× elliptic, split | ℤ^k torsion-free: one class; ℤ/2: two classes = H¹(E,T) ≅ ℤ/2; ℤ→ℤ iso: one class; ℤ² integral slopes: empty | all true |
| §1.47(1) ι_T injective, image Newton 0 | G_m; unramified and ramified norm-one tori | `N_r(t′)=N_r(t)σ^r(s)/s` forces `s∈T(E_r)`; G_m: image {0}⊊ℤ; norm-one: image ℤ/2 = all of B(T) | holds |
| §1.47(2) `inv[1]=ι_T(inv)` | convention of EndoscopicTransfer §1.14(a) | There `δ′=x⁻¹δx`, cocycle `xσ(x)⁻¹`; x=y⁻¹ gives `y⁻¹τ(y)`, value at σ equals t; no inversion | holds |
| §1.47 Check, ℚ₃, `E′=E(√3)`, class of −1 | ramified norm-one torus | √3/τ(√3)=−1, v(√3)=1 so κ̃(−1)=1; N₂(−1)=1; lift by √3 gives Brauer class of 3∉N(E₂^×), nonzero | true |
| §1.48(1)–(3) | GL₂ elliptic, μ=(1,0); SL₂, μ=α^∨ | (1,0),(0,1)↦1∈ℤ; α^∨,0,−α^∨↦1,0,1∈ℤ/2 with b=1; κ of image is μ♯, ellipticity makes it basic, so [b] | holds |
| §1.48 negative control | GL₂ split T, μ=(1,0) | κ_T⁻¹((1,0)) is [diag(π,1)], slopes (1,0)≠(1/2,1/2); part 1 fails without ellipticity, as the Check says | consistent |
| §1.48 Check G=T | torus | J_b=T, y=1, t=b, inv[b](g,g)=[b]=κ_T⁻¹(μ̄) | holds |
| §1.49(1) h unique up to M*(L) | general | u∈R_u(P*) normalizing M* centralizes Z(M*)°, so N_{P*}(M*)=M*; H¹(L,P*)=1 in characteristic 0 | holds |
| §1.49(2) `b_M∈M*(L)`, basic, unique | GL₄, κ(b)=2 | `b_M` normalizes P*_L, M*_L; Newton point Int(h⁻¹)ν_b=ν_b central; basic (κ₁,κ₂) of GL₂² has slopes κᵢ/2: only (1,1) | holds |
| §1.49(3) Ad(h) intertwines the Frobenii | general | `bσ(h)=hb_M` gives `bσ(hmh⁻¹)b⁻¹=h·b_Mσ(m)b_M⁻¹·h⁻¹` | holds |
| §1.49 Checks | b=1; GL₂ with κ(b)=1 | h∈G*(E), b_M=h⁻¹σ(h)=1; D^× anisotropic modulo centre, P=M=G, b_M=b for h=1 | true |
| §1.49 self-normalization (C03) | LieGroupsPartII §6.1 | gP_Jg⁻¹=P_J ⇒ g∈P_J for any Tits system; ReductiveGroups Layer 7 gives one on G(k) | largely stated elsewhere |
| §§1.46–1.48 field hypothesis (C04) | equal characteristic | RG2.1.1 covers imperfect L by Borel–Springer; §§1.12, 1.36 general; FU25 any nonarchimedean F | p-adic unneeded |
| New locators | HKW22, FU25, Kot14, H26 | Def 3.2.2, Rem 3.2.5 p. 14 ✓; FU25 L. 4.2.7 pp. 24–25 ✓; Kot14 §1.3.3 p. 3 ✓; H26 uses the correspondence only | C02 |

- Source locators: 7 new locators checked in 4 sources: HKW22 and H26 in their published versions, FU25 and Kot14 on arXiv (v1). HKW22 Lemma 3.2.1, Fact 3.2.3 and Lemma 3.2.8 were also read for the routes.
- Seeded sample: only 1.49 lies in the change. The other 14 targets (0.2, 1.4, 1.9, 1.14, 1.16, 1.25, 1.37, 2.13, 2.19, 2.21, 2.23, 3.12, 4.7, 4.8) are in untouched, unaffected text. §§1.9 and 1.14 were read for what the new sections take from them.
- Cross-roadmap citations resolved on main: ReductiveGroupsPartII §§RG2.1.1, RG2.1.5, RG2.5.1, RG2.5.2 (standard Levi subgroups of the L-group); ReductiveGroups Layers 6A and 7 and §10B; ProfiniteCohomology §5.4; EndoscopicTransferAndUnitaryTraceComparison §§1.2, 1.3, 1.14; LieGroupsPartII §6.1; the consumer ExcursionOperatorsAndSpectralActionPartII §§1.3, 1.6, 2.3–2.5, 5.1, 5.3, 6.1 and its supplier contract at this head.
- Internal citations of the new text: 16 sections (§§0.6, 1.6, 1.7, 1.8, 1.9, 1.11, 1.12, 1.13, 1.14, 1.18, 1.23, 1.31, 1.33, 1.36, 1.38, 1.42) read against what the new sections take from them.
- Record: compared with the README at the merge base, no layer, item, heading or id is removed or retitled; 4 headings are added; no Lean declaration changes.
- Automatic checks: all passed. Dependency check: `depcheck: 34 roadmaps, 167 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/BunGAndNewtonStrata/Suggested.lean` (unchanged by this pull request) gives two `declaration uses sorry` warnings (lines 102 and 131) and nothing else. The signatures are unchanged, and none has lost a section binder.
- Downstream use: ExcursionOperatorsAndSpectralActionPartII's use of §1.48 has 5 clauses: elliptic g → §1.6; basic b∈B(G,μ) → §§1.23, 1.33; weight λ of V_μ → RG2.5.1, ReductiveGroups §10B; same image in π₁(G) → §1.48 Remark; unique [g_b] with inv[b]=λ̄ → §§1.46(3), 1.48(2).

Overlap check: read HeckeStacksAndLocalShtukas, HeckeStacksAndLocalShtukasPartII and IgusaVarietiesAndTorsionConcentration; nothing shared with §§1.46–1.49. On main, `inv[b]` appears only in the consumer ExcursionOperatorsAndSpectralActionPartII. Eight open pull requests conflict textually with this README; none drops a cited id or uses 1.46–1.49.

Source independence: changed passages only. 9 passages compared (the statements and proof outlines of §§1.46–1.49 and the Remark of §1.48) with 4 sources (HKW22, FU25, Kot14, H26); nothing shared beyond formulas and standard names. Largest share of the new locators: HKW22, 3 of 7. Arrangement not compared, since no layer is added, removed or reordered.

Research link: §§1.46 and 1.48 are the relative invariant and weight fibres behind the Hecke transfer maps of Hansen–Kaletha–Weinstein (2022, §3.2), used by Fu (2024, §4.2) for the stability of elliptic Fargues–Scholze L-packets. §1.49 is the Levi correspondence in Hansen's inner-form comparison of excursion operators (2026, Theorem 1.4). This rests on README §§1.46–1.49 and the sources read.

## Not verifiable

- none

## Source issues

- **Misprint** in HKW22 at Remark 3.2.5, p. 14: the source takes both conjugators in `G(F^nr)`, but for a basic b that is not decent, elements of `G_b(F)` need not lie in `G(F^nr)`; it should be `G(F̆)`, as in Definition 3.2.2 and Lemma 3.2.1; affects nothing.

## For the human reviewers

- none

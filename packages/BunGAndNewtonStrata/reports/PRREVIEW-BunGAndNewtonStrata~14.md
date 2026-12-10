# Review of BunGAndNewtonStrata (pull request #5059 at 55cb48f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 105 changed lines since `b1afaa5`. I checked the four new sections §§1.46–1.49 and the sentences the change appends to the Layer 1 dependencies, the downstream consumers, the supplier contracts and the references. Every statement and Check was recomputed on worked cases (GL₂ and D^×, SL₂, GL₄, the ramified norm-one torus over ℚ₃, a torus), and the new locators were read in HKW22, FU25, Kot14 and H26. The mathematics holds, and the cocycle convention of §1.47 agrees with EndoscopicTransferAndUnitaryTraceComparison §1.14(a) with no inversion. Nothing is removed or renumbered. Accepted, with five small corrections and one format note, none blocking; this head is the one the previous review read, so its remarks stand unrepaired and are repeated below. Nothing is left for a human to decide.

## C01 — The sentence that opens Layer 1 no longer describes how the layer ends

A reader who uses the layer's opening paragraph to find the new material is not pointed to it. The sentence "The layer ends with torus-special pairs, abelianized classes and the z-extension and centralizer comparisons" (Layer 1 introduction, line 182) now stands before a layer whose last four sections are §§1.46–1.49. A possible repair is to append "…, and with the relative invariant of stably conjugate elements, its comparison with Galois cohomology of tori, its weight fibres and the Levi subgroups of a basic inner form (§§1.46–1.49)".

## C02 — The source lines of §1.46 and §1.49 do not say where their statements are

The source line of §1.46 (line 1043) cites only HKW22 Definition 3.2.2, which defines the invariant. The rest is elsewhere in the same subsection of HKW22 and in FU25:

- Part 1 is HKW22 Lemma 3.2.1.
- The independence claims of part 2 and the image `κ(b)` are HKW22 Fact 3.2.3.
- Injectivity in part 3 is HKW22 Remark 3.2.5.
- Surjectivity in part 3 is FU25 Lemma 4.2.7, pp. 24–25, stated there for elliptic `g`; the outline here proves it for every strongly regular `g`.

The source line of §1.49 (line 1106) cites H26 Theorem 1.4(i), p. 3, and §2.4, p. 12. Both places only use "the Levi subgroup corresponding to M" (the theorem on p. 3, the first paragraph of §2.4 on p. 11) and an injection of Levi classes (p. 12); neither constructs `b_M` or the isomorphism of part 3. As §1.42 does for its source, a possible wording is "H26 uses this correspondence in Theorem 1.4(i), p. 3, and §2.4, pp. 11–12; the statement and its proof are derived here".

## C03 — §1.49 takes on proving that a parabolic subgroup is its own normalizer, although suppliers on main state most of it

The proof outline (line 1098) says that proving this fact "is part of this target", so an implementer would prove it again. Two roadmaps on main already give most of it:

- LieGroupsPartII §6.1 shows that in any Tits system `g P_J g⁻¹ = P_J` forces `g ∈ P_J`.
- ReductiveGroups Layer 7, "Bruhat decomposition", makes `(G(k), B(k), N(k), S)` a Tits system. Over `L̄` this is the statement on points.

What remains is to identify `P*(L̄)` with the standard parabolic of that Tits system and to pass to the scheme normalizer, which is smooth in characteristic 0. A possible repair is to cite those two sections and keep only the rest in the target, together with the rational conjugacy of rational parabolics to standard ones, which I found in no roadmap on main. The description's "two facts about parabolic subgroups that no roadmap states" would then name that one fact.

## C04 — §§1.46, 1.47(1) and 1.48 assume `E` p-adic although neither their statements nor their routes need it

The roadmap's scope is every nonarchimedean local field, and its Conventions say a statement carries "`p`-adic `E`" when it needs it. These sections do not:

- Their routes use ReductiveGroupsPartII §RG2.1.1, which gives `H¹(L,T)=1` and `H¹(E^ur,T)=1` for tori over imperfect fields too (Borel–Springer).
- §§1.11, 1.12, 1.36 and 1.38, on which they rest, are stated for every local field.
- FU25 works over any nonarchimedean local field (its §2).

As written, a consumer in equal characteristic cannot use these sections. The statements are true as they stand, so this is an offer: drop "p-adic" in §§1.46, 1.47(1) and 1.48; keep it in §1.47(2) and §1.49, where EndoscopicTransferAndUnitaryTraceComparison §§1.3 and 1.14, ReductiveGroups Layer 6A and the non-reductive case of §RG2.1.1 need characteristic 0; define "strongly regular" (centralizer a maximal torus) in §1.46 itself rather than through the characteristic-0 §1.3 of the supplier; and limit the `b=1` remark of §1.46 to p-adic `E`.

## C05 — The description does not say how this pull request is ordered against the eight open pull requests that conflict with it in this README

A trial merge of this head with the present heads of #4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629 conflicts each time in `TauCetiRoadmap/BunGAndNewtonStrata/README.md`, in the supplier-contract bullets for ReductiveGroups and ReductiveGroupsPartII, to which this pull request appends a sentence each. None of them uses the ids 1.46–1.49, so only the text conflicts. Yet "The new units sit at the ends of layers, away from existing text" reads as if nothing does. A possible addition: "the sentences appended to the supplier contracts of BunGAndNewtonStrata conflict with the open tree-wide edits of that README; whichever merges second is rebased on the first."

## N01 — Two *Needs:* lines omit sections that their Checks cite

The Checks of §1.46 cite §§1.11, 1.36 and 1.38 and EndoscopicTransferAndUnitaryTraceComparison §1.14, which its *Needs:* line (line 1045) does not list. The Checks of §1.47 cite §1.42 and EndoscopicTransferAndUnitaryTraceComparison §1.2, which its *Needs:* line (line 1064) does not list. List them, or mark them "(Checks only)".

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §1.46(1) conjugator over `L` | SL₂ elliptic T; G=T | Transporter is a right `T_L`-torsor; RG2.1.1 gives `H¹(L,T)=1`, so `y∈G(L)`; G=T: y=1 | holds |
| §1.46(2) `t∈T(L)`, independence | general g′, y | `g′bσ(g′)⁻¹=b`, `σ(g)=g` ⇒ `gtg⁻¹=t`; y↦ys: `s⁻¹tσ(s)`; y↦jy: t unchanged; same formula as HKW22 Def. 3.2.2 | holds |
| §1.46(3) fibre bijection | general; GL₂/D^× | `j=y″y′⁻¹`: `jbσ(j)⁻¹=b`; `g′=ygy⁻¹`: `g′bσ(g′)⁻¹=ytσ(y)⁻¹=b`; same computation as FU25 L. 4.2.7 | holds |
| §1.46 transport to `b′=hbσ(h)⁻¹` | general | `(hy)⁻¹·hbσ(h)⁻¹·σ(hy)=y⁻¹bσ(y)` | holds |
| §1.46 Checks | GL_n; SL₂ elliptic; GL₂ elliptic, split | ℤ^k torsion-free: 1 class; ℤ/2 → π₁=0: 2 classes; ℤ≅ℤ: 1 class over κ=1; ℤ² integral slopes ≠ (1/2,1/2): empty | all true |
| §1.47(1) ι_T injective, image Newton 0 | G_m; ramified norm-one torus | `N_r(t′)=N_r(t)·σ^r(s)/s` ⇒ `s∈T(E_r)`; decent t with ν=0: `N_r(t)=1`, `σ^r(t)=t`; G_m: image {0}⊊ℤ | holds |
| §1.47(2) `inv[1]=ι_T(inv)` | supplier's §1.14(a) convention | There `δ′=x⁻¹δx`, cocycle `xσ(x)⁻¹`; x=y⁻¹ gives `y⁻¹τ(y)`, value at σ equals `t`; no inversion | holds |
| §1.47 Check, ℚ₃, `E′=E(√3)`, class of −1 | norm-one torus | `√3/τ(√3)=−1`, `v(√3)=1` ⇒ κ̃(−1)=1∈ℤ/2; `c(σ²)=(−1)σ(−1)=1`; nonzero in H¹≅ℤ/2 by injectivity | true |
| §1.48(1)–(3) | GL₂ elliptic, μ=(1,0); SL₂, μ=α^∨ | (1,0),(0,1)↦1∈ℤ; α^∨,0,−α^∨↦1,0,1∈ℤ/2, μ♯=0 so b=1; image has κ=μ♯ and central Newton point | holds |
| §1.48 negative control | GL₂ split T, μ=(1,0) | κ_T⁻¹((1,0))=[diag(π,1)], slopes (1,0)≠(1/2,1/2) | consistent |
| §1.48 Check G=T | torus | J_b=T, y=1, t=b, κ_T([b])=μ̄ | true |
| §1.49(1) h unique up to `M*(L)` | general | Normalizer of `P*` and `M*` is `N_(P*)(M*)=M*`; `H¹(L,P*)=1` by RG2.1.1 (characteristic 0, connected linear) | holds |
| §1.49(2) `b_M` basic, unique class | GL₄, κ(b)=2; general standard M* | `bσ(hP*h⁻¹)b⁻¹=hP*h⁻¹` ⇒ `b_M` normalizes `P*`; ker(π₁(M*)_Γ→π₁(G*)_Γ) torsion-free ⇒ one class; GL₂²: only (1,1) | holds |
| §1.49(3) Ad(h) intertwines Frobenii | general | `bσ(h)=hb_M` ⇒ `bσ(hmh⁻¹)b⁻¹=h·b_Mσ(m)b_M⁻¹·h⁻¹` | holds |
| §1.49 Checks | b=1; GL₂ κ=1 | h∈G*(E) ⇒ `b_M=h⁻¹σ(h)=1`; D^× has no proper parabolic: P=M=G, `b_M=b` | true |
| §1.49 self-normalization (C03) | LieGroupsPartII §6.1 | `gP_Jg⁻¹=P_J ⇒ g∈P_J` for any Tits system; ReductiveGroups Layer 7 supplies one on `G(k)` | mostly stated on main |
| §§1.46–1.48 field hypothesis (C04) | equal characteristic | RG2.1.1 covers imperfect `L` for reductive groups; §§1.11, 1.12, 1.36, 1.38 general; FU25 general | p-adic unneeded |
| Sample target §1.47, locators | Kot14, HKW22 | Kot14 §1.3.3, p. 3: kernel of Newton map is image of H¹ ✓; HKW22 Def. 3.2.2 ✓ (arXiv v4 read) | supported |

- Source locators: 7 new locators checked in 4 sources: HKW22 (arXiv v4 lines 630–667: Lemma 3.2.1, Definition 3.2.2, Fact 3.2.3, Remark 3.2.5), FU25 (arXiv v1 lines 955–972), Kot14 (arXiv v1 line 136), H26 (published text, lines 114–116, 521–528, 588). Kot14 §12.13, Lemma 12.12, §13.2 and Proposition 13.1 (pp. 63–66), which §§1.6 and 1.36 cite, were also opened.
- Seeded sample: of the 15 targets only §1.47 lies in the change. The other 14 (0.8, 0.9, 1.3, 1.6, 1.7, 1.9, 1.17, 1.20, 1.34, 1.36, 1.38, 1.40, 2.2, 2.21) are untouched text the change does not affect; §§1.6, 1.7, 1.9, 1.36 and 1.38 were read for what the new sections take from them.
- Cross-roadmap citations resolved on main: ReductiveGroupsPartII §§RG2.1.1, RG2.5.1, RG2.5.2 (standard Levi subgroups of the L-group); ReductiveGroups Layers 6A, 7 and §10B; ProfiniteCohomology §5.4; EndoscopicTransferAndUnitaryTraceComparison §§1.2, 1.3, 1.14; LieGroupsPartII §6.1; and at this head the consumer ExcursionOperatorsAndSpectralActionPartII §§1.3, 1.6, 2.3–2.5, 5.1, 5.3, 6.1 with its contract `gap:basic-invariant-comparison`.
- Internal citations of the new text: §§0.6, 1.6, 1.7, 1.9, 1.11, 1.12, 1.13, 1.14, 1.18, 1.31, 1.36, 1.38, 1.42 read against what the new sections take from them.
- Record: against the README at the merge base no layer, item, heading or id is removed or retitled; 4 headings are added; no Lean declaration changes.
- Automatic checks: all passed. Dependency check: `depcheck: 34 roadmaps, 167 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/BunGAndNewtonStrata/Suggested.lean` (unchanged by this pull request) gives two `declaration uses sorry` warnings (lines 102 and 131) and nothing else; the signatures are unchanged and none has lost a section binder.
- Downstream use: ExcursionOperatorsAndSpectralActionPartII's use of §1.48, 5 clauses: elliptic g → §1.6; basic b∈B(G,μ) → §§1.23, 1.33; weight λ of V_μ → RG2.5.1, ReductiveGroups §10B; same image in π₁(G) → §1.48 Remark; unique [g_b] with inv[b]=κ_T⁻¹(λ̄) → §§1.46(3), 1.48(2).

Overlap check: read HeckeStacksAndLocalShtukas, HeckeStacksAndLocalShtukasPartII and IgusaVarietiesAndTorsionConcentration; nothing shared with §§1.46–1.49. Eight open pull requests conflict textually with this README (trial merges at their present heads); none drops a cited id or uses 1.46–1.49.

Source independence: changed passages only. 8 passages compared (the statements and proof outlines of §§1.46–1.49) with 4 sources (HKW22, FU25, Kot14, H26); nothing shared beyond formulas and standard names. Largest share of the new locators: HKW22, 3 of 7. Arrangement not compared, since no layer is added, removed or reordered.

Research link: §§1.46 and 1.48 are the relative invariant and weight fibres behind the Hecke transfer maps of Hansen–Kaletha–Weinstein (2022, §3.2), used by Fu (2024, §4.2) for stability of elliptic Fargues–Scholze L-packets; §1.49 is the Levi correspondence in Hansen's inner-form comparison (2026, Theorem 1.4). Rests on README §§1.46–1.49 and the sources read.

## Not verifiable

- The printed page of HKW22 (p. 14 of the Forum of Mathematics, Pi version, in the source lines of §§1.46–1.48 and the reference entry): the published text could not be read this time; the item numbers and their content were checked in arXiv v4, where they are on pp. 17–18.

## Source issues

- **Misprint** in HKW22 at Remark 3.2.5 (arXiv v4, p. 18): the source takes both conjugators with points in the maximal unramified extension, but for basic b the points of the inner form need not lie there; it should be the completion, as in Definition 3.2.2 and Lemma 3.2.1; affects nothing.

## For the human reviewers

- none

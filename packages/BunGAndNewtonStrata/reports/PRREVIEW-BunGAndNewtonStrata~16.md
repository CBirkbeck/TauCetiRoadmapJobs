# Review of BunGAndNewtonStrata (pull request #5059 at b60c94b)

**Verdict:** accepted

**Summary.** An incremental re-review of the 23 lines changed since `55cb48f`, and of the pull request's title and description against this head. The repairs to §§1.46–1.49 are mathematically correct: dropping "`p`-adic" from §§1.46, 1.47(1) and 1.48 leaves every step of their routes covered in equal characteristic, and the new route of §1.49 through FlagVarieties §3.2 and smoothness in characteristic 0 gives the scheme-theoretic self-normalization it needs. Accepted, with four small corrections (one in §1.49, three in the description, which was not updated for the repairs) and one format note, none blocking. Nothing is left for a human to decide.

## C01 — §1.49 cites Cartier's theorem by name only, although the pinned Tau Ceti proves it

The proof outline of §1.49 (line 1098) says the normalizer subgroup scheme of `P*` "is smooth in characteristic `0` (Cartier)", and neither the *Needs:* line of §1.49 nor the supplier contracts name a provider, so an implementer cannot tell whether the theorem is to be proved here. The pinned Tau Ceti has it: `TauCeti.smoothCommHopfAlgProperty_of_charZero` in `TauCeti/Algebra/AlgebraicGroup/Smooth/CharZero.lean` (a finite-type commutative Hopf algebra over a field of characteristic zero is smooth), with `TauCeti.HopfAlgebra.isReduced_of_charZero` beside it. A possible repair: name that declaration in the outline, in the *Needs:* line of §1.49 and under "From Tau Ceti" in the supplier contracts.

## C02 — The description still says that no roadmap states that a parabolic subgroup is its own normalizer

The description's bullet "A point for the owners of ReductiveGroups" says: "BunGAndNewtonStrata §1.49 uses two facts about parabolic subgroups that no roadmap states (rational conjugacy of rational parabolics in a quasi-split group; a parabolic is its own normaliser) and names them as part of its target." At this head §1.49 takes the self-normalization on points from FlagVarieties §3.2 and keeps as part of its target only the rational conjugacy and the passage from points to the normalizer subgroup scheme. Text that would be right: "§1.49 uses one fact about parabolic subgroups that no roadmap states, the rational conjugacy of rational parabolics in a quasi-split group to standard ones, and names it as part of its target, together with the deduction of scheme-theoretic self-normalization from FlagVarieties §3.2; the first belongs in ReductiveGroups Layer 7."

## C03 — The description's list of roadmaps cited for the first time omits FlagVarieties

The bullet "Roadmaps cited for the first time: by a supplier, SchubertGeometry (GeometricSatakeAndFusion §0.41), AnalyticNumberTheoryPartII (FunctionFieldArithmetic §6.9) and ProfiniteCohomology (BunGAndNewtonStrata §1.47)" leaves out a supplier this head adds: the README on `main` does not mention FlagVarieties, and this head cites FlagVarieties §3.2 in §1.49, in the Layer 1 Dependencies and in the supplier contracts. Add "and FlagVarieties (BunGAndNewtonStrata §1.49)" to the list. The sentence that follows it stays true: FlagVarieties does not cite BunGAndNewtonStrata.

## C04 — The description does not say how this pull request is ordered against the eight open pull requests that conflict with it in this README

The description says "The new units sit at the ends of layers, away from existing text", and then lists conflicts in four other READMEs but none in this one. A trial merge of this head with the present heads of #4172 and #4628 conflicts in `TauCetiRoadmap/BunGAndNewtonStrata/README.md`, in the supplier-contract bullets for ReductiveGroups and ReductiveGroupsPartII (line 1872 onward), to which this pull request appends a sentence each; the heads of #4186, #4189, #4349, #4355, #4396 and #4629 change the same bullets. None of them uses the ids 1.46–1.49, so only the text conflicts. A possible addition: "In BunGAndNewtonStrata the sentences appended to the supplier-contract bullets for ReductiveGroups and ReductiveGroupsPartII conflict with #4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629, which rewrite those bullets; whichever merges second is rebased on the first and keeps both changes."

## N01 — Two *Needs:* lines omit sections that their Checks cite

The Checks of §1.46 cite §§1.11, 1.36 and 1.38 and EndoscopicTransferAndUnitaryTraceComparison §1.14, which its *Needs:* line (line 1045) does not list. The Checks of §1.47 cite §1.42 and EndoscopicTransferAndUnitaryTraceComparison §1.2, which its *Needs:* line (line 1064) does not list. List them, or mark them "(Checks only)".

## Questions for the author

- The reference entry for HKW22 and the source line of §1.46 now put Lemma 3.2.1, Definition 3.2.2, Fact 3.2.3 and Remark 3.2.5 all on p. 14 of the published version; the entry read "pp. 14–15" before. In arXiv v4 these items run over two pages (Lemma 3.2.1 on p. 17, Remark 3.2.5 on p. 18), and Lemma 3.1.1 is three pages later there than in print. Is Remark 3.2.5 on printed p. 14 or p. 15? I could not read the published text to settle it.

## Previous findings

- C01 — repaired: the Layer 1 introduction now ends "…and with the relative invariant of stably conjugate elements, its comparison with the Galois cohomology of tori, its weight fibres and the Levi subgroups of a basic inner form (§§1.46–1.49)".
- C02 — repaired: §1.46 cites "Lemma 3.2.1 (part `1`), Definition 3.2.2 and Fact 3.2.3 (part `2`), Remark 3.2.5 (injectivity in `3`); FU25, Lemma 4.2.7"; §1.49 says "the statement and its proof are derived here".
- C03 — repaired, with a new small point (C01 above) and a stale description (C02, C03 above): "Every point of `G*(L̄)` normalizing `P*_L̄` lies in `P*(L̄)` (FlagVarieties §3.2); the normalizer subgroup scheme of `P*` is smooth in characteristic `0` (Cartier)".
- C04 — repaired: §§1.46, 1.47 and 1.48 open without "`p`-adic"; §1.46 defines strongly regular itself; "For `p`-adic `E` and `b=1`…" and §1.47(2) "Let `E` be `p`-adic and `G`…" keep the hypothesis where it is used.
- C05 — not repaired: the description still reads "The new units sit at the ends of layers, away from existing text" and names no conflict in this README. Written again as C04.
- N01 — not repaired: the *Needs:* lines of §§1.46 and 1.47 are unchanged. Written again as N01.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §1.46 without "`p`-adic" (parts 1–3) | `E=F_q((t))`, `G=SL₂`, elliptic `T`; `G=T` | Transporter `g→g′` is a torsor under smooth `T_L`; RG2.1.1 gives `H¹(L,T)=1` for imperfect `L` (Borel–Springer); `G=T`: `y=1`, `t=b` | holds in both characteristics |
| §1.46 definition of strongly regular | `GL₂`: `diag(a,b)`, `a≠b`; `diag(a,a)`; `PGL₂`: `diag(1,−1)` | Centralizer `T` (yes); `GL₂` (no); `N(T)`-part of order 2, disconnected, not a torus (no) | agrees with the supplier's §1.3 notion |
| §1.46 remark, `b=1`, `p`-adic | `SL₂` elliptic | `J_1=G`; conjugate over `L̄` ⇒ over `Ē`; cocycle in `T` since `G_g=T`; 2 classes as in the Check | holds; restriction to `p`-adic is where §1.3 applies |
| §1.47(1) without "`p`-adic" | `T=G_m`; norm-one torus of a ramified quadratic extension | `H¹(E^ur,T)=1` by RG2.1.1 (henselian, residue field algebraically closed); `G_m`: `H¹=0`, image `{0}⊂ℤ`; norm-one: `ℤ/2` onto torsion of `X_*(T)_Γ=ℤ/2` | holds in both characteristics |
| §1.47(2) keeps "`p`-adic" | supplier §§1.3, 1.14(a) | Both are stated in characteristic 0; cocycle `y⁻¹τ(y)` at `σ` equals `t` of §1.46, no inversion | consistent |
| §1.48 without "`p`-adic" | `GL₂` elliptic, `μ=(1,0)`; `SL₂`, `μ=α^∨`; split `T` | `(1,0),(0,1)↦1∈ℤ`; `α^∨,0,−α^∨↦1,0,1∈ℤ/2`; split: slopes `(1,0)≠(1/2,1/2)`; inputs §§1.6, 1.11, 1.23, 1.33, 1.36, 1.38 are stated for every local field | holds |
| §1.49 new route: `N_(G*)(P*)=P*` | `GL₂`, `P*=B`; characteristic 0 | `g B g⁻¹=B` ⇒ `g∈B(L̄)` (FlagVarieties §3.2: lower-left entry forced to 0); `N` smooth by Cartier, `P*⊂N` smooth with the same `L̄`-points ⇒ `N=P*`; so transporter is a `P*_L`-torsor and `N(P*)∩N(M*)=N_(P*)(M*)` | holds; `E` is `p`-adic in §1.49 |
| §1.49 negative control for the scheme step | characteristic `p`, non-reduced normalizers | Not needed: §1.49 assumes `p`-adic `E`; a points-only statement would not give the torsor structure, which is why the smoothness step is there | hypothesis used |
| Layer 1 introduction, Dependencies, contract bullet | ids | §§1.46–1.49 exist with the four subjects named; FlagVarieties §3.2 named in §1.49 *Needs:*, Layer 1 Dependencies and contracts with the same content | consistent |

The rows of the previous review for the untouched statements stand as in that review, of `55cb48f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.46 | EndoscopicTransferAndUnitaryTraceComparison §1.3 | yes, on main | yes: rational, geometric and stable conjugacy of semisimple elements | used for `p`-adic `E` only, as the text now says |
| §1.46 | ReductiveGroupsPartII §RG2.1.1 | yes, on main | yes: `H¹(L,H)=1` for connected reductive `H`, `L` perfect or imperfect | covers tori in equal characteristic |
| §1.47 | EndoscopicTransferAndUnitaryTraceComparison §§1.3, 1.14 | yes, on main | yes: stable conjugacy; rational classes inside a stable class | part 2 only, `p`-adic |
| §1.47 | ReductiveGroupsPartII §RG2.1.1 | yes, on main | yes: complete or henselian `L` with algebraically closed residue field, `L=K^sh` named | covers `E^ur` |
| §1.47 | ProfiniteCohomology §5.4 | yes, on main | yes: inflation–restriction | |
| §1.48 | ReductiveGroupsPartII §§RG2.1.5, RG2.5.1 | yes, on main | yes: `π₁(G)` with Galois action, naturality of `κ̃`; the dual group | |
| §1.48 | ReductiveGroups §10B | yes, on main | yes: highest-weight theory (weights below the highest weight) | |
| §1.49 | FlagVarieties §3.2 | yes, on main | yes: `gP_Jg⁻¹=P_J` ⇒ `g∈P_J(k)` over algebraically closed `k`, transported to every parabolic; says itself that no normalizer scheme is given | the scheme step is kept in §1.49 |
| §1.49 | VStackSheavesAndLisseCategories §VS4.0 | yes, on main | yes: Newton strata and functoriality | |
| §1.49 | ReductiveGroups Layers 6A, 7 | yes, on main | yes: characteristic-zero Levi complements; structure theory | |
| §1.49 | ReductiveGroupsPartII §§RG2.1.1, RG2.5.2 | yes, on main | yes: `H¹(L,H)=1` for connected linear `H` in characteristic 0; the L-group | |

- Source locators: HKW22 Lemma 3.2.1, Definition 3.2.2, Fact 3.2.3 and Remark 3.2.5 re-read in arXiv v4 (its text, lines 630–667); FU25 Lemma 4.2.7 and H26 Theorem 1.4(i), §2.4 as read for the previous review; no new locator beyond these is added.
- Seeded sample: of the 15 targets, §1.47 and §1.48 lie in the change and are in the table; the other 13 are untouched text that the previous review passed.
- Library declarations opened at the pin: `TauCeti.smoothCommHopfAlgProperty_of_charZero` and `TauCeti.HopfAlgebra.isReduced_of_charZero` in `TauCeti/Algebra/AlgebraicGroup/Smooth/CharZero.lean`.
- Cross-roadmap citations resolved on main (`cb8a5b5`): the 11 rows above; FlagVarieties is on main and does not cite BunGAndNewtonStrata.
- Record: no layer, heading or id removed or retitled since `55cb48f` or since the merge base; no Lean declaration changes.
- Automatic checks: all passed. Dependency check: `depcheck: 34 roadmaps, 167 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/BunGAndNewtonStrata/Suggested.lean` gives two `declaration uses sorry` warnings (lines 102 and 131) and nothing else; the file is unchanged.
- Description against the head: title count (26 closed and 1 withdrawn), "README files only (23)" (23 files changed), the new-units row `§§1.46–1.49`, the Excursion contract sentence on §§1.46–1.47 and "Every cited roadmap is on `main`" agree with this head; three sentences do not (C02–C04).

Overlap check: read HeckeStacksAndLocalShtukas, HeckeStacksAndLocalShtukasPartII and IgusaVarietiesAndTorsionConcentration; nothing shared. Pointwise self-normalization of parabolics is owned by FlagVarieties §3.2 and cited; Cartier's theorem is in the pinned Tau Ceti (C01).

Source independence: changed passages only. 4 passages compared (the opening of §1.46, the two rewritten source lines, the rewritten sentences of the §1.49 outline) with 3 sources (HKW22, FU25, H26); nothing shared beyond item numbers and standard names. Arrangement not compared, since no layer is added, removed or reordered.

Research link: §§1.46 and 1.48 are the relative invariant and weight fibres behind the Hecke transfer maps of Hansen–Kaletha–Weinstein (2022, §3.2), used by Fu (2024, §4.2) for stability of elliptic Fargues–Scholze L-packets; §1.49 is the Levi correspondence in Hansen's inner-form comparison (2026, Theorem 1.4). Rests on README §§1.46–1.49 and the sources read.

## Not verifiable

- The printed pages of HKW22 in the Forum of Mathematics, Pi version (p. 14 in the source lines of §§1.46–1.48 and in the reference entry): the publisher's page is on a host the sources service does not classify; item numbers and content were checked in arXiv v4, where they are on pp. 17–18.

## Source issues

- **Misprint** in HKW22 at Remark 3.2.5 (arXiv v4, p. 18): the source takes both conjugators with points in the maximal unramified extension, but for basic b the points of the inner form need not lie there; it should be the completion, as in Definition 3.2.2 and Lemma 3.2.1; affects nothing.

## For the human reviewers

- none

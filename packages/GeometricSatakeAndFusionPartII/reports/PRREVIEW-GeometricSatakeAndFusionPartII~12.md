# Review of GeometricSatakeAndFusionPartII (pull request #4856 at 49e29ba)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 106 lines changed since `e022175`. The new §8.6 states the centrality of nearby cycles over every complete discretely valued extension of `ℚ_p` with perfect residue field, but the supplier section it takes the nearby-cycle functor from constructs it only for a finite extension of `ℚ_p`; the inner-form statement of the new §8.5 has the same defect in positive characteristic. That is the one finding. The source locators of §§8.5–8.6, the generalised flatness theorem of §2.5 and its Lean statement, and the three gap contracts replaced by citations all check. There are three small corrections and four format notes, none blocking; nothing is left for a human to decide.

## R01 (P2) — §8.6 and the inner-form statement of §8.5 are stated over base fields that the sections they cite do not cover

An implementer of §8.6 has no functor `Ψ_𝒢` to state the theorem about outside the case of a local field. In §8.6 (line 1104) the base is "a complete discretely valued extension of ℚ_p with perfect residue field k", and `Ψ_𝒢` is taken from "GeometricSatakeAndFusion GS4 §4.17". That section opens "Assume `E/ℚ_p` finite", and the standing hypothesis of GeometricSatakeAndFusion is a nonarchimedean local field with residue field `F_q`; its §0.32 gives the integral Grassmannian over `Spd O_E` for such `E` only. For `F` the completion of the maximal unramified extension of `ℚ_p`, which §8.6 allows, no cited section gives the integral Hecke stack or its nearby cycles. The source does prove the statement at that generality (AGLR §6.2 and Proposition 6.17, p. 40), and the only consumer, §8.3, uses `F` finite over `ℚ_p`.

The inner-form statement of §8.5 (line 1093) is the same point: §8.5 takes `F` to be "any nonarchimedean local field", while its *Needs:* line says that EndoscopicTransferAndUnitaryTraceComparison §1.6 gives the quasi-split inner form in characteristic zero only, and no other cited section gives it for a local function field.

The smallest change: in §8.6 take `F` finite over `ℚ_p`, the case §4.17 constructs and §8.3 uses, and say in one clause that AGLR prove the isomorphism for every complete discretely valued `F` with perfect residue field; in the inner-form statement of §8.5 add "for `F` of characteristic zero". The other four statements of §8.5 rest on sections stated for every nonarchimedean local field and need no change.

## C01 — The README still declares 31 supplier gaps inherited from `main`

Carried from the previous review, with eight fewer: the README has 32 distinct `gap:` labels, one of them the placeholder `gap:name` of the Conventions. This pull request is not asked to close the rest. The repair for each, in a separate pull request, is to state the statement in the supplier as a new section at the end of the layer the contract names and cite it, or to state it in this roadmap when it is special to it.

## C02 — The description does not say that this folder's `Suggested.lean` gains a theorem

Against `main` the folder adds one declaration, `flat_standardChainScheme_hom` (the flatness of the standard `GL` lattice-chain incidence model of §2.5, over every complete discrete valuation ring with perfect residue field), with the import of `TauCeti.AlgebraicGeometry.LocalModel.StandardChain`, and §2.5 and the "From Tau Ceti" contract now name `standardChainScheme`. The description's passages on this folder speak of the removed contracts and of §§8.5–8.6 only. One sentence saying so would make it complete.

## C03 — This head and pull request #4628 change the same two *Needs:* lines differently

The *Needs:* lines of §2.5 (line 375) and §7.5 (line 959) are changed here and, in another way, by #4628 (which rewrites "DiamondsAndVStacksPartII D11" as "Layers D11a–D11c" there); a trial merge of the two heads conflicts at exactly these two lines. #4629, #4186, #4189 and #4349 carry the same lines. The description states no order; whichever merges second is rebased on the other.

## N01 — §7.9's route (line 1001) writes `t_λ` and "the Weyl orbit of μ", where the RG2.4.3 it cites writes `μ̄ ∈ X_*(T)_I` and `W₀·μ̄`; "p.43" and "p.49" lack the space used elsewhere. Carried, untouched text.

## N02 — 109 lines of the README still give locators by line number in a text extraction (for example "GORGL line 1406" in §2.5), which no reader can resolve; the theorem numbers and printed pages beside them already locate the statements. Carried; the new text of §§8.5–8.6 and the rewritten contracts have none.

## N03 — §8.5, §8.6 and Scope and ownership say that the two sections "belong in" SmoothRepresentationsOfLocalGroups Layer SR.3 and GeometricSatakeAndFusion Layer GS4. Both roadmaps are on `main`, so the statements could be added there as new sections and cited; as written this roadmap is their owner, and the sentences would then say so.

## N04 — The route of §8.6 cites "AGLR proof of Proposition 6.17, pp. 40–41"; the proof ends on p. 40.

## Previous findings

- none — the previous report, of `e022175`, has no finding. Its C01 (inherited gaps) is partly repaired and written again as C01; its C02 is repaired: the theorem drops `hq`, `CharZero` and the finite residue field for `[PerfectField (IsLocalRing.ResidueField O)]`, and §2.5 states that generality; its N01 and N02 are carried.

## Verified sound

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| `flat_standardChainScheme_hom` as generalised (§2.5) | `q > h`; `O = k[[t]]`, `k` perfect; GORGL §4.1 against the signature | empty scheme, flat; source says "k of arbitrary characteristic" before Theorem 4.5.3; source `O`: complete DVR, perfect residue field = Lean binders | true; Lean equals README sentence | none |
| §8.5 Bernstein isomorphism and level change | HAI14 Theorems 11.9.1, 11.10.1 | `θ_P: ℂ[Λ_M]^W ≅ Z(G,I)`; composite with `−∗1_J` an isomorphism, hence `−∗1_J` one | agrees | none |
| §8.5 Check, `GL₂`, `T` | monomial of `(1,0)` | `Z(T,T(O)) = ℂ[X_*(T)]`; image `S₂`-invariants; `(1,0)` not invariant | injective, not surjective | none |
| §8.5 Check, Satake transform of `1_(K diag(ϖ,1) K)` | `t = diag(ϖ,1)`; `t = diag(1,ϖ)` | `δ^(1/2) = q^(−1/2)`, orbital volume `q` (`x ∈ ϖ⁻¹O`): `q^(1/2)`; `δ^(1/2) = q^(1/2)`, volume 1: `q^(1/2)` | `q^(1/2)(a+b)`; `z = q^(−1/2)·1_(KtK)` has transform `a+b = trace(std)` | none |
| §8.5 constant term | HAI14 §11.11 | `f^(Q)(l) = δ_Q^(1/2)(l)∫_R f(lr)dr`, `vol(J∩R) = 1`; diagram (11.11.1) gives injectivity and independence of `Q` | agrees | none |
| §8.5 central functions | HAI15 §9, p. 20; AGLR (8.7) | `z` acts on `i_P(χ)^J` by `S(z)(χ)`; (9.1) a closed immersion, so `χ ↦ trace(s_Φ(χ)\|V)` is regular; uniqueness since `Z(G,J)` is a reduced function ring | well defined | none |
| §8.5 inner forms | `G_ad` anisotropic; AGLR (8.14) | HAI14 Proposition 11.12.6: integral over Kottwitz fibres; AGLR: sum over `k`-points, i.e. cosets of `J*`, = integral with `vol(J*) = 1` | agrees; base field: R01 | R01 |
| §8.6 centrality | `F = ℚ̆_p`; Check for `SL₂` | AGLR 6.17 holds there, but §4.17 assumes `E/ℚ_p` finite; closures of orbits of `s₀s₁` and `s₁s₀`: `{1,s₀,s₁,s₀s₁}` vs `{1,s₀,s₁,s₁s₀}`, different | statement true; `Ψ_𝒢` unsupplied outside local fields | R01 |
| §8.3 (sample; *Needs:* now §8.6) | AGLR Lemma 8.2 | printed p. 52; centrality deduced there from 6.17 and the sheaf–function dictionary | locator and dependency agree | none |
| §7.5 route, tube transfer | DiamondsAndVStacksPartII §D11.21 against GLE22 Lemma 5.26 | hypotheses: rich, surjective, perfectly finite-type reductions, connected fibres over closed points; conclusion on tubes at closed points; source p. 45 | contract sentence equals the section | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `e022175`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.2 | ModularCurves §0.7 | yes, on `main` ("0.7 Parameter spaces for subgroup schemes"; its table maps Layer 0G to Layer 0.7) | yes (the relative Grassmannian) | renaming of §0G only |
| §1.6 | SchemeAndStackFoundations §0.8 | yes, on `main` | yes (flatness over a Dedekind base, for the schematically dense generic fibre) | untouched citation |
| §1.6 | ModularCurves §0.7 | yes, on `main` ("0.7 Parameter spaces for subgroup schemes"; its table maps Layer 0G to Layer 0.7) | yes (the relative Grassmannian) | renaming of §0G only |
| §1.6 | GeometricSatakeAndFusion GS0 §0.32 | yes, on `main` | yes (ind-properness; a closed representation gives a closed immersion of integral Grassmannians) | untouched citation |
| §2.3 | ReductiveGroupsPartII RG2.0a | yes, at this head | yes (Weil restriction of affine groups along a finite locally free map, and of torsors) | untouched citation |
| §2.3 | SchemeAndStackFoundations §0.28 | yes, on `main` | yes (the ideal-sheaf quotient comparison, used for schematic images) | untouched citation |
| §2.3 | ModularCurves §0.7 | yes, on `main` ("0.7 Parameter spaces for subgroup schemes"; its table maps Layer 0G to Layer 0.7) | yes (the relative Grassmannian) | renaming of §0G only |
| §2.5 | ReductiveGroupsPartII RG2.3 | yes, at this head | yes (parahoric group schemes and classical stabilizer schemes) | untouched citation |
| §2.5 | ModularCurves §0.7 | yes, on `main` ("0.7 Parameter spaces for subgroup schemes"; its table maps Layer 0G to Layer 0.7) | yes (the relative Grassmannian) | renaming of §0G only |
| §2.5 | GeometricSatakeAndFusion GS0 §§0.29, 0.41 | yes, on `main` | yes (equal-characteristic Schubert models; compatible Frobenius splitting for `SL_n` and `Sp_2n`, with reduced scheme-theoretic intersections) | untouched citations |
| §2.5 | SchemeAndStackFoundations §§0.8, 1.1 | yes, on `main` | yes (flatness over a Dedekind base; descent of modules) | untouched citations |
| §2.7 | ModularCurves §0.7 | yes, on `main` ("0.7 Parameter spaces for subgroup schemes"; its table maps Layer 0G to Layer 0.7) | yes (the relative Grassmannian) | renaming of §0G only |
| §3.2 | DiamondsAndVStacksPartII §§D10.12, D10.15 | yes, on `main` | yes (full faithfulness on proper flat normal schemes; uniqueness of models and of maps with prescribed v-sheaf) | untouched citations |
| §3.2 | GeometricSatakeAndFusion GS0 §0.32 | yes, on `main` | yes (closed immersion of integral Grassmannians) | untouched citation |
| §3.2 | SchemeAndStackFoundations §§0.20–0.21, 0.30 | yes, on `main` | yes (Nagata and excellent rings, for finite normalization; normal schemes) | untouched citations |
| §3.2 | ModularCurves §0.7 | yes, on `main` ("0.7 Parameter spaces for subgroup schemes"; its table maps Layer 0G to Layer 0.7) | yes (the relative Grassmannian) | renaming of §0G only |
| §4.6 | ReductiveGroupsPartII RG2.1 | yes, at this head | yes (root data in a group and their valuations) | untouched citation, at layer level |
| §4.6 | ReductiveGroups §10B | yes, on `main` ("10B. Induction, Weyl modules and simple heads") | yes (induced and Weyl modules of a split group over a field) | untouched citation |
| §4.6 | ModularCurves §0.7 | yes, on `main` ("0.7 Parameter spaces for subgroup schemes"; its table maps Layer 0G to Layer 0.7) | yes (the relative Grassmannian) | renaming of §0G only |
| §6.3 | ModularCurves §0.7 | yes, on `main` ("0.7 Parameter spaces for subgroup schemes"; its table maps Layer 0G to Layer 0.7) | yes (the relative Grassmannian) | renaming of §0G only |
| §6.3 | PELModuli M0.18 | yes, on `main` | yes (`Det_(O\|M)` and the determinant condition as an equality of polynomials) | untouched citation |
| §7.5 | GeometricSatakeAndFusion GS4 §4.17; GS0 §0.40 | yes, on `main` | yes (integral local models for `E/ℚ_p` finite, the case of §7.5; connected fibres of the Iwahori-to-parahoric admissible projection) | untouched citations |
| §7.5 | DiamondsAndVStacksPartII D11 | yes, on `main`, as Layers D11a–D11c | yes (kimberlites, tubes, richness, specialization) | untouched citation, at layer level |
| §7.5 | DiamondsAndVStacksPartII §D11.21 | yes, on `main` | yes | replaces a gap contract |
| §8.1 | GeometricSatakeAndFusion GS4 §4.17 | yes, on `main` | yes (`F` finite over `ℚ_p` in §8.1) | untouched citation |
| §8.1 | LefschetzPencilsAndVanishingCycles LPV.0, LPV.1, §§6.1–6.2 | yes, on `main` | yes (trait nearby cycles; inertia and monodromy; duality; perverse exactness) | untouched citations |
| §8.1 | LefschetzPencilsAndVanishingCycles §1.11 | yes, on `main` | yes (semisimple trace of a proper push-forward, finite residue field, geometric Frobenius) | replaces a gap contract |
| §8.1 | ClassicalAdicEtaleCohomology §4.5a | yes, on `main` | yes (scheme nearby cycles against formal specialization from the adic generic fibre, with inertia) | untouched citation |
| §8.2 | GeometricSatakeAndFusion GS4 §4.17; GS0 §0.37 | yes, on `main` | yes (integral local models; reduced admissible loci) | untouched citations |
| §8.2 | LefschetzPencilsAndVanishingCycles §1.10 | yes, on `main` | yes (the semisimple trace of Frobenius) | untouched citation |
| §8.2 | LefschetzPencilsAndVanishingCycles §1.11 | yes, on `main` | yes (as for §8.1) | replaces a gap contract |
| §8.2 | SmoothRepresentationsOfLocalGroups SR.1 | yes, at this head | yes (Hecke algebras over rings) | untouched citation, at layer level |
| §8.3 | GeometricSatakeAndFusion GS4 §4.17 | yes, on `main` | yes for `E/ℚ_p` finite, the case of §8.3 | untouched citation |
| §8.3 | SmoothRepresentationsOfLocalGroups SR.1 | yes, at this head | yes (Hecke algebras over rings) | untouched citation, at layer level |
| §8.4 | GeometricSatakeAndFusion GS4 §§4.14, 4.16, 4.17 | yes, on `main` | yes (pinned dual identification; normalized integral Satake equivalence; integral local models) | untouched citations |
| §8.4 | ReductiveGroupsPartII RG2.5 | yes, at this head | yes (dual group with Galois action; L-group) | untouched citation |
| §8.4 | SmoothRepresentationsOfLocalGroups §SR.4.1 | yes, at this head | yes (Satake transform and isomorphism) | untouched citation |
| §8.5 | SmoothRepresentationsOfLocalGroups §§SR.1.2, SR.2.2, SR.3.1, SR.3.4, SR.4.1, SR.4.2 | yes, at this head | yes (level algebras; induction and Jacquet modules; weakly unramified characters; Iwahori components and their irreducibles in `i_P η`; Satake; spherical parameters) | none of them states the parahoric centre, so §8.5 duplicates nothing |
| §8.5 | ReductiveGroupsPartII RG2.1.5, RG2.3.3, RG2.5.2 | yes, at this head | yes (Kottwitz homomorphism; parahoric group schemes; L-group) |  |
| §8.5 | EndoscopicTransferAndUnitaryTraceComparison §1.6 | yes, at this head | in characteristic zero only | R01 |
| §8.6 | GeometricSatakeAndFusion GS0 §§0.5, 0.32 | yes, on `main` | yes for a local field `E` | R01 |
| §8.6 | GeometricSatakeAndFusion GS2 §§2.4, 2.7 | yes, on `main` | yes (convolution; ULA preserved) |  |
| §8.6 | GeometricSatakeAndFusion GS4 §4.17 | yes, on `main` | for `E/ℚ_p` finite only | R01 |

- Changed passages checked: the eight re-citations of ModularCurves (§§0.2, 1.6, 2.3, 2.5, 2.7, 3.2, 4.6, 6.3), the §2.5 sentence, §7.5's route and *Needs:*, the *Needs:* lines of §§8.1–8.4, the new §§8.5–8.6, the Layer 7 and 8 Dependencies, the Scope sentence, the contracts for DiamondsAndVStacksPartII, LefschetzPencilsAndVanishingCycles, SmoothRepresentationsOfLocalGroups and EndoscopicTransferAndUnitaryTraceComparison, and `Suggested.lean`.
- Source locators checked against the text: 17 (HAI14 Theorems 11.9.1, 11.10.1, §11.11, (11.11.1), Definition 11.12.5, Proposition 11.12.6 at HAI14 line 1875, 1890, 1896, 1916, 2070, 2087; HAI15 (1.1)–(1.3), Definition 9.1, §9 at HAI15 line 45–54, 742, 755; AGLR (8.7), (8.9)–(8.10), (8.14), Proposition 6.17, Lemma 8.2 at AGLR line 2961, 2976, 3009, 2239, 2948; PZ (9.8) and Theorem 9.16 at PZ line 3090, 3132; GLE22 Lemma 5.26 at GLE22 line 2293; GORGL §4.1 and Theorem 4.5.3 at GORGL line 724, 1406). The seeded sample falls in the changed text at §8.3 only; the README flags no locator as unverified.
- Cross-roadmap citations resolved: every supplier citation of the *Needs:* lines of the fifteen changed sections (table above); for an untouched citation, the heading and its opening statement were read at this head. Search of the roadmaps at this head for the parahoric Hecke centre, the Bernstein isomorphism and AGLR Proposition 6.17: no other owner.
- Dependency check: `depcheck: 36 roadmaps, 156 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. The automatic checks all passed. Against `main` the folder changes `README.md` and `Suggested.lean` alone, and no layer or item of the README on `main` is removed or renumbered (four headings added).
- Elaboration of `Suggested.lean`: `sorry` the only warning. The elaborated type of `flat_standardChainScheme_hom` uses no section variable and agrees with the sentence added to §2.5. Padding: decided by reading, as before; no library statement gives flatness of `standardChainScheme`.
- The pull request's text: its sentences on §§8.5–8.6, on §1.11 and §D11.21 and on the new supplier agree with the head; C02 is what it leaves out.
- Overlap check: read GeometricSatakeAndFusion, ShimuraVarietiesPartII and DiamondsAndVStacksPartII; nothing shared (§8.5 and §8.6 are stated nowhere else). No open pull request drops an id this README cites; the ids two open pull requests both add are in other folders of this pull request.
- Source independence: changed passages only; 9 passages compared with 6 sources (the five statements and two Checks of §8.5 against HAI14 §11 and HAI15 §§1, 9; the statement and route of §8.6 against AGLR Proposition 6.17; the §2.5 sentence against GORGL §4.1; two contract sentences against GLE22 Lemma 5.26 and PZ §9.d.1), none shared; largest share KPZ, as counted earlier; contents not compared again, since no layer is added, removed or reordered.
- Research link: §7.9 is the local integrality at very special level that Kisin–Zhou (2025, KZ Theorem 4.4.4 and §5.2.1) use for the ordinary locus and Kottwitz–Rapoport strata, following Pappas–Zhu (2013). Its generality at every p rests on the Gleason–Lourenço normality theorem (GL 2024) of §7.6. This rests on the README and on KZ and PZ, as read in an earlier review.

## Not verifiable

- The count in the pull request's title (113 supplier gaps closed across all its folders) was not recounted; this folder's share since the previous review (eight contracts removed) was.

## Source issues

- none

## For the human reviewers

- none

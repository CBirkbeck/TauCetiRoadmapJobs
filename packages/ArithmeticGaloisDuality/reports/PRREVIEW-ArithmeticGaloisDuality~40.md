# Review of ArithmeticGaloisDuality (pull request #9832 at 3f6cbd8)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 177 changed lines since `8c4420f`. Possibly out of scope: §R02.4.10 is a lemma no source states, written for one consumer; a maintainer has already ruled the pull request in scope. §R02.4.9 (top-degree duality on an open curve over a finite field) is correct and its Milne locators hold. §R02.4.10 needs changes: it is AbelianDualityOnTori's calibrated-trace lemma (its hypothesis `Pic(U_k̄) = 0` allows only `ℙ¹` minus points), its clause (a) is also stated by GaloisActionOnEtaleCohomology §2.7 (a), it relies on étale Godement complexes no supplier provides, and one of its Checks makes a false claim. There are five small corrections and one format note on untouched text; the scope question is left to a human.

## R01 (P2) — §R02.4.10 is AbelianDualityOnTori's own lemma, restricted to `ℙ¹` minus points, not a statement of this roadmap's subject in its generality

A reader who takes the heading at its word ("on an open curve", with `X` any smooth projective geometrically connected curve) gets a section that applies to no curve of positive genus. A library user who wants the trace on `H³_c(U, 𝔾_m)` finds an existence statement rather than the theorem the literature proves.

How I know. The hypothesis at line 4557, "assume `H¹(U_k̄, 𝔾_m) = 0` (for instance `U = 𝔾_m`, or any `U` with `Pic(U_k̄) = 0`)", forces genus `0`. `Pic(U_k̄)` is `Pic(X_k̄)` modulo the classes of the finitely many points over the `x_i`. If `g ≥ 1`, `Pic⁰(X_k̄) = J(k̄)` is an infinite torsion group, and it meets that finitely generated subgroup in a finite group. So `Pic(U_k̄)` is infinite. A genus-0 curve over a finite field is `ℙ¹`, so the section covers exactly `ℙ¹_(𝔽_q)` minus `r ≥ 1` closed points.

The literature result on this subject is Milne, *Arithmetic Duality Theorems*, II, Proposition 2.6 (p. 169), which I read. For every open `U` of `X`, it gives `H²_c(U, 𝔾_m) = 0`, `H³_c(U, 𝔾_m) ≅ ℚ/ℤ` and vanishing above `3`, with the trace compatible with shrinking `U` and with the local invariants (§3, p. 176). The section's own remark at line 4583 says that it asserts existence only and does not identify `tr` with any invariant map.

The section is also the consumer's text. The computation in its sketch of (b) (lines 4618–4633) is, step for step, the route of AbelianDualityOnTori §3.11 (a) (that README, line 838). Its cochain model (Godement complexes) and its fibre sign `(dx, f(x) − dy)` (line 4559) are the consumer's, and that sign is the opposite of this roadmap's own Conventions, *Compact support* (line 108: Mathlib's `mappingCocone`, `(da, −res(a) − db)`). Clause (a) does not use the Pic hypothesis at all.

The smallest repair is either of these:
- (i) Move the section into AbelianDualityOnTori as a section of its own. It is special to that roadmap: it is stated for `U_p` and its generalisations to genus 0. AbelianDualityOnTori already cites everything the route uses.
- (ii) Replace it here by Milne's Proposition II.2.6 in Milne's generality: every open `U` of a smooth projective curve over a finite field, with compact support through the henselian local fields, `H³_c(U, 𝔾_m) ≅ ℚ/ℤ` compatible with local invariants. AbelianDualityOnTori would then derive its calibrated trace from it.

## R02 (P2) — Clause (a) of §R02.4.10 is a second statement of the Frobenius fibre sequence that GaloisActionOnEtaleCohomology §2.7 (a) states

Two roadmaps would own the same fact, and the pull request's own consumer already cites both for it.

How I know. GaloisActionOnEtaleCohomology §2.7 (a) is added by the open pull request #8864 (`TauCetiRoadmap/GaloisActionOnEtaleCohomology/README.md`, lines 296–300 at its head). It states that for every quasi-compact quasi-separated `X` over a finite field, `RΓ(X, A)` is the fibre of `1 − φ*` on `RΓ(X_Ω, A)` for every abelian sheaf `A` after derived reduction modulo every `m ≥ 1`. §R02.4.10 (a) is this statement for `A = 𝔾_m`, applied term by term to `U` and the `Spec K̂_i` and then taken through the fibres. Its sketch re-proves the term-by-term case (lines 4590–4606).

AbelianDualityOnTori, Conventions, *Goodness of compact frames* (lines 106–113), cites §2.7 (a) for goodness and adds that for `GM_p` "that goodness is also clause (a) of ArithmeticGaloisDuality §R02.4.10".

GaloisActionOnEtaleCohomology comes after this roadmap in the merge order, so this roadmap cannot cite it. The repair is one owner:
- with R01's repair (i), the moved section cites GaloisActionOnEtaleCohomology §2.7 (a) for clause (a);
- with R01's repair (ii), clause (a) goes;
- otherwise, state the general fibre sequence here and have §2.7 (a) cite it.

## R03 (P2) — The statement of §R02.4.10 is built on étale Godement complexes that no cited section, Mathlib or Tau Ceti provides

Every object of the section depends on a choice of "complexes computing the étale cohomology of `Y` that are strictly functorial in `Y` and in the sheaf and exact in each degree…, for instance the complexes of global sections of Godement resolutions" (lines 4561–4564): `RΓ_c(U, 𝔾_m)`, `W`, `h`, `cup_n` and `tr`. With no such choice available, the section cannot be applied.

How I know. The `*Needs:*` line (line 4636) cites nothing for these complexes. The only Godement resolution in the suppliers is SchemeAndStackFoundations §2.5, which is for sheaves on a topological space (Tau Ceti `TauCeti.Topology.godementResolution`), not for the étale site. No section of SchemeAndStackFoundations or EtaleCohomologyFoundations, on main or at this head, builds Godement cochains on the small étale site.

Repair: cite the section that provides functorial, degreewise-exact cochains for étale cohomology, or add one. For example, append to the end of SchemeAndStackFoundations Layer 2 the Godement resolution of a site with enough points, which Mathlib's `GrothendieckTopology.HasEnoughPoints` and `Scheme.pointSmallEtale` make available. If R01's repair (i) is taken, the moved section needs the same citation there.

## R04 (P2) — The last Check of §R02.4.10 says that (b) cannot detect the wrong sign of the extension, but it can

A reader is told that the headline formula of (b) does not pin the sign of `tr`, which is false and undermines the calibration (b) is there to give.

How I know. In the Check at lines 4649–4655, extending `+deg` instead of `−deg` gives `tr′` with `tr′(cup_n(x)) = −deg̅(x_k̄)/n`, as the Check says. For `U = 𝔾_m` over `𝔽_q`, `n = 3` and `u = (T, 1)`, (b) asks `tr(cup_3(∂u)) = 1/3`, while `tr′` gives `−1/3 = 2/3`. So (b) excludes `tr′`. The reason given, that `−tr` satisfies (b) with the opposite sign, says exactly that (b) tells them apart.

Repair: replace "(b) alone cannot, since `−tr` satisfies its formula with the opposite sign" with "and so does (b): for `U = 𝔾_m`, `n = 3`, `u = (T, 1)` it asks `1/3`, where the wrong extension gives `2/3`", or delete the clause.

## C01 — §R02.4.9 is narrower than its source: Milne's theorem needs neither free stalks nor local constancy, and affineness only for the last clause

Milne II, Theorem 3.1 (b) and Corollary 3.3 (p. 177) give the duality for every constructible `F` killed by an `m` invertible on `U`, and for every open `U` of `X`.

For example, with `ℓ = 4` and `F = ℤ/2`, whose stalks are not free over `ℤ/4`, and `q` odd: `Hom(F, μ_4)` over `U` is `μ_2(U)`, of order 2. `Hom(H³_c(U, ℤ/2), H³_c(U, μ_4)) = Hom(ℤ/2, ℤ/4)` also has order 2. So the clause holds outside the hypotheses. Only `H²(U_k̄, F) = 0` needs `U` affine (`H²(ℙ¹_k̄, μ_ℓ) = ℤ/ℓ`).

The restrictions come from the route through EtaleCohomologyFoundations §0.11 (finite Tor amplitude) and from the consumer. You could widen to constructible `F` killed by `ℓ`, keeping affineness for the last clause only. Or you could say in one sentence that the section is the locally free case of Milne's theorem.

## C02 — The `*Needs:*` line of §R02.4.10 lists §R02.4.9, which neither its statement nor its route uses

Line 4636: nothing in (a)–(c) or their sketch draws on top-degree duality for finite coefficients. The item creates a false edge in the schedule. Remove it.

## C03 — Layer R02.4's Dependencies and `## Exact supplier contracts` do not name what the two new sections consume

The new sections consume:
- EtaleCohomologyFoundations §§0.11, F.0.1, F.2.5, F.3 and F.3.0 (the list names only §§F.0.A0 and F.0.A2);
- SchemeAndStackFoundations §§2.11 and 2.16;
- Tau Ceti `TauCeti.FiniteField.galoisGroupEquivZHat`, `TauCeti.zHat.h1AddEquivCoinvariants`, `TauCeti.zHat.cohomologicalDimension_eq_one`, `TauCeti.zHat.subsingleton_continuousCohomology_two_of_isAddTorsion` and `TauCeti.ContinuousCohomology.isAddTorsion_continuousCohomology`.

A reader of the contracts cannot tell that the roadmap now consumes étale cohomology of curves. The supplier-addition rule allows one entry for each of these in both lists. Add them.

## C04 — The first Check of §R02.4.10 names the local unit at `∞` as `T⁻¹`, which has order `+1` there

Line 4644 reads "`T⁻¹` (in the parameter `1/T`, order `−1`) at `∞`". The restriction of the global unit `T` at `∞` is `T = (1/T)⁻¹`, of order `−1`. The element `T⁻¹` has order `+1`, which would make the total `2`. Write "`T = (1/T)⁻¹`, of order `−1`, at `∞`".

## C05 — The pull request's description calls the four supplier additions "general statements"

"Four general statements its routes need are added to their homes as new sections at the ends of layers" includes §R02.4.10, which holds only for `ℙ¹` minus closed points (R01). After the repair of R01, describe §R02.4.10 as what it then is.

## N01 — Untouched text: the tower comparison names still omit their namespace

In `TauCetiRoadmap/ArithmeticGaloisDuality/README.md`, lines 4802–4803, 4825, 8037–8038 and 8280, `Tower.toModuleFunctor`, `Tower.limComparison` and `Tower.limOneComparison` are declared under `TauCeti.CompactCoefficients` (`TauCeti/Algebra/Category/ModuleCat/Tower/AddCommGroup.lean`). This is inherited and belongs to a separate change.

## Verified sound

| Statement | Instances tried | Computed: one side | Computed: other side | Result | Change |
|---|---|---|---|---|---|
| R02.4.9: duality, `#H³_c(U, μ_ℓ) = ℓ` | `U = 𝔾_m/𝔽_3`, `ℓ = 2`, `F = ℤ/2` | `H³_c = (ℤ/2(−1))_φ = ℤ/2`, φ by `3^{±1} ≡ 1` | `Hom(ℤ/2, μ_2)(U) = μ_2(𝔽_3[T^{±1}]) = {±1}` | orders agree (2) | none |
| R02.4.9: same, nontrivial action | `U = 𝔾_m/𝔽_5`, `ℓ = 3`, `F = ℤ/3`, then `F = μ_3` | `(ℤ/3)/(1 − 2) = 0`; `H³_c(U, μ_3) = ℤ/3` | `μ_3(𝔽_5[T^{±1}]) = 1`; `End(μ_3)(U) = ℤ/3` | holds; Checks correct | none |
| R02.4.9 outside its hypotheses | `ℓ = 4`, `F = ℤ/2`, `q` odd | `Hom(ℤ/2, μ_4)(U) = μ_2(U)`, order 2 | `Hom(ℤ/2, ℤ/4)`, order 2 | holds without freeness (Milne II.3.1 (b)) | C01 |
| R02.4.9 last clause | `ℙ¹_k̄` versus affine `U_k̄`, `μ_ℓ` | `H²(ℙ¹_k̄, μ_ℓ) = Pic/ℓ = ℤ/ℓ` | `H²(U_k̄, μ_ℓ) = 0` (affine Artin) | affineness needed only here | C01 |
| R02.4.9 degenerate | `ℓ = 1` | `F = 0`, `μ_1` trivial | `#H³_c(U, μ_1) = 1`; bijection of trivial groups | holds | none |
| R02.4.9 descent Check | `F = μ_ℓ` on `𝔾_m` | `H⁰(U_k̄, End μ_ℓ)^φ = ℤ/ℓ = End(μ_ℓ)(U)` | `H⁰_c(U_k̄, ℤ/ℓ) = 0` (not proper) | holds | none |
| R02.4.10 hypothesis | `X` of genus 1, `U = X ∖ {x}`; `X = ℙ¹` | `Pic(U_k̄) ⊇ J(k̄)/finite`, infinite | `Pic(ℙ¹_k̄ ∖ points) = 0` | holds iff genus 0 | R01 |
| R02.4.10 (b), the key cochain identity | `d(a₂, −u₂)` in the fibre of `h`, both signs | `(n a₁, h(a₂) + du₂) = (n a₁, n u₁ − z)` | `n(a₁,u₁) + (0, −z)`; with `(0, y)`: `n(a₁,u₁) + (0, z)` | `δ_h(z) = −n t` in both | none |
| R02.4.10 (b), sign | `𝔾_m/𝔽_q`, `n = 3`, `u = (T, 1)` | (b) requires `1/3` | `+deg` extension gives `−1/3 = 2/3` | (b) detects the sign; Check false | R04 |
| R02.4.10 (b), `n = 1` | any `u` | `1·cup_1(x) = 0`, so `tr(cup_1 ∂u) = 0` | `Σ deg·ord / 1 ≡ 0 mod ℤ` | consistent | none |
| R02.4.10 (c) | `ℙ¹` minus points of degrees 2, 3; orders `−1`, `1` | `2·(−1) + 3·1 = 1` | `tr(cup_n ∂u) = 1/n`, `n·cup_n ∂u = 0` | holds; Check correct | none |
| R02.4.10 first Check | `𝔾_m`, global unit `T` at `0` and `∞` | `ord_0 T = 1`, `ord_∞ T = −1`, sum `0` | element `T⁻¹` at `∞`: `+1`, sum `2` | wording names the wrong element | C04 |
| R02.4.10 (a) | `n = p` | cokernel of `p` on `𝔾_m` nonzero, killed by `p` | δ-functor argument uses only `n`-torsion | holds; same as GaloisActionOnEtaleCohomology §2.7 (a) | R02 |
| R02.4.10 torsion step | `H²_c(U, 𝔾_m)` with completions | injects into `H²(Ẑ, Γ(U_k̄, O)^×)`, torsion (Stacks 0DV3) | `deg` into torsion-free `ℤ` vanishes | holds (Milne II.2.6: `H²_c = 0`, henselian) | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| R02.4.9 | EtaleCohomologyFoundations §0.11 | yes | yes | curve duality over a qcqs base with `n` invertible, for constructible finite-Tor-amplitude `K` |
| R02.4.9 | EtaleCohomologyFoundations §F.0.1 | yes | yes | locally constant sheaves; finite lisse = finite values |
| R02.4.9 | EtaleCohomologyFoundations §F.2.5 | yes | yes | `RΓc = RΓ(Spec k, Ra!)`, field-extension exchange |
| R02.4.9 | EtaleCohomologyFoundations §F.3 | yes | yes | `affineArtinVanishing`; finite `Hⁱc` over a separably closed field |
| R02.4.9 | EtaleCohomologyFoundations §F.3.0 | yes | yes | bound `q > 2 dim`, applied to `j_!F` on `X_k̄` |
| R02.4.9 | SchemeAndStackFoundations §2.15 | yes | yes | `etale_galois_comparison`, profinite `hochschildSerre_galois_covering` |
| R02.4.10 | SchemeAndStackFoundations §2.11 | yes | yes | `hilbert90` for every scheme (finite products of fields) |
| R02.4.10 | SchemeAndStackFoundations §2.15 | yes | yes | `etale_cohomology_limits`, Hochschild–Serre |
| R02.4.10 | SchemeAndStackFoundations §2.16 | yes | yes | `curve_Gm_cohomology`: `H^q = 0`, `q ≥ 2`, over an algebraically closed field |
| R02.4.10 | §R02.4.9 | yes | not used | C02 |
| R02.4.10 | étale Godement complexes (prose only) | no | no | §2.5 is for topological spaces; R03 |

- Source locators checked against Milne, *ADT* (author PDF, printed page = PDF page − 8): II §2 notation (henselian `K_v`, p. 163); Proposition 2.6 (p. 169); the trace compatibilities (p. 176); Theorem 3.1 (p. 177); Corollary 3.3 (pp. 177–178). Stacks Lemma 59.57.6 (0DV3) read online. All hold as cited.
- Library declarations opened at the Tau Ceti pin: `TauCeti/FieldTheory/Finite/GaloisZHat.lean` (`galoisGroupEquivZHat`, arithmetic Frobenius to `zHat.gen`); `.../ZHat/Coinvariants/Basic.lean` (`h1AddEquivCoinvariants`); `.../ZHat/CohomologicalDimension.lean` (both `zHat` theorems); `RepresentationTheory/Homological/ContCohomology/Torsion.lean` (`isAddTorsion_continuousCohomology`). Namespaces as cited.
- Cross-roadmap citations resolved: 10, as tabled, plus GaloisActionOnEtaleCohomology §2.7 at the head of #8864 (main has §§2.1–2.6 only) and AbelianDualityOnTori §§1.4, 2.14, 3.11 and its supplier contracts.
- Automatic checks: the worker reports every check passed. My own runs: `depcheck: 164 roadmaps, 1100 edges, 0 problem(s)`; `sections: 0 finding(s) against 8c4420fa5c26`. Elaboration of `Suggested.lean` gives 12 `sorry` warnings and nothing else. The file is unchanged by this pull request.
- Record: 177 insertions, 0 deletions in the folder. No layer or item removed or renumbered, and no fingerprint changed. Outside the folder, only the pull request's own AbelianDualityOnTori and EtaleCohomologyFoundations. `core = true` is present.
- Previous review (of another pull request): no findings; its N01 is not repaired and is carried above. Seeded sample: none of its targets lies in the changed text.
- Downstream use: AbelianDualityOnTori §2.14 uses §R02.4.9 for `U_p`, a prime `ℓ ≠ p` and lisse `F_U`. Each clause is provided: `U_p` is smooth, geometrically connected and affine (NeronModelsAndHeights §1.1); free stalks (`ℓ` prime); compact support (§1.13). §3.11 (e) uses §R02.4.10 for `U_p`. `Pic = 0` comes from its §1.5; the Godement complexes have no provider (R03).
- Filed text: none found.

Overlap check: read SelmerIwasawaCohomology, ArithmeticGaloisRepresentations, InverseGaloisAndArithmeticFundamentalGroups; nothing shared with the added sections. Shared elsewhere: the Frobenius fibre sequence of §R02.4.10 (a) with GaloisActionOnEtaleCohomology §2.7 (a) (open, #8864); R02. #3027 also edits this README with a textual conflict but adds no section to Layer R02.4. The description states the rebase rule.

Source independence: changed passages only; 6 passages compared with 2 sources (Milne *ADT* II §§2–3, Stacks 0DV3); no wording shared. Milne's proof of Proposition 2.6 runs through Lemma 2.7, unlike §R02.4.10's route. No layer added, removed or reordered. The sketch of §R02.4.10 (b) repeats the wording of AbelianDualityOnTori §3.11 (a), text of the same pull request rather than of a source.

Research link: §R02.4.9 is the function-field case of Milne's arithmetic duality for curves over finite fields (*ADT* II, Theorem 3.1 and Corollary 3.3; first edition 1986). AbelianDualityOnTori uses it toward the Birch–Swinnerton-Dyer theorem over global function fields (Milne *ADT* III §9, cited there). This rests on the README and Milne's text.

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails for one added target. §R02.4.10 is stated by no source; its own remark (README line 4583) says it asserts existence only, unlike Milne, *ADT* II, Proposition 2.6. It is AbelianDualityOnTori's calibrated trace, whose provenance there is the OpenAI formal collection for `U_p`. Decision 1 covers that collection's roadmaps, not ArithmeticGaloisDuality. §R02.4.9 is Milne, *ADT* (Academic Press 1986; second edition, BookSurge 2006), II, 3.1 and 3.3. No source is by `CBirkbeck`. A maintainer has ruled this pull request in scope.

## Not verifiable

- Nothing in the changed text: every locator it gives was read (Milne's author PDF, and the Stacks project online).

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- Scope: §R02.4.10 (`TauCetiRoadmap/ArithmeticGaloisDuality/README.md`, lines 4552–4655) is stated in no source. Its remark at line 4583 calls it existence only, unlike Milne *ADT* II, Proposition 2.6. The pull request is already ruled in scope.

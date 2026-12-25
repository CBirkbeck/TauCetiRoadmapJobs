# FIX-PKG-RepresentationTheoryOfGroupsAndAlgebrasDictionary~3

Repair of the package review `REV-PKG-RepresentationTheoryOfGroupsAndAlgebrasDictionary~2` (review
of ffe6897): two findings (F01, F02, both P2; the review's tables call them R01 and R02), six small
corrections (C01–C06) and two format notes (N01, N02). Files changed:
`packages/RepresentationTheoryOfGroupsAndAlgebrasDictionary/README.md` and `sources.toml`.
`Suggested.lean`, `metadata.toml`, `design/plan.json`, `additions.json` and
`additions/completed-path-algebra.md` are unchanged.

## F01 (P2) — applied

Old: §6.1 named Betti sheaves and holonomic D-modules, citing only
SpringerResolutionAndCharacteristicCycles §§8.1, 9.2. New: Betti `Shv(X)_constr` (separated `X`,
`e = ℂ`) enhances MixedHodgeModulesAndIrregularHodgeTheory §1.2's `D^b_c(X, ℂ)`, built the same way
for any `e`. De Rham constructible objects have SpringerResolution §9.4 holonomic cohomology; on
smooth varieties `f^!`, `f_*` are §9.1's `f^†`, `f_+`.

Evidence and what else changed.

- The finding is right. MixedHodgeModulesAndIrregularHodgeTheory §1.2 (on main, heading "1.2
  Algebraically constructible Betti complexes and the six operations") constructs `D^b_c(X, Λ)`,
  `Λ ∈ {ℚ, ℂ}`, on separated complex varieties, inside the enhanced derived category of
  EnhancedDerivedSheaves §0.1, with `f^*`, `Rf_*`, `Rf_!`, `f^!`, tensor, Verdier duality.
  SpringerResolutionAndCharacteristicCycles §9.4 defines holonomic modules
  (`dim Ch(M) ≤ n`), and §9.1 defines `f^† = Lf^*[dim Y − dim Y′]`, `f_+` and duality for maps of
  smooth varieties. Both roadmaps were already suppliers (§§6.5 and 6.1), so no order changes.
- The filed rule "one place per notion; where an existing section defines a narrower form, this
  roadmap states the general one and says so" is followed: §1.2 is the case `e = ℂ`, and §6.1
  states the form with any algebraically closed `e` of characteristic zero, saying so.
- Normalization recomputed: for `i : pt → 𝔸¹`, `i^† δ_0 = Li^*δ_0[−1] = k` (Springer §9.2 Check:
  `ker x = k`, `coker x = 0`), and for `p : 𝔸¹ → pt`, `p^† k = O[1] = ω_{𝔸¹}`. Both agree with
  AGKRRV's `f^!`.
- Same pattern elsewhere: §6.1 *Needs:* now reads "SpringerResolutionAndCharacteristicCycles
  §§8.1, 9.1, 9.2 and 9.4; MixedHodgeModulesAndIrregularHodgeTheory §1.2; EnhancedDerivedSheaves
  §0.1; …". The Layer 6 Dependencies paragraph names the same. The Springer contract adds §§9.1
  and 9.4, the MixedHodge contract adds §1.2, and the EnhancedDerivedSheaves contract adds §0.1.
  The scope list names the two owners. The scope's own clause now reads "the three sheaf theories
  as DG categories on schemes of finite type, stacks and prestacks". The other mentions of
  "holonomic" and "Betti" (§§6.3, 6.4, references) cite their sources already.
- The Check `Shv(𝔸¹) ⊊ D(𝔸¹)` is unchanged (`D_{𝔸¹}`: `dim Ch = 2 > 1`, not holonomic by §9.4).

## F02 (P2) — applied

Old: the monoidal action of `D(H/K)^K` on `C^K` was claimed for every group pro-scheme `K`; `G`
undefined. New: only "when `K` has a **Levi decomposition** `K = K_r ⋉ K_u` (Ber17, §4.2)"; `G` is
an affine algebraic group; `G[[t]] = G ⋉ G_1` (reductive `G`), `L ⋉ (R_u(G) ⋉ G_1)` (connected
`G`, ReductiveGroups §6A.4).

Evidence.

- Ber17 §4.2 (Ber17 lines 1283–1286) restricts to "a group pro-scheme H that admits a Levi
  decomposition as H ≃ H_r ⋉ H_u, with H_r reductive and H_u pro-unipotent". Theorem 4.2.4 (line
  1313) is stated "for H as above", and its proof uses Corollary 2.4.6, Theorem 4.3.2 and §6.5.
  Ber21 §2.5.4 (`D(Y)^H ≃ D(Y/H)`) has no such hypothesis. So only the identification of
  coinvariants with invariants needs the Levi decomposition. The statement that `F ⋆ M` lies in
  `C^K` stays general, as the review says.
- The review's Question for the author: neither source decides whether the action exists for every
  `K`, for instance the pro-torus `lim 𝔾_mⁿ`, and I found no locator. The target is restricted
  rather than left wider than its route.
- `G` is now introduced as an affine algebraic group, the generality of Ber17 §3.4.1 (line 1141).
  The old sentence "not of ind-finite type" was false for finite `G` (`G((t)) = G`), so it now
  says "unless `G` is finite".
- Levi decomposition of `G[[t]]` for connected `G`: ReductiveGroups §6A.4 (on main, "The Levi
  decomposition: induction and all complements") gives `G = R_u(G) ⋊ L` for smooth connected
  `G` in characteristic zero, with `L` connected reductive. Then `K_u` (the preimage of `R_u(G)`)
  equals `R_u(G) ⋉ G_1`. It is normal, and it is pro-unipotent: each `K_u/G_r` is an extension of
  the unipotent `R_u(G)` by the unipotent `G_1/G_r`. Also `L ∩ K_u = 1` and `L·K_u = G[[t]]`.
  §6.5's *Needs:*, the Layer 6 Dependencies and the ReductiveGroups contract now name
  ReductiveGroups §6A.4.
- Instances in the adversarial table below (rows 6–8).

## C01 (small correction) — applied

§6.1: "independence of the embedding cited from FR25, §2.2.1" → argued by Kashiwara
(SpringerResolution §9.2): both embeddings become closed embeddings into `V₁ × 𝔸^N`, through a
graph and through `V₂ ⊆ 𝔸^N`. §6.2: "(FR25, §2.2.1, cited)" → a stated fact: `D(S) = D(S_red)` and
`S ↦ S_red` is right adjoint to the inclusion, so the limit restricts to reduced affines.

FR25 §2.2.1 (FR25 lines 572–576) states neither fact, as the review says. The §6.2 fact is
strengthened from "classical" to "reduced"; the reason covers it. The cofinality step:
`F ≅ F∘ι∘R`, because the counits `S_red → S` are inverted by `!`-pullback, and `R` is a right
adjoint, hence final.

## C02 (small correction) — applied differently

Old, in six places (§§5.1, 5.3, 5.4, 5.6, 5.7, Layer 5 Dependencies): "Layer 0 (its section on the
completed path algebra, which this roadmap adds…)". New: "Layer 0 (its section on the completed path
algebra…)". The remark is gone and the wording stays true after the port. The id form
`§0.2` stays in prose, scope and contracts.

Why differently: the review asks for `RepresentationTheory/QuiverRepresentations §0.2` "when the
unit `0.2` is in" the supplier, which happens only at the port. I probed a scratch copy with that
form on the §5.1 *Needs:* line. `gate --sections` gave `UNRESOLVED: …/README.md:999:
QuiverRepresentations §0.2: not in the README` and `sections: 1 finding(s)` (blocking). The
layer-and-title form gives 0.

## C03 (small correction) — applied

§6.5 route: "(Ber17, Theorem 4.2.4)" → "(cited: Ber17, Theorem 4.2.4)"; "(Ber21, §2.5.4)" → "(cited:
Ber21, §2.5.4)", as Conventions item 8 requires. Written together with F02.

## C04 (small correction) — applied

§7.1: "(AG15, §12.7; Ber21, §1.3.1; FR25, §2.6.1)" → "(AG15, §12.7; Ber21, §§1.3.1 and 5.2.1;
FR25, §2.6.2)". Checked: Ber21 §1.3.1 (line 169) defers to §5.2. §5.2.1 (line 1618) defines the
Hecke action by pull-push along `G(O)\G(K)/G(O) × Bun_G ← … → Bun_G`. FR25 §2.6.2 (line 781)
applies the module formalism to `D(Bun_G)`. Manifest locators of Ber21 and FR25 updated.

## C05 (small correction) — applied

The review's second option. The §4.2 definition keeps "a finite group acting linearly", the filed
generality ("a finite group W acting on … 𝔥 and generated by reflections"); added: "except that the
cited PBW theorem is stated for faithful actions, `W ⊂ GL(𝔥)` (EM10, §2.5; EG02, §1 …)"; the PBW
bullet reads "for `W` acting faithfully on `𝔥`".

Why not the first option: a group generated by reflections can act with a kernel. For example,
`ℤ/2 × ℤ/2` acts on `ℂ` by `(a, b) ↦ (−1)^{a+b}`, where both generators act as reflections and
`(1, 1)` acts trivially. Restricting the definition to subgroups would cover less than the filed
statement. EM10 §2.5 (line 318) reads "Let G ⊂ GL(h) be a finite subgroup".

## C06 (small correction) — applied

§3.2: "(Ruh22, Theorem 1.3, cited; the tensor factorization is …)" at the end of the construction →
"(cited: Ruh22, Theorem 1.3, which states that such a bijection exists). It is the one given by the
tensor factorization of RepresentationTheory/InductionRestriction §7.5 (`…tensorRep`): …". Ruh22
Theorem 1.3 (lines 128–135) gives only existence, from Späth.

## N01 (format note) — applied

`sources.toml` `version_note` of FR25 and BDT20: "numbering to be checked against the published
version" → "the README cites the numbering of the arXiv version read". Same pattern repaired in
CG24, Ruh25 and DWZ08 ("the design checks … against the published version"), and in Lus03 ("the
design cites" → "the README cites").

## N02 (format note) — applied

§1.2: "the type-`A` Hecke algebra `H_n(q)` of TypeAHeckeAlgebras §1.4" → "… of TypeAHeckeAlgebras
§1.1, whose canonical trace is in its §1.4". Scope: "TypeAHeckeAlgebras §1.4" → "TypeAHeckeAlgebras
§§1.1 and 1.4". Checked on main: §1.1 "The finite and infinite Hecke algebras" fixes
`TauCeti.TypeAHeckeAlgebra`; §1.4 holds `canonicalTrace`.

## Adversarial pass on the new and changed statements

| # | statement | instances tried | values computed | result | change |
|---|---|---|---|---|---|
| 1 | §6.1 Betti `Shv(X)_constr` = enhancement of MHM §1.2 `D^b_c(X, ℂ)` | `X = pt`; `X = 𝔸¹` | `D^b_c(pt) =` bounded finite-dim complexes, `Ind` of it `= Vect_ℂ` (Check `Shv(pt) = Vect_e`); `H⁰(𝔸¹, ℂ) = ℂ`, `H²_c = ℂ` (MHM §1.2 Check) | agree | cited with `e = ℂ`; any `e` stated as the general form |
| 2 | §6.1 de Rham `Shv(X)_constr` = complexes with §9.4-holonomic cohomology | `pt`; `O_{𝔸¹}`, `δ_0`, `D_{𝔸¹}` | `dim Ch`: `0 ≤ 0`; `1 ≤ 1`, `1 ≤ 1`, `2 > 1` | `D_{𝔸¹}` excluded; the "coherent" variant would give `Shv = D` and break the `Shv(𝔸¹) ⊊ D(𝔸¹)` Check | cited |
| 3 | `f^† = Lf^*[dim X − dim Y]` as `f^!` | `i : pt → 𝔸¹` on `δ_0`, `O`; `p : 𝔸¹ → pt` | `Li^*δ_0 = k[1]`, so `i^†δ_0 = k`; `i^†O = k[−1]`, `i^†ω = i^†O[1] = k = ω_pt`; `p^†k = O[1] = ω_{𝔸¹}` | matches `i^! i_* = id` and `f^!ω = ω` | none |
| 4 | independence of the embedding | `X = pt` in `V₁ = 𝔸¹`, `V₂ = 𝔸²` | `φ = 0`; graph `𝔸¹ × {0} ⊂ 𝔸³`, `V₁ × V₂ = 𝔸³`; both give `D(𝔸³)_0 ≃ Vect ≃ D(𝔸¹)_0` | holds | argument stated (C01) |
| 5 | §6.2: `D(Y)` sees only reduced affines | `S = Spec k[ε]/ε²`; adjunction on `T` reduced | `D(S) = D(𝔸¹)_0 = D(pt) = Vect`; `Hom(T, S) = Hom(T, pt)` as `ε ↦` nilpotent `= 0` in `O(T)` | holds; QCoh would fail (`QCoh(S) ≠ Vect`), not claimed | stated with reason |
| 6 | §6.5 Levi hypothesis, `G[[t]]` | `G = GL₂`; `G = 𝔾_a`; `G = B ⊂ GL₂`; `G = 1`; `G` finite | `K_r = GL₂`, `K_u = G_1`; `L = 1`, `K_u = 𝔾_a[[t]]`; `L = T`, `K_u = U ⋉ B_1`; `K = 1`, `D(pt) = Vect` acts on `C`; `G((t)) = G[[t]] = G`, `G_1 = 1` | all have Levi decompositions; "not of ind-finite type unless `G` is finite" holds | hypothesis added; finite-`G` slip fixed |
| 7 | §6.5 target for `K` with Levi | `H = K = 𝔾_m`; `K = 1` | `D(pt)^{𝔾_m} = D(pt/𝔾_m)` acts on `C^{𝔾_m}`; `D(H)` acts on `C` | consistent with the §6.5 Checks | none |
| 8 | pro-torus `K = lim 𝔾_mⁿ` | — | no Levi decomposition (reductive part not of finite type); Ber17 Theorem 4.2.4 not available | no longer claimed | restricted |
| 9 | §4.2 PBW for faithful `W` | `W = ℤ/2 × ℤ/2` on `ℂ` by `(−1)^{a+b}`; `{±1} ⊂ GL(ℂ²)` | `S = {(1,0),(0,1)}`, `[y, x] = t − 2c(1,0)·(1,0) − 2c(0,1)·(0,1)`, kernel `⟨(1,1)⟩`; `S = ∅`, `H_{1,c} = Weyl ⋊ W` | definition makes sense for both; PBW cited only for the second | PBW bullet qualified |
| 10 | §3.2 `σ_J` through the tensor factorization | `A = X = C₂`, `χ = 1`, `χ′ = sgn` | `J = X`, `Q = 1`, `ψ = 1 = char(P ⊗ Q)`, `σ_X(1) = char(P′ ⊗ Q) = sgn` | bijection `{1} → {sgn}` | locator moved (C06) |
| 11 | §7.1 Hecke action locators | Ber21 §5.2.1; FR25 §2.6.2 | pull-push along `G(O)\G(K)/G(O) × Bun_G ← G(O)\G(K) ×^{G(O)} Bun_G~ → Bun_G`; `D = D(Bun_G)` | as stated in §7.1 | locators (C04) |

## Checks

- **Elaboration.** `lake env lean packages/RepresentationTheoryOfGroupsAndAlgebrasDictionary/Suggested.lean`
  from the content checkout: exit 0, four warnings "declaration uses `sorry`" (lines 79, 182, 201,
  222), nothing else (about 6 s; no `TauCeti.*` build needed). The file is unchanged
  (`git status` lists only `README.md` and `sources.toml`), so no binder moved. I did not run a
  separate `#check @` pass; the worker's `signatures.md` is still current.
- **Dependency check** (`gate --depcheck … --movable`): `depcheck: 119 roadmaps, 549 edges, 0
  problem(s)`. No UPWARD, CYCLE or `moved:` line. A first run gave `114 roadmaps, 533 edges, 0
  problem(s)`. Paired runs, edited README against the README before this round, gave 119/549 for
  both, so the difference was drift between runs.
- **Section check** (`gate --sections`): `sections: citations of roadmaps not on main read against
  the head of the open pull request that adds each: DonaldsonThomasTheoryDictionary (#6898 at
  b885610); QuasicoherentSheavesOnPrestacks (#2450 at 409f0a4)` and `sections: 0 finding(s) against
  574fe30fb319 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- **Worker checks run locally:** `additions.package_problems` 0; `depgraph.sign_problems`, with the
  pre-round README as `before`, 0.
- **`sources check`** on the manifest: `0 problem(s)`.
- **`roadmaps resolve`** (main 474d5a2, 490 open heads): one lead, `QuiverRepresentations §0.2`.
  That is the package's own addition (`additions/completed-path-algebra.md`). No Lean name was
  found nowhere.
- **New citations at the open heads.** I read the cited headings at every open pull request that
  changes their roadmaps. ReductiveGroups `6A.4` is present at #2450, #3027, #4629, #5447, #6682,
  #6810 and #7831. EnhancedDerivedSheaves `0.1`, `E3.1` and `E5:presentability.1` are present at
  #1330, #4629, #5447, #5451, #5481, #6633 and #6810. SpringerResolutionAndCharacteristicCycles
  `8.1`, `9.1`, `9.2` and `9.4` are present at #2772 and #6810. MixedHodgeModulesAndIrregularHodgeTheory
  `1.2` and `2.3` are present at #6810 and #6898. No cited id is dropped.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.1 | MixedHodgeModulesAndIrregularHodgeTheory §1.2 | yes (main) | yes | `D^b_c(X, Λ)`, `Λ ∈ {ℚ, ℂ}`, separated `X`; §6.1 uses `e = ℂ` and states general `e` |
| §6.1 | SpringerResolutionAndCharacteristicCycles §§9.1, 9.4 | yes (main) | yes | `f^†`, `f_+` for smooth maps; holonomic = `dim Ch ≤ n` |
| §6.1 | EnhancedDerivedSheaves §0.1 | yes (main) | yes | enhanced derived category of module sheaves on a site |
| §6.5 | ReductiveGroups §6A.4 | yes (main) | yes | smooth connected affine `G`, characteristic zero |

## For the maintainer

- No name other roadmaps cite changed. No heading, section id or Lean declaration changed.
- §6.5's general target now carries the Levi hypothesis. A consumer citing §6.5 for a `K` without
  a Levi decomposition is no longer supported. `G[[t]]` for reductive or connected `G` is covered.
- At the port, once §0.2 stands in RepresentationTheory/QuiverRepresentations, the six
  "Layer 0 (its section on the completed path algebra…)" citations can become
  `RepresentationTheory/QuiverRepresentations §0.2` (C02).
- The review's second question (a locator in Lus84 §4.2 for the product of families in §1.6) is not
  a finding. Lus84 is uncertified and was not read, and nothing was changed.
- No text was fetched this round, and `needs-references.toml` was not written.
- Ownership against the open pull requests was checked for the new citations, as above.

## Filed text

| filed section | where | status |
|---|---|---|
| Convolution of D-modules | §6.5 | corrected: F01 (round 2, as before). This round's F02 restricts the added general-`K` target, which is beyond the filed text, to `K` with a Levi decomposition. The filed "giving the monoidal category `D(Gr_G)^{G[[t]]}` and its action on categories with a strong loop-group action" is carried for `G` reductive and for every connected `G`. `G` is now introduced as an affine algebraic group, a choice of generality the filed text leaves open. |
| Rational Cherednik algebra | §4.2 | same. The definition keeps the filed generality (a finite group acting linearly); only the cited PBW bullet, not a filed statement, now says it is for faithful actions (C05). |
| Spherical Hecke category | §7.1 | same; locators of the Hecke action corrected (C04). |
| Sheaves with nilpotent singular support | §6.3 | same; the sections it rests on (§§6.1, 6.2, its "ind-constructible sheaf" and "D-module") now cite their owners (F01) and state the embedding and nil-insensitivity facts (C01). |
| Cyclic derivative, Jacobian algebra, Right-equivalence, Reduced quiver with potential, Reduced part | §§5.1–5.4, 5.6, 5.7 | same; *Needs:* wording only (C02). |
| Generic degree | §1.2 | same; TypeAHeckeAlgebras locator only (N02). |

## Beyond the filed text

- §6.1: the Betti context as a DG enhancement of MixedHodgeModulesAndIrregularHodgeTheory §1.2,
  stated for any coefficient field `e`; the de Rham constructible objects and the functors on
  smooth varieties through SpringerResolutionAndCharacteristicCycles §§9.1 and 9.4; the argument
  for independence of the embedding.
- §6.2: the statement that `D(Y)` depends only on reduced affine schemes, with its reason.
- §6.5: the Levi-decomposition hypothesis, and the Levi decomposition of `G[[t]]` for connected `G`
  through ReductiveGroups §6A.4.
- §4.2: the PBW bullet scoped to faithful actions.

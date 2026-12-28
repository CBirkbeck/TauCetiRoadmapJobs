# PKG-CrystalsAndSyntomicWindowsPartVI

Package of the accepted design of CrystalsAndSyntomicWindowsPartVI (REV-DESIGN~2, accepted, 0
findings): `packages/CrystalsAndSyntomicWindowsPartVI/README.md` (1524 lines), `Suggested.lean`,
`metadata.toml` (`topic = "math.AG"`, `core = true`), `sources.toml` (unchanged: no source was
fetched or added), `additions.json` (`{"additions": []}`; the plan's `gaps` list is empty and no
statement was found missing from a supplier). `design/plan.json` is unchanged.

## Headline theorems

| headline | README | Lean |
|---|---|---|
| The syntomic window comparison, the class and its general form with `C = a + 2b + 2` | 3.7(e), (g) | not statable at the pins: commutative groups over `Spec 𝔽_p[T, T⁻¹]` given by their points and forming a dual pair, universal vector extensions in cocycle form, models over `GW` and their packages are absent from Mathlib and Tau Ceti; the complex `geo` of a condition is a total complex of Godement cochains on the small étale site (strictly functorial), which the pins lack (Tau Ceti has Godement resolutions on topological spaces and the generic `CategoryTheory.NatTrans.resolution`, not the étale embedding into skyscrapers at all geometric points) |
| The local syntomic resolution `0 → A(S) → Q̄ → M̄ ⊕ M̄ → M̄ → 0` | 2.4(e) | not statable: points of such a group, the universal vector extension and the lift torsor `Q` of a package are absent |
| The window of the module coefficients | 3.6(b) | not statable: the total complex of a dossier needs the étale Godement cochains and the sheaf on affine étale charts of a coefficient system (3.5), a construction |
| Goodness is unique divisibility | 0.8(c) | stated: `Frame.good_iff` |
| Two out of three for good frames | 0.8(d) | stated: `Frame.good_two_out_of_three` |
| The point frame criterion | 0.8(e) | stated: `pointFrame_good_iff` |
| The two lemmas on fibres that end the comparison | 0.8(f)(i), (ii) | stated: `fibre_matches_of_shortExact`, `fibre_matches_shift` |
| Euler lifts over ind-étale algebras | 2.2(h) | stated: `EulerLift.exists_indEtale` |

Definitions in the file, each needed by a stated headline: `Frame`, `Frame.weil`, `Frame.hs`,
`Frame.Good`, `Frame.Hom`, `pointFrame`, `Matches`, `IsUnitPBasis`, `IsReduction`, `IsCoordBase`,
`EulerLift`. Every one is named in the README (Conventions, *Acceptance test*; 0.8(b)–(f); 2.2(b),
(h)); the identifier scan of the README finds no backticked name of this roadmap's own that the file
does not declare.

## Elaboration

`lake env lean packages/CrystalsAndSyntomicWindowsPartVI/Suggested.lean`, run from the content
checkout: no error, exactly **6** warnings, all `declaration uses 'sorry'` (lines 119, 126, 149, 166,
188, 265: `Frame.good_iff`, `Frame.good_two_out_of_three`, `pointFrame_good_iff`,
`fibre_matches_of_shortExact`, `fibre_matches_shift`, `EulerLift.exists_indEtale`). No other message.
The Tau Ceti module `TauCeti.Algebra.Homology.HomotopyCategory.MappingCocone.Homotopy` had no object
file and was built first with `lake build` of that module (completed successfully).

`#check @…` of all 17 declarations in one scratch file, compared with the README: every signature
carries its binders (`[Abelian C]` on every frame declaration; `[Fact p.Prime]`, the coordinate base
and `[TauCeti.Algebra.IndEtale S B]` on `EulerLift.exists_indEtale`); nothing was lost to section
variables (the file has none). What changed after the comparison: the complex of 0.8(f)(ii) is named
`N` in both the README and the file (it was `C`, which is also the category and the constant of
3.7(e)), and 2.2(h) in the README now states the coordinate base and the prime that the Lean carries.
`#min_imports` reported the header minimal (only normalisable); the header lists Mathlib modules and
two Tau Ceti modules, no other package.

## Gates

Dependency check (`gate --depcheck … --movable`):

    depcheck: 179 roadmaps, 1075 edges, 0 problem(s)

Section check (`gate --sections`):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
    sections: 0 finding(s) against 743980a2856c (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The design README gave 28 `UNRESOLVED … no roadmap has that name` lines, all for the six family
suppliers on *Needs:* lines (REV C04). Those suppliers are board packages with accepted designs and no
content pull request, so the package names them on the *Needs:* lines by a pointer clause without
ids ("and the sections of X and Y that the Dependencies of this layer list for this section") and
lists their sections, signed, in each layer's `### Dependencies`; a Conventions bullet says so. The
worker's `depgraph.supplier_edges` gives the same supplier set as the design README (AbelianDualityAndLifting,
AbelianDualityAndLiftingPartII, CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartII,
CrystalsAndSyntomicWindowsPartIV, DivisorClassesOnSurfacesOverFiniteFieldsPartIII, HabiroRings,
NeronModelsAndHeights, ReductiveGroupsPartII, SchemeAndStackFoundations), plus
CrystalsAndSyntomicWindowsPartIII from its new contracts entry (its convention of good test rings);
no consumer is read as a supplier; `sign_problems` is `[]`.

Full gate on a scratch clone of the content checkout with the three files in place (`gate <clone>
CrystalsAndSyntomicWindowsPartVI --base <content HEAD>`): every count 0, `OK` (`set_option`, `tex`,
`residue`, `imports`, `statement-hygiene`, `readme-ids-missing`, `layer-ids`, `target-ids`,
`depcheck`, `gaps`, `metadata`, `outside-folder`, `section-needs`, `section-check` among them). The
content checkout was left clean.

`roadmaps resolve` lists 7 citations found nowhere, all of the family board packages (NeronModelsAndHeights,
CrystalsAndSyntomicWindows, AbelianDualityAndLifting, CrystalsAndSyntomicWindowsPartII,
CrystalsAndSyntomicWindowsPartIV, AbelianDualityAndLiftingPartII, CrystalsAndSyntomicWindowsPartIII),
which have no content pull request; each cited id was checked against that package's accepted design
on the board (next section). No Lean name is found nowhere.

## Family citations resolved against the accepted designs (REV C04)

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.1(f) | NeronModelsAndHeights §1.1(a) | yes | yes | `G_p = 𝔽_p[T, T⁻¹]`, `L_p = 𝔽_p((T))`, end maps with `ι_∞(T) = T⁻¹` |
| Conventions, 1.1(f) | CrystalsAndSyntomicWindows §1.1(a) | yes | yes | `ℓ` = series returning under `a`, `φ = a⁻¹`, the base-change maps |
| Conventions, 2.2(f) | CrystalsAndSyntomicWindows §1.1(c), (f), (h), (i) | yes | yes | `GW`, `W`, `a_W`, `φ_W`, `G_c`, `L_c`, `δ_v` with `ε_∞ = −1`, readings mod `pⁿ` |
| 3.6, 3.7(f) | CrystalsAndSyntomicWindows §1.1(j), (k) | yes | yes | supports; window, tails, kernel of the projection for `j > 0`, multiplication rule with `c·n ≤ j` |
| 2.3(d), 2.4 | CrystalsAndSyntomicWindows §2.3(h), (i) | yes | yes | `pc`, `ṽ` with `pc∘ṽ = 0` |
| 2.4, 3.7 | CrystalsAndSyntomicWindows §3.4 | yes | yes | Artin–Schreier statement (1)–(4), `pc` onto over strictly henselian rings |
| 2.3(d) | CrystalsAndSyntomicWindowsPartII §1.1(e) | yes | yes | `dlog_D` |
| 2.2 | CrystalsAndSyntomicWindowsPartII §1.2(a), (b), (e), *Lifting*, *Laurent examples* | yes | yes | (PB), unique Euler derivation, stability (localisation, étale, towers, strict local rings), adic lifts |
| 2.3(d), 2.4 | CrystalsAndSyntomicWindowsPartII §2.4 | yes | yes | (Cart) clauses (1)–(10), a theorem with no class argument; clause (5) via Addition 3 |
| 2.4, 3.7 | CrystalsAndSyntomicWindowsPartII §3.5(e) | yes | yes | (RV); a theorem given its classes, and with no class argument through its 2.8 |
| 2.4(a) | CrystalsAndSyntomicWindowsPartII Addition 3 → ReductiveGroupsPartII Layer RG2.3 | planned there (`lang-strictly-henselian`) | yes | case `𝔾_aⁿ`: `x ↦ x − L(x^(p))` onto over strictly henselian `R` |
| 2.3 | CrystalsAndSyntomicWindowsPartIV §2.3(c) | yes | yes | **added**: the index set `Idx_m = {1,…,n} ⊔ {1,…,n}` of a model is defined there |
| 2.2(a) | CrystalsAndSyntomicWindowsPartIV §3.4(d) | yes | yes | display matrix `P`, map `d`, and the display over the `p`-frame `(T, pT, σ, σ_div)` |
| 2.3, 3.7 | CrystalsAndSyntomicWindowsPartIV §3.4(e) | yes | yes | packages: (L1)–(L7), (D1)–(D4), (M1)–(M3), naturality, three-term complex |
| Conventions, 2.4, 3.7 | AbelianDualityAndLifting §1.1(a), (b) | yes | yes | groups over a base (with its Conventions), dual pairs `(A, D, P)` |
| 2.2(a), (b) | AbelianDualityAndLiftingPartII §1.1(a) | yes (package branch) | yes | weak completeness; (i) complete and separated ⇒ weakly complete |
| 2.3, 2.4 | AbelianDualityAndLiftingPartII §1.2(c) | yes | yes | universal vector extension; `A` an abelian scheme is part of the notion |
| 2.3, 3.7 | AbelianDualityAndLiftingPartII §3.5(e) | yes | yes | models (H2) over a reduction onto a principal ideal domain |

Other suppliers, re-checked: DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2(a)–(c) at its open
head; SchemeAndStackFoundations §§2.6, 2.10, 2.11 on main; the two sections RankGapsOnThickCrosses
adds at the end of SchemeAndStackFoundations Layer 2 at its head (*Étale direct images along integral
morphisms* with `finite_pushforward_stalk`; *Godement cochains on the small étale site* with
`etaleGodement_cohomology`, `etaleGodement_functorial`, `etaleGodement_structureSheaf`); HabiroRings
§§0.2, 0.4 and ReductiveGroupsPartII Layer RG2.3 on main.

## Only an open revision defines

The README no longer cites SchemeAndStackFoundations §2.26, §2.27 or GaloisActionOnEtaleCohomology
§2.7 by number: seven open pull requests add a SchemeAndStackFoundations §2.26 and three a §2.27, with
other subjects (DivisorClassesOnSurfacesOverFiniteFieldsPartIII's adds §§2.26–2.28 with other
subjects), so the citations go by title ("SchemeAndStackFoundations Layer 2 (its section on …)"),
as REV C05 asked. What only an open revision defines, for the merge-order paragraph:

- RankGapsOnThickCrosses (open pull request; entry 174 of the merge order): the two sections it adds to
  SchemeAndStackFoundations Layer 2 (currently numbered §§2.26 and 2.27 at its head), used by 1.1,
  2.2(e)(ii), 3.5 and 3.7(g).
- DivisorClassesOnSurfacesOverFiniteFieldsPartIII (open pull request, a supplier, entry 550): its §1.2,
  and, in prose only (1.1 remark, Scope), the section it adds at the end of GaloisActionOnEtaleCohomology
  Layer 2 (§2.7 at its head, *The Frobenius fibre sequence over a finite field …*).

## Duplication sweep and removals

Searched by object on main, at the open heads (`roadmaps grep` for Euler lift, dossier, syntomic
window, presheaf on charts, point frame, good frame, Weil complex, uniquely divisible, mapping
cocone) and in the pinned Mathlib and Tau Ceti. Removed and cited:

- **The map of fibres of a commutative square** (`coconeMap` of the first Lean draft, the shift by `−1`
  of `CochainComplex.mappingCone.map`): Tau Ceti has it, `CochainComplex.mappingCocone.mapOfHomotopy`
  with `mapOfHomotopy_ofEq` (`TauCeti/Algebra/Homology/HomotopyCategory/MappingCocone/Homotopy.lean`,
  lines 47 and 53). The definition is deleted; the Lean file applies `mapOfHomotopy (Homotopy.ofEq _)`.
- **0.8(a), the fibre's model, sign and functoriality.** The design defined the fibre as a new complex
  and asked to prove it isomorphic to Mathlib's cocone, to fix the sign of `δ`, and to make squares act
  functorially. Tau Ceti has these: `CochainComplex.mappingCocone.relativeCoordinates` (relative
  coordinates `(x, y)` with differential `(dx, f x − dy)`, the second coordinate minus Mathlib's;
  `MappingCocone/Relative.lean:55`), `…prodModel` and `…prodModelIsoMappingCocone`
  (`MappingCocone/ProdModel.lean:35, 57`), `…liftCycles_homologyπ_shiftMap_triangle_mor₃` with
  `…relativeCoordinates_inr_v` (the connecting map sends `[y]` to `[(0, −y)]`;
  `MappingCocone/ShortExact.lean:83`, `Relative.lean:88`), `…mapOfHomotopy_fst`, `…mapOfHomotopy_comp`.
  0.8(a) now takes the fibre to be Mathlib's cocone, cites these, and keeps as targets only what the
  libraries lack: compatibility of maps of fibres with `ι` and `δ`, the anticommutation `∂∘δ = −δ∘∂_Y`
  for a short exact sequence of maps, and `fibre(u ⫽ n) ≅ (fibre u) ⫽ n`. Note: `relativeCoordinates`
  and `prodModel` are for complexes of modules over a ring (abelian groups as `ℤ`-modules).
- **Route of 0.8(c)**: "a map is a quasi-isomorphism iff its cone is acyclic" is Tau Ceti
  `CochainComplex.quasiIso_iff_acyclic_mappingCone` (`HomotopyCategory/MappingCone.lean:597`); the
  0.8 Example "`fibre(id_X)` is acyclic" cites `CochainComplex.mappingCocone.acyclic_mappingCocone_id`
  (`MappingCocone/Basic.lean:238`).
- **2.2(a), the `p`-frame of a probe**: Tau Ceti `TauCeti.DisplayFrame.ofFrobeniusLift` with
  `isPFrame_ofFrobeniusLift` (`RingTheory/DisplayFrame/FrobeniusLift.lean:85, 132`), cited.
- Not duplicates: "Weil complexes" of DeligneWeightsAndPurity are complexes of Weil sheaves; "good
  frame" in the ArithmeticTensorProductFormula parts and ObstructionToMixingPartII is another notion;
  Tau Ceti's `TauCeti.IsPBasis` is for fields only (the ring form `IsUnitPBasis` is CrystalsAndSyntomicWindowsPartII
  §1.2(a)'s (PB), restated in the file only to state 2.2(h)); no Euler lift, dossier, presheaf on
  charts or syntomic window anywhere else. Ownership against the open pull requests was checked with
  `roadmaps grep` over the open heads of the index (550 pull requests).

## Corrections and review notes applied

- **C01** (one-point index set): the 3.6 Checks say "in one coordinate" (`Slot(I, 1, 1) = k^I`; the
  `p = 2` rule with `P` the scalar matrix `−T`); the Layer 3 example says the window uses the model only
  through `I`, and that `A = 0` has `I = ∅`.
- **C02** (`n = 0`): 2.4(e) "which for `n > 0` is not the identity (for `n = 0`, `liftP` is the
  inverse of `point̄`)"; its third Check adds the case `n = 0`.
- **C03**: Dependencies paragraphs write "(its clause (c))", "(its clause (5))", never a bare id that is
  also one of this roadmap's sections.
- **C04**: every family id resolved against the accepted designs (table above). Corrections found:
  the model's index set is CrystalsAndSyntomicWindowsPartIV §2.3(c) (now cited); the laws modulo `p`
  (M1)–(M3) of §3.4(e) are now named and matched to 2.3(d)(2)–(4), (6) in its route; 2.2(b) cites
  CrystalsAndSyntomicWindowsPartII §1.2(b) for the uniqueness of the Euler derivation.
- **C05**: the SchemeAndStackFoundations sections RankGapsOnThickCrosses adds are cited by title
  everywhere (Conventions, 1.1(e), (i), routes, Dependencies, Scope, contracts).
- **N01**: 2.2's first Check uses `t` for the variable at `∞`: `δ_∞(t^i) = −i·t^i`,
  `δ_∞(ι_∞ T) = δ_∞(t⁻¹) = t⁻¹ = ι_∞(δ T)`.
- **N02**: the route of 2.2(e)(i) cites HabiroRings §0.4 for completeness and the reduction only, and
  the computation in the route of (h) for the regularity of `p` in the completion.
- **2.2(a), the filed `p`-frame restored** (the design's doubt is resolved): CrystalsAndSyntomicWindowsPartIV's
  accepted design now reads `P` and `d` as a display over the `p`-frame `(T, pT, σ, σ_div)`, and Tau Ceti
  has that frame. 2.2(a) says the probe's quadruple is a `p`-frame and proves the one missing condition
  (`p` in the Jacobson radical: `(1 + px)⁻¹` is the sum of `((−x)ⁿ)`, which has linear growth).
- **Scope**: the "leaves to named roadmaps" list no longer names the consumers CrystalsAndSyntomicWindowsPartVII
  and FunctionFieldLeadingTermsPartII (they would read as suppliers); a sentence points to Downstream
  consumers instead. A paragraph lists what is already in the libraries (above).
- **Summary**: the frames headline is stated in an abelian category, with two out of three.
- Over-long lines were re-wrapped without splitting any code span (token-identical before and after).

Not changed: the review's questions for the human reviewers (scope decision, the Godement citation,
the licence of the formal library's names, the sample of files compared) stay open for them; no
Lean name of the plan (`Sel.*`, `Syn.*`) is used.

## Adversarial pass

Statements written or changed in this package, and the Lean definitions.

| # | statement | instances tried | values computed | result | change |
|---|---|---|---|---|---|
| 1 | 0.8(a) sign of `δ` (Tau Ceti cited) | `f : 0 → ℤ`, `ℤ` in degree 0 | `fibre f = ℤ` in degree 1; `inr 1 = (0, −1)` in relative coordinates; `δ(1) = −1` | matches the Conventions and the first Check | none |
| 2 | 0.8(a) map of fibres commutes with `ι` | square `(a, b)`, `y ∈ Y^(i−1)` | relative form `(x, y) ↦ (a x, b y + h x)`, `h = 0`; `ι y = (0, y) ↦ (0, b y) = ι(b y)` | holds; so commutes with `δ = −H(ι)` | route sentence added |
| 3 | `Frame.Good` | zero frame; `(ℤ, ℤ, id, id)`; `(ℚ, ℚ, id, id)` | `hs ⫽ n : 0 → 0` iso; `H²(fibre hs) = coker 0 = ℤ`, `2·id` not onto; all `Hⁱ = 0` but `H² = ℚ` | good; not good; good | none |
| 4 | `Frame.good_iff` (0.8(c)) | `(ℚ, ℚ, 0, id)`; `(ℤ/ℓ, ℤ/ℓ, id, id)` | `H(fibre hs) = (ℚ, ℚ, ℚ)`; `(0, 0, ℤ/ℓ)` with `ℓ·id = 0` | good; not good, both sides agree | none |
| 5 | `Frame.good_two_out_of_three` (0.8(d)) | `ℤ → ℚ → ℚ/ℤ` as point frames with `r = φ = id` | `H²` of the fibres: `ℤ`, `ℚ`, `ℚ/ℤ`; only the middle is good | consistent (no two good) | none |
| 5′ | same | `F = 0`, `G = K` | `F` good, `G ≅ K` | consistent | none |
| 6 | `pointFrame_good_iff` (0.8(e)) | `(ℚ, ℚ, r = 0, φ = id)`; `(ℤ, ℤ, id, id)` | `ker r = ℚ`, `ker(id−φ)/im r = ℚ`, `coker = ℚ`; `coker = ℤ` | good although `r` not injective; not good | none |
| 7 | `fibre_matches_of_shortExact` (0.8(f)(i)) | `i = id_Q`, `Z = 0`, `T = 0`, `l = id`; `k = id`, `P = 0` | `κ = id`, fibre acyclic, `j∘k : 0 → 0`: both 0; `κ = 0 : Q → 0`, fibre `Q`, `j∘k : Q → 0`, fibre `Q`, endomorphisms `q`, `q` | match | none |
| 8 | `fibre_matches_shift` (0.8(f)(ii)) | `T = Z = M = ℤ[−1]`, `α = β = id`, `B = 0`; `T = ℤ[−1]`, `Z = M = B = 0` | `N = (ℤ →id ℤ → 0)`: `H(N) = 0`, fibre of `id` acyclic; `N⁰ = ℤ`: `H⁰(N) = ℤ`, `H¹(fibre(T → 0)) = ℤ` | match, shift by one | none |
| 9 | `IsUnitPBasis` | `𝔽_p[T, T⁻¹]`, `T`; `𝔽_p`, `1`; `𝔽_p[T]`, `T`; zero ring | unique expansion `Σ c_i^p T^i`; `c ↦ Σ c_i` not injective; `T` not a unit; all clauses trivially true | yes; no; no; yes | none |
| 10 | `IsReduction`, `IsCoordBase` | `ℤ → 𝔽_p`, `τ = 1`; `GW → G`, `τ = T` | kernel `pℤ`, but `1` no `p`-basis of `𝔽_p`; `T` a unit `p`-basis (2.2(f)) | not a coordinate base; a coordinate base | none |
| 11 | `EulerLift`, field `ρ∘δ = δ_S∘ρ` | any lift | `δ` induces `D` on `S = T/pT` (`δ(pT) ⊆ pT`), `D(t) = ρ(δ(sτ)) = t`, so `D = δ_S` by uniqueness | the field is implied by the others (kept, as filed) | none |
| 12 | `EulerLift.exists_indEtale` (2.2(h)) | `B = S`; `B = 0`; strict henselisation of `k[T, T⁻¹]` at `T = 1` | the lift `X`; `T = 0` satisfies every field; ind-étale, not étale (Check of 2.2) | holds; (h) beyond (e)(i) | README states the prime and the base |
| 13 | 2.2(a), `p` in the Jacobson radical | `T = ℤ_2`, `x = 1`; `T = ℤ` | `Σ(−2)ⁿ = 1/3 = (1 + 2)⁻¹`; `1 + p` not a unit in `ℤ`, and `ℤ` is not weakly complete | `p`-frame for good test rings only | p-frame restored |
| 14 | 2.3 index set | `A = 0`; `n_A = 1` | `I = ∅`; `I = {1} ⊔ {1}`, two coordinates | matches 3.7's zero-group Check | citation added |
| 15 | 2.3(d)(1), (2) via `E` | `D = diag(p, 1)`, `E = diag(1, p)` | `DE = p`; mod `p`: `D ≡` projection on `I_vec`, `E ≡` on `I_Lie`; `ν(bot x) = νx − P₁((νx)_Lie^(p), 0) = ψ(νx)`; `ν(D v) = 0` if `ν v` vanishes on `I_vec` | (1), (2) hold | route written |
| 16 | 2.4(e) at `n = 0` (C02) | `n = 0`; `n = 1`, split `Q = M ⊕ A` | `Q̄ = A`, `M̄ = 0`, `liftP = point̄⁻¹`; `point̄(liftP a) = p a` | exact `0 → A → A → 0 → 0 → 0`; not the identity for `n > 0` | wording |
| 17 | 3.6 Checks (C01) | `n = j = 1`; `p = 2`, `n = 1`, `j = 2`, `P = −T` | `Slot = k^I`; pairs `(1, 0)`, `(−1, −1)`: `h(x) = (a_W x(−1), 0, a_W x(0))`; direct exponents `−1, 1, 3` | agree | wording |
| 18 | 3.7 constant Check | `a = 0, b = 1`; `a = b = 0` with `C = 0, 1` | `j ≥ 4`, `⌊j/2⌋ ≥ 2`; `j = 0` violates 3.6(b)(i); `j = 1` gives bottom depth 0 | `2b` and `+ 2` both used | Check sharpened |
| 19 | 2.2 Check 1 (N01) | `ε_∞ = −1`, `+1` | `δ_∞(t⁻¹) = t⁻¹`, resp. `−t⁻¹`; `ι_∞(δT) = t⁻¹` | only `−1` | letters |
| 20 | 2.2(h) route, `p` regular in the completion (N02) | `p x = 0`, `x = (x_m)` | `p x̃_m = p^m y ⇒ x̃_m = p^(m−1) y` (`p` regular in `T∞`) `⇒ x_(m−1) = 0` | holds | pointer |
| 21 | Summary, frames | as rows 3–6 | — | agrees with 0.8(c), (d) | reworded |

Context: the file has no `variable` block; every declaration carries its binders (checked with
`#check @`). Generality: README 0.8 is stated in an abelian category, as the Lean; README 2.2(h)
now names the prime and the coordinate base the Lean assumes.

## Notions moved down

None.

## What the README could not support

Nothing of the design was dropped. The README cannot cite the family suppliers on *Needs:* lines
until they have content pull requests; it names them there by the pointer clause and lists their ids
in the Dependencies paragraphs (see Gates).

## Sources

No source was fetched; `sources.toml` is unchanged (OAI26lib, OAI26TCD, KT03 uncertified and
settled, Stacks). No `needs-references.toml` was written. Statements this roadmap takes to be new
with the formal library OAI26lib (and so cited to it alone, as locators of where it states them):
frames with their goodness and cup product (0.8(b)–(e), 1.1(a)–(d)), banks, cospans, pockets and
conditions over the punctured line (1.1(e)–(j)), probes and Euler lifts (2.2), the lift torsor
modulo `pⁿ` and its square (2.3), the local syntomic resolution (2.4), presheaves on charts,
coefficient systems and dossiers (3.5), the window and its rule (3.6) and the syntomic window
comparison (3.7). The classical facts used are cited to Mathlib, Tau Ceti, the Stacks Project (the
cone) or the supplier roadmaps.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Scope (seven parts, headlines, layers) | Summary, How to read the build, Numbering | reworded |
| What the statuses mean (T1, T2) | Conventions, *Statuses* | reworded |
| Conventions (files, roadmaps, rings, `Wₙ`, `ModPower`, groups, classes (EB)) | Conventions | reworded; "DIV-III §2(a)–(c)" follows its text to DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2(a)–(c); "SSF §2.11 with the addition written in RankGapsOnThickCrosses §2" is SchemeAndStackFoundations §2.11 and the section on étale direct images along integral morphisms that RankGapsOnThickCrosses adds to its Layer 2, cited by title; (QC) is SchemeAndStackFoundations §§2.6, 2.10 with Tau Ceti; statements written without the classes, as filed |
| §1 opening (complexes, fibre "via `(x, y) ↦ (x, −y)`", model, sign of `δ`, `X.mf n`) | 1.1 opening; 0.8(a) | reworded, and in part cited: the fibre is Mathlib's `CochainComplex.mappingCocone`, its filed model and sign are Tau Ceti's `CochainComplex.mappingCocone.relativeCoordinates` and `…liftCycles_homologyπ_shiftMap_triangle_mor₃` (the same model and the same sign as filed); `X.mf n` is written `X ⫽ n` |
| §1(a)–(d) | 1.1(a)–(d); also 0.8(b)–(e) | same (reworded) |
| §1(e)–(i) | 1.1(e)–(i) | reworded; Godement complexes from SchemeAndStackFoundations Layer 2 (its section on Godement cochains on the small étale site), on Mathlib's site |
| §1(j) | 1.1(j) | same (reworded); the second square's map is `q` |
| §1 remark on goodness of étale frames | 1.1, after (k) | reworded; "GaloisActionOnEtaleCohomology §2.5 written in DIV-III §9 Needs" follows its text to clause (a) of the section DivisorClassesOnSurfacesOverFiniteFieldsPartIII adds at the end of GaloisActionOnEtaleCohomology Layer 2, cited by title |
| §1 Counterparts, Check, Needs | 1.1 Counterparts, Checks; HabiroRings §0.2 on the 2.2 *Needs* (where §2(e)(i) uses it) | reworded / moved |
| §2(a)–(g) | 2.2(a)–(g) | same (reworded); §2(a) "a p-frame (Part IV §4(d))" carried: the quadruple is a `p`-frame, read by CrystalsAndSyntomicWindowsPartIV §3.4(d) |
| §2 Needs | 2.2 *Needs* and Dependencies | carried; family ids in Dependencies |
| §3(a)–(d) | 2.3(a)–(d) | same (reworded); the index set is cited to CrystalsAndSyntomicWindowsPartIV §2.3(c) |
| §4(a)–(d) | 2.4(a)–(d) | same (reworded) |
| §4(e) | 2.4(e) | corrected: C02 of REV-DESIGN-CrystalsAndSyntomicWindowsPartVI~2 (filed: "its composite with point̄ is pⁿ, not the identity"; now: "… is `pⁿ`, which for `n > 0` is not the identity (for `n = 0`, `liftP` is the inverse of `point̄`)") |
| §4 Needs (Addition 3 at RGII §RG2.3.7) | 2.4 *Needs*: ReductiveGroupsPartII Layer RG2.3 (the section CrystalsAndSyntomicWindowsPartII adds as its Addition 3) | carried |
| §5(a)–(d) | 3.5(a)–(d) | reworded on Mathlib's affine étale site |
| §6(a)–(d) | 3.6(a)–(d) | same (reworded) |
| §7(a)–(d) | 3.7(a)–(d) | same (reworded); (d) also follows from 0.8(f) |
| §7(e) headline (class) | 3.7(e) | same (reworded), status: statement with the collection's closed term |
| §7(f) instance | 3.7(f) | same (reworded), side conditions written out |
| §7 "What the Lean says about Kato–Trihan" | 3.7, *What the formal library says about Kato and Trihan* | reworded; printed pages |
| §7 "No comparison in the Lean" | 3.7, *What this roadmap does not compare* | reworded |
| Why it matters (end goal) | Summary, first two sentences | reworded |
| Known sources | References; `sources.toml` | carried |
| Suggested name | roadmap name | same |
| Licence class | `sources.toml` | carried |

## Beyond the filed text

- Layer 0 (0.8): frames in an abelian category, with the criterion 0.8(c), two out of three 0.8(d),
  the point-frame criterion 0.8(e) and the two lemmas 0.8(f); 1.1(k); 2.2(h) (Euler lifts over
  ind-étale algebras); 3.7(g) (the comparison with `C = a + 2b + 2` for every datum). All from the
  accepted design.
- The Lean acceptance test (its definitions and six theorems).
- The citations of Tau Ceti's mapping-cocone API in 0.8(a), of `CochainComplex.quasiIso_iff_acyclic_mappingCone`
  and of `TauCeti.DisplayFrame.ofFrobeniusLift`; the Jacobson-radical argument in 2.2(a).
- The Checks of the design, two of them re-worded (C01) and two extended (C02, the constant).

## Doubts about the filed text

- §4(e) "not the identity" is false at `n = 0`, which §4 allows: carried as corrected (C02, above).
- §2(b) lists `ρ(δ x) = δ_S(ρ x)` among the conditions of an Euler lift; it follows from the others
  (adversarial row 11). Carried as filed; no statement depends on its being independent.
- The design's doubt about the `p`-frame of §2(a) is resolved (CrystalsAndSyntomicWindowsPartIV's
  accepted design now has the display over that frame), and the filed wording is carried.

Verdict: part-ii
Name: AbelianDualityOnToriPartII
Base: AbelianDualityOnTori
Owner: none

# Abelian duality on tori, Part II: local laws on the torus, the residue character of vector groups, the Frobenius and Verschiebung steps, and the duality for abelian schemes over the torus at the characteristic

## Scope

AbelianDualityOnTori has two parts. Part I is the open board design DESIGN-AbelianDualityOnTori (#45616,
triage `packages/AbelianDualityOnTori/target.md`). This entry (#45409) is Part II. Part I states the
duality class (its filed §9(e)), builds the pairing `cap(tr, B)` from extension boundaries, the
calibrated trace, the assembly over all primes, and the test at every prime `ℓ ≠ p`. It stops there.
This part continues in the same direction: it gives the test at `p` and closes the instance of the
class. Part I's triage already keeps this part separate and lists it as its consumer, so the supply
runs one way (Part I → Part II). The new roadmap is "AbelianDualityOnTori, Part II: local laws on the
torus, the residue character of vector groups, the Frobenius and Verschiebung steps, and the proof of
the duality class at the characteristic".

Like Part I and the sibling roadmaps of the family (CrystalsAndSyntomicWindows I–VII,
AbelianDualityAndLifting I–II, NeronModelsAndHeights), this part restates statements of the formal
library OAI26lib in the shape that library gives them, each with a route through the tree. The family
serves DivisorClassesOnSurfacesOverFiniteFields (DIV, roadmap PR #8015) through FunctionFieldLeadingTerms.

**What this part owns.** Filed `§N` becomes the section with minor id `N`, as in every triage of the
family. Clause letters, the labels (QC), (W_p) and the names album, seed, lead, locus, law, pocket,
tails, signal, shift, whistle, unwind, shuttle, loom and watch are kept. The filed order is forced by
the dependencies (§3 needs §§1–2; §5 needs §§2, 4; §7 needs §§2, 4, 6; §8 needs §§2, 4, 5, 7; §9 needs
§§3, 8). Recommended layers, each named by its mathematics:

- **Layer 1, laws and scalars on the torus over `𝔽_p`.**
  - **1.1** (filed §1): albums (group schemes over the torus with coordinates), seeds (a unit
    `p`-basis at a point), leads, loci, laws with their operations, the generisation criterion for
    sheaves with injective generisation maps (f), the exactness criteria Short and Four (g), and the
    passage from laws to maps of pockets and of `HC^i`, with the tails map (h).
  - **1.2** (filed §2): the laws `power`, `dlog`, `wild`, `scale` on `𝔾_m` and `𝔾_a` and the
    logarithmic Cartier sequence as a Four (a); the vanishing class (QC) and its consequences (b);
    tails of `𝔾_a` (c); the residue character `signal` with detection and source, and its reading
    through residues (d); vector groups `𝔾_a^m` and the duality `HC¹(𝔾_a^m) ≅ Hom(G_p^m, ℚ/ℤ)` (e);
    and the filed **Addition**, residue duality for the completed cohomology with supports of a
    vector bundle on an affine curve (home: Suppliers).
  - **1.3** (filed §3): `(W_p)`, the vanishing of the `p`-torsion of `H²` of the geometric torus with
    coefficients `𝔾_m`.
- **Layer 2, the Frobenius and Verschiebung steps.**
  - **2.4** (filed §4): the Verschiebung sequence `0 → X′ → U.E → 𝔾_a^n → 0` (under the Artin–Schreier
    class) and the Frobenius Four `0 → Y → Y′ → 𝔾_a^n → 𝔾_a^n → 0` (under the Cartier and restricted
    Verschiebung classes, given a dual pair), with their maps on global points.
  - **2.5** (filed §5): the operator `asOp`, the local identity, the square, and the transposition and
    detection clauses for the twisted Cartier operator against the residue character.
  - **2.6** (filed §6): extension data of a biextension under Frobenius and Verschiebung, `shift` (a)
    and `whistle` with its six properties (b).
- **Layer 3, pairings on boundaries and the test at `p`.**
  - **3.7** (filed §7): two boundaries in a grid of short exact sequences (a), unwinds and shuttles (b),
    looms and the loom formula (c), the two looms `loomF` and `loomV` (d).
  - **3.8** (filed §8): the cotype formula (a), representation, lifting, zero and onto-ness (b), the
    F-character and the F-watch (c), the V-character and the V-watch (d).
  - **3.9** (filed §9): the test at `p` and the instance of Part I's duality class, with the fourteen
    class arguments and their owners.
  - **3.10** (filed §10): the comparison with Milne, *Arithmetic Duality Theorems* (filed [51]),
    Suzuki (filed [68]) and the manuscript, kept as prose.
- **Two general forms**, G1 and G2 (Final targets), beside the filed statements.

**Boundaries.** Owned elsewhere and imported by name and section, never planned again. Ids are those
the owners' triages fix (filed `§N` = minor id `N`):

- *Part I (the base), DESIGN #45616:* the torus, its ends, pockets, `HC^i`, frames, `cup_n`,
  `endPair` and the compact frame of `𝔾_m` (1.1, 1.1(d)); generisation maps (1.2(b)); the tame class
  (1.3(c)) and the top class (1.4(b)); units of the Laurent rings and Pic of a principal ideal domain
  (1.5, 1.5(b)); characters, `Splits`, locks, the lock criterion and the assembly (2.6(a)–(d)); torsion
  of `HC^i` (2.8(e)); skeins, traces, calibration, "satisfies duality" and the duality class
  (3.9(a), (b), (d), (e)); `cap(tr, B)`, rich traces, watches and the test at `n` (3.10(c)–(e)); `(W_p)`
  as a hypothesis, the calibrated trace and richness (3.11(b)–(d)); the step at `ℓ ≠ p` (3.12(c)).
- *NeronModelsAndHeights* (DESIGN #45513): `G_p`, `L_p`, the end maps `ι_0`, `ι_∞` and the points
  `tip_v` (1.1(a), (b)).
- *CrystalsAndSyntomicWindows* (DESIGN #45528): `x ↦ x − x^p` onto an algebraically closed field
  (1.1(f)(ii)); `pc` and the lift `ṽ` of Verschiebung (2.3(h), (i)); the Artin–Schreier class (3.4).
- *CrystalsAndSyntomicWindowsPartII* (DESIGN #45551): `dlog` of group points (1.1(e)); unit `p`-bases,
  the Euler derivation, `π`, *Laurent examples* and stability under strict henselisation (1.2(a), (b),
  (e)); the Cartier class with the logarithmic sequence of units (2.4, and its Addition 1 at
  GaussManinAndKatzPCurvature §2.3); pulses, the pulse class and the restricted Verschiebung class
  (3.5(c), (d), (e)).
- *CrystalsAndSyntomicWindowsPartVI* (DESIGN #45610): commutative groups over `Spec G_p` (1.1(f)),
  banks, cospans and pockets with their complexes (1.1(e)), the compact frame and `endPair` (1.1(i)).
- *AbelianDualityAndLifting* (DESIGN #45481): commutative groups and dual pairs (1.1(a), (b)), tangent
  modules (1.1(g)), the isogeny class (2.3), the class of the dual (2.4), Frobenius twists, `F`, `V` and
  the adjunction class (3.5, 3.5(b)), the degree class (3.5(c)), biextensions, bends, gauges and
  skeins (3.6(a)–(d)), the extension criteria (3.6(e)), and (Rig).
- *AbelianDualityAndLiftingPartII* (DESIGN #45514): vector extensions, universal vector extensions and
  the existence class (UV) (1.2(b), (c), (e)).
- *DivisorClassesOnSurfacesOverFiniteFieldsPartIII* (PR #8864, ORDER 537): the étale sheaf of points
  of a commutative group, its stalks and pull-back (1.2(a)–(c)). See C1 for the stale filed ids.
- *SchemeAndStackFoundations* (main): (QC) through §§2.6, 2.10; `curve_Gm_cohomology` (§2.16);
  `isAffine_or_isProper` (§3.1); and, from PR #7685 (RankGapsOnThickCrosses), *Godement cochains on
  the small étale site*, cited by title as CSW VI does.
- *Neighbours, comparison only* (no supplier edge): CrystalsAndSyntomicWindowsPartVI 3.5 (coefficient
  systems built from values over strictly henselian rings: the same mechanism as 1.1(e), other
  objects); AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 (adelic residue characters over `𝔽_q(X)`
  and their product formula); AlgebraicCurves §5.7 (local components of Weil differentials and
  completions); EtaleCohomologyFoundations §F.2.5 (`H¹(X, j_!E)`, henselian, a proper subgroup of the
  completed group); ArithmeticGaloisDuality §R02.4.5 (duality prime to the characteristic).

**Corrections for the design** (each checked; report):

- C1, **the library's étale site.** The filing works on the collection's own étale site ("DIV-III
  §§1–2", the "bridge of DIV-III §2(e)", "(RE) … DIV-III §8 … SSF §2.14"). DIV-III's design states
  everything on Mathlib's small étale site and has none of these. Use Part I's remap (Part I's triage,
  Boundaries): sheaves of points = DIV-III 1.2(a)–(c); no bridge; (RE) = DIV-III's
  SchemeAndStackFoundations addition (torsion of cohomology above the non-torsion locus), cited by
  layer. The complexes of pockets are those CSW VI fixes (its C6), on SSF's Godement cochains. The
  library's own site appears in the Lean files of this part too (CSD/Gen.lean works on `EtSite X`).
- C2, **(QC) is a theorem on Mathlib's site.** SchemeAndStackFoundations §2.10
  (`quasiCoherent_topology_comparison`) with §2.6 gives `H^i(X_ét, O) = 0` for affine `X`, `i > 0`, once the
  pocket complexes compute `Sheaf.H` (SSF *Godement cochains*, `etaleGodement_structureSheaf`), as CSW
  VI's G3 uses. The filed statements under (QC) stay as filed. G2 drops (QC).
- C3, **`(W_p)` is a corollary of SSF §2.16.** `curve_Gm_cohomology` gives `H²(Spec k[T, T⁻¹], 𝔾_m) = 0`
  outright, with no class (Part I's triage, G2 there). The filed 1.3 (under (QC) and the Cartier class)
  stays a final target as filed, as a second route.
- C4, **generisation maps are Part I's.** Filed §1(f) defines generisation maps again, as maps of
  strictly henselian local rings over `X`. That is the notion of Part I 1.2(b) (a map from `y` to the
  strict localisation at `x`). Import it from there. The neighbouring criterion "finite stalks and
  bijective generisation maps ⇒ locally constant" is Part I's addition A2 at EtaleCohomologyFoundations
  §F.0.1. This part's §1(f), about gluing for injective generisation maps, is not stated there.
- C5, **CSW II's G1.** CSW II's triage proposes the Cartier sequence as an exact sequence of étale
  sheaves on `Spec R` for `R` with a unit `p`-basis (its G1). Where its design adopts G1, the sheaf
  exactness that this part gets from 1.1(g) for the Fours of 1.2(a) and 2.4(b) on loci `Spec R` is
  cited from there. Laws, loci and pockets remain this part's.
- C6, **the index at ∞ in `diff`.** "The coefficient of `T^(−i)` in `a_∞`, read in the parameter
  `T⁻¹`" means the coefficient of `S^(−i)`, where `S = T⁻¹` is the parameter at `∞` (CSD/Residue.lean,
  `diff`, file lines 15–16: coefficient `i` at `0` minus coefficient `−i` at `∞`). With this reading,
  `diff a 0 = Res_0(a_0 dT/T) + Res_∞(a_∞ dT/T)`, fact (v), and the pairing of `a` with `T^(−i) dT/T`
  in the Addition's use all agree. Write it with `S`.
- C7, **manuscript locators.** "§13.2.1, l.3040–3066" are lines of an extraction. Cite OAI26TCD §13.2.1,
  p. 64.
- C8, **Milne locators.** The comparison §10 cites Milne by number only. Printed pages, checked: III
  Theorem 5.1 (p. 267), Theorem 5.6 (p. 268), Example 5.9 (p. 270), Propositions 5.10–5.11 (p. 271),
  Lemma 8.1 (p. 289), Theorem 8.2 (p. 290), Lemma 8.5 (p. 291), Propositions 9.1–9.2 (p. 295),
  Theorem 9.4 and Corollary 9.5 (p. 297), Corollary 9.7 (p. 298); II Proposition 5.1 (p. 197),
  Theorem 5.2 (pp. 199–200). Suzuki (arXiv v4): Theorem A (p. 3), Theorem 3.1.3 (p. 40), Proposition
  3.2.1 (p. 41), Theorem 3.4.1 (p. 61), Proposition 4.1.4 (p. 65), Propositions 4.2.2–4.2.3 (p. 67),
  4.2.5 (p. 69), 4.2.8 (p. 72), 4.2.10 and Remark 4.2.11 (p. 73).

**Statuses as filed.** T1: the route is complete from Mathlib, Tau Ceti, the cited roadmaps with the
addition, Part I and earlier sections. T2: the statement is exact and the route is the library's, in
its order. As filed:

- 1.1: (a)–(e), (g) T1; (h) T1 given CSW II's seeds; (f) T2.
- 1.2, 1.3: T1 given the Cartier class and (QC).
- 2.4: T1 given the Artin–Schreier, Cartier and restricted Verschiebung classes.
- 2.5: the local identity T2, the rest T1 given it.
- 2.6: T2.
- 3.7: (a) and the formula T1; (b), (d) T2.
- 3.8: (a) T2; (b)–(d) T1 given (a).
- 3.9: T1 given the fourteen classes, 1.3, 3.8 and Part I.

The library works in universe 0 (`Scheme.{0}`), so "proved in the collection's Lean development" refers
to that case. Nothing was built.

## Final targets

Locators are files of OAI26lib at commit 25d68c0, folder lean/OAI/AlgebraicGeometry/FunctionFieldBSD.
Abbreviations: CSD = CompactSupportDuality; ASM = Assembly/BirchSwinnertonDyer.lean. Locators marked
"checked" were read at that commit (report). Notation: `U_p = Spec G_p` with `G_p = 𝔽_p[T, T⁻¹]`;
`L_p = 𝔽_p((T))`; the two ends `ι_0`, `ι_∞`; `HC^i` the cohomology of the compact complex of a pocket
(Part I 1.1).

**As filed (the library's shape).**

1. *The instance of the duality class (3.9; CSD/Duality.lean lines 106–153, checked; closed term ASM
   lines 295–311, `Flat.Theory.functionBSD`, checked).*
   - Hypotheses: the fourteen classes below.
   - Statement: for every prime `p` and every proof `h` that the compact frame of `𝔾_m` over `U_p` is
     good, there is a trace `tr : HC³(𝔾_m) → ℚ/ℤ`, calibrated for `h` (Part I 3.9(b)), that satisfies
     duality (Part I 3.9(d)). Namely: for all commutative groups `A`, `D` over `U_p` and every
     biextension `B` of `(A, D)` by `𝔾_m` with `(A, D, [B])` a dual pair and `D(U_p)` finitely
     generated, `HC^i(A) = 0` for all `i ≥ 3`, and the pairing `cap(tr, B) : HC²(A) → Hom(D(U_p), ℚ/ℤ)`
     has `Splits` and is compatible with `tr` through the skeins of `B^t`.
   - The fourteen classes, with their owners:
     - the class of the dual and the isogeny class (ADL 2.4, 2.3);
     - (Rig) (ADL, paragraph on instance arguments);
     - the adjunction class (ADL 3.5(b));
     - the extension criteria (ADL 3.6(e));
     - (UV) (ADL-II 1.2(e));
     - the pulse class, the restricted Verschiebung class and the Cartier class (CSW II 3.5(d), 3.5(e),
       2.4);
     - the Artin–Schreier class (CSW I 3.4; its instance takes ADL's degree class 3.5(c));
     - the top class and the tame class (Part I 1.4(b), 1.3(c));
     - (RE) at universe 0 (C1);
     - (QC) (1.2(b); C2).

     The order is that of the closing term, checked: ASM lines 295–311 apply `Flat.theory` to exactly
     these fourteen terms.
2. *The test at `p` (3.9, route (ii); CSD/Duality.lean, `test_char`, file lines 121–132, private,
   checked).* Under the nine classes (Dual), (Rig), the adjunction class, (UV), (Pulse), the restricted
   Verschiebung class, the Cartier class, (QC) and the Artin–Schreier class: for every rich trace `tr`
   and every biextension `B` of `(X, Y)` with `(X, Y, [B])` a dual pair, the test at `p` for `B`
   (Part I 3.10(e)) holds.
3. *The two watches (3.8(c), (d); CSD/Duality.lean, `watch_both`, file lines 110–119, checked;
   CSD/Watch.lean, CSD/Lock.lean).* Under the same classes, for rich `tr`, a dual pair `(X, Y, [B])`,
   the Frobenius twists `c`, `d` and a bend `σ` of `B′` to `B` over `(V, F)`:
   - a watch for `(B′, B, V_X, F_Y)`, with no dual-pair or restricted-Verschiebung hypothesis (3.8(d));
   - a watch for `(B^t, B′^t, F_Y, V_X)` (3.8(c)).

   Their composite is a watch for `V∘F = p` on both sides.
4. *The residue character and vector groups (1.2(d), (e); CSD/Residue.lean `signal_detect`,
   `signal_source`, file lines 129, 157; CSD/Column.lean `source`, file line 116; checked).* Under the
   Cartier class and (QC), for rich `tr`, `x ↦ (z ↦ signal tr((dot z).compact 1 x))` is a bijection from
   `HC¹(𝔾_a^m)` onto the additive maps `G_p^m → ℚ/ℤ`. Up to an injective character of `𝔽_p` it is the
   residue pairing `Σ_v Res_v(z·a_v dT/T)` (C6).
5. *`(W_p)` (1.3; CSD/WildBr.lean `wild_br`, file line 87, checked).* Under (QC) and the Cartier class,
   every `p`-torsion element of `H²(Spec k[T, T⁻¹], 𝔾_m)` is zero.
6. *The section statements on the route*, each with its filed status and Source lines:
   - the generisation criterion 1.1(f), the exactness criteria 1.1(g) and the pocket maps 1.1(h);
   - the Four of 1.2(a) and the vanishing 1.2(b);
   - the sequences 2.4(a), (b);
   - transposition and detection 2.5;
   - `shift` and `whistle` 2.6;
   - the grid lemma 3.7(a) and the loom formula 3.7(c);
   - the cotype formula 3.8(a) and 3.8(b).
7. *The Addition, as filed* (1.2; home and what is already stated: Suppliers). For a smooth projective
   geometrically irreducible curve `X` over a field `k`, a nonempty finite set `S` of closed points,
   `U = X ∖ S` and `E` locally free of finite rank on `X`:
   - (i) `Γ(U, E)` embeds discretely in `⊕_{x∈S} Ê_x`. The quotient `H¹_c(U, E)` is the only nonzero
     cohomology of the fibre of `RΓ(U, E) → ⊕_x RΓ(Spec K̂_x, Ê_x)`, Zariski or étale, and equals
     `lim_n H¹(X, E(−nD))`.
   - (ii) The residue pairing `(a, ω) ↦ Σ_{x∈S} res_x⟨a_x, ω⟩` with `Γ(U, E^∨ ⊗ Ω¹_{U/k})`, with
     JacobianChallenge §B.2's residues, induces a bijection of `H¹_c(U, E)` onto the full `k`-linear
     dual of `Γ(U, E^∨ ⊗ Ω¹_{U/k})`.
   - (iii) Over `k = 𝔽_q`, composing with `Tr_{𝔽_q/𝔽_p}` and an injective `𝔽_p → ℚ/ℤ` gives a bijection
     onto the additive characters; for `E = O` and a nowhere-vanishing `ω₀ ∈ Γ(U, Ω¹)` the same holds
     against `Γ(U, O)`.

   Its case `X = ℙ¹_{𝔽_p}`, `S = {0, ∞}`, `ω₀ = dT/T` gives facts (i), (ii) and (iv) of the filed
   route of 1.2(d).

**General forms (final targets beside the filed ones).**

- *G1, duality for abelian schemes over open curves over finite fields, at every prime including the
  characteristic.*
  - Setting: as Part I's G1.
    - `X` is a smooth projective geometrically connected curve over `𝔽_q` of characteristic `p`.
    - `U ⊂ X` is a dense affine open with missing points `x_1, …, x_r`, and `K̂_i` are the completions
      there. These are the filed ends (`L_p`) and Milne's choice in III §8; the henselian fields give
      other `H⁰` terms, `A(K^h_i) ≠ A(K̂_i)`.
    - `A` is an abelian scheme over `U` with dual `A^t`, its Poincaré biextension, and `A^t(U)` finitely
      generated.
    - `RΓ_c(U, A)` is the fibre of `RΓ(U_ét, A) → ⊕_i RΓ(Spec K̂_i, A)` on Mathlib's small étale sites.
      For smooth `A` this is the flat one, by SSF §2.10 `smoothGroup_fppf_etale_comparison`.
  - Conclusions:
    - (a) `H^i_c(U, A) = 0` for `i ≥ 3`;
    - (b) the pairing `H²_c(U, A) × A^t(U) → H³_c(U, 𝔾_m) ≅ ℚ/ℤ` by boundaries of the extensions the
      biextension gives maps `H²_c(U, A)` onto `Hom(A^t(U), ℚ/ℤ)`, with divisible kernel.
  - The `ℓ ≠ p` parts are Part I's G1. This part owns the `p`-part and the assembly. On `U_p` with `A`
    from a dual pair, (a) and (b) are the filed duality (target 1) read on Mathlib's site: there `HC^i`
    is this `H^i_c`, since the pocket of a group is its étale complex over the torus mapped to those of
    the completed ends `L_p`.
  - Sources: Milne, *Arithmetic Duality Theorems*, III, Theorem 8.2 (p. 290), and Theorem 9.4 with its
    proof (p. 297), which proves the `p`-part by the argument of II, Theorem 5.2 (pp. 199–200) with III,
    8.2 in place of II, 3.3. Also Suzuki, Theorem 3.1.3 (p. 40) and Proposition 3.2.1 (p. 41). The
    diagram in the proof of II, 5.2(c) shows that the map out of `H²_c(U, A)(m)` is onto
    `Hom(A^t(U), ℚ_m/ℤ_m)`, with kernel dual to a finitely generated torsion-free `ℤ_m`-module, hence
    divisible. No finiteness of Ш is needed (checked). (a) at `p` follows from III, 8.2 for `A[pⁿ]`:
    `H³_c(U, A[p^∞])` is dual to `T_p A^t(U) = 0`.
  - Route and status: Kummer sequences for `A[pⁿ]` on the flat site, III, 8.2, and the limit argument of
    II, 5.2. No roadmap states flat duality on curves (III, 8.2, with its §§5–7) (report). The filed
    method reaches only opens with a unit `p`-basis and would need local duality at removed points for
    the rest. The design keeps G1 as a stated target with this gap recorded and does not plan flat
    duality here. The consumers reach other bases through TransferToTheTorus.
- *G2, the duality class with no class argument (the tree's form of the closed term ASM lines
  295–311).* For every prime `p` and every proof `h` that the compact frame of `𝔾_m` over `U_p` is good,
  there is a calibrated trace that satisfies duality.
  - Route: target 1's route (steps (i)–(iv) of filed §9), with:
    - (QC) by C2;
    - `(W_p)` by C3;
    - the calibrated trace by Part I's G2 (no (RE), top or tame class);
    - the step at `ℓ ≠ p` by Part I 3.12(c), with the tame class a theorem there (1.3(d)) and the top
      class from Part I's G3, A1 and A3;
    - the nine classes at `p` by the headlines of their owners: ADL, ADL-II (its G3 removes the
      principal-ideal-domain hypothesis of (UV)), CSW I, and CSW II (its G2 gives (Cross) for every
      smooth commutative group).
  - Status: as far as those owners prove them. ADL's class of the dual reaches (R₀) of DIV §10.6 only as
    provenance, and its T1 routes need none.
  - The filed instance stays a final target as filed. G2 is what FunctionFieldLeadingTermsPartII §12
    uses.

**Not generalised.** The filed route (laws, the residue character through the two Laurent ends, the
Verschiebung and Frobenius steps) is stated over `U_p` only, as the source supports. The Addition is
already stated for every curve, every `S` and every `E`.

## Suppliers

**The base and the family** (board designs, not in ORDER.txt, no content PR; each must precede this part
in the merge order; ids as under Boundaries):

- AbelianDualityOnTori (Part I, DESIGN #45616): 1.1, 1.1(d), 1.2(b), 1.3(c), 1.4(b), 1.5, 1.5(b),
  2.6(a)–(d), 2.8(e), 3.9(a), (b), (d), (e), 3.10(c)–(e), 3.11(b)–(d), 3.12(c); its G1–G3 and additions
  A1, A3 for G2. Its triage lists this part as its consumer with these ids.
- NeronModelsAndHeights (DESIGN #45513): 1.1(a), (b).
- CrystalsAndSyntomicWindows (DESIGN #45528): 1.1(f)(ii), 2.3(h), (i), 3.4. Its triage lists this part
  with exactly these ids.
- CrystalsAndSyntomicWindowsPartII (DESIGN #45551): 1.1(e), 1.2(a), (b), (e), *Laurent examples*, 2.4
  with Addition 1, 3.5(c)–(e); its G1 and G2 (C5, G2). Its triage lists this part with these ids.
- CrystalsAndSyntomicWindowsPartVI (DESIGN #45610): 1.1(e), (f), (i). Its triage lists §1(e), (f).
- AbelianDualityAndLifting (DESIGN #45481): 1.1(a), (b), (g), 2.3, 2.4, 3.5, 3.5(b), 3.5(c), 3.6(a)–(e),
  (Rig).
- AbelianDualityAndLiftingPartII (DESIGN #45514): 1.2(b), (c), (e); its G3 for G2.

**Open roadmap pull requests:**

- DivisorClassesOnSurfacesOverFiniteFieldsPartIII (PR #8864, ORDER 537): 1.2(a)–(c); its SSF addition
  (C1), through Part I.
- SchemeAndStackFoundations at PR #7685 (RankGapsOnThickCrosses, ORDER 172): *Godement cochains on the
  small étale site*, cited by title (C1, C2).
- DivisorClassesOnSurfacesOverFiniteFields (PR #8015): §10.7, the joint the family serves; prose only.

**On main** (sections read):

- SchemeAndStackFoundations: §2.6 (vanishing of quasi-coherent cohomology on affine schemes,
  `serre_affineness_criterion`); §2.10 (`quasiCoherent_topology_comparison`,
  `smoothGroup_fppf_etale_comparison`); §2.16 (`curve_Gm_cohomology`); §3.1 (`isAffine_or_isProper`);
  §3.3 (`curve_serre_duality`; home of the Addition as filed).
- JacobianChallenge §B.2: the trace `tr_{X/k}` as a sum of Tate's residues, `serreDuality_exists_trace`
  and the residue theorem.
- GaussManinAndKatzPCurvature §2.3, through CSW II's Addition 1 only.
- Prose only: EtaleCohomologyFoundations §F.2.5; ArithmeticGaloisDuality §R02.4.5;
  AutomorphicLFunctionsAndLocalFactors §AL.0.6.1; AlgebraicCurves §5.7.

**The Addition** (filed home SchemeAndStackFoundations §3.3, after `curve_serre_duality`), searched in
both libraries, in SSF and JacobianChallenge, and in all roadmaps (report):

- Already stated, to be cited, not added:
  - Serre duality through the residue trace for a quasi-coherent sheaf on a proper curve:
    JacobianChallenge §B.2 `serreDuality_exists_trace`; Tau Ceti
    `TauCeti.AlgebraicGeometry.bijective_residueTraceDualityHom_of_isQuasicoherent` with
    `TauCeti.AlgebraicGeometry.residueTraceDualityHom`.
  - The residue theorem: `TauCeti.finsum_repartitionDualComponent_eq_zero`. On `k(x)` with expansions
    at `x − a` and at `∞`: `TauCeti.finsum_residue_adicOfIrreducible_X_sub_C` and
    `TauCeti.repartitionDualComponent_ratFuncWeilDifferential_infty`.
  - Local self-duality of a Laurent field: `TauCeti.LaurentSeries.residueForm`,
    `TauCeti.LaurentSeries.residueForm_nondegenerate`, and `TauCeti.LaurentSeries.residueDualEquiv`
    (every continuous functional on `K((X))` is `f ↦ Res(g f dX)`).
  - Affineness of `U`: SSF §3.1.
- Not stated anywhere: the completed `H¹_c(U, E)` as the quotient `(⊕_x Ê_x)/Γ(U, E)`, its identification
  with the fibre and with `lim_n H¹(X, E(−nD))`, and its duality with `Γ(U, E^∨ ⊗ Ω¹)`. So (i)–(iii)
  are the whole addition. The proper case and the local pieces are citations.
- Sources: Tate, *Residues of differentials on curves*, §3, Theorems 2–3 and the Corollary (p. 155),
  and the identification of `H¹(X, O)` with repartition classes in the proof of Theorem 3
  (pp. 156–157); §4, Theorem 5 and Corollary (pp. 158–159).
- Order: SSF §3.3 would cite JacobianChallenge §B.2. SSF already cites JacobianChallenge Layer C (in
  §2.6), its Layer 3 introduction names JacobianChallenge among the curve roadmaps it fits together, and
  JacobianChallenge Layer B cites SSF §4.12. So the edge exists at roadmap level but is new at section
  level (Risks). If the section check refuses it, the home is JacobianChallenge Layer B, directly
  after §B.2, which needs only SSF §§2.6, 2.10, 3.1, cited there already.

**Pinned libraries** (each read at the pin):

- Mathlib: `IsRegularLocalRing` (RingTheory/RegularLocalRing/Defs.lean); `LaurentSeries`,
  `LaurentPolynomial`; `CharacterModule` (through Part I).
- Tau Ceti:
  - `TauCeti.IsRegularLocalRing.isDomain`;
  - `LaurentPolynomial.instIsPrincipalIdealRing`;
  - `TauCeti.IsStrictlyHenselianLocalRing`;
  - the residue declarations above.

  No ring-level unit `p`-basis exists in either library (CSW II's triage).

**Merge order:** after Part I and all its suppliers, CSW I, II and VI, ADL, ADL-II, NeronModelsAndHeights,
DIV-III (537) and RankGapsOnThickCrosses (172); before FunctionFieldLeadingTermsPartII and
FunctionFieldLeadingTermsPartIV.

## Consumers

- FunctionFieldLeadingTermsPartII (TARGET #45411): applies the duality class with its instance "in
  AbelianDualityOnToriPartII (ASM:295–311)" in its §12 (read in its issue text).
- FunctionFieldLeadingTermsPartIV (TARGET #45413): names the closed term `Flat.Theory` (ASM line 295)
  among the family's closed terms; provenance.
- AbelianDualityOnTori (Part I) names this part in prose only (its Scope: "Part II proves it"), so no
  cycle.
- FunctionFieldLeadingTerms Parts I and III cite Part I only ("DAS I").
- Through these the family reaches DivisorClassesOnSurfacesOverFiniteFields §10.7 (prose there).

## Sources

All recorded in `packages/AbelianDualityOnToriPartII/sources.toml`, all certified. The family's keys are
reused.

- **OAI26lib** (author page, Apache-2.0, machine-written, not refereed, read as text): the formal library
  of github.com/openai/math at commit 25d68c0. Keyed by CompactSupportDuality/Duality.lean. Read at the
  same commit: Spec, Residue, Scalar, Column, Cotype, Steps, Gen, Law, Transpose, Loom, WildBr,
  EtaleCohomology/QC and ASM.
- **OAI26TCD** (author page): OpenAI, *The Tate conjecture for divisors in positive characteristic*,
  December 19, 2026 edition, §13.2.1 (p. 64).
- **MilneADT** (open, author's electronic version): *Arithmetic Duality Theorems*, 2nd ed., the
  locators of C8.
- **Suz20** (open, arXiv v4): Suzuki, *Duality for cohomology of curves with coefficients in abelian
  varieties*, the locators of C8.
- **tate1968** (open, Numdam): Tate, *Residues of differentials on curves*, §§3–4, for the Addition.

Nothing was missing; no `needs-references.toml` was written.

## Risks

- **The library's objects versus the tree's.** The Lean works on its own étale site, complexes and
  universe 0. The design must state everything on Mathlib's site (C1) and on the pocket complexes CSW VI
  fixes. Until CSW VI's design decides that its complexes compute `Sheaf.H`, C2 and the reading
  `HC^i = H^i_c` in G1 depend on that choice.
- **The family is on the board only.** Part I, CSW I/II/VI, ADL, ADL-II and NeronModelsAndHeights have no
  content PR and are not in ORDER.txt.
  - At the package stage the section check refuses *Needs* citations of such names. Cite them in prose
    and in `### Dependencies` paragraphs, as CSW II's triage describes.
  - Their ids are the triages' recommendations; the design must read each design's final numbering.
- **The Addition's home.** It is a new section-level edge SSF §3.3 → JacobianChallenge §B.2. At the
  design stage it is a gap; the alternative home is JacobianChallenge Layer B. Its route needs
  completions of the function field at closed points of arbitrary residue field, which AlgebraicCurves
  §5.7 plans and Mathlib has as `adicCompletion` for affine models.
- **G1 needs flat duality.** Milne III, Theorem 8.2 (with the exact sequences of III §5 and local flat
  duality) is far above the library, and no roadmap owns it. G1 must stay a stated target with its gap,
  not a silent drop.
- **T2 statuses.** 1.1(f), the local identity of 2.5, 2.6, 3.7(b), (d) and 3.8(a) rest on the Lean's
  coordinate computations (the transports by `c.pt`, `d.pt`, the comparison of boundaries, a
  simplification). The design must write them as routes or keep them T2 with the reason.
- **Machine-written sources.** OAI26lib and the manuscript are not refereed. The Source lines read
  (report) are exact; the others of filed §§1–8 are unverified.
- **Acceptance test.** The headline is a class over Part I's, CSW VI's and ADL's carriers, which do not
  exist at the pin. A `Suggested.lean` within the pins can state:
  - the residue duality of the torus: `(L_p × L_p)/G_p` maps bijectively onto `Hom(G_p, 𝔽_p)` by
    `a ↦ (z ↦ Σ_v Res_v(ι_v(z) a_v dT/T))`, with Mathlib's `LaurentSeries` and `LaurentPolynomial`;
  - the surjectivity of `π − 1` on `k[T, T⁻¹]` for `k` an algebraic closure of `𝔽_p`, with `π` defined
    directly on coefficients;
  - the vanishing of the `p`-torsion in `H²(Spec k[T, T⁻¹], 𝔾_m)` once SSF §2.16's carrier is at the pin.

  The instance itself may have to stay in prose until those carriers land.
- **Size.** Nine sections, five of them long (1.1, 1.2, 3.7, 3.8, 3.9), one addition, two general
  forms. Every foundation has a home: on main (SSF, JacobianChallenge), in the family's earlier parts,
  or in Part I.

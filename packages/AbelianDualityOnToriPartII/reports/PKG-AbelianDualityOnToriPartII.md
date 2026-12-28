# PKG-AbelianDualityOnToriPartII

The package expands the accepted design of AbelianDualityOnToriPartII (REV-DESIGN: accepted, 0 findings,
notes C01–C05 and N01–N05, two questions). It delivers:

- `packages/AbelianDualityOnToriPartII/README.md`: 4 layers and 13 sections (0.11, 0.13; 1.1–1.3; 2.4–2.6;
  3.7–3.10, 3.12);
- `Suggested.lean`: 4 definitions and 6 theorems, all for 0.11;
- `metadata.toml`: `topic = "math.AG"`, `core = true`;
- `sources.toml`: 5 sources, all certified;
- one supplier addition, `additions/completed-compact-cohomology-residue-duality.md`, which becomes
  SchemeAndStackFoundations §3.9, recorded in `additions.json`.

`design/plan.json` is unchanged: its single `gaps` entry is realised as that addition, so no entry was removed.

## Headline theorems

| Headline | Where | Lean |
|---|---|---|
| Residue duality on the torus. Over every commutative ring `R`, `diff` identifies `(R((T)) × R((T)))/R[T, T⁻¹]` with `R^ℤ`, and the residue pairing with `dT/T` identifies the same quotient with the full dual `Hom_R(R[T, T⁻¹], R)` | 0.11 (a), (b) | stated: `residueDiff_surjective`, `residueDiff_eq_zero_iff`, `exists_torusResiduePairing_eq`, `torusResiduePairing_eq_zero_iff` |
| Transposition over `𝔽_p`. `π − 1` at both ends is the transpose of `z ↦ z^p − z`, and its image modulo `ι(G_p)` is `{diff a (0) = 0}` | 0.11 (d) | stated: `torusResiduePairing_wildEnds`, `exists_wildEnds_eq_add_torusEnds_iff` |
| The residue character. `signal` is an injective character of `𝔽_p` applied to the residue pairing, and `HC¹(𝔾_aᵐ)` is dual to `G_pᵐ` | 1.2 (d), (e) | not statable: no pockets, compact complexes `HC^i`, sheaf of points of a group scheme over a morphism, or traces on `HC³(𝔾_m)` at the pins |
| The test at `p` for every dual pair and every rich trace | 3.12 (a) | not statable: no biextensions by `𝔾_m`, row extensions, `cap`, dual pairs by a class, universal vector extensions, or general Verschiebung (Tau Ceti has one for elliptic curves only) |
| The duality theorem, the instance of the duality class | 3.9 under fourteen classes; 3.12 (b) with none | not statable: the carriers above, plus calibrated traces on cup products of good frames |

The definitions that the stated theorems need have real bodies:

- `torusEnds`, built from Tau Ceti's `LaurentPolynomial.toLaurentSeries` and Mathlib's `LaurentPolynomial.invert`;
- `residueDiff`;
- `torusResiduePairing`, defined through coefficients;
- `wildEnds`, built from Tau Ceti's `LaurentSeries.contract` of modulus `p` at residue `0`.

The module docstring names the headlines that are not statable and says what each one lacks.

## What the README could not support

Nothing of the design is dropped. The family's suppliers are cited by section on the Dependencies lines only;
the needs lines name them without ids.

- AbelianDualityOnTori, CrystalsAndSyntomicWindows and its Parts II and VI, AbelianDualityAndLifting and its
  Part II, and NeronModelsAndHeights have no content pull request. Signing them on needs lines gives
  `UNRESOLVED`, which is the design's form, kept.
- **AbelianDualityOnTori (Part I) is not in `merge-order/ORDER.txt`, either locally or on the board's origin/main.**
  Its design (board pull request 48211, head 3fefabe) carries a needs_changes review. It is cited at that head's
  ids. Part I must enter the merge order before this part; that is a merge-order hold, not a defect of this
  text.

## Notions moved down from later roadmaps

None.

## Duplication sweep

Checked by object against main, the open roadmap pull requests (`roadmaps grep`) and the pins.

- **Residue duality on the torus (0.11).** Tau Ceti has the one-field residue form and its nondegeneracy
  (`TauCeti.LaurentSeries.residueForm`, `residueForm_nondegenerate`). It does not have the two-ended quotient by
  the Laurent polynomials or its full dual. These are kept here, citing `residueForm`, `toLaurentSeries` and
  `contract` for the parts they give.
- **Completed cohomology with supports and its residue duality (the addition).** A grep for "completed cohomology
  with supports", `H¹_c(U, E)`, `E(−nD)` and "full k-linear dual" over main and every open head finds only
  QuiverRepresentations' "full k-linear dual of the path space", which is unrelated. No roadmap, Mathlib or Tau
  Ceti states it, so it is written as an addition.
- **Laws, the residue character, looms and watches.** They appear in no other roadmap or package that I read.

Removals: none. Nothing the design states is stated elsewhere. The one statement that was planned for a
supplier is realised as that supplier's §3.9.

## Review notes applied

- **C01 (SchemeAndStackFoundations §2.27 and §2.28 are numbered alike by two open additions): applied.**
  Both sections are cited by title and layer everywhere:
  - "the section on Godement cochains on the small étale site in SchemeAndStackFoundations Layer 2",
    which RankGapsOnThickCrosses states there;
  - "the section on torsion of cohomology above the non-torsion locus in SchemeAndStackFoundations Layer 2",
    which DivisorClassesOnSurfacesOverFiniteFieldsPartIII states there.

  On needs and Dependencies lines the form is `SchemeAndStackFoundations Layer 2 (its section on …)`. The bare
  ids `§2.27` and `§2.28` no longer appear.
- **C02 (the duality theorem kept a class that Part I proves): applied.**
  - 3.12(b) is now: given (RE), a calibrated trace satisfying duality for every `p` and `h`. Because (RE) is a
    case of the SchemeAndStackFoundations section on torsion above the non-torsion locus, the conclusion holds
    with no hypothesis.
  - Its route cites AbelianDualityOnTori §3.11(e) (a calibrated rich trace with no hypothesis), §3.12(d) (the
    step at `ℓ ≠ p` with no class) and §2.14 (the top class), together with §§2.6(d), 2.8(e) and 3.10(c).
  - The forms of 3.9 and "given only (Top) and (RE)" are stated to follow from it.
  - The Summary's headline no longer mentions a class, and "of Part I" is gone.
  - The list of what is left to AbelianDualityOnTori names §§2.14, 3.11(e) and 3.12(d).
- **C03 (0.11's needs line carried the second route): applied differently.** A clause cannot carry needs of its
  own, so the comparison became a section: 0.13, "Residue duality on the torus as residue duality on the
  projective line".
  - 0.13 carries the needs SchemeAndStackFoundations Layer 3 (the addition) and JacobianChallenge §B.2.
  - 0.11 keeps only the needs of its direct route.
  - `plan.json` is not edited (the brief allows no change except removing a stated gap), so its target 0.11
    still lists the `gap:` prerequisite. The README places that use in 0.13.
- **C04 (Milne III, Lemma 8.1 is about the agreement of flat and étale compact cohomology): applied.**
  3.10(c) cites Theorem 8.2 alone for the pairing and restores the filed clause on Lemma 8.1. Checked in
  MilneADT: line 10367 is Lemma 8.1, printed p. 289; line 10382 is Theorem 8.2, p. 290.
- **C05 (the contract for AbelianDualityOnTori §3.12(c) lacked "`D(U_p)` finitely generated"): applied.**
  The contract now carries it, and §3.12(d) is added.
- **N01 ("filed" in the body): applied.** The Numbering paragraph and the 1.2 paragraph are rewritten without it.
  No "filed" remains in the README.
- **N02 (family ids on needs lines): not applicable yet.** Those roadmaps are still not in the roadmap
  repository, so the named-pointer form stays. The Dependencies of Layer 1 now read "the *Laurent examples* of
  CrystalsAndSyntomicWindowsPartII §1.2".
- **N03 ((UV) by two routes): applied.** 3.12 names AbelianDualityAndLiftingPartII 1.2(e) only.
  AbelianDualityAndLiftingPartII §1.6 is no longer cited.
- **N04 (the Lean file should state 0.11 alone): applied.** The Conventions and `Suggested.lean` state 0.11 only.
- **N05 (Tate's Section 3 cited in the References but not in the text): applied.**
  - Theorem 2 (p. 155) is cited in 0.13, for residues at the rational points `0` and `∞`.
  - Theorem 3 and its Corollary (p. 155) are cited in §3.9 of the addition, for the residue theorem.
  - The References entry says which statement uses each.
- **Question 1 (2.4(b)): answered in the text.** `u` and "`F(Y(s))` is the kernel of `u`" are stated for every
  ring map `s : G_p → R` with a seed. That matches CrystalsAndSyntomicWindowsPartII 2.4(2), which needs (PB)
  and `Frob ∘ s = s′`. The use in 3.8(d) is at the seed of the identity (1.1(h)).
- **Question 2 (the sign of 3.8(a)): derived independently** (adversarial table, row 3.8(a)). The cotype formula
  comes from a map of short exact sequences, not a grid, so it carries no sign.

Other corrections:

- **The addition takes the id §3.9, not the expected §3.11.** SchemeAndStackFoundations Layer 3 ends at §3.8 on
  main, and no sentence of that README reserves or bare-cites 3.9; the brief's rule gives the next free id on
  main. Other open work also adds a §3.9 to that layer:
  - DivisorClassesOnSurfacesOverFiniteFieldsPartIII, pull request 8864 ("Surjectivity of Pic along flat
    monomorphisms");
  - TwistedBundlesAndHermitianPencilsPartIV, as the design's report found.

  Two adders of one id: the second to merge renumbers its addition and its citations.
- **Clause ids now follow the accepted supplier designs:**
  - Part I's compact frame is its §1.1(c), and good frames are §1.1(d);
  - commutative groups are AbelianDualityAndLifting's Conventions with §1.1(a);
  - CrystalsAndSyntomicWindowsPartVI §1.1(i) is added for the compact frame and the end classes.
- **Dual pairs in the duality statement (3.9, 3.12(b)) are written as dual pairs of projective abelian schemes.**
  This is AbelianDualityOnTori's convention for its 3.9(d) and the formal library's notion. 3.12(a) keeps all
  dual pairs.
- **The Conventions now define (RE)** as AbelianDualityOnTori states it.

## The supplier addition

`additions/completed-compact-cohomology-residue-duality.md` holds `### 3.9 Completed cohomology with supports of a
vector bundle on an affine curve, and its residue duality`. It goes at the end of SchemeAndStackFoundations
"Layer 3: curves, divisors and Picard objects".

- **What it states:** the filed Addition, in that roadmap's style and generality — any field `k`, any nonempty
  finite `S`, any vector bundle `E`. Clauses (i)–(iii), the route, and the needs line `§2.6, §2.10, §3.1;
  JacobianChallenge §B.2; Tau Ceti …`.
- **Checks:** four, namely `S = {∞}` on `ℙ¹`; `S = {0, ∞}` with the sign at `∞`; completions against
  henselisations; and `S` nonempty.
- **Changes from the design's text:**
  - Clause (iii) now composes with `Tr_(𝔽_q/𝔽_p)` and `f` in its `E = O` case; the design's formula had left
    them out.
  - Its needs no longer list §3.3: the route uses Serre duality through the trace of JacobianChallenge §B.2,
    not §3.3.
- **No `.lean`.** SchemeAndStackFoundations signs only some sections in its Suggested.lean (3.1, 3.3), and the
  statement needs completed local fields of a curve and completed stalks, which the pins lack.
- **Sources:** Tate 1968 is cited with locators this README also gives. SchemeAndStackFoundations' References
  lack Tate 1968, and the unit is the unit alone, so the worker adds the References entry at the port, together
  with the consumer line for this roadmap (0.13) and the list line for JacobianChallenge §B.2.
- **Cycles:** none at the section level. JacobianChallenge §B.2 needs A.2, B.1 and Tau Ceti only, none of which
  uses SchemeAndStackFoundations Layer 3.

Worker checks, run with the worker's Python:

    package_problems: []
    apply problems: []
    SchemeAndStackFoundations supplier_addition problems: []

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.11 `torusEnds`, `residueDiff` (Lean) | `torusEnds R (T 1)` over every `R` | `(ι_0 T)[i] = [i = 1]`, `(ι_∞ T)[−i] = [−i = −1]`: `diff = 0` for all `i`; proved by `simp` in a scratch file | the definitions read `a_∞` in `S = T⁻¹` | none |
| 0.11(b) on monomials (Lean) | `torusResiduePairing R a (T j)` | `(X^j·a_0)[0] − (X^(−j)·a_∞)[0] = a_0[−j] − a_∞[j] = residueDiff R a (−j)`; proved in a scratch file with `coeff_single_mul_add` | the pairing is the README's | none |
| 0.11 `wildEnds` (Lean) | `(contract (p.toPNat _) b 0).coeff j` | `= b.coeff (p·j)`, proved; `residueDiff (wildEnds b) 0 = (b₀[0] − b₀[0]) − (b_∞[0] − b_∞[0]) = 0`, proved | `π` is `(πb)[j] = b[pj]` | `⟨p, _⟩ : ℕ+` elaborated as a subtype, not type-correct at implicit transparency; replaced by `Nat.toPNat` |
| 0.11(a) surjectivity | `f` arbitrary; `R = 0` | `a_0 = Σ_(i≥0) f(i)T^i`, `a_∞ = −Σ_(j>0) f(−j)T^j`: `diff a (i) = f(i)` for `i ≥ 0` (`a_∞[−i] = 0`) and for `i < 0` (`a_0[i] = 0`, `−a_∞[−i] = f(i)`); `R = 0`: target a point | holds | none |
| 0.11(a) kernel | `diff a = 0`, `ord a_0 = m`, `ord a_∞ = m′` | `a_0[i] = a_∞[−i]` vanish for `i < m` and `i > −m′`, so finite support | `a = ι(w)` | none |
| 0.11(b) full dual | `φ(T^j) = 1` for all `j` | `f(i) = φ(T^(−i)) = 1`; `a = (Σ_(i≥0)T^i, −Σ_(j>0)T^j)`; with `a_∞ = 0`, `⟨a, T^j⟩ = a_0[−j] = 0` for `j > −ord a_0` | full dual needs both ends | Check "Both ends are needed" replaces the review-era wording |
| 0.11(b) sign at `∞` | `R = ℤ`, `⟨ι(1), 1⟩` | `1 + (−1) = 0`; without the sign `2` | sign needed | none |
| 0.11(d) transposition | `p = 2`, `a = (T⁻¹, 0)`, `z = T`; general `p` | `p = 2`: `C₁ a = (T⁻¹, 0)`, `⟨C₁ a, T⟩ = 1`; `⟨a, T² − T⟩ = 0 − 1 = 1`; general `p`: `−1 = 0 − 1` | holds, `p = 2` included | none |
| 0.11(d) image, `p = 2` | `a = (T⁻¹, 0)` | `b(−2^k) = 1` for `k ≥ 1`, else `0`; `a′ = (0, −Σ_(k≥1)T^(2^k))`; `C₁ a′ = (0, −T)`; `C₁ a′ − a = (−T⁻¹, −T) = −ι(T⁻¹)` | in the image, as `diff a (0) = 0` says; the recursion may have infinite support at `∞`, a power series in `S` | none |
| 0.11(d) kernel of `z^p − z` | `z = T + T^p` | `z^p − z = T^(p²) − T`, nonzero; constants: `c^p = c` | kernel `𝔽_p` | none |
| 0.13(b) | `a = (T⁻¹, 0)`, `z = T`; `a = (0, T)`, `z = T` | `res_0(T⁻¹·T·dT/T) = 1 = diff a (−1)`; at `∞`, `S·S⁻¹·(−dS/S)` has residue `−1 = diff (0, T) (−1) = 0 − 1` | the pairing of §3.9 is `⟨·,·⟩` | Checks added |
| 0.13(c) transpose image | `𝔽_p`-linear `φ = z^p − z` | image of `φ^*` on the full dual = annihilator of `ker φ = 𝔽_p` = `{a : ⟨a, 1⟩ = diff a (0) = 0}` | holds over a field | none |
| Addition §3.9 (i) | `n ≫ 0`; `S = ∅` | `Γ(U, E) ∩ ⊕ m^nΛ = H⁰(E(−nD)) = 0` once `deg E(−nD)` is below the slopes; `S = ∅`: quotient `0`, while `H⁰(Ω¹)^∨` has dimension `g` | `S ≠ ∅` needed | Check added |
| Addition §3.9 (ii) | `ℙ¹_k`, `S = {∞}`, `E = O`, `ω₀ = dt` | `t^(m−m′−1)dt = −u^(m′−m−1)du`: residue `−[m′ = m]` | dual basis up to sign | none |
| Addition §3.9 (ii), sign | `ℙ¹_k`, `S = {0, ∞}`, `(1, 1)` against `z = 1` | `1 − 1 = 0`; with `+du/u` at `∞`: `2` | sign needed | Check added |
| Addition §3.9 (iii) | `E = O`, formula of the design | the design's `a ↦ (z ↦ Σ res_x(a_x z ω₀))` is `k`-valued, not `ℚ/ℤ`-valued | the composition with `Tr` and `f` is needed | corrected |
| Addition §3.9, completions | `k = 𝔽_q`, `S = {∞}` | full dual of `k[t]` is `k^ℕ`, uncountable; `K^h_∞/k[t]` countable | henselisations fail | none |
| 1.1(b) seed values | `G_p`, identity seed | `π(T) = 0`, `C₁(T) = −T`, `π(T^p) = T`, `C₁(T^p) = T − T^p`, `dlog₁ T = 1` | holds | none |
| 1.1(d) non-locus | `Spec G_p[X]`, closed point | strict local ring has rank `p²` over its `p`-th powers | no one-element `p`-basis | none |
| 1.2(a) Four on sections | `G_p`, `C₁ b = 1` | `(πb − b)[0] = 0`; after `x^p − x + 1 = 0`, `C₁(x^p) = 1` | exact on stalks only | none |
| 1.2(b) | `i = 2`; `i = 1` | `H¹(ends, 𝔾_a) = 0 = H²(U_p, 𝔾_a)`, so `HC² = 0`; `HC¹ ≅ 𝔽_p^ℤ` | holds | none |
| 1.2(d) value `1/p` | rich `tr` | `y` with `p·y = 0`, `tr y = 1/p`; in the image of `δ_(E₂)` as `power.compact 3 = p`; in the image of `δ_(E₁)` as `HC²(𝔾_a) = 0` | `f(1) ≠ 0` | none |
| 1.3 `C₁` onto `G_k` | `p = 2`, `c = T`; constants | `b = T`: `C₁(T) = 0 − T = T`; `e − e^p = c[0]` solvable in `k` | holds; fails on `G_p` at the constant term | none |
| 2.4(b) kernel of `u` | `s` with a seed; `s` without one | defined only through the Euler derivation of a seed | stated for `s` with a seed | qualifier added (Question 1) |
| 2.5 local identity | `n = 1`, `L = (l)`, `z = w = 1`, `l = 0` | `π(z^p w) − z^p w + z^p w − lzw = zπ(w) − lzw`; without `pc`: `C(1) = 1 ≠ 0 = C₁(1)` | holds | none |
| 2.6(b)(5) | `X = Y = 0` | `C₁(dlog₁ a) = 0`, CrystalsAndSyntomicWindowsPartII 2.4(8) | consistent | none |
| 3.7(a) grid sign | the README's grid over `ℤ` | `δ_L δ_bot(1) = [α]`; `dβ₁ = −β₂ = a(−α)`, so `δ_top δ_R(1) = [−α]` | sign `−1` | none |
| 3.8(a) cotype sign, derived independently | the map of sequences `(id, shift, ν̄)` from `D` to `E₂`; the square from `e.snd` to `E₁` | `dlog₁(shift) = z^(p)·u(y)` from 2.6(b)(6) and (4) with `vup x = U.i z`; so `ν̄ = dot(z^p)∘u = dot(z^p)|_K ∘ e.lift`; naturality twice (no sign): `δ_D y = δ_(E₂) ν̄_* y = δ_(E₂) δ_(E₁) (dot z)_* w` | `cap(tr, B′^t)(y)(x) = dual tr w z`, no sign | none |
| 3.8(c) F-character signs | `y = δ_(e.fst) w₀`, loom `loomF x̃` with `I = K`, `b = e.lift` | `cap = −dual tr w (basePC x̃) = −ψ(basePC x̃) = χ(U.p x̃)` | signs cancel | none |
| 3.9 (ii) | composition of watches | `(B, B′, F_X, V_Y)` then `(B′, B, V_X, F_Y)` gives `(V_X F_X, V_Y F_Y) = (p, p)` by AbelianDualityAndLifting 3.5(a) | test at `p` | none |
| 3.12(b) | `A = D = 0`; constant elliptic curve `E_0 × U_p` | `HC^i = 0`, `Hom(0, ℚ/ℤ) = 0`, `d = 0` splits; `E(U_p)` finitely generated by the hypothesis of the statement | the class-free form needs only (RE), which the SchemeAndStackFoundations section gives | restated (C02) |
| 3.12(b) torsion step | `ℚ` | no element killed by a prime, not `0` | the torsion of AbelianDualityOnTori 2.8(e) is needed | Check added |
| Context of `Suggested.lean` | `#check @` of all 10 declarations | every theorem carries `(R) [CommRing R]` or `(p) [hp : Fact p.Prime]` explicitly; (a), (b) over every `CommRing`, (d) over `ZMod p` | the README's generality | none |

## Elaboration

- **`Suggested.lean`.** `lake env lean <abs>/packages/AbelianDualityOnToriPartII/Suggested.lean`, run from the
  content checkout, gave exactly 6 warnings and no other message:

      Suggested.lean:76:8: warning: declaration uses `sorry`
      Suggested.lean:82:8: warning: declaration uses `sorry`
      Suggested.lean:88:8: warning: declaration uses `sorry`
      Suggested.lean:95:8: warning: declaration uses `sorry`
      Suggested.lean:114:8: warning: declaration uses `sorry`
      Suggested.lean:121:8: warning: declaration uses `sorry`

- **`#check @` comparison.** All 10 declarations went into one scratch file. Each elaborated type matches its
  README statement: `torusEnds`, `residueDiff` and `torusResiduePairing` take `(R : Type u_1) [CommRing R]`,
  and `wildEnds` and the two transposition theorems take `(p : ℕ) [hp : Fact (Nat.Prime p)]`. No hypothesis
  was dropped, and no change was needed.
- **Scratch proofs of the definitions:**
  - `torusResiduePairing R a (T j) = residueDiff R a (−j)`;
  - `residueDiff R (torusEnds R (T 1)) = 0`;
  - `(contract (p.toPNat _) b 0).coeff j = b.coeff (p·j)`;
  - `residueDiff (ZMod p) (wildEnds p b) 0 = 0`.

  All four are proved with no error, so the definitions say what the README says.
- **Imports.** `#min_imports` said: "Imports are minimal, but can be normalized" (to the two Tau Ceti modules
  alone). The header keeps the three Mathlib modules the file uses, which is allowed.

## Dependency check

    depcheck: 179 roadmaps, 1075 edges, 0 problem(s)

`depgraph.supplier_edges` finds the same 11 supplier roadmaps as the accepted design, and no consumer:
AbelianDualityAndLifting, AbelianDualityAndLiftingPartII, AbelianDualityOnTori,
AbelianSchemesAndArithmeticModuli, CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartII,
CrystalsAndSyntomicWindowsPartVI, DivisorClassesOnSurfacesOverFiniteFieldsPartIII, JacobianChallenge,
NeronModelsAndHeights, SchemeAndStackFoundations. `sign_problems`: `[]`.

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
    sections: 0 finding(s) against 7650eeb16cfd (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Full gate

Run on a scratch clone of content at 7650eeb16 with the package copied in and the addition applied through
`additions.apply_package`:

    gate AbelianDualityOnToriPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

## Ownership, overlaps and open revisions

- **Ownership against open pull requests: checked** with `roadmaps grep` over main and the open heads, as under
  the duplication sweep. No declaration of `Suggested.lean` reuses a fully qualified name of a roadmap.
- **`overlaps.md`:**
  - no other pull request changes this roadmap, and none drops an id it cites;
  - the closest open roadmaps are DivisorClassesOnSurfacesOverFiniteFieldsPartIII, its Part II,
    RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII and RestrictionToSynchronizedIntervals. Of these, the
    first is a supplier (its §1.2 and its SchemeAndStackFoundations section) and RankGapsOnThickCrosses gives
    the Godement section; nothing is owned twice.
- **Sections that only an open revision defines.** These are cited by title, but their text exists only at
  these heads:
  - SchemeAndStackFoundations Layer 2, the section on Godement cochains on the small étale site: pull request
    7685 (RankGapsOnThickCrosses, §2.27 there). Pull requests 8268 and 8864 give other sections that number.
  - SchemeAndStackFoundations Layer 2, the section on torsion of cohomology above the non-torsion locus: pull
    request 8864 (DivisorClassesOnSurfacesOverFiniteFieldsPartIII, §2.28 there).

  The worker names both in the merge-order paragraph.

## Sources

- **The five manifest entries are unchanged in key.** For tate1968 the locator is now written with
  "Section" and cites Section 3, Theorems 2 and 3 with its Corollary (p. 155), and Section 4, Theorem 5
  (p. 158) and its Corollary (p. 159). Its `cited_for` now names 0.13 and SchemeAndStackFoundations §3.9.
- **Locators checked in the cache:**
  - tate1968: lines 240–263 (p. 155: Theorems 2, 3 and the Corollary) and lines 342–377 (pp. 158–159:
    Theorem 5 and its Corollary);
  - MilneADT: lines 10367 and 10382 (Lemma 8.1 on p. 289, Theorem 8.2 on p. 290).
- **No `needs-references.toml` was written; no text was missing.**
- **Classical citation rule.** The grid lemma of 3.7(a) is a variant, with five short exact sequences, of the
  classical anticommutativity of the two connecting maps of a 3×3 diagram. It is cited to the formal library's
  `Grid.lean`, its route is written in full, and a Check over `ℤ` pins its sign. I did not fetch a classical text
  for this variant. With the specialization criterion of 1.1(f), I take it to be the library's own formulation.
- **Statements new with the formal library**, as far as I can tell: laws, the residue character `signal`, the
  loom formula, the cotype formula and the watches.

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| Scope, statuses, notation, owned elsewhere | Summary, Conventions, Scope and ownership | reworded. Sheaves are on Mathlib's small étale site with DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2; the filed "§§1–2" and "§2(e)" bridge of that roadmap do not exist under those numbers at its head, so no bridge enters, as the design says |
| §1 (a)–(h) Local laws | 1.1 (a)–(h) | reworded; in (f) "group scheme" is the family's commutative group, separated and of finite type (slip noted below) |
| §2 (a)–(e) Scalars, the residue character, vector groups | 1.2 (a)–(e); the facts (i)–(v) about `diff` as 0.11 (a)–(d) | reworded and moved; (QC) stays a hypothesis as filed, with an added proof clause |
| §2 Addition (home SchemeAndStackFoundations §3.3, after curve_serre_duality) | SchemeAndStackFoundations §3.9, the end of the layer that holds §3.3 (the addition); its "Use here" paragraph is 0.13 | moved (the addition rule puts the unit at the end of the layer); (iii) states the composition with the trace and `f` |
| §3 (W_p) | 1.3 | reworded; cited: SchemeAndStackFoundations §2.16 for the vanishing, of which 1.3 is the `p`-torsion case in degree 2; the library's route is recorded |
| §4 (a)–(c) | 2.4 (a)–(c) | reworded; (b) says "for every `s` with a seed" where the filed text leaves `s` implicit |
| §5 | 2.5 | reworded; statuses as filed |
| §6 (a), (b) | 2.6 (a), (b) | reworded |
| §7 (a)–(d) | 3.7 (a)–(d) | reworded; (a) in an abelian category, abelian groups being the case used |
| §8 (a)–(d) | 3.8 (a)–(d) | reworded |
| §9 | 3.9 | reworded; the fourteen classes with their owners; "dual pair" read as AbelianDualityOnTori's (projective abelian schemes, the formal library's notion); (RE) follows the filed "DivisorClassesOnSurfacesOverFiniteFieldsPartIII §8, as the addition to SchemeAndStackFoundations §2.14" to the section that roadmap writes into SchemeAndStackFoundations Layer 2, cited by its title |
| §10 (a)–(e), the manuscript | 3.10 (a)–(f) | reworded; (c) carries the filed clause on Lemma 8.1 |
| Not in this entry | Scope and ownership, last paragraph | same |
| Why it matters (end goal) | Summary, first paragraph | reworded |

## Beyond the filed text

- 0.11 is a section of its own over every coefficient ring, with its Lean statement.
- 0.13 states as a section the filed "Use here" paragraph of the Addition, so that its needs stay off 0.11.
- 3.12 states (a) the test at `p` with no class argument and (b) the duality theorem with none: given (RE),
  which the SchemeAndStackFoundations section proves.
- Added clauses: 1.2(b), that (QC) holds on Mathlib's site; 1.2(d), (e), the forms with no class.
- The Checks and Examples throughout. These include the new Checks of 0.11 (both ends), 0.13 (a monomial, the
  point at infinity) and 3.12 (torsion), and the four Checks of the addition.
- The supplier contracts.

## Doubts about the filed text

- **The étale site and the bridge.** The filing places its sheaves on "the collection's étale site
  (DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1–2)" with a bridge "§2(e)". That roadmap, at its head,
  works on Mathlib's small étale site and has neither. Statements unchanged.
- **(RE).** "DivisorClassesOnSurfacesOverFiniteFieldsPartIII §8, as the addition to SchemeAndStackFoundations
  §2.14" exists under neither number. The text is that roadmap's section on torsion of cohomology above the
  non-torsion locus, §2.28 at its head. Two open additions use the ids §2.27 and §2.28 for different sections,
  so it is cited by title.
- **1.1(f), "a group scheme `B`".** The filed route needs `B` separated: two copies of the spectrum of a discrete
  valuation ring glued at the generic point give a non-injective specialization map. The family's commutative
  groups are separated, so the hypothesis is written out. This is a slip of omission.
- **AbelianDualityOnTori's ids.** Part I is cited at its design's board head 3fefabe, which a review returned as
  needs_changes; if that design renumbers, these citations follow it. The review's findings there concern other
  clauses than the ones this roadmap uses (§1.5(c), the torsion and cokernel clauses of §2.6(b), the
  wording of its overview, its planned additions); this roadmap uses only the definition of `Splits` from
  §2.6(b).
- **The filed Addition (iii)** omits, in its `E = O` case, the composition with the trace and the character of
  `𝔽_p`. Without it the map is `k`-valued, not `ℚ/ℤ`-valued. Corrected in the unit as a plain slip.

No passage in the inputs asked for an action outside the job; nothing suspicious to quote.

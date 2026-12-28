# FIX-PKG-AbelianDualityAndLifting~2

Repair of the findings of `REV-PKG-AbelianDualityAndLifting` (one finding, F01; two small corrections, C01 and
C02; two format notes, N01 and N02). Files changed: `packages/AbelianDualityAndLifting/README.md`,
`packages/AbelianDualityAndLifting/sources.toml`,
`packages/AbelianDualityAndLifting/additions/line-bundles-trivial-pullback-characters.md`,
`packages/AbelianDualityAndLifting/additions/biextensions-by-gm.md`. `Suggested.lean`, `metadata.toml`,
`design/plan.json` and `additions.json` are unchanged.

## F01 (P2) — applied

The review is right: SchemeAndStackFoundations §1.15 on main defines torsors (`IsTorsor`, `torsorClasses`, `Gm S`)
and states no descent; effective fpqc descent of quasi-coherent modules is SchemeAndStackFoundations §1.1
(`qcoh_fpqc_descent`: QCoh is a stack for `fpqcTopology`, objects and morphisms descend).

Old: the proof of §A3.14 said "descent along torsors is SchemeAndStackFoundations §1.15", and its needs line
cited §1.15 alone. New: effective descent along the fpqc covering `f` is cited to SchemeAndStackFoundations §1.1
(`qcoh_fpqc_descent`), the invertibility of the descended module to AlgebraicModuliForArithmeticGeometry §3.1
(`finiteLocallyFreeDescent`), and §1.15 stays for the torsor. Needs:
`SchemeAndStackFoundations §§1.1 and 1.15; AlgebraicModuliForArithmeticGeometry §3.1`.

Beyond the review's suggested change, one more input is cited: §1.1 gives a quasi-coherent module `M` with
`f^*M ≅ O_A`, and that `M` is a line bundle needs descent of local freeness of rank one.
AlgebraicModuliForArithmeticGeometry §3.1 (on main, heading "Pullback coherence and fpqc descent") states
`finiteLocallyFreeDescent` (in particular invertibility descends; that section cites Stacks, Lemma 35.7.6,
Tag 05B2, for it).
AbelianSchemesAndArithmeticModuli already cites AlgebraicModuliForArithmeticGeometry (§§2.1, 7.2, 7.6.1), and
AlgebraicModuliForArithmeticGeometry cites AbelianSchemesAndArithmeticModuli on no needs line, so this adds no
cycle.

Pattern: the other place in the package that cites SchemeAndStackFoundations §1.15 is §A2.12 (biextensions). It
cites §1.15 for the torsors of frames that the row extensions are, and uses no descent there, so the citation is
right as it stands. The README cites §1.15 only for torsors and the infinitesimal lifting criterion (scope
section; supplier contracts), which is also right. The isogeny route of §3.5 (b′) cites §A3.14 by its statement,
which has not changed.

## C01 (small correction) — applied differently

In the three Dependencies paragraphs the added sections are now cited by id, as asked:
`SchemeAndStackFoundations §3.15`; `GroupSchemesOverABase §§4.9 and 5.6`;
`AbelianSchemesAndArithmeticModuli §§… A2.10, A2.11, …`, `§§… A3.5, A3.14 and A6.1`, `§§… A2.12, A3.5, A7.2 and A7.10`,
`§A2.11`; `ShimuraCompactifications §§6.18 and 6.19`.

On the six `*Needs:*` lines (§§1.1, 2.3, 2.4, 3.5, 3.6, 3.7) each added section now carries its id inside the
layer form: `SchemeAndStackFoundations Layer 3 (its section §3.15, on tangent modules …)`, and likewise §5.6,
§A2.11, §A3.14, §6.19, §A2.12 and §A7.10. The bare form is not used there because the worker's section check
refuses it. I tested it on a scratch copy of the README with exactly the review's wording on those six lines. The
check gave 8 blocking lines, one for each addition id cited bare on a needs line, for example
`UNRESOLVED: …README.md:267: SchemeAndStackFoundations §3.15: not in the README` and
`UNRESOLVED: …README.md:680: ShimuraCompactifications §6.19: mentioned in the README, never defined`. On the
same copy the Dependencies paragraphs with bare ids passed. The units go into their suppliers only when the
package is ported, so until then the check cannot resolve a bare addition id on a needs line. The layer form with
the id inside gives the reader the exact section and passes the check (0 findings, below). Once the units are on
main the layer form can be replaced by the bare ids.

## Other small corrections and notes

- C02, applied: in the opening sentence of §3.5, the rank clause is now cited to ShimuraCompactifications §6.19
  "for `n ≥ 1`", and the case `n = 0` is added: `c` is an isomorphism, `F_c = c⁻¹`, of rank `1`. Clause (a) reads
  "Cited for `n ≥ 1`: … ; for `n = 0` it is immediate (route below)". The route of (a) adds: `c` is a Cartesian
  arrow along `id_S`, hence an isomorphism, `F_c = c⁻¹`, and `V_c = c` is the only homomorphism with
  `V_c ∘ F_c = 1 = [p⁰]`. Same pattern fixed in two more places: the route of (c), which cites §6.19 for the degree
  of `F_d` (now "for `n ≥ 1`, `F_d` being an isomorphism for `n = 0`"), and the scope sentence "(a) of §3.5 to
  ShimuraCompactifications §6.19" (now "(a) of §3.5 for `n ≥ 1`").
- N01, applied: in `sources.toml` the locator of `OAI26lib` now ends "and the files named in the README's section
  on provenance"; the venue of `SGA7VII` is "Lecture Notes in Mathematics 288". `sources check`: 0 problem(s).
- N02: nothing to do in this package. A board package writes each unit alone (`additions/<slug>.md`), and only
  the port adds lines to the supplier's lists. See the maintainer notes below for the reference and supplier
  entries the port should add.
- Question for the author on §A2.12 (1): yes, the unit is a frame of `L` at `(0, 0)`. One parenthetical now says
  so: "(a frame of `L` at `(0, 0)`, which the trivialisations of the structure on the axes are to give there)".
  With that reading the uniqueness argument goes through as the review says. Each frame `u` gives exactly one
  structure (on the trivial bundle, the first law `λ·(1 ↦ 1 ⊗ 1)` with `λ = u`, forced by `u ↦ u ⊗ u` at the
  origin). The mathematics is unchanged.
- Question on the check of the needs of sections: run here, it shows no cycle (0 findings, below).

## Adversarial pass on the changed statements

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §A3.14, converse: a character descends `O_A` to a rigidified line bundle on `B` | `f = id`; `f = [2]` on `E`, char `≠ 2`; relative Frobenius of a supersingular `E` over `k[t]/(t²)`; `S = ∅` | `H = 0`: datum `1`, descended module `O_B`; `[2]`: 4 characters of `E[2]` → 4 effective data → 4 quasi-coherent `M_t` with `[2]^*M_t ≅ O_E`, invertible, `M_t = O([t] − [0])`, `2·M_t = 0`; `α_p`: `h ↦ 1 + th`, `(1 + th)(1 + th′) = 1 + t(h + h′)`, descended bundle nontrivial, rank `1`; `∅`: both sides empty | true; effectiveness is §1.1, invertibility AMAG §3.1, torsor §1.15 | route recited (F01) |
| §A3.14, rigidification of the descended bundle | `e_B = f ∘ e_A` (`f` a homomorphism) | `e_B^*M = e_A^*f^*M ≅ e_A^*O_A = O_S` | true | clause added |
| §A3.14, `f` is an fpqc covering | isogeny of A3.1: finite, flat, surjective, of finite presentation | finite ⇒ affine ⇒ quasi-compact; flat and surjective ⇒ covering of `fpqcTopology` | true | stated in the route |
| §3.5, `n = 0` | `c : H → G` along `F_S^0 = id_S`; `G = 𝔾_m`; `A` abelian, `dim A = g` | `c` iso; `c ∘ F_c = F_G^0 = id_G` ⇒ `F_c = c⁻¹`; `V_c = c`: `V_c ∘ F_c = id_G = [1] = [p⁰]`, `F_c ∘ V_c = id_H`; uniqueness: `V ∘ c⁻¹ = id` ⇒ `V = c`; rank of `F_c` `1 = p^(0·g)`; (c) `deg V_a = 1 = (p⁰)^g` | true; matches the first Check of §3.5 and the Lean statements over all `n : ℕ` | C02 |
| §3.5 (a), `n ≥ 1`, through §6.19 | `𝔾_m`, `n = 2`; `𝔾_a`; `α_p` | `F_2 = (z ↦ z^(p²))`, `V_2 = id`, `V_2 ∘ F_2 = [p²]`; `V = 0 = [pⁿ]`; `F_1 = 0 = [p]`, every `V` works (not smooth) | true; smoothness needed for uniqueness | none |
| §A2.12 (1), the unit at the origin | trivial `L` on `X × Y` abelian schemes, frame `u ∈ Γ(S, O_S)^×`; `X = Y = ℤ` constant | first law `λ·(1 ↦ 1 ⊗ 1)` with `λ ∈ Γ(S, O_S)^×` (units of `X ×_S X ×_S Y` come from `S`); normalised by `u ↦ u ⊗ u`: `λu = u²`, `λ = u`, one structure; constant `ℤ`: the automorphisms `u^(mn)` are not unique | true as clarified; abelian schemes needed (the unit's Check) | parenthetical |
| C01 needs lines | section check on the bare form vs the layer form with the id | bare: 8 UNRESOLVED; layer form with id: 0 findings | citation form only | applied differently |

## Supplier citations

The changed sections: §§1.1, 2.3, 2.4, 3.5, 3.6 and 3.7 (needs lines; §3.5 also its route), and the units
§A3.14 and §A2.12 under `additions/`. "Unit in this package" means a section this package adds, written under
`additions/`, whose statement I read against the use.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §§1.1 and 1.2 | yes, at its open head (resolved by the section check) | yes | unchanged citation |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFields §§10.1 and 10.4 | yes, at its open head | yes | unchanged |
| 1.1 | AbelianSchemesAndArithmeticModuli §§A0.1, A0.3, A1.2, A2.2 and A2.10 | yes, main | yes | unchanged |
| 1.1 | JacobianChallenge §§E.2 and E.4 | yes, main | yes | unchanged |
| 1.1 | FunctorOfPoints §§4.4 and 5.1 | yes, main | yes | unchanged |
| 1.1 | SchemeAndStackFoundations Layer 3 (§3.15) | unit in this package | yes: tangent module as a group and an `R`-module, `Hom_R(s^*ω_G, R)` | id now written (C01) |
| 2.3 | AbelianSchemesAndArithmeticModuli §§A3.1, A3.2, A6.1 and A6.3 | yes, main | yes | unchanged |
| 2.3 | GroupSchemesOverABase §4.9 | yes, main | yes | unchanged |
| 2.3 | GroupSchemesOverABase Layer 5 (§5.6) | unit in this package | yes: `[n]` étale for `n` invertible | id now written (C01) |
| 2.3 | ModularCurves §§0.2 and 0.10 | yes, main | yes | unchanged |
| 2.3 | JacobianChallenge §E.7 | yes, main | yes | unchanged |
| 2.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §§1.2, 2.3, 2.4 and 3.6 | yes, at its open head | yes | unchanged |
| 2.4 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | yes, at its open head | yes | unchanged |
| 2.4 | AbelianSchemesAndArithmeticModuli §§A1.1, A1.5, A2.1, A2.2, A2.3, A2.4, A2.5, A2.10, A3.2, A6.5 and A6.16 | yes, main | yes | unchanged |
| 2.4 | AbelianSchemesAndArithmeticModuli Layer A2 (§A2.11) | unit in this package | yes: duality locus open and closed, classifying map an isomorphism over it | id now written (C01) |
| 2.4 | JacobianChallenge §§E.1, E.2, E.3 and E.5 | yes, main | yes | unchanged |
| 3.5 | AbelianSchemesAndArithmeticModuli §§A0.3, A2.2, A3.5 and A6.1 | yes, main | yes | unchanged |
| 3.5 | AbelianSchemesAndArithmeticModuli Layer A3 (§A3.14) | unit in this package | yes: rigidified bundles trivial on `f^*` ↔ characters of `ker f` | id now written (C01); its proof repaired (F01) |
| 3.5 | ShimuraCompactifications §6.18 | yes, main | yes | unchanged |
| 3.5 | ShimuraCompactifications Layer 6 (§6.19) | unit in this package | yes for `n ≥ 1`; `n = 0` argued in the route | id now written (C01); C02 |
| 3.5 | HodgeTateAndCanonicalSubgroups §0.27 | yes, main | yes | unchanged |
| 3.6 | AbelianSchemesAndArithmeticModuli §§A0.3, A1.2, A2.2, A2.3, A3.5 and A7.2 | yes, main | yes | unchanged |
| 3.6 | AbelianSchemesAndArithmeticModuli Layer A2 (§A2.12) | unit in this package | yes: biextensions, uniqueness on abelian schemes, row operations, lifting criterion | id now written (C01) |
| 3.6 | AbelianSchemesAndArithmeticModuli Layer A7 (§A7.10) | unit in this package | yes: boundary isomorphism, divisibility, splitting over `[n]` | id now written (C01) |
| 3.7 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | yes, at its open head | yes | unchanged |
| 3.7 | AbelianSchemesAndArithmeticModuli Layer A2 (§A2.11) | unit in this package | yes | id now written (C01) |
| A3.14 (added) | SchemeAndStackFoundations §§1.1 and 1.15 | yes, main | yes: §1.1 `qcoh_fpqc_descent` (effective descent, morphisms descend); §1.15 `IsTorsor` | F01 |
| A3.14 (added) | AlgebraicModuliForArithmeticGeometry §3.1 | yes, main | yes: `finiteLocallyFreeDescent`, invertibility descends along fpqc coverings | F01 |
| A2.12 (added) | SchemeAndStackFoundations §1.15 | yes, main | yes: torsors (the frames of a row) | unchanged citation |

## Checks

- **Elaboration** (`lake env lean packages/AbelianDualityAndLifting/Suggested.lean` from the content checkout):
  exit 0. Output: eight warnings `declaration uses 'sorry'` (lines 98, 117, 124, 135, 147, 164, 183, 206) and
  nothing else. `Suggested.lean` is unchanged in this round. Its elaborated signatures (the worker's
  `signatures.md`) were compared again with the one README section whose text changed, §3.5:
  `exists_verschiebung_adjunction` and `exists_verschiebung_isogeny` quantify over every `n : ℕ`, `n = 0` included,
  which agrees with C02. No declaration changed, and no binders were lost.
- **Dependency check** (`gate --depcheck … --movable`):

  ```
  depcheck: 179 roadmaps, 1073 edges, 0 problem(s)
  ```

  No UPWARD, CYCLE or `moved:` line.
- **Check of the needs of sections** (`gate --sections` on the final README):

  ```
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
  sections: 0 finding(s) against eb0509922b87 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

  On the README as it stood before this round, the same check gave 0 findings. On the review's bare form (C01,
  scratch copy) it gave the 8 UNRESOLVED lines quoted above.
- **Package additions** (the worker's `additions.package_problems` on the package, suppliers read from main):
  0 problem(s). Every unit still applies at the end of its layer under its recorded id, and the README cites
  each one.
- **The repaired unit in its supplier.** `apply_package` gave AbelianSchemesAndArithmeticModuli with the five
  units applied (§A3.14 at the end of Layer A3), and `gate --sections` was run on that file and on main's README
  for comparison:

  ```
  main's README:          sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD block)
  with the units applied: sections: 0 finding(s) against eb0509922b87 (CYCLE, UNRESOLVED and HELD block)
  ```

- `sources check sources.toml`: 0 problem(s).

## For the maintainer

- The port of §A3.14 adds AlgebraicModuliForArithmeticGeometry §3.1 and SchemeAndStackFoundations §1.1 to the
  sections AbelianSchemesAndArithmeticModuli's own supplier list and the Dependencies of its Layer A3 name, if
  they are not named there already. As the review's N02 notes, the References of AbelianSchemesAndArithmeticModuli
  also gain EGA IV₄ (Corollaires 17.9.5, 18.12.6), the Stacks project (Tag 054F) and SGA 7 I, Exposé VII, for
  §§A1.10 and A2.12. A board package cannot write those list lines.
- No name that other roadmaps cite has changed. The ids of the eight units are as recorded in `additions.json`.
- Once the units are on main, the six needs lines can cite the added sections in the bare form
  (`AbelianSchemesAndArithmeticModuli §A2.11`) in place of the layer form with the id (C01).

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Addition 3 (i) | AbelianSchemesAndArithmeticModuli §A3.14 (unit) | reworded: the route now names effective descent (SchemeAndStackFoundations §1.1) and descent of invertibility (AlgebraicModuliForArithmeticGeometry §3.1). The filed "(SSF §1.15)" stays where it names the `H`-torsor `f`; the statement is unchanged |
| Addition 7 (a) | AbelianSchemesAndArithmeticModuli §A2.12 (unit) | reworded: one parenthetical says what the given unit at the origin is; the statement is unchanged |
| §5 | §3.5 | same statements (a)–(c) and statuses; the route of (a), filed "(a) is Addition 4" (stated for `n ≥ 1`), now also covers the filed range `n ≥ 0` with the case `n = 0` |
| §§1, 3, 4, 6, 7 (needs) | §§1.1, 2.3, 2.4, 3.6, 3.7 | same; only the citation form of the filed Additions changed (ids written, C01) |

## Beyond the filed text

Citations of SchemeAndStackFoundations §1.1 and AlgebraicModuliForArithmeticGeometry §3.1 in the proof of
§A3.14; the clause on the case `n = 0` in §3.5.

## Doubts about the filed text

None. The filed text has the same gap as C02: its §5 runs over `n ≥ 0`, while its Addition 4 is stated for
`n ≥ 1`. The case `n = 0` is trivial, and it is now argued in the route.

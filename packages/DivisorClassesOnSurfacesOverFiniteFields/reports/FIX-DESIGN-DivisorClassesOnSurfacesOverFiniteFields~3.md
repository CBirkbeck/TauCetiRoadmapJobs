# Repair report: FIX-DESIGN-DivisorClassesOnSurfacesOverFiniteFields~3

This round changed three files: `packages/DivisorClassesOnSurfacesOverFiniteFields/design/README.md`,
`design/plan.json` and `sources.toml`. The package is at the design stage, so it has no `Suggested.lean`.
There was nothing to elaborate and no `#check` comparison to run. The review is
REV-DESIGN-DivisorClassesOnSurfacesOverFiniteFields~2; its findings are F01 and F02. Its adversarial
table calls them R01 and R02.

## F01 (P2) — applied

§2.4 (a) old: "cup product into `H^(d+1)(Y, W_nΩ^d_log) ≅ ℤ/pⁿ`". New: a trace
`H^(d+1)(Y, W_nΩ^d_log) → ℤ/pⁿ`, the sum over the connected components and an isomorphism for a connected
`Y`; cup product followed by it pairs perfectly. This is the review's second option, which keeps the
generality. The route reduces to components, a new Check covers `Spec k ⊔ Spec k` (`H¹ = (ℤ/p)²`), and
the plan matches.

## F02 (P2) — applied

The route of §3.5 (a) now cites SchemeAndStackFoundations §0.15 at "Néron–Popescu approximation". §0.15
is added to the Needs line, the Layer 3 Dependencies, the supplier contracts, Scope and the plan. The
same pattern in the same sentence is repaired too: the henselian section now cites §0.14, and the étale
neighbourhoods cite §0.12. No other section names these inputs.

## Small corrections and format notes

C01, C02, C03, C04, N01 and N02 were all applied. None is disputed.

- **C01.** §2.2 now states Gabber's theorem for the case used:
  - `Y` is smooth projective over `𝔽_q`;
  - for all but finitely many `ℓ`, the groups `Hⁱ(Y_k̄, ℤ_ℓ)` are torsion-free for every `i`.

  It is cited as GAB83, the theorem of the note. The published locator is C. R. Acad. Sci. Paris Sér. I
  Math. 297 (1983), no. 3, 179–182, the venue GEI21 gives in its reference [6]. GAB83 is now in the
  References. It is in the manifest with status `waived`, the status the brief records for it. The plan
  updates the statement and locator of 2.2.
- **C02.** §1.3 (b) now covers `(C_ℤ)` as well ("likewise for `(C_ℤ)`"). The module `HZ` is induced, and
  the route says why the projection carries spans onto spans. The Check adds the integral diagonal
  `ℤ_ℓ·(1, 1)`.
- **C03.** In §3.1 the case `d ≥ 4` now reads "after a finite extension, as for `d = 3`" and "descend to
  `k` by §1.3 (c)". The pattern was repaired in §3.5 (b); see the notes for the maintainer.
- **C04.** "`q + 1` rows" moved from the J7 sentence of §9.1 to the J8 sentence.
- **N01.** The process sentences were rewritten:
  - Downstream consumers: "No roadmap takes … as an input", and "MotivesAndAlgebraicCycles, on which this
    roadmap builds, does not cite it".
  - Scope, twice: "which builds on MotivesAndAlgebraicCycles". WeilConjectures and
    PadicDifferentialEquationsAndRigidCohomology both cite MotivesAndAlgebraicCycles on their Needs lines,
    and its README calls WeilConjectures downstream.
- **N02.** The `version_note` of the OAI26CC manifest entry now records the github.com and raw addresses
  of FunctionFieldBSD.lean at commit 25d68c0. It also says that `url` and `sha256` are those of
  TateDivisorsSurface.lean.

## Checks run

Dependency check, after the last edit:

    candidate: DivisorClassesOnSurfacesOverFiniteFields is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
    depcheck: 68 roadmaps, 265 edges, 0 problem(s)

There is no UPWARD line and no CYCLE line. The unedited README gives the same 68 roadmaps and 265 edges
against main at 784cd2c. The review's 55 and 205 were counted against an older main, so the larger counts
come from main, not from this repair. Every section this round cites belongs to a supplier the roadmap
already had.

Section needs check:

    sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Other checks:
- `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere.
- `design.validate_plan`: `[]`. `design_summary` gives "10 layers, 38 targets, 55 tests, 2 gaps (2 for
  suppliers)".
- `gates.manifest_text_problems` on `sources.toml`: `[]`.
- A scratch comparison of each section's Needs line with the plan's prerequisites shows that §3.5 agrees.
  The only differences elsewhere come from the parser: a range in §8.1, and the planned units of §§5.2 and
  10.2, which are named by title.
- SchemeAndStackFoundations §§0.12, 0.14, 0.15, 3.5 and 4.13 have the same headings at the heads of all
  six open pull requests that change that roadmap (#2450, #4629, #5447, #6898, #7182, #7673).
  CrystallineCohomology has no open pull request.

## Supplier citations added in this round

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.5 | SchemeAndStackFoundations §0.15 | yes | yes | `popescu_desingularization`: a regular map of Noetherian rings makes the target a filtered colimit of smooth algebras |
| 3.5 | SchemeAndStackFoundations §0.14 | yes | yes | *henselian_smooth_lifting*: for a henselian pair, maps from a smooth algebra to `R/I` lift to `R` |
| 3.5 | SchemeAndStackFoundations §0.12 | yes | yes | the strict local ring is the strict henselization and is the limit of the affine étale neighbourhoods |
| 3.5 | SchemeAndStackFoundations §3.5 | yes | yes | norm of line bundles along a finite locally free map, with `_baseChange` and `_pullback` |
| 3.5 | SchemeAndStackFoundations §4.13 | yes | yes | `bertini_smoothness`: over an infinite field, a general member of a very ample system is smooth |
| 3.5 | CrystallineCohomology §CR.3.2 | yes | yes | derived base change along `W(k) → W(k′)` for smooth `X` |

## Adversarial pass (changed statements)

| statement | instances | values | result | change |
|---|---|---|---|---|
| 2.4 (a), old | `Spec k ⊔ Spec k`, `d = 0`, `n = 1` | `H¹(Y, ℤ/p) = (ℤ/p)²`, but `ℤ/p` was stated | false | F01 |
| 2.4 (a), new | same | trace `(b₁, b₂) ↦ b₁ + b₂`; pairing `a₁b₁ + a₂b₂` on `(ℤ/p)² × (ℤ/p)²` | perfect | Check |
| 2.4 (a), new | `Spec 𝔽_(q²)` over `𝔽_q` (connected, not geometrically connected) | `H¹(𝔽_(q²), ℤ/p) = Hom(Ẑ, ℤ/p) = ℤ/p` | isomorphism | none |
| 2.4 (a), new | `Y = ∅` | `H^(d+1) = 0`; trace `0 → ℤ/pⁿ` | pairing of zero groups is perfect; `∅` is not connected | none |
| 2.4 (a), new | `ℙ¹`, `n = 1`, `r = 1` | `H²(ℙ¹, ν(1)) = H³_fppf(ℙ¹, μ_p) = H¹(k, H²(ℙ¹_k̄, μ_p)) = H¹(k, ℤ/p) = ℤ/p` | isomorphism | none |
| 1.3 (b), `(C_ℤ)` | `ℙ¹_(𝔽_(q²))` over `𝔽_q` | `HZ = ℤ_ℓ²`, `F(a, b) = (b, a)`; invariants `ℤ_ℓ(1, 1)`; `cl(O(1)) = (1, 1)` | holds over both fields | Check |
| 1.3 (b), `(C_ℤ)` | induced module `M ⊕ M`, `F(a, b) = (φb, a)` | `F(a, b) = (a, b)` iff `a = b` and `φa = a`, so the invariants are `M^φ` by projection | both directions | route |
| 2.2 (Gabber clause) | `ℙ¹`; Enriques surface, `p ≠ 2` | `ℤ_ℓ, 0, ℤ_ℓ`, torsion-free for all `ℓ`; torsion `ℤ/2` only at `ℓ = 2` | holds; "every `ℓ`" would fail | none |
| 3.1, `d ≥ 4` | quadric threefold in `ℙ⁴` | `H²(ℙ⁴) = ℚ_ℓ → H²(Q³) = ℚ_ℓ`; `j = 2 < d − 1 = 3` | isomorphism | C03 |
| 3.5 (b), very ample | line in `ℙ²` | `Y ∩ Y′` is one point, so the base locus is smooth; `H²_crys(Y) = K₀·c₁(O_Y(1))` | holds | none |
| 3.5 (b), ample only | theta divisor `Θ ≅ C^(2)` of a non-hyperelliptic genus-3 Jacobian | `h⁰(O(Θ)) = 1`, so `|O(Θ)| = {Θ}` and there is no pencil | the route does not apply; excluded | hypothesis |
| 3.5 (b), descent | `L̃′ = π^*M` | `[k′:k]⁻¹·Norm(π^*M) = [k′:k]⁻¹·M^(⊗[k′:k]) = M` (§3.5 `_pullback`) | consistent | route |
| 3.5 (b), `dim X = 1` | `Y` a finite set of points | `H²_crys(Y) = 0` | trivially true | none |
| 9.1 rows | J7 (§8.4) and J8 (§8.5) | §8.4 has no rows; §8.5 has `h = q + 1` | rows belong to J8 | C04 |

## Notes for the maintainer

- **§3.5 (b) is narrowed from "ample" to "`O_X(Y)` very ample".** This answers the review's first question
  to the author.
  - MOR19's proof of Corollary 1.5 (arXiv v2, MOR19 lines 330–342) fits `Y` into a pencil in `|O(Y)|` with
    smooth base locus. An ample divisor alone in its linear system has no such pencil. An example is the
    smooth theta divisor of the Jacobian of a non-hyperelliptic genus-3 curve, with `h⁰ = 1`.
  - When `O(Y)` is very ample, Bertini over an infinite field (SchemeAndStackFoundations §4.13) gives the
    second member.
  - Over a finite `k` the second member may exist only over a finite extension `k′`. The route then
    descends: it takes `[k′:k]⁻¹` times the norm of the class found over `k′` (SchemeAndStackFoundations
    §3.5), and uses that crystalline pullback to `k′` is injective (CrystallineCohomology §CR.3.2).
  - Both uses in §3.1 apply (b) to members of very ample systems, so nothing downstream changes.
  - I do not claim that the ample case is false. The route does not reach it, and that case is not used.
- **Second question (§10.5, "every base is good").** Yes. In the filed text (§3, read from
  FunctionFieldBSD.lean), a base already carries the following: a finite field `k`; `X → Spec k`
  smooth, projective and geometrically connected; Krull dimension one. Goodness adds four conditions:
  - `X` integral: smooth and geometrically connected;
  - `X` locally noetherian: finite type over a field;
  - closed points of coheight one: dimension one;
  - finite residue fields: closed points of a curve over a finite field.

  §10.4 proves exactly this ("a base is good iff it is a base in the sense of the Conventions"), so §10.5
  needs no change. The manifest now records the second file's address (N02).
- **GAB83.** The manifest entry has status `waived`, licence class `none` and no `url`. The text was not
  read, and no `needs-references.toml` was written. It records no `resolution` field, because the brief
  gives the settlement without the link to the answer.
- **Names other roadmaps cite.** No roadmap cites this design. No section id, layer id or Lean name
  changed.
- **Ownership.** No construction was added. The new citations are to sections of SchemeAndStackFoundations
  and CrystallineCohomology, both on main and earlier than the placement.

## Beyond the filed text

- §2.4 (a): the trace for disconnected `Y`, and the two-point Check.
- §1.3 (b): the integral form, and its Check.
- §3.5 (b): the very-ample hypothesis, the route over a finite field, and the supplier sections it names
  (SchemeAndStackFoundations §§0.12, 0.14, 0.15, 3.5, 4.13; CrystallineCohomology §CR.3.2).
- The source GAB83.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §9 (surface statement; its route through components and dimensions) | §§1.3, 9.1 | reworded: §1.3 (b) now also states the integral form the route of §1.4 uses; the route of §9.1 assigns the `q + 1` rows to J8, as the filed route does; the statement is unchanged |
| §14 (a) (Tate over finitely generated fields; integral over finite fields) | §3.1, with §3.5 (b) as a route input | reworded: the route of §3.1 for `d ≥ 4` adds the finite extension and the descent; §3.5 is a supporting section beyond the filed text; the statement is unchanged |
| §14 (c) (Brauer finiteness, Artin–Tate) | §2.2, with §2.4 as a route input | same statement; §2.2 cites Gabber's note GAB83; §2.4 (a) is a supporting section beyond the filed text, corrected after F01 |

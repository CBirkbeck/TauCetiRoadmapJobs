# FIX-RT-AbelianDualityAndLiftingPartII~1

This round answers the two red-team passes of round 1, both on head `265e022`:
- RT-AbelianDualityAndLiftingPartII~1a: accepted, with four small corrections (C01–C04) and five format notes
  (N01–N05);
- RT-AbelianDualityAndLiftingPartII~1b: accepted, with six small corrections (C01–C06) and two format notes
  (N01–N02).

Neither review has a finding (no R or F item), so there is no finding section below. The sections that follow are
for the two items disputed. All other corrections and notes are applied; they are listed with old → new under
"Applied corrections and notes".

Files changed:
- `README.md`;
- `Suggested.lean` (two docstrings only; no signature changed).

`metadata.toml`, `sources.toml`, `design/plan.json`, `additions.json` and the units under `additions/` are
unchanged.

## RT-AbelianDualityAndLiftingPartII~1a/N02, RT-AbelianDualityAndLiftingPartII~1b/C03 (small correction) — disputed

Both items ask for the added sections' ids on the *Needs:* lines, in place of "<Supplier> Layer k (its section on
…)". Examples: `SchemeAndStackFoundations §5.14`, `AdicSpacesPartIV §F1.19`.

**Why the form stays.** At the package stage the worker's section check reads this README against content main.
It does not apply this package's units. So an id of a unit not yet merged, written on a *Needs:* line, is a
blocking `UNRESOLVED` line. The routes, the Dependencies paragraphs and the supplier contracts already carry the
exact ids. The *Needs:* lines name the one section by its title, as C03 asks for its reader. Once the units are in
their suppliers, the ids can go on the *Needs:* lines; a/N02 itself says "when the ids are final".

**Evidence.** I ran the brief's section check twice:
- on a scratch copy with the nine descriptions replaced by the ids (§F1.19 twice, §1.35 twice, §§4.27 and 4.28
  twice, §A1.10, §5.14, §RD.3.56);
- on the edited README.

| copy | output |
|---|---|
| probe with ids on the *Needs:* lines | `UNRESOLVED` at the *Needs:* lines of 1.1, 1.2, 1.6, 2.3, 2.4 (three lines) and 3.5 (two ids), e.g. `UNRESOLVED: …:560: SchemeAndStackFoundations §5.14: not in the README`, `…:668: PadicDifferentialEquationsAndRigidCohomology §RD.3.56: not in the README`; `sections: 11 finding(s) against 13880c3ef594` |
| edited README (this round) | `sections: 0 finding(s) against 13880c3ef594` |

The ids are also shared with other open changes (a/N01, b/C06): §4.27 and §5.14 are added by #7915, #9840, #6898 and
#8113. On a *Needs:* line they would read as edges to those other sections once one of those pull requests merges.

## RT-AbelianDualityAndLiftingPartII~1a/N05 (format note) — disputed

The note says the remarks in 3.5(b) ("it follows from 3.8") and 3.5(e) ("(Mod) also follows from 3.9 and 3.5(d)")
point forward, and that no route uses them and no cycle arises. It offers to mark or move them.

They stay as written:
- They are ordinary prose, not on a *Needs:* line. The section check reads no edge from them (0 findings).
- The 3.5(b) sentence is the README's link to `exists_lift_of_separatesTorsionOnFibres_of_isPrincipalIdealRing`. It
  says why the Lean statement carries no named class. The brief asks the README and `Suggested.lean` to agree, so
  that sentence belongs at the README target the theorem states.
- Moving either sentence would rewrite a section that is not wrong, which rule 4a excludes. 3.8 and 3.9 already
  give the converse pointers.

## Applied corrections and notes

- **a/C01** (`Suggested.lean`, docstring of the (H1) theorem). Old: "Proved in the formal library OAI26lib given
  four named classes; it follows from README 3.8." New: "The formal library OAI26lib proves the corresponding
  statement for its own groups and line classes, in universe `0`, given four named classes; for the Tau Ceti
  objects stated here it follows from README 3.8." The other docstrings make no such claim.
- **a/C02 = b/C04** (2.3). The *Needs:* line of 2.3 now ends "…; AlgebraicModuliForArithmeticGeometry §8.4;
  Mathlib `HenselianRing`; …". The Layer 2 Dependencies sentence on 2.3 adds "and
  AlgebraicModuliForArithmeticGeometry §8.4 (tangent spaces of Hilbert spaces)". §8.4 is on main (heading "Hilbert
  spaces of proper subschemes and their tangent spaces"). It states that the tangent space at `[C]` over a field is
  `Hom_(O_(X_K))(I_C, O_C)`, for a separated finitely presented `X → B`, which covers the use in 2.3(c).
- **a/C03** (Downstream consumers). Old: "… the vector extensions with coordinates and universality of 1.2(b),
  (c), the existence 1.2(e), 3.5(d) …". New: "… the additive cocycles, vector extensions with coordinates and
  universality of 1.2(a)–(c) with the Comparison of 1.2, the existence 1.2(e), the henselian surjections of
  2.3(a), 3.5(d) …". This repairs the pattern: CrystalsAndSyntomicWindows at its head (#9840, `aac8f86`) cites
  2.3(a) on its lines 93, 674 and 697, cites 1.2(a)–(c) on lines 93 and 1402, and lists §1.2(a)–(c) with the
  Comparison in its contract for this roadmap.
- **a/C04 = b/C02** (Status of 1.1). New sentence after the route of (iii): "(c), (d), the statements (ii) on weak
  completions and the statements (iii) and (iv) on dagger-finite rings, the last three for every `p ∈ ℕ`, are
  proved in the formal library with no class argument". (v) now also says "with no class argument". I included
  (iv), as b/C02 asks, because its two cases conclude that rings are dagger-finite. The filed status covers "the
  statements of (a) on weak completions and on dagger-finite rings".
- **a/N01 = b/C06** (shared ids). This asks for no edit: the second to merge renumbers. The ids are still the next
  free ones at the newer main `0497947`, read with `roadmaps show`:
  - SchemeAndStackFoundations: last units 1.34, 4.26 and 5.13;
  - AbelianSchemesAndArithmeticModuli: A1.9;
  - AdicSpacesPartIV: F1.18;
  - PadicDifferentialEquationsAndRigidCohomology: RD.3.55.
- **a/N03** (bare section signs). "the bijection of §A4.2", "By §A4.2 (naturality, base change)" (1.2, Comparison)
  and "finite locally free by §A4.4(1)" (1.6) now name AbelianSchemesAndArithmeticModuli. The same pattern was in
  3.7, step (1): "étale locally, §A2.6" now names the roadmap too. I found no other bare sign for another roadmap in
  the layers; the Scope and contract lists stand under the roadmap's name.
- **a/N04** ("merge order"). "It leaves to the named roadmaps, each earlier in the merge order:" → "It leaves to
  the named roadmaps:". "The first part of this pair, before this roadmap in the merge order." → "The first part of
  this pair." Neither line contains "suppl", so the dependency edges are unchanged (`1155 edges` before and after).
- **b/C01** (module docstring). The bullet "README 1.6 and the classes (BC) and (UV) of 1.2" now reads "README 1.6
  and the class (UV) of 1.2".
  - (BC) needs no vector extension. The pinned Tau Ceti has the base-change map for every ring map:
    `cohomologyBaseChange` in `TauCeti/AlgebraicGeometry/Cohomology/FlatBaseChange.lean`, line 176. Its argument
    is a pullback square `H` over an arbitrary `R → R'`, and the map is defined with no flatness. So the reason the
    bullet gave was false for (BC).
  - (BC) is not a headline of the Summary, and the README makes it a case of JacobianChallenge §C.2. So nothing is
    added to the file for it.
- **b/C05** (second Check of 3.8). Old: "`L = O((1 + pn)·0)` has `deg φ_L = (1 + pn)²`". New: "for
  `L = O((1 + pn)·0)` the polarisation `φ_L = [1 + pn]` has degree `d = χ(L) = 1 + pn` (its kernel `E[1 + pn]` has
  rank `(1 + pn)²`)". This is the degree of AbelianSchemesAndArithmeticModuli §A2.5 (kernel of rank `d(s)²`; its
  Check on `O(m·0)` gives `d = m`), which 3.7 and 3.8 use. No other place in the README gives a polarisation's
  degree as a square: 3.7, its `g = 0` Check and 3.8 step (1) use `d`.
- **b/N01** (2.4, Check on the plane cubic). `H¹(L³)` → `H¹(E, L)³`, the direct sum `L^ι` for `ι` of three
  elements.
- **b/N02** (README line 15). The paragraph is rewrapped; no word changed.

## Reviewer b's question on PELModuli §M5.2 at level 1

The question: does 3.7 read the level-1 moduli problem correctly, for every type `D` and at `g = 0`?

**Level 1.** The reading is correct. PELModuli's good set `□` consists of the primes not dividing `d_g` (its
Conventions: `Ẑ^□ = ∏_(ℓ ∉ □) ℤ_ℓ`; good primes do not divide the index of `L_D` in its dual). So at `n = 1`, the
liftability of §M1.5 asks, at each geometric point and each `ℓ ∣ d_g` (invertible on the base), for a symplectic
similitude `L_D ⊗ ℤ_ℓ ≅ T_ℓ`.
- Alternating forms of nonzero determinant over the principal ideal domain `ℤ_ℓ` have a symplectic basis with
  elementary divisors `(ℓ^(a_i), ℓ^(a_i))`, and the discriminant group is `⊕ (ℤ/ℓ^(a_i))²`.
- So such a similitude exists exactly when the `ℓ`-part of `ker λ` is `(⊕ ℤ_ℓ/dᵢ)²`. The multiplier is free at
  level 1, since `(ℤ/1)(1) ≅ μ_1` imposes nothing.
- §M1.5's `PrincipalLevel.ker_polarization` states the direction "liftable ⇒ type".

I did not add this argument to the README: it would need a standard-text citation that I have not read. The
README keeps the reading with its PELModuli citations, as both reviews accepted it.

**`g = 0`.** §M5.2 defines `A_(0,∅,n)` separately, "with `n = 1` giving the base". Step (3) of 3.7 now says so:
"for `g = 0` it is the base `A_(0,∅,1) = Spec ℤ` of PELModuli §M5.2". This agrees with the Check of 3.7
(`g = 0`: `H = Spec R`).

## Adversarial pass

These rows cover the statements and Checks this round changes, and every citation it adds or re-points.

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 3.8, second Check | `E/𝔽_3`, `P = H₀ = O(0)`, `n = 1`; `n = 2` | `L = O(4·0)`: `χ(L) = deg L = 4` (Riemann–Roch, genus 1), `φ_L = [4]`, kernel `E[4]` of rank `16 = 4²`, `gcd(4, 3) = 1`; `n = 2`: `d = 7`, rank `49`, `gcd(7, 3) = 1`. The old value `16` is the isogeny degree, `d²` | `d = 1 + pn` agrees with §A2.5 (`O(m·0)`: `d = m`) and with 3.7's hypothesis `d(s) ≠ 0` in `κ(s)` | reworded |
| 2.4, Check (d) | plane cubic, `L = O(3·0)`, `ι = {0, 1, 2}` | `L^ι = L ⊕ L ⊕ L`, `h¹(E, L) = 0` as `deg L = 3 > 0 = 2g − 2`; so `H¹(E, L)³ = 0`. The misreading `H¹(L^⊗3) = H¹(O(9·0))` is also `0`, so the value stands and only the notation changes | the long exact sequence `H⁰(i^*T_ℙ) → H¹(O) → H¹(L^ι)` matches 2.4(d) | notation |
| 2.3(c) with AlgebraicModuliForArithmeticGeometry §8.4 | `X = P¹_k`, `C` a `k`-point; `C` a line in `P²_k` | `Hom(I_C, O_C) = Hom(I/I², O_C) = H⁰(C, N)`: dimension `1` = `h⁰(T_(P¹)|C)`; for the line, `h⁰(O_C(1)) = 2` (the Checks of §8.4) | §8.4 states the tangent space used, for `X → B` separated and finitely presented, covering `Y_s` projective | *Needs:* and Dependencies |
| 3.7, step (3) at `g = 0` | `G = Spec S`, `λ = id` | `A_(0,∅,1)` is `Spec ℤ[1/1] = Spec ℤ` (§M5.2); the point `Spec S → Spec ℤ` lifts uniquely to `Spec R → Spec ℤ`, giving `H = Spec R` | agrees with the Check `g = 0` | one clause |
| 3.7, step (3) at level 1 (unchanged; question) | `g = 1`, `D = (2)` over `ℤ[1/2]`; `D = (1)` | `ℓ = 2`: the form with divisors `(2, 2)` on `ℤ₂²` has discriminant group `(ℤ/2)²`, the kernel `E[2]` of `2·λ_can`; `D = (1)`: every prime is good, the product `Ẑ^□` is over no prime and the condition is empty, as for principal polarisations | reading holds | none |
| 1.1, Status | the filed status list against (i)–(v) | filed: "(c), (d) and the statements of (a) on weak completions and on dagger-finite rings", and (v), all with no class argument. README now: (c), (d), (ii), (iii), (iv), (v). (i) is left as "complete route", as filed | matches the filed status | sentence added |
| 1.2, Comparison; 1.6 (citation form only) | `A = Spec K`, `n = 0` | `Θ_T : 0 → H¹(A_T, O) = 0`, a bijection; AbelianSchemesAndArithmeticModuli §A4.2 (on main, "The universal vector extension") gives the unique `u` and `h`, natural and compatible with base change; §A4.4 is "The exterior structure of cohomology", item (1) | the cited sections are the ones the bare signs meant | roadmap named |
| `Suggested.lean`, (H1) docstring | universes; class arguments | OAI26lib states `of_separates` for its `AGp (Sp S)` over rings in `Type` (= `Type 0`), given four classes (OAI26lib, InfinitesimalLifting/ModelProof.lean); the theorem here is over `Type u` for `TauCeti.AlgebraicGeometry.AbelianScheme`, with no class | the docstring now says exactly that | docstring |
| `Suggested.lean`, module docstring on (BC) | the statement of 1.2(d) at the pins | needs `IsProjective`, smoothness, `Scheme.Modules.Cohomology` with `cohomologyBaseModule`, `Module.finrank` on fibres, `Module.Flat`, and the base-change map `cohomologyBaseChange` (FlatBaseChange.lean:176, any ring map with a pullback square): all present | (BC) is statable, so "not statable for lack of vector extensions" was false for it; it is not a headline | (BC) dropped from the bullet |
| Downstream consumers, CrystalsAndSyntomicWindows | its README at #9840 `aac8f86` | lines 93, 674 and 697 cite §2.3(a); lines 93 and 1402 cite §§1.2(a)–(c); its contract lists §1.2(a)–(c) with the Comparison of §1.2 | the entry now lists each | entry extended |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | AlgebraicModuliForArithmeticGeometry §8.4 | yes, main `13880c3` | yes | tangent space `Hom(I_C, O_C)` at a point over a field; separated finitely presented morphism |
| 1.2 | AbelianSchemesAndArithmeticModuli §A4.2 | yes, main | yes | unique `u` and homomorphism of extensions; `Hom(ω_(A^∨), F) ≅ Ext¹(A, V(F))`, natural and base-change compatible |
| 1.6 | AbelianSchemesAndArithmeticModuli §A4.4 | yes, main | yes | (1) local freeness and base change of `R^iπ_*O_A` |
| 3.7 | AbelianSchemesAndArithmeticModuli §A2.6 | yes, main | yes | a polarisation is `φ_L` étale locally (representatives) |
| 3.7 | PELModuli §M5.2 | yes, main | yes | `A_(0,∅,n)` over `ℤ[1/n]`, the base for `n = 1` |

No other *Needs:* line changed. The supplier citations of the untouched sections were checked by both reviews at
their current text.

## Checks

**Elaboration.** `lake env lean packages/AbelianDualityAndLiftingPartII/Suggested.lean`, run from the content
checkout, exits with 0. Its only output is three `sorry` warnings (lines 108, 122 and 142). No `TauCeti.*` object
file was missing.

**Binder check.** I put `#check @…` for all seven declarations in one scratch copy and elaborated it once.
- Each elaborated type is the one in `signatures.md`; only the line numbers moved, because of the longer
  docstring.
- `IsNoetherianRing R`, `0 < p`, the `HenselianRing` instances and the freeness hypothesis over `M : Type u` are
  present where the README puts them.
- Nothing changed.

**Dependency check** (the brief's command):

```text
depcheck: 168 roadmaps, 1155 edges, 0 problem(s)
```

**Section check** (the brief's command):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); AbelianDualityAndLifting (#9810 at 323d26a); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
sections: 0 finding(s) against 13880c3ef594 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Citations.** `roadmaps resolve` lists only two citations, `SchemeAndStackFoundations §1.35` and
`PadicDifferentialEquationsAndRigidCohomology §RD.3.56`. Both are this package's own units. `AlgebraicModuliForArithmeticGeometry §8.4` resolves, and no Lean name is listed.

## For the maintainer

- No section id of this roadmap and no Lean name changed. Consumers need no update.
- AbelianDualityAndLifting (#9810) is now at head `323d26a`. The section check reads this roadmap's Part I citations
  there with 0 findings.
- The id collisions of the units are unchanged from last round (a/N01, b/C06); the second to merge renumbers. If
  #9810 merges first, this package's AbelianSchemesAndArithmeticModuli unit becomes §A1.11 at the port.
- The `*Needs:*` lines keep naming the units by layer and title (the dispute above). They can carry the exact ids
  once the units are in their suppliers.
- No untrusted text in the reviews or the sibling files asked for anything outside this job.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §1, Status | Status of 1.1 | reworded: the filed "proved in the collection's Lean development, no class argument" for (c), (d) and the statements of (a) on weak completions and on dagger-finite rings is now on the Status line, as (ii)–(iv); (v) as filed |
| §3, Addition 3 (a) (tangent space of the Hilbert scheme) | 2.3(c), cited as AlgebraicModuliForArithmeticGeometry §8.4, now also on the *Needs:* line of 2.3 and in the Layer 2 Dependencies | cited: AlgebraicModuliForArithmeticGeometry §8.4 (as before); it states the tangent space as `Hom(I_C, O_C)`, which is `H⁰(N)` of the filed clause |
| §5 (b), (H1) | 3.5(b); the docstring of `exists_lift_of_separatesTorsionOnFibres_of_isPrincipalIdealRing` | same statement; the docstring now gives the filed status ("proved … given the four classes") for the library's own objects, and says the Tau Ceti form follows from 3.8 |
| §2 (d), (BC) | 1.2(d) | same; only the module docstring of `Suggested.lean` stops calling it not statable |

No other filed section was touched.

## Beyond the filed text

- 3.7 (not filed) gains one clause: the stack at `g = 0` is the base of PELModuli §M5.2.
- The consumer entry for CrystalsAndSyntomicWindows now lists 1.2(a), the Comparison of 1.2 and 2.3(a).

## Doubts about the filed text

None new.

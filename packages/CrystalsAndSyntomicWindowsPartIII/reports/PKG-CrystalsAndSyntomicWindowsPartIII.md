# PKG-CrystalsAndSyntomicWindowsPartIII

Package of the accepted design (REV-DESIGN~2 accepted, 0 findings; two small corrections C01, C02 and one
format note N01, all settled below). Delivered: `packages/CrystalsAndSyntomicWindowsPartIII/README.md`,
`Suggested.lean`, `metadata.toml` (`topic = "math.AG"`, `core = true`), `sources.toml` (Stacks `cited_for`
extended to AdicSpacesPartIV §F1.19), `additions.json` and one supplier unit,
`additions/weakly-complete-cech-comparison.md` (AdicSpacesPartIV §F1.19). `design/plan.json` is unchanged:
its one `gaps` entry is realised as that unit.

## Headline theorems

| headline | README | status at the pins |
| --- | --- | --- |
| Weak universality of a universal vector extension over a dagger-finite base, on test rings | 1.1 | not statable: universal vector extensions in cocycle form (AbelianDualityAndLiftingPartII §1.2(c)) and the projective abelian schemes of that family's conventions are absent from Mathlib and Tau Ceti; named in the module docstring |
| Weak universality over every base ring | 1.5 | not statable, same carriers missing; named in the docstring |
| Points near zero: for `a² = 0`, the points trivial modulo `a` are exactly the tiny points, and `tiny_a(v) = tiny_a(w) ⇔ a·v = a·w` | 2.2(c) | stated: `TangentBasis.isTrivialMod_iff_exists_tiny`, `TangentBasis.tiny_eq_tiny_iff` |
| The weak logarithm: existence (p prime, arc-liftable `G`, test ring, `x` trivial modulo `p`), uniqueness over test rings, additivity, naturality | 4.4(f) | stated: `TangentBasis.exists_isWeakLog`, `TangentBasis.IsWeakLog.unique`, `TangentBasis.IsWeakLog.mul`, `TangentBasis.IsWeakLog.map` |

Carriers of the Lean file, all with real bodies: commutative group objects of Mathlib's `Over (Spec K)`
(`GrpObj`, `IsCommMonObj`, the cartesian monoidal structure of `Over` and Mathlib's `Hom.commGroup`, as in
the AbelianDualityAndLifting package); `Points`, `Points.map` (composition with `Spec φ`); `dualMap`,
`scaleEps`, `evalEps` (the ring maps `φ[ε]`, `ε ↦ rε`, `ev_a`, through `DualNumber.lift`); the structure
`TangentBasis` (a tangent basis given by its inverse `jet`, with seven fields: additive, injective, onto
the kernel of `TrivSqZeroExt.fstHom`, natural, linear for `ε ↦ rε`); `TangentBasis.tiny`, `IsTrivialMod`,
`IsWeaklyComplete`, `IsTestRing`, `IsArcLiftable`, `TangentBasis.IsWeakLog`. No `sorry`'d data, no
`set_option`, no helper lemma (the proof that `(p^(m+1))² = 0` from `p^(2m+2) = 0` is inline in the
definition of `IsWeakLog`).

**Elaboration.** `lake env lean packages/CrystalsAndSyntomicWindowsPartIII/Suggested.lean` from the
content checkout: no errors; exactly **6** warnings, all `declaration uses 'sorry'` (lines 140, 150, 199,
208, 217, 226: the six theorems). No other message. Imports were taken from `#min_imports`
(`Mathlib.Algebra.DualNumber`, `Mathlib.AlgebraicGeometry.Pullbacks`,
`Mathlib.CategoryTheory.Monoidal.Cartesian.Grp`); its fourth suggestion,
`Mathlib.Combinatorics.Quiver.ReflQuiver`, was removed after the file elaborated without it, and its
`Std.Internal.Order.Automation` line (another package) was never used. Header: `module`, `public import`
lines, `@[expose] public section`, as the module-system files on main.

**`#check @name` pass.** A scratch copy of the file with `#check @` for all 19 declarations was
elaborated once. Every theorem carries its binders in its own signature (`[GrpObj G] [IsCommMonObj G]`,
`[CommRing R] [Algebra K R]`, `p.Prime`, `IsArcLiftable G p`, `IsTestRing p R`, `IsTrivialMod x ↑p`); no
section `variable` is used, so nothing silently disappears. The elaborated types match the README
statements; nothing changed after the pass.

## What the README could not support

- **Jouanolou's device** (1.1(a), and the route of CrystalsAndSyntomicWindows §1.2(i)). The filed text
  places it as TransferToTheTorus's Addition (4)(ii) at SchemeAndStackFoundations §4.1; TransferToTheTorus
  has a triaged target only (its triage records the addition as whole, source Jouanolou, LNM 341, Lemme
  1.5) and is not in the merge order; no roadmap on main, no open pull request and neither pinned library
  states it (searched: `roadmaps grep -i jouanolou`, Mathlib, Tau Ceti). The README keeps the filed
  citation, "SchemeAndStackFoundations Layer 4 (its section on Jouanolou's device, which TransferToTheTorus
  adds)", which resolves as a layer of a roadmap on main. Writing it here would make a second adder of a
  statement the filer assigns to TransferToTheTorus, and CrystalsAndSyntomicWindows (earlier in the merge
  order) cites the same planned section.
- **The family's suppliers are board designs, not readable roadmaps.** AbelianDualityAndLifting,
  AbelianDualityAndLiftingPartII, CrystalsAndSyntomicWindows and CrystalsAndSyntomicWindowsPartII have
  accepted designs on the board and are in the merge order before this roadmap, but none is on content main
  or in an open roadmap pull request. Their citations stay in the bare form on the *Needs:* lines and in
  the Dependencies paragraphs (C01 below). Every cited clause was re-read in the accepted designs
  (`packages/<Name>/design/README.md` on board main): ADL I §1.1 (groups over a base as `GrpObj`
  with `IsCommMonObj` in `Over S`, separated and of finite type; tangent modules); ADL II §1.1(a)(i)–(v),
  (b), (c), (d), §1.2(b), (c), §3.5(e) and its Addition 5 to AdicSpacesPartIV; CSW I §§1.1(e), 1.1(f)(i),
  1.2(d), (h), (i), 1.6, 2.3(a), (e), (f), (g); CSW II §1.1(c)–(e) (for a commutative group over any
  scheme `S`). All exist with these ids and state what is used.
- **The section that AbelianDualityAndLiftingPartII adds to AdicSpacesPartIV Layer F1** (weak completeness
  relative to a subring, its Addition 5) is planned in that accepted design and not yet written (that
  roadmap is not packaged). 3.3(c) cites it as the design did, by layer and title. The new unit §F1.19
  does not cite it, because a reference from AdicSpacesPartIV to a section not on main would dangle; the
  unit argues the facts on dagger rings it needs from §F1.5 and Tau Ceti (see Supplier addition). The
  filed citation of that Addition 5 (clauses (a), (b)) is carried in this README's contract for §F1.19.

## Notions moved down from later roadmaps

None.

## Duplication sweep

By object, against main, the 550 open roadmap pull requests (`roadmaps grep`: "weak logarithm", "tiny
point", "first-order part", "arc-liftable", "weakly complete Čech", "dagger-finite", "weak universality",
"H¹-surjective"; only unrelated "first-order part" hits in PDE and model-theory roadmaps, and
"dagger-finite" only inside tag names of AdicSpacesPartIV such as *dagger-finite-extension*), the board's
family designs and the pinned libraries.

- **Removed:** the inline argument in the route of 4.4(c) that a `ℤ`-linear derivation extends to the
  dagger ring; CrystalsAndSyntomicWindows §1.6 states that extension, with uniqueness, for weak
  completions relative to a subring, and is now cited (this settles C02).
- **Removed from the README into the supplier unit:** the full statement, route and Checks of the Čech
  comparison, now AdicSpacesPartIV §F1.19 (the README keeps a summary under its contract).
- **Kept, with the reason:** 2.2(a) is the case of two surjections of NeronModelsAndSemistableAbelianVarietiesPartII
  §1.1 (Ferrand squares). That section states the pushout and its universal property for a square; it does
  not state the criterion `R ≅ A ×_(C₀) B` for two surjections with `ker f ∩ ker g = 0`, nor the points
  form, nor the complements (groups over a base map, the joint quotient). 2.2(a) is a filed statement and
  its T1 route reduces it to §1.1. 2.2(c) and (e) for affine groups are Tau Ceti's
  `TauCeti.HopfAlgebra.congruenceQuotientEquiv`, `TauCeti.HopfAlgebra.congruenceCotangentHom`, and 2.2(d)(ii)
  for affine groups is `TauCeti.HopfAlgebra.pow_pow_mem_congruenceSubgroup_pow_succ`; the roadmap's groups
  are not affine (abelian schemes, universal vector extensions), so these stay and cite the affine case.
- **Checked, not duplicates:** CrystalsAndSyntomicWindows §1.2(c) "Interpolation" (a test ring `S` with a
  map `δ : S → A[ε]`) is another statement than 4.4(e) (interpolation of points on an arc), said so in Scope;
  AbelianDualityAndLiftingPartII §1.6 (a universal vector extension exists iff `H¹(A, O_A)` is free) is
  another statement than 3.6 (coordinates exist iff the tangent module at the identity is free). The Lean
  definitions `IsWeaklyComplete`, `IsTestRing` write out notions AbelianDualityAndLiftingPartII owns; that
  roadmap has no Lean file and no roadmap module may be imported, and the names are in this roadmap's
  namespace.

## Supplier addition

One record in `additions.json`: `weakly-complete-cech-comparison`, supplier AdicSpacesPartIV, layer "Layer
F1: dagger geometry and overconvergent de Rham complexes", id **F1.19**, title "algebraic and weakly
complete Čech cochains on projective schemes over dagger-finite rings". The id is the only one
`additions.accepted_ids` returns for that layer on main (after `### F1.18`); `roadmaps grep 'F1\.19'` finds
no citation anywhere. `additions.package_problems` returns `[]`; `additions.apply_package` places the unit
after F1.18 and before the layer's `### Examples` with no problem, and the section check of the composed
AdicSpacesPartIV README returns `sections: 0 finding(s)`.

The unit is written in the supplier's style (lower-case heading, a bold label with an italic tag
*weakly-complete-cech-comparison*, a *Needs:* line, Checks) and generality (every natural number `p`,
every dagger-finite `R`, every closed subscheme of `Spec R × ℙ^ι`, every quasi-coherent `F`). It defines
in its setting what it uses (linear growth, sums, weak completeness at `p`, the dagger ring `A†`, distinguished
from the dagger algebras of the layer, dagger-finite rings, local functions, chart 1-cocycles), states the
filed clauses (i) and (iii), records the filed (ii) as Tau Ceti's, and rests its route only on §F1.5
(*weak-completion*, *weak-completion-presentation*), Mathlib, Tau Ceti and Stacks Tag 01Q3 (5), a locator
this README gives and AdicSpacesPartIV's references already list under [Stacks]. No Lean declaration is
added: the statement needs weak completions of arbitrary rings and Čech complexes with dagger rings, not
statable without heavy definitions, and the layer's neighbouring units F1.17 and F1.18 carry none either.
The filed status (T2, the route an outline of the collection's) and the OAI26lib locators are carried in
this README's contract for §F1.19, since the supplier's references do not list OAI26lib.

**Two adders of one layer.** AbelianDualityAndLiftingPartII plans its Addition 5 for the same layer
(design accepted, not packaged); the second to merge renumbers its addition and its citations.

## Review notes applied

- **C01 (sign the family citations): applied differently.** A scratch copy with one *Needs:* line signed
  (`AbelianDualityAndLifting §1.1; AbelianDualityAndLiftingPartII §1.1`) gives 13 `UNRESOLVED: … no roadmap
  has that name` (the whole name set becomes unknown, so its bare ids are refused too). The four suppliers
  are not on content main or in an open pull request, so the bare form (name before every id, on one line
  with it) stays on *Needs:* lines and in Dependencies; the prose, the Conventions and the contracts keep
  the signs. As the review itself found, no edge is lost (the clone test of the last fix round gave 95 = 95
  edges); the signs go back once a supplier is readable.
- **C02 (CrystalsAndSyntomicWindows §1.6 in 4.4(c)): applied.** §1.6 is now the route's input (the inline
  argument removed), and is listed on the *Needs:* line of 4.4, in the Layer 4 Dependencies, in the
  Conventions list of family sections, in Scope and in the contract. CrystalsAndSyntomicWindows §1.2(a),
  used only by the removed argument, is no longer cited.
- **N01: applied.** "The steps, in the library's order" now reads "The steps, in the order their
  dependencies force".

## Adversarial pass

On every statement written or changed here (Lean definitions and theorems, the new Conventions bullet, the
changed route of 4.4(c), the two new Checks, the supplier unit), and on the citations that changed.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions: Layer 2 and 4.4(a)–(c), (e), (f), (g)(i)–(ii), 4.7 hold for every commutative group object | 2.2(a) for an arbitrary scheme with `ℤ/6 → ℤ/2, ℤ/3`; the local-ring step; 2.2(f)'s `dlog` | kernels `(2) ∩ (3) = 0`, `C₀ = 0`, so `X(ℤ/6) = X(ℤ/2) × X(ℤ/3)` for every scheme, no separatedness used; local step needs only an affine open around the closed point; `dlog_δ(x) = G(e_δ)(x) − G(c)(x)` is a difference of two homomorphisms for any group object | claim true | bullet added, with the `dlog` clause |
| `Points.map`, `IsTrivialMod` | `𝔾_m` over `ℤ/4`, `x = 3`, `a = 2` and `a = 0` | every `φ` with `φ(2) = 0` factors through `𝔽₂`, `3 ↦ 1`: trivial; `a = 0`, `φ = id`: `3 ≠ 1`, not trivial modulo `0` | as README 2.2(c) | none |
| `TangentBasis` (seven fields) | `𝔾_a` with `jet v = vε`; `𝔾_m` with `jet v = 1 + vε`; wrong model `jet v = 2vε` | `(1+vε)(1+wε) = 1+(v+w)ε`; `ε ↦ rε` sends `1+vε` to `1+rvε`; for `2vε`: over `ℤ` the point `1+ε` (resp. `ε`) is not hit, over `ℤ/2` `jet 1 = jet 0` | the fields exclude the rescaled model | none |
| `dualMap`, `scaleEps`, `evalEps` | `ℤ → ℤ/4` on `5 + 7ε`; `scaleEps r` on `x + yε`; `evalEps 2` on `1 + ε` over `ℤ/4` | `1 + 3ε`; `x + ryε` (`inl y · inr r = inr (yr)`); `1 + 2 = 3` | as the docstrings | none |
| `TangentBasis.isTrivialMod_iff_exists_tiny` | `𝔾_m` over `ℤ/4`, `a = 2`; `a = 0`; `ℤ/8`, `a = 2` | trivial mod 2 = `{1, 3}` = `{1 + 2v}`; trivial mod 0 = `{1}` = `{tiny_0(v)}`; `ℤ/8`: `a·a = 4 ≠ 0`, excluded by `ha`, and there units ≡ 1 mod 2 have exponent 2 while `2·ℤ/8` has an element of order 4 | true both directions; hypothesis needed | none |
| `TangentBasis.tiny_eq_tiny_iff` | `𝔾_m` over `ℤ/4`, all `v, w ∈ ℤ/4` | `tiny_2 = {0:1, 1:3, 2:1, 3:3}`; `tiny_2(v) = tiny_2(w) ⇔ 2v = 2w` holds for all 16 pairs | true | none |
| `IsWeaklyComplete` | `p = 0`; `p = 1`; `ℤ` at `2`; `ℤ/4` at `2` | `0ⁿA = 0` for `n ≥ 1`, sum `x₀`; `⋂ 1ⁿA = A` forces `A = 0`; `Σ 4ⁿ = −1/3 ∉ ℤ` (sequence `aⁿ`, `a = 2`); `2² = 0` in `ℤ/4`, every sum finite | matches ADL II §1.1(a) and its Checks | none |
| `IsTestRing` (regularity clause) | `ℤ/4` at `2`; `𝔾_m`, `x = 1` | weakly complete, `2 ≠ 0`, `2·2 = 0`; both `v = 0` and `v = 2` satisfy `1 = 1 + 2^(m+1)·v` in `ℤ/4` for `m = 0..4` | regularity needed for uniqueness | new Check in 4.7 |
| `IsArcLiftable` | `𝔾_m`, `ℤ_p → 𝔽_p` and `ℤ_p → ℤ/p²` | kernels `pℤ_p`; units lift (`1 + pℤ_p` maps onto) | consistent with README 4.4(d) | none |
| `TangentBasis.IsWeakLog`, normalisation | `𝔾_m` over `ℤ_3`, `x = 4`, `m = 0..3`; candidate `3v` | `4³ ≡ 1 (9)`, `4⁹ ≡ 28 (81)`, `4²⁷ ≡ 568 (729)`, `4⁸¹ ≡ 3889 (6561)`: `v ≡ 0, 3, 21, 48`; 3-adic `log 4 ≡ 48 (81)`; `3v`: `1 + 81 ≡ 1 ≠ 28 (81)` | definition fixes `v`, agrees with `log` | new depth in the 4.4 Check |
| `TangentBasis.exists_isWeakLog` | `p = 2`, `𝔾_m(ℤ₂)`, `x = −1`; `R = 𝔽_p`; `p = 3`, `x = 4` | `(−1)^(2^(m+1)) = 1 = tiny(0)`; trivial mod `p = 0` gives `x = 1`, `v = 0`; `v = log 4` | true, `p = 2` included | none |
| `TangentBasis.IsWeakLog.unique` | `ℤ_3`, `x = 4`; `ℤ/4` at `2`; `p = 0`; `p = 1` | `v` fixed mod `3^(m+1)` for all `m`; two logs over the non-test `ℤ/4`; `0 ∣ v` forces `v = 0`; a test ring at `1` is `0` | true; test-ring hypothesis needed | none |
| `TangentBasis.IsWeakLog.mul` | `ℤ_3`, `x = y = 4` (`x·y = 16`) | `v(16) ≡ 0, 6, 15, 15` and `2·v(4) ≡ 0, 6, 15, 15` mod `3, 9, 27, 81` | additive | none |
| `TangentBasis.IsWeakLog.map` | `φ : ℤ_3 → ℤ/9`, `x = 4` | `φ(log 4) = 3`; `4³ ≡ 1 (9) = 1 + 3·3`; order of `4` mod `9` is `3`, so all `m ≥ 1` give `1 = 1 + 3^(m+1)·3` in `ℤ/9` | natural | none |
| 4.4(c), route through CrystalsAndSyntomicWindows §1.6 | `R = ℤ_p`, `d/dX` on `ℤ_p[X]`; `p = 2`, `z = X³` | `C = ℤ·1`, `d(C) = 0`; `δ(Σ pᵐXᵐ) = p/(1 − pX)²`; `δ∘ι = 0`; `p·L(3X²) = 2·(3·4/3) = 8 = z(2) − z(0)` | §1.6 covers the use | route shortened |
| 1.1(c), citations of §F1.19 (i), (ii) | the four applications | on `X` closed in `Spec R × ℙ^ι` (i); on affine `Spec Alg` (ii); on `Spec(Alg†)`, closed in `Spec(Alg†) × ℙ^ι` as the graph of a map to the separated `ℙ^ι`, `Alg†` dagger-finite (i) and (ii) | each hypothesis covered | citation form only |
| Unit setting: `A†` for `A` finitely generated is Tau Ceti's weak completion over `ℤ` at `p` | `A = ℤ`; degree growth vs linear growth | `ℤ† = ℤ_p` (`s = {1}`), and `weakCompletion_self_eq_top` gives the completion `ℤ_p`; degree `≤ c(n+1)` monomials are products of `≤ n+1` monomials of degree `≤ c`, and conversely products of `≤ n+1` elements of degree `≤ D` have degree `≤ D(n+1)` | identification true | none |
| Unit route: `B† = (B ⊗ ℤ_p)†` for `p` prime | `B = ℤ[t]` | `Σ pʲ yⱼ`, `deg yⱼ ≤ c(j+1)` over `ℤ_p`, expanded by digits, gives `xₙ` of degree `≤ c(n+1)` over `ℤ` | true | none |
| Unit route: `B† = A† ⊗_A B` for a surjection with `A†` noetherian | `A = ℤ[t] → ℤ`, `t ↦ 0`, `p` prime | `A† = ℤ_p⟨t⟩†`, `A†/tA† = ℤ_p = ℤ†` | true | none |
| Unit route: `A → A†` flat | `A = ℤ`, `ℤ/p` | `ℤ → ℤ_p` torsion-free over a PID; `ℤ/p → ℤ/p` identity | true | none |
| Unit (iii) and (i) | one chart; `ℙ¹_R`, `F = O`; `p = 0`; `p = 1` | `R′ = R′†`; kernel of `R[t]† × R[t⁻¹]† → R[t, t⁻¹]†` is `R`, cokernel `0` by the exponent projectors; at `p = 0` `A† = A`; at `p = 1` every `A† = 0`, `R = 0`, `X = ∅` | Checks true | `p = 1` Check added |
| Comparison inequality of 4.4 (unchanged, re-run) | odd `p ∈ {3, 5, 7}`, `2 ≤ n < 60`, `0 ≤ m < 8` | `n(m+2) − ord_p(n) ≥ 2m+2`: no failure | true | none |

## Dependency check

```text
depcheck: 179 roadmaps, 1072 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

## Section check

```text
sections: 0 finding(s) against e04de636b03f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The new section is cited on *Needs:* lines and in Dependencies by layer and title ("AdicSpacesPartIV Layer
F1 (its section on algebraic and weakly complete Čech cochains on projective schemes over dagger-finite
rings)"), since the check reads AdicSpacesPartIV on main without the unit; `AdicSpacesPartIV §F1.19` stands
in the route of 1.1(c), in Scope, in the contracts and in References.

Further scans of the worker's gates, read-only: identifiers the README presents as this roadmap's but
`Suggested.lean` lacks: none (one bare `tiny_d` in a route was reworded); process residue, private paths,
LaTeX, pull-request numbers, TeX residue, long fences: none in the README or the unit; never-cite names:
none; `Suggested.lean` text hits (`set_option`, sorry'd data, sorry'd examples, residue, hygiene): none;
imports: none refused. Library names cited by the README were checked at the pins with a `#check` file
(Mathlib and the olean-backed Tau Ceti modules) and, for the Tau Ceti modules without object files
(`RingTheory/Dagger/WeakCompletion/{Presentation, Quotient, FaithfullyFlat}`,
`Algebra/AlgebraicGroup/CongruenceSubgroup/{Basic, Quotient, ProP}`), in the pinned source with their
namespaces; all exist as written.

Ownership against open pull requests was checked with `roadmaps grep` over the 550 open heads; the overlap
report lists no pull request that changes this roadmap and no id it cites that a pull request drops.

## Sources

No new source. The manuscript OAI26TCD and the formal library OAI26lib are the texts the roadmap was
written from; Stacks is the one standard reference (Tag 01Q3, for the route of §F1.19). Statements new with
the OpenAI collection, as far as this lane can tell: weak universality on test rings (1.1) with probes,
transitions and H¹-surjectivity; the Čech comparison §F1.19 over dagger-finite rings at every `p`; tiny
points, first-order parts and the congruence for the logarithmic derivative for groups with a tangent basis
(2.2(b)–(f), whose affine case Tau Ceti has); coordinates of universal vector extensions (3.3); arcs,
interpolation and the weak logarithm (4.4). Written here: 1.5, 3.6, 4.7 and the Comparison of 4.4. The
classical inputs are cited through their owners (Ferrand pushouts, NeronModelsAndSemistableAbelianVarietiesPartII
§1.1; spreading out and fibre loci, SchemeAndStackFoundations §§0.8–0.9 with their Stacks and EGA locators;
the formal logarithm, HeightsRationalPointsAndObstructions §1.16). No text was fetched, so
`needs-references.toml` was not written.

No suspicious instruction was met in any file read.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Scope, statuses, Owned elsewhere, Notation and conventions | Summary, Conventions, Scope and ownership, Exact supplier contracts | reworded |
| §1 Weak universality, steps (a)–(g), Check | 1.1, its Checks; 1.5 beside it | same (the steps' order now said to be forced by the dependencies) |
| §1 Needs: Addition at AdicSpacesPartIV §F1.8 | AdicSpacesPartIV §F1.19, the unit appended at the end of Layer F1 (the filed "at §F1.8" is the home it belongs with; units go at the end of the layer) | same statements (i), (iii); (ii) recorded as Tau Ceti's, as filed; its route rests on AdicSpacesPartIV §F1.5 and Tau Ceti instead of citing the AbelianDualityAndLiftingPartII addition (not on main), whose clauses (a), (b) the README's contract for §F1.19 names; status (T2) carried in that contract |
| §2 (a)–(f), Check | 2.2(a)–(f), its Checks | same |
| §3 (a)–(d) | 3.3(a)–(d); 3.6 beside it | same |
| §4 (a)–(g), Known/Comparison, Manuscript contact, Check | 4.4(a)–(g), Comparison, Manuscript contact, Checks; 4.7 beside it | same; the route of (c) cites CrystalsAndSyntomicWindows §1.6 for the extension of `d/dX` (the filed inline argument is that section's statement), and the filed need "Part I §2(a)", used only by that argument, is no longer listed |
| Not in this entry | Scope and ownership | same |

## Beyond the filed text

- The Lean acceptance test and its carriers (above), with the README sentences naming its declarations.
- The Conventions bullet on the generality of Layer 2 and the weak logarithm (any commutative group object
  of `Over (Spec K)`).
- Two Checks: the `m = 2` level of the `𝔾_m(ℤ_3)` example (`4²⁷ ≡ 568 = 1 + 27·21` modulo `729`), and the
  regularity negative control over `ℤ/4` at `2` in 4.7; and the `p = 1` Check of §F1.19.
- In §F1.19: the identification of `A†` with Tau Ceti's weak completion for finitely generated `A`, the
  facts on dagger rings argued in its route with §F1.5 and Tau Ceti, and the comparison remarks on
  *dagger-analytification* and *weak-formal-scheme* (a).
- From the design, unchanged: 1.5, 3.6, 4.7, the spreading-out inputs, the Stacks locator.

## Doubts about the filed text

None.

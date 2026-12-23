# PKG-RankTestsAndBlockApproximationPartII

Package of the accepted design of RankTestsAndBlockApproximationPartII: `packages/RankTestsAndBlockApproximationPartII/README.md` (900 lines), `Suggested.lean` (532 lines), `metadata.toml` (`topic = "math.RA"`, `core = true`, as Part I), `sources.toml` (two entries, `cited_for` brought up to date), two supplier additions (`additions.json`, `additions/`). `design/plan.json` is unchanged. The layer and section ids of the design are kept as they are: TwistedBundlesAndHermitianPencilsPartIV (accepted design) cites §§2.1, 3.1–3.5, 4.1–4.4, 6.4 and 6.5(a), 6.5(c), and TwistedBundlesAndHermitianPencilsPartV cites §§4.1–4.4 and 6.4.

## Headline theorems

| headline | README | status | Lean name |
|---|---|---|---|
| Common complements: f_i : X → Z_i surjective, Z_i of one finite dimension, #I < #K ⇒ some U is mapped bijectively by every f_i | 1.1 | stated | `exists_submodule_forall_bijective` |
| Free corners: laws (m, B), size (m, B, r), mB > 0 ⇒ dim J/𝔪J = r and every synthesis map of a section is bijective | 2.3(a) | stated | `Corner.Size.synth_bijective` |
| Staircases: dim J/stair_κ(J) = r·Σ hull, with the opposite-monomial test, every κ | 2.4(a) | stated | `Corner.Size.stair_spec` |
| Tails: dim J/tail_n(J) = r·min(n, m)·min(n, B), with the test, every n | 2.4(b) | stated | `Corner.Size.tail_spec` |
| Goodness from layers | 4.1 | stated | `Code.Size.good_of_layered` |
| Goodness of extensions obeying the laws (rank r + t) | 4.2(c) | stated | `Code.ShortExact.good` |
| Goodness of finite products (rank Σ r_i) | 4.3 | stated | `Code.Good.pi` |
| Goodness of iterated extensions (rank n·r) | 4.4 | stated | `Code.Iter.good` |
| Extraction: #k ≥ 2d (in particular k infinite) ⇒ an extractor exists | 6.4 | stated | `exists_extractor` |
| Consequences for any extractor | 6.5(a)–(c) | stated | `Extractor.near_of_siteInjective`, `Extractor.approx_pi`, `Extractor.approx_copies`, `Extractor.approx_of_copies` |

Every headline is statable at the pins. Definitions stated only so that these are statable: `Corner` (with `mon`, `tail`, `square`, `stair`, `Laws`, `Size`, `Hom`, `synth`), `hull`, `Setup` (with `P`, `m`, `B`, `s`, `Letter`, `Allowed`), `Site`, `Y`, `W`, `Code` (with `Laws`, `Size`, `Layered`, `Good`, `Hom`, `Hom.IsIso`, `Hom.SiteInjective`, `ShortExact`, `Iter`, `pi`, `copies`, `Frames`, `Agrees`), `Extractor`, and Part I's `Tuple`, `Tuple.pi`, `Tuple.prod`, `Tuple.copies`, `Tuple.Near`, `Tuple.ShortExact`, `Repertoire`, `Approx`. The last group restates RankTestsAndBlockApproximation §§1.1–1.3 with the same bodies as the Lean file at the head of its open pull request, under the namespace of this roadmap (no fully qualified name of Part I is reused). Not restated: 1.2, 2.2, 2.3(b), 2.5, Layer 5 and 6.1–6.3, which are routes of the headlines.

Freeness over A_(m,B) is stated through synthesis maps (the maps a basis of J/𝔪J gives, read in the box basis), because the A_(m,B)-module structure of a corner is not a native instance; the README says so in Conventions.

## Elaboration

`lake env lean` of `Suggested.lean` from the content checkout: exit 0, exactly **13** warnings `declaration uses 'sorry'` (one per theorem), no other message. Header: `module`, then `public import Mathlib.Basic.Real.Basic`, `public import Mathlib.LinearAlgebra.FiniteDimensional.Defs`, `public import Mathlib.Order.CompletePartialOrder`, the list `#min_imports` printed (its `Mathlib.Data.Real.Basic` is a deprecated module at the pin that re-exports `Mathlib.Basic.Real.Basic`, so the latter is imported). No Tau Ceti import is needed. No `set_option`, no sorry'd data, no `lemma`.

Mechanical binder check: a scratch copy with `#check @name` for every theorem and the definitions with arguments elaborated once. Every hypothesis is in the elaborated type: `Corner.Size.*` carry `A.Laws m B`, `A.Size m B r` and `0 < m * B`; `Code.ShortExact.good` carries both goodness hypotheses and `D.Laws q`; `exists_extractor` carries `↑(2 * d) ≤ ENat.card k` (d ≥ 2 is the field `Setup.two_le`); `Extractor.approx_of_copies` carries `[Nonempty I]`. Nothing changed after the check.

The addition to ZeroDimensionalIdeals' `Suggested.lean` was tested by appending the unit's `.lean` to a scratch copy of that file: 14 `sorry` warnings against 13 for the file on main, no other message.

## Supplier additions

| slug | supplier | layer | id | check |
|---|---|---|---|---|
| `length-test-for-freeness` | DeformationAndDerivedPatchingAlgebra | Layer 7: Finite complexes, signed duality and coefficient towers | 7.11 | applies after §7.10; id accepted |
| `monomial-ideals-of-truncated-polynomial-rings` | ZeroDimensionalIdeals | Layer 2: multiplication maps and Stickelberger's theorem | 2.5 | applies after §2.4; id accepted; adds `TauCetiRoadmap.ZeroDimensionalIdeals.monomialIdeal_mem_iff_and_annihilator` |

The worker's `additions.package_problems` (run with the worker's Python on this package against main) returns 0 problems; `apply_package` maps no id. The DeformationAndDerivedPatchingAlgebra unit has a needs line in that layer's form (`Needs:`); that roadmap's `Suggested.lean` states headlines only and names no section, so the unit carries no declaration. The ZeroDimensionalIdeals unit states its theorem as "Prove `monomialIdeal_mem_iff_and_annihilator`: …", as that layer's units do, and its `Suggested.lean` gets the declaration (that file states one theorem per section). A package unit holds the unit alone, so the list lines the plan mentions (a consumer line in DeformationAndDerivedPatchingAlgebra's Downstream consumers) are not part of it; ZeroDimensionalIdeals has no consumer list.

Simulation (scratch `--no-checkout` clone at content `3db8329`, both units applied, this roadmap's three files added): the full gate `gate <clone> RankTestsAndBlockApproximationPartII --base 3db8329… --supplier-gaps add` reports every counter 0 and `OK`. Gates run on the two supplier folders in that clone report every counter 0 except `outside-folder=3`, which are this roadmap's own new files in the same clone (an artefact of the simulation).

Corrections to the planned unit texts: the algebra form of the length test now reads dimensions in ℕ ∪ {∞}, so it holds for every module and gives the finite-dimensional case (review C02), with a Check for the infinite-dimensional module; the ZeroDimensionalIdeals unit states the membership test and the annihilator for every `e` (with `e i = 0` the ring is 0), adds the Check "the opposite monomial, not the monomial", and its route says why the box exponents of 𝔞 form an upper set (used in the annihilator).

## Review notes applied (REV-DESIGN~15)

- **C01** (consumer notes): Downstream consumers now name TwistedBundlesAndHermitianPencilsPartIV (codes of sheaves at marked points and the compression of jets, using 2.1, 3.1–3.5, 4.1–4.4, 6.4, 6.5), TwistedBundlesAndHermitianPencilsPartV (4.1–4.4, 6.4), RankGapsOnThickCrossesPartII (takes compressed families as a hypothesis, its §§15.2–15.3; its frames are frames of twisted bundles, another object; reached through Part IV) and DivisorClassesOnSurfacesOverFiniteFields (§8.2, §8.4). The sentences "planned name that no roadmap carries" are gone, and Scope names Part IV as the owner of jets.
- **C02**: the algebra form says "read in ℕ ∪ {∞}", in the unit and in the contract; 2.3 says "the lengths over A_(m,B) of finite-dimensional modules are their dimensions".
- **C03**: 2.2 cites DeformationAndDerivedPatchingAlgebra §7.5 for the Nakayama form, in a prose paragraph after the route, with the remark on m = 0 or B = 0; §7.5 is listed under that supplier's contract as named, not used.
- **C04**: 2.3(a) is stated in Lean (`Corner.Size.synth_bijective`) and listed in Conventions.
- **N01**: the Summary fixes k and d ≥ 2 before using d.

## Other corrections and what the README could not support

- Needs lines of 2.3, 2.4 and 2.5 cite the added sections as `DeformationAndDerivedPatchingAlgebra Layer 7` and `ZeroDimensionalIdeals Layer 2`; routes, Dependencies, Conventions, Scope and contracts cite `DeformationAndDerivedPatchingAlgebra §7.11` and `ZeroDimensionalIdeals §2.5`. Reason: the section check reads main, where the units are not yet applied; with `§7.11`/`§2.5` on the Needs lines it gives three `UNRESOLVED … mentioned in the README, never defined` lines. Against the simulation clone with the units applied, the same exact-id Needs lines give `0 finding(s)`, so they can be signed once the units are on main.
- Process wording of the design ("the section that this roadmap adds … (stated under the supplier contracts below)", "planned") is replaced by plain citations, and the full unit texts under Exact supplier contracts are replaced by what is used from each (the units hold the statements, routes and Checks).
- Sweeping claims removed ("No roadmap states the family form", "No roadmap, and neither Mathlib nor Tau Ceti, states them/either of them", "No roadmap of the repository states them").
- The filed citation GroebnerGeometry §1.2 is restored in 2.1 (route and Needs) and under its own supplier heading, realised by the Tau Ceti declarations the design cited.
- The Summary's first two sentences name the chain from the downstream designs: Part IV (compression of jets) → Part V (exclusion statement) → TwistedBundlesAndHermitianPencils (first theorem); DivisorClassesOnSurfacesOverFiniteFields states the end goals.
- 2.4's "In particular" now carries the filed antitone and n ≤ m, B forms with their membership tests.
- Conventions carry the filed status: the library proves each statement at its Locator in the library's form, except the forms listed there.
- Nothing in the design could not be supported; no notion moved down from a later roadmap.

## Duplication sweep (by object)

No target was removed. Searched by object in pinned Mathlib and Tau Ceti (source grep, then `#check`) and with `roadmaps grep` over main and the 453 open pull-request heads:

- Common complements of a family of subspaces (1.1): Mathlib has only the avoidance lemmas; Tau Ceti `Submodule.exists_isCompl_isCompl_of_finrank_eq` is the two-subspace case (cited). Roadmap hits for "common complement" are other objects (ReductiveGroups, GeometryOfNumbersAndQuadraticArithmetic, HomotopySpheres, KhovanovHomology formations/Lagrangians; LieGroupoidsPoisson's two real subspaces).
- Transport along equal kernels (1.2): not in Mathlib; Tau Ceti `TauCeti.exists_linearEquiv_comp_eq_of_injective` (`TauCeti/LinearAlgebra/FiniteDimensional/Extension.lean`) is its case of two injective maps from a finite-dimensional space into one space. 1.2 is kept (any Z, equal kernels, two targets) and that declaration is now named in Scope and the Tau Ceti contract.
- Length test for freeness (§7.11 unit): `Mathlib/RingTheory/Length.lean` has additivity, `Module.length_pi`, `Module.length_of_free(_of_finite)`, `Module.length_eq_rank/finrank` and no freeness criterion; the files of `TauCeti/RingTheory/Length/` have none (`Free.lean` is the length of a free module under restriction of scalars). No roadmap match.
- Monomial ideals of truncated polynomial rings, annihilators, opposite-monomial test (§2.5 unit): nothing in `Mathlib/RingTheory/MvPolynomial/` or `TauCeti/RingTheory/MvPolynomial/` (Quotient/Basis.lean is about prescribed bases, Groebner gives standard-monomial bases only). JetSchemesAndArcSpaces has one-variable truncations. No roadmap match for opposite or reflected monomials.
- Corners, codes, setups, strips, frames, extractors: no match on main or at the open heads beyond RankGapsOnThickCrossesPartII §15.2 (frames of twisted bundles, another object) and TwistedBundlesAndHermitianPencilsPartIV (consumer).
- Tuples, nearness, approximability: RankTestsAndBlockApproximation §§1.1–1.3 (cited, restated in Lean only).

Ownership against open pull requests: the closest-roadmap lists were read (RankTestsAndBlockApproximation, RankGapsOnThickCrossesPartII, DivisorClassesOnSurfacesOverFiniteFields at their heads; MultivariateSignDetermination, ZeroDimensionalIdeals, ComprehensiveGroebnerSystemsAndCovers on main: no staircase, corner, annihilator or common-complement material), and the objects above were searched over all 453 heads. The overlaps file lists no pull request changing this roadmap, no dropped id and no second copy.

## Adversarial pass

Computed in a scratch script (exact linear algebra over 𝔽_p, p = 1000003, on monomial bases) and by hand.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 (Lean: `(Fintype.card I : ℕ∞) < ENat.card K`) | 𝔽₂², 3 lines; 2 lines; I empty; n = 0 | 3 < 2 false (no complement exists: every line is one of the three); 2 < 2 false while a complement exists; 0 < #K true, U = 0 | hypothesis needed above, not necessary at #I = #K, as the Checks say | none |
| 1.2 | α = id_k, β = axis k → k²; α = β = 0 | kernels 0 = 0, dims 1 ≠ 2; every iso works | equal dimensions needed | Tau Ceti injective case named |
| 2.1 Size (Lean uses `tail 1` = range x ⊔ range t) | k⁴, x = t = 0; A_(2,3) | head dim 4 > 1; box 6 vs 12 for the wrong box | Size excludes the zero-endomorphism corner; box strict | none |
| 2.2 | A_(2,2), f(1) = 1 and f(1) = x | bijection k⁴ → A_(2,2); image of f(1)=x is span{x, xt} | surjectivity onto J/𝔪J needed | none |
| 2.3(a) (Lean) | m = 0, J = 0, r = 1; r = 0; A_(m,B)^r | without mB > 0: finrank head 0 ≠ 1 (false), so hypothesis needed; r = 0 both sides 0; dims rmB, head r | statement true, hypothesis necessary | none |
| 2.3(b) | A_(2,2), z_11 = 1 | syn = xt; xt·xt = 0; opposite monomial of (1,1) is 1, 1·xt ≠ 0 | reflection convention pinned | none |
| 2.4(a) (Lean) | every κ : [m] → {0,…,B+1}, 1 ≤ m, B ≤ 3, r = 1, 2 | codim of stair = r·Σ hull, stair ⊆ common kernel of the opposite monomials, equal dimensions | 0 mismatches in 654 cases (with (b)) | none |
| 2.4(b) (Lean) | 0 ≤ n ≤ max(m, B) + 2, same m, B, r | codim = r·min(n,m)·min(n,B); test both ways | 0 mismatches; n = 0 gives J and empty test; n = m+1 ≤ B gives r·m·n | none |
| 2.4 filed form | m = B = 2, κ = (0,1) | hull (0,0), codim 0 vs r·Σκ = 1 | antitone needed in the filed form | "In particular" carries the filed tests |
| 2.5 | A_(4,4), P = a = b = 2; a = 0 or P = 0 | 16 = 2·2·4; laws force J = 0 | consistent | none |
| 3.1 | d=2, c=0, h=1, L=14, N=1 | b = 58, P = m = 3364, B = 47096, s = 23548, ds = 47096 = B | bound attained | none |
| 3.2 | corners A_(m,B), S = 0; k^(mB) with x = t = id | not good (1 ∉ tJ); laws fail (x^m = id) | size ≠ goodness; laws in size needed | none |
| 3.3, 4.2 | k[x,t]/(x^(2m), t^B) | dim 2mB, head 1, x^m ≠ 0 | laws of D needed | none |
| 3.4 | S′ = 0; f = id | relations trivial; dim S_A ≤ dim S_A + r | content only for r < dim S_A | none |
| 3.5, 6.5(c) | I empty | E(zero code) dim 0; 0-near; zero tuple approximable with every error | nonempty I needed in 6.5(c) second claim (Lean has `[Nonempty I]`) | none |
| 4.1 | rank 0; j = m | size (q,0) forces zero corners and sections; x^m = 0 gives u = 0 | induction base right | none |
| 4.3, 4.4 | I empty, A × A, Iter(A,2,A×A) | ranks 0, 2r, 2r; dims 2rmB | agree | none |
| 5.1 | (d,c,h,L,N) = (2,0,1,14,1), (2,1,1,14,1), (3,1,1,21,1), (2,0,2,16,1), both sides, a ∈ {0,1,b/2,b−1}, j near 0 and near P | Σ strips + taper + c = d(s−j): 0 violations; antitone: 0 violations; ≤ B: 0 violations; H a=0 j=0: 40310, 6728, 0, 0 (sum 47038, +58 = 47096); V a=1 j=0: 58, 58, 58, 46864; Σ taper 195112, 1560896, 16777216, 2205515 ≤ Pb+P 198476, 1574352, 16842752, 2213900 | all hold | none |
| 5.2(b) | smallest setup, r = 1 | 3364² + 58·3364 = 11511608 | Check value right | none |
| 5.2(d) | a + b′ ≤ h − 1 | t-exponent > (L+h−1−a−b′)P ≥ LP = B | right | none |
| 5.3, 6.4 (Lean `↑(2*d) ≤ ENat.card k`) | d = 2: 𝔽₃, 𝔽₄, infinite k | weight-0 sites 2 (H), 3 (V); 3 < 4 true, 3 < 3 false; 4 ≤ ⊤ | #k ≥ 2d is exactly what 1.1 needs | none |
| 5.4 | smallest setup | dim 11316496 on 28 letters; dim J_(Y_i) = hL·rP² | 2.5 applies | none |
| 5.6 | the four setups, r = 1 | N(1+dhL)·brP(2ch+2) = 11316496, 181063936, 4294967296, 285610000 = rP² each; br + br(P+2cm) ≤ brP(2ch+2): 195170 ≤ 390224, 4682804 ≤ 6243584, 50331904 ≤ 67108864, 2197130 ≤ 4394000 | count attained at the least b | none |
| 6.1 | t = 0 | 0 → u → v short exact iff g iso | Check right | none |
| 6.2 | I = ∅; zero-template repertoire | each of the five rules keeps dimension 0 | nonempty I needed | none |
| §7.11 unit | k[ε]/(ε²); ℤ/9; ℤ; 𝔽₄/𝔽₂; A = k, M = k^(ℕ); n = 0; zero ring | 1<2, 3<4, 4=4; 1<2, 3<4, 4=4, kernels 1,1,0; ∞ = 2·∞ with no basis; length 1 vs dim 2; length ∞ vs finrank 0; 0 = 0 | finite length, residue degree 1 and ℕ∪{∞} reading needed | algebra form read in ℕ∪{∞} (C02) |
| §2.5 unit (and its Lean) | e ∈ {(2,2),(2,3),(3,2),(3,3),(2,2,2),(1,3),(3),(2,3,2),()}, S empty, singletons, random pairs | 𝔞 = common kernel of opp(N); Ann(𝔞) = span opp(N); dim A_e/𝔞 = #N | 0 mismatches in 241 cases; Ann(x−y) over 𝔽₃ has 9 = 3² elements, span{x+y, xy} | statement for every e; Check added |

Context (Lean): every standing hypothesis of each README statement is in the declaration's own signature (binder check above). Generality: README and Lean agree for 1.1, 2.3(a), 2.4, 4.1–4.4, 6.4, 6.5; README 4.3 states direct sums as well, and the Lean states its product headline. Vacuity: every theorem mentions the roadmap's objects; no hypothesis contains its conclusion.

## Dependency check

```
depcheck: 89 roadmaps, 366 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankTestsAndBlockApproximation (#7661 at 1531293)
sections: 0 finding(s) against 3db8329c3616 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | GroebnerGeometry §1.2 | main | yes: standard-monomial basis, realised in Tau Ceti | |
| 2.2 (prose) | DeformationAndDerivedPatchingAlgebra §7.5 | main | yes: lifted residue generators span across a nilpotent ideal, no finiteness | remark, not a need |
| 2.3, 2.5 | DeformationAndDerivedPatchingAlgebra §7.11 (Needs: Layer 7) | unit of this package | yes: local and algebra forms | applies at end of Layer 7 |
| 2.4 | ZeroDimensionalIdeals §2.5 (Needs: Layer 2) | unit of this package | yes: test and dimension on free modules | applies at end of Layer 2 |
| 3.4, 3.5, 5.4–5.7, 6.1–6.5 | RankTestsAndBlockApproximation §§1.1–1.3 | head of #7661 | yes: tuples, nearness (with symmetry, δ ≥ 1), five rules | |

Library names: the 37 Mathlib and built Tau Ceti names of the README and units pass `#check` at the pins; the two Tau Ceti names whose modules are not built here were confirmed in source with their namespaces (`Submodule`, `TauCeti`); the contract file paths were checked by grep.

## Filed text

| filed § | where | how |
|---|---|---|
| §1 Corners | 2.1 | reworded |
| §2(a) | 2.2 | reworded |
| §2(b) | 2.3(a) | reworded (for every section, as the filed route shows) |
| §2(c) | 2.3(b) | same |
| §2(d) | 2.4(a), "In particular" | reworded: general κ through the hull, filed antitone form and test kept |
| §2(e) | 2.4(b), "In particular" | reworded: every n, filed n ≤ m, B form and test kept |
| §2(f) | 2.5 | same |
| §2 Needs additions | DeformationAndDerivedPatchingAlgebra §7.11, ZeroDimensionalIdeals §2.5 (units) | moved to the ends of the layers; "nonzero" dropped (true over the zero ring); algebra form read in ℕ∪{∞} |
| §3 | 3.1 | reworded (2 ≤ b, stronger) |
| §4 | 3.2, 3.3 | reworded |
| §5 | 3.4 | reworded |
| §6(a) | 3.5 | reworded |
| §6(b)(i)–(iv) | 4.1, 4.2, 4.4, 4.3 | reworded |
| §6(b)(v) | 6.4 | reworded: #k ≥ 2d, filed infinite form kept as "In particular" |
| §6(c) | 6.5, 4.3, 4.4 | reworded |
| §7 | 4.1 route | moved |
| §8 | 4.2–4.4 | moved |
| §9 | 5.1, 5.2 | moved |
| §10(a) | 1.1 | moved (filed status: general statement, belongs with Tau Ceti's two-subspace form) |
| §10(b)–(f) | 5.3, 5.4, 5.5 | moved |
| §11 | 1.2, 5.6 | moved |
| §12 | 5.7 | moved |
| §13 | 6.1–6.4 | moved |
| §14 | Scope and ownership, comparison table | reworded |

Citations as filed: Part I (its Notation and §1(a)–(c)) is RankTestsAndBlockApproximation §§1.1–1.3 at its head; GroebnerGeometry §1.2 and DeformationAndDerivedPatchingAlgebra §7.5 are cited; the filed "DivisorClassesOnSurfacesOverFiniteFields §7(b)" (letters in the manuscript's form) and "the joint stated in … §7" follow that text to §8.2 and §8.4 (J7) at the head of its open pull request, where the letters u_ij read off e₂⁻¹e₁ and J7 now stand. End goal: as filed (DivisorClassesOnSurfacesOverFiniteFields), with the chain of the downstream designs.

## Beyond the filed text

Frames and extractors over every field with at least 2d elements (5.3, 6.4); staircases for every κ through the hull and tails for every n (2.4); 6.1 as a section; transport along equal kernels as its own section (1.2); the direct derivation of the basis and locality of A_(m,B) (2.1); the Checks and boundary cases; the Lean file; the consumer list (TwistedBundlesAndHermitianPencilsPartIV and PartV, RankGapsOnThickCrossesPartII) and the Summary's chain through them; the Tau Ceti injective case of 1.2; the units' Checks.

## Doubts about the filed text

- The filed algebra form of the length test ("the length of an A-module is its k-dimension"), read with the filed convention dim = finrank, fails for an infinite-dimensional module (length ∞, finrank 0). The filed convention says every dimension used is finite-dimensional, so this is a reading; the unit states it in ℕ ∪ {∞}, which contains the filed case.
- The filed status "proved in the collection's Lean development" was checked only as presence of the declarations in the files read as text (OAI26lib, at the locators); nothing was built.

## Sources

No new source was fetched and no `needs-references.toml` was written. `sources.toml` keeps its two entries; `cited_for` now lists the sections that cite them. The two References entries (OAI26lib, OAI26TCD) are from one source collection. New with it: setups, codes, goodness and its stability (Layers 3–4), strips, frames and the tuple of a frame (Layer 5), and the extraction theorem with its consequences (Layer 6). The general statements (1.1, 1.2, the two units, 2.1–2.5) are standard linear and commutative algebra, routed through cited Mathlib and Tau Ceti declarations; the classical-literature rule asked for no further text.

## Untrusted text

Nothing read in the inputs asked for an action outside this brief.

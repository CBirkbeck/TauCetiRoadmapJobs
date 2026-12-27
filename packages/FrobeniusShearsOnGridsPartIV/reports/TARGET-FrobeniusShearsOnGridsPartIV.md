# Report — TARGET-FrobeniusShearsOnGridsPartIV (board issue #47125)

**Verdict: `part-ii`, Name FrobeniusShearsOnGridsPartIV, Base FrobeniusShearsOnGrids.** The filing is
the fourth of six parts of FrobeniusShearsOnGrids; it builds on Parts I–III and is consumed by Part VI.
Nothing on the board, on main, in the open roadmap pull requests or in the pinned libraries owns its
objects, and no open target or design plans the same theory. The brief is
`packages/FrobeniusShearsOnGridsPartIV/target.md`; the manifest `sources.toml` passes `sources check`
(0 problems).

## What I read

- The whole filed text (`filed.md`, §§1–9 with Notation, "Owned elsewhere", Known sources, licence).
- The family's briefs: Part I and Part II (board main), Part III (my own triage of #46995, written and
  not yet on board main), and the issue texts of Parts V (#47241) and VI (#47367), fetched to scratch.
- The briefs, designs or READMEs of every supplier: HyperfiniteLengthCategories and its Part II
  (accepted designs), EllipticCurveEnvironments (package README, PR #9292), EllipticCurveEnvironmentsPartVI
  and PartVII, SimultaneousVerticalRestriction, IndexBoundsOnSubquotientsPartII,
  SimultaneousTranslatedFlagsPartII, LiftedTorsionGridInterpolation and its Part III (briefs on board
  main, with their filed texts), RestrictionSpacesOfStations (package README, PR #9131) and
  RestrictionToSynchronizedIntervalsPartII (package README).
- The ten restated library files and the seventeen support files at commit 25d68c0, and the manuscript
  OAI26BSD, all through the sources service.

## Consolidation and duplication

- **Board issues.** `gh issue list --search` over open board issues: "FrobeniusShearsOnGridsPartIV"
  finds only #47125. File names: Freeze/Reel, Freeze/Render, Crystal/Seal, Crystal/Breeze,
  Crystal/Litmus → #47125 only; Freeze/Seam, Freeze/Loom, Freeze/Weave, Crystal/Whirl → #47125 and
  #47367 (Part VI, which lists them among files "cited as support … not restated here"); ClonePM →
  #47125 and #47658 (PresentationsOfRampStatesPartIII, which names Archive/ClonePM as support for the
  clearing law of a clone and cites SimultaneousVerticalRestriction §3(d) for it). No other filing
  restates any of the ten files.
- **Open targets and designs.** I compared the objects (seals and their ingredients; the internal
  Frobenius and order data; actors and the action of Aut(D); reels, Θ and Λ; shift-action matrices and
  permutation matrices; gates, splices and the insertion matrix; castShuttle, roll, wheel) with every
  entry of the board list. The only neighbours are suppliers or Part VI (brief, "No merge"): ECE VII
  owns shift actions and keys, LGI III owns τ_p, O_p, strain_i, grow_i, bud_i on G_d and says itself
  that their internal transfers (Crystal/Breeze) are this part's, SVR I owns clones, focused places
  and neutral matrices, IBS II owns internal pm and clearing, Parts II–III own the action on cells.
  None plans the same theory; no merge.
- **Roadmaps (main and open heads).** `roadmaps grep -i --fixed`, one phrase per call: Freeze/Reel,
  Freeze/Render, Freeze/Weave, Freeze/Seam, Freeze/Loom, Crystal/Seal, Crystal/Breeze, Crystal/Whirl,
  Crystal/Litmus, ClonePM, FrobeniusShearsOnGridsPartIV, harbour prime, lacquer, varnish, sealDepth,
  castShuttle, insertion matrix: no match on main or in any open roadmap pull request. "semidirect
  product" (201 hits) and "SemidirectProduct.lift" (InductionRestrictionPartII, abelianization of a
  wreath product) are general uses; "roving" hits only "proving"; "permMatrix" hits Mathlib uses
  (HartreeFockTheory, EigenvalueAndSingularValueInequalities, ExpanderConstructions). None owns Θ, Λ,
  reels or any filed item.
- **Libraries.** Mathlib and Tau Ceti have the tools listed in the brief and nothing internal. Tau Ceti
  `SemidirectProduct` hits are monoidal-category and induction files; no presentation of a semidirect
  product by generators and relations, no stabilizer description of lower-triangular automorphisms of
  A × A, and no adjoint for a perfect bicharacter on a finite abelian group (searched for
  `SemidirectProduct`, shear/prodShear on `AddAut`/`AddEquiv`, adjoint/pairing/Perfect). Mathlib's
  `AddChar.card_addChar_le` bounds characters only into an `RCLike` ring; for a general field the bound
  comes from `linearIndependent_monoidHom` (Dedekind), used in G3.

## Why `part-ii`

The base family convention (Parts I–III briefs) makes every later part `part-ii` with Base
FrobeniusShearsOnGrids. This part uses Part I 2.6(c), Part II 1.1–1.3 and Part III 2.4(a), 3.5 and adds
what Part VI consumes, so it continues the roadmap in the same direction.

## Supplier ids, checked against the suppliers' texts

Every filed citation was looked up in the supplier's text (brief/filed text or README) and found with
the content the route uses.
- **HLC I** (accepted design): 2.4(c) defines internal types of a level u; 2.5 transfer and the
  quotation; 3.6 internal maps, finiteness; 3.7 hyper arithmetic, ⌈·⌉, √.
- **HLC II**: 1.1(a) the relations ≺_g (|g|ⁿ < |y| from 1 ≺_g y); 5.14(b) Q_j exceeds every standard
  power of Q_i for i < j; 5.14(f) internal permutations.
- **ECE** (PR #9292 README): §1.1(b) grids; §1.2 bicharacters, perfect, product bicharacters; §4.13(c)
  environments, jobs, main = Γ_(N′), test primes.
- **ECE VI** (filed §3 = 3.3): (a) strain(στ) = strain(σ) + strain(τ) in additive notation, the bow
  perfect, the strut, the drift and its cocycle relation; (b) gate(c, y, x) ≠ 0 for [y] ∈ main.
- **ECE VII** (filed §4 = 4.4): (c) shift actions, mat(u), the colour and character formulas
  (mat((c, p) ↦ χ(p, z))_(ij) = [i = go(z)j]), the product rule for L finite; (d) the change of group and
  the Comparison; (e) buttons, pad, board, pad/shear/join with additivity and multiples, tone and
  tone(p, join(α, f)), gauge(y, σ) = join(i ↦ drift(σ⁻¹, [y_i]), strain(σ⁻¹)), chip, mark, tilt, mat_A,
  mat_A(chip(q)) a permutation matrix, mat_A(tilt) = mat_A(chip)·mat_A(mark). Its brief's C4 already
  asks that (c)–(e) hold on lanes that need not be finite, naming this part and Part VI.
- **SVR I** (filed §k = L.k): 1.1 Kronecker products 1_S ⊗ A; 1.3 clones with (C1)–(C6) and (d) "passes"
  (every d clearing A at c clears F(A)); 1.4 Test(E, p); 1.5 M_actor(E); 2.7 focused places with p_i,
  |·|_i, frob(i); 2.8 capped (a), the inverse laws (b)(i)–(iii), neutral (c)(i)–(iv), Unit(p, A).
- **IBS II** (filed §13 = 4.13): internal clearing (★ of RSS I §2(a)) and pm(f) for I of level 0, entry 1
  at (i, j) iff i = f(j).
- **RSS I** (PR #9131 README): §1.2(a) clearing with b ≠ 0; §1.5 station fields, Full, casts, internal
  primes with nat and num.
- **RSI II** (package README; filed §k = L.k by its table): 1.2 pencilWidth; 1.3(c) masterN, job(E);
  1.3(e) tiles; 1.4(c) cellShift, 1.4(d) internal GridM, Registry, Cell; 2.7(c) moves, moveTile,
  moveCell; 2.7(d) actors, actorShift with actorShift(x + y) = actorShift(x)·actorShift(y), moveActor;
  3.8(a) field(E); 3.9(b) wick = 1/Q_10000000. Its 1.4(b) "Reel" and "Button" are the radio's (homonyms,
  as the filing says).
- **STF II** (filed §7 = 2.7): ins_a(z), strike(v, y) = (b ↦ i ↦ v(b)_i·y) at finite and internal level.
- **LGI I** (filed §8 = 1.8): order data. **LGI III** (brief, C1): 3.6(a) the strict Hasse inequality
  at p ∉ 𝔅, 3.6(b) τ_p, O_p, strain_i, grow_i, bud_i and grow_i(ω) = strain_i; its C1 freezes (a), (b)
  for this part; its G2 = 3.6(g) is the strict Hasse inequality over finite fields of non-square order.
- **Part I** 2.6(c): zscale(k + l), zscale(0), end(f)(x) = f(x), (f + g)(x) = f(g(x)) on Aut.
- **Part II** 1.1 pairs of rows; 1.2(b) Cord and ι_a; 1.3(b) F_*, twirl; (c5) spin_a multiplicative;
  (c6) spin_a·cellShift(ι_a v) = cellShift(ι_a(F_* v))·spin_a; (d), (d1) P_A, S_L, S_(L+M) = S_L∘S_M,
  S_0 = id, S_L∘P_A = P_A∘S_(L∘A), P_(A∘B) = P_A∘P_B.
- **Part III** (my triage): 2.4(a) internal order data b, q_b, Ord_b, γ_b; 3.5(a1), (a2) the exchange
  rule and additivity of P and S; (c1) spin_a additive; (c3) spin_a commutes with moves; (c4)
  spin_a(P_A) depends on a₀ only; Relation items (6), (7).

No supplier lacks a cited clause, so the brief records no addition. Cycle check: every supplier brief
that names this part lists it as a consumer (ECE VI, ECE VII, SVR I, STF II, LGI I, LGI III, Parts I and
II); none cites it as a supplier.

## Locator checks (OAI26lib, commit 25d68c0)

The service's extraction labels each file line + 4; I compared every filed `file:line` with the
declaration at label + 4 (script in scratch).
- Crystal/Litmus: sealDepth, sealDepth_window, sealCost — all at the filed lines.
- Archive/ClonePM: pprod, pprod_pair, ditto_pm, strand_pm, Clones.clears — all.
- Crystal/Seal: Irises, Iris, Roving (the filed range 14–16), Poised, Lacquer, harborSize, Harbor,
  Varnish, Seal, Lacquer.clone, roving_one, roving_mul, counter, counter_apply, Poised.one, Poised.mul,
  Poised.counter', Clones.capped, Clones.neutral — all.
- Crystal/Breeze: frob, bud, gust, grow, gust_q, grow_gen, grow_star_gen, frob_bijective — all.
- Crystal/Whirl: steer … rivet_zero (16 names) — all. Crystal/Wave support (10 names) — all.
- Freeze/Reel: Ax, End, Aut, braid, Reel, adjust, adjust_mul, the four zero laws, raw, raw_add,
  raw_zero, action, place, place_mul, place_one, place_inv, ver_place, slope, raw_gauge,
  raw_gauge_place, raw_gauge_relative — all. The structure Reel has exactly the ten laws (R1)–(R10)
  of filed 4.1 (pitch is the negative shear, as the file's docstring says).
- Freeze/Keys support (Pad, Board, Action, pad, shear, join, gauge, chip, mark, tilt, mat, mat_tilt)
  — all. Freeze/Render (12 names), Freeze/Weave (22 names), Freeze/Loom (15 names) — all.
- Freeze/Seam: all 15 declarations at the filed lines; the filed "the two hypotheses :96–97" are the
  file's variables hy and adj (not declarations). intertwine is (7.9) and intertwine_high is (7.10).
- Support declarations spot-checked: Crystal/Forecast (gust, strain, grow, bud, grow_gen),
  Archive/Frequency (wickRatio = (Q 10000000)⁻¹), Square/Fields (Full, the cast nn), Grid/Clears
  (Clears), Grid/Permute (pm), Archive/Lift (ActorMat), Spectral/Fourier (mat, wave),
  Spectral/Change (compare), Harp/Rod (Cols), Archive/Actor (Actor), Crystal/Wire (Cord) — all.
- No sorry, admit, axiom or native_decide in any of the 27 files.

## Mathlib and Tau Ceti citations at the pins

All at the filed lines of the pinned sources: `Equiv.prodCongr` (Logic/Equiv/Prod.lean:74), `Nat.le_ceil`
(Algebra/Order/Floor/Semiring.lean:179), `Nat.ceil_lt_add_one` (:357), `Equiv.Perm.permGroup`
(Algebra/Group/End.lean:73), `AddAut` (:699) and its group instance (:716, the additive translation, so
AddAut is an additive group whose addition is composition), `SemidirectProduct` (GroupTheory/SemidirectProduct.lean:50),
`SemidirectProduct.lift` (:202), `SemidirectProduct.lift_unique` (:222), `MulAction.toPermHom`
(Algebra/Group/Action/End.lean:184), `Equiv.Perm.applyMulAction` (:84), `MulAction.compHom`
(Algebra/Group/Action/Hom.lean:47), `Equiv.Perm.permMatrix` (LinearAlgebra/Matrix/Permutation.lean:36),
`Matrix.permMatrix_one` (:45, only `Zero`, `One`), `Matrix.permMatrix_mul` (:83, order reversed),
`Matrix.permMatrixHom` (:89, σ ↦ permMatrix σ⁻¹); Tau Ceti `Matrix.permMatrixHom_mul_apply` (:62) and
`Matrix.mul_permMatrixHom_apply` (:75), with the entry rules used in (5.4);
`WeierstrassCurve.frobeniusTrace_sq_le_four_mul_card` (AlgebraicGeometry/EllipticCurve/HasseBound.lean:48).
For the general targets: `AddEquiv.prodCongr` (Algebra/Group/Prod.lean, by `to_additive`),
`Equiv.prodShear` (Logic/Equiv/Prod.lean:321), `linearIndependent_monoidHom`
(LinearAlgebra/LinearIndependent/Basic.lean:517).

## Route checks

I worked through the filed routes; each is correct as written.
- (1.9): x = 100·Q_(10⁹)/Q_(10⁷)² ≥ 100 by HLC II 5.14(b), so ⌈x⌉ ≤ x + 1 ≤ (101/100)x. (1.10)–(1.12):
  entry computations and SVR I 1.3(d), 2.8(b)(i), (c)(i)–(iv), as filed.
- §2: transfers of LGI III 3.6(b); q = p for the datum (p, τ_p).
- (3.9): S_M + P_(−π) = P_(−π) + S_(M∘end(−π)) by Part III 3.5(a2) at −π, and
  zscale(k)∘end(π)∘end(−π) = zscale(k) by Part I 2.6(c). Only invertibility of π is used (G1).
- Remark (4.2): I checked that Θ is a group (associativity, identity (0, 0), inverse (−a, −(f∘(−a)))),
  that the action on Pad × Pad is an action, the identities (R1)–(R10) in Λ (in particular (R8):
  (0, f)·(x, f∘x) = (x, 0)), the normal form ((x, y), (a, f)) = ver(y)·hor(x)·spin(a)·pitch(f), and the
  `SemidirectProduct.lift` condition (Mathlib's form is fn(φ g n) = fg(g)·fn(n)·fg(g)⁻¹, equivalent to
  the filed one).
- (4.7)–(4.13): (4.10) by (R9) in the form hor(x)·spin(a) = spin(a)·hor(a⁻¹x) and (4.7) at (τ⁻¹, σ⁻¹);
  (4.12) both sides equal spin(strain σ)·slope(1, j)·ver(j·x)·hor(x); (4.13) from (4.12), (4.11) at π⁻¹.
- §5: (5.7) is ECE VII 4.4(c)'s character formula; (5.8) its Comparison with k = i, l = j; (5.9) as filed.
- §6: (6.6) webTone(x, (z, 0)) = threadTone(x₀, z) and ago(z, 0) = hor(z); (6.7) tone(q, join(z, 0)) =
  threadTone(pad q, z) and raw(join(z, 0)) = ver(z); (6.9) by (R8), (R6), (R2); (6.10), (6.11) by (5.9)
  with the stated maps. The note "no additivity of d is asked" is right; additivity follows from the
  hypothesis and perfectness.
- (7.9), (7.10): checked factor by factor (the right side of (7.9) is Π·pm(slope)·woven(x ↦ t(x₀ + j·d∘x₁))
  after (7.6), (6.4); the left side reaches the same by (6.10) with f = j·strain(π) and j·d).
- (8.5)–(8.9): (R8) from (8.8) with F = S_f, (x, f∘x) ↦ (x, 0); (R9) with F = P_g; (R6), (R7) since S_f,
  P_g fix (0, z); (R3), (R4), (R10) from Part II 1.3(d1) and (8.6). The library's `reel` proves the same
  fields in the same way.

## Manuscript (OAI26BSD), checked by printed page

Printed page = page position (running heads read). Witnesses in the worker's extraction:
Definition 3.15 p. 37 (OAI26BSD line 1793); Definition 4.1 p. 118 (OAI26BSD line 5846); Definition 4.2
p. 119 (OAI26BSD line 5868); Definition 4.120 and Theorem 4.121 p. 286 (OAI26BSD lines 14173, 14178; the
row shear with a = nearest integer to θ√(d_h/(Q d_v)), ties up, and "a local lane permutation and a
cone isometry", lines 14194–14200); clauses (1), (2) and the single-row statement with the recoding by
π⁻¹, p. 287 (lines 14206–14218); Section 4.12.1 from p. 287 (line 14219); the imaginary quadratic
order, Hasse's bound and duality as conjugation, p. 288 (lines 14261–14263); "the adjusted permutation
exactly intertwines the two shifts", p. 290 (line 14362). The filed §9 items (1)–(8) agree with these
passages.

## General targets (why these four)

- G1 (3.12): the exchange identity of (3.9) holds for every automorphism and every endomorphism; the
  Frobenius is incidental (its route uses only invertibility).
- G2 (4.14): Θ is the pointwise stabilizer of {0} × A in Aut(A × A) for every abelian group A (so its
  group laws need no computation), and reels with values in any group H are the homomorphisms out of Λ.
  The filed Remark (4.2) is the case A = G_d, H = Perm(L); its route never uses more.
- G3 (7.11): the hypothesis (H2) always has exactly one solution d, additive, so (7.9) and (7.10) hold
  for every π under (H1) alone. Checked on (ℤ/n)² with the determinant pairing (adjoint = adjugate) and
  shown to need finiteness (an infinite direct sum of hyperbolic planes).
- G4 (8.10): the filed (8.9) is the restriction of an equivariant pair (τ, W) on the group of the pair;
  its route uses exactly (8.5)–(8.8) as hypotheses.
Only G2(a) and G3 are put in `Suggested.lean` by the brief; they need Mathlib alone. I ran no Lean.

## Consumers census

Part VI (#47367) cites (1.2), (1.10), (3.1), (3.2), (4.1), Remark (4.2), (4.3)–(4.5), §5 (for lanes that
need not be finite), (5.1), (5.2), (6.1)–(6.3), (6.6), (6.7), (7.3), (7.4), (7.7), (7.8), (8.1), (8.2),
(8.5), (8.9) (extracted from the issue body, the JSON copy of the form removed). Part V (#47241) does
not cite this part. Hence B1 keeps every item as section k.m.

## Sources and requests

OAI26BSD and OAI26lib, both author-page (Apache-2.0), certified; same keys as the family's manifests.
OAI26lib is keyed by Freeze/Reel (sha256 recorded). No text is missing; no `needs-references.toml`.

## Untrusted text

Nothing in the filing, the issues or the fetched files asked for any action outside the job.

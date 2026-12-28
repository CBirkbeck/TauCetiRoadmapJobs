# DESIGN-AbelianDualityOnToriPartII

Design of AbelianDualityOnToriPartII, Part II of AbelianDualityOnTori: `packages/AbelianDualityOnToriPartII/design/README.md`
(4 layers, 12 sections), `design/plan.json` (33 targets, 33 tests, 1 gap for a supplier) and
`sources.toml` (5 sources, all certified, 0 problems).

## What the design covers

- **Layer 0, residue duality on the torus (0.11, new).** For every commutative ring `R`: `diff` identifies
  `(R((T)) × R((T)))/R[T, T⁻¹]` with `R^ℤ`, the residue pairing with `dT/T` makes it the full dual of `R[T, T⁻¹]`,
  twists shift `diff`, and over `𝔽_p` the Cartier map `π − 1` is the transpose of `z ↦ z^p − z`, with image the
  classes with `diff a (0) = 0`. These are the facts (i)–(v) that filed §2(d) uses, and the case `ℙ¹_(𝔽_p)` of
  the filed Addition. It is pure ring theory, so it can be stated in `Suggested.lean` with Mathlib's
  `LaurentSeries` and `LaurentPolynomial`.
- **Layer 1 (filed §§1–3 as 1.1, 1.2, 1.3).** Albums, seeds, leads, loci, laws with their operations, the
  specialization criterion, Short and Four, and pockets and tails (1.1). Scalar laws, the logarithmic Cartier
  Four, (QC) with a proof that it holds on Mathlib's site, tails of `𝔾_a`, the residue character with detection,
  source and its reading through residues, and vector groups (1.2). (W_p), cited from
  SchemeAndStackFoundations §2.16, with the library's route recorded (1.3).
- **Layer 2 (filed §§4–6 as 2.4, 2.5, 2.6).** The Verschiebung and Frobenius sequences; transposition of the
  twisted Cartier operator, with the local identity's last step written out; shift and whistle.
- **Layer 3 (filed §§7–10 as 3.7–3.10; new 3.12).** The grid lemma, unwinds, shuttles, looms, the loom formula
  and the two looms (3.7); the cotype formula, representation, lifting, zero, onto-ness, the F- and V-characters
  and watches (3.8); the instance of the duality class under the fourteen classes, with the test at `p` and the
  two watches on the way (3.9); the comparison with Milne, Suzuki and the manuscript (3.10). Section 3.12 is
  new: (a) the test at `p` with no class argument, each of the nine classes at `p` replaced by its owner's
  theorem; (b) the duality theorem given only (Top) and (RE).
- **The filed Addition** is planned for SchemeAndStackFoundations Layer 3 (proposed id §3.11). It is stated in
  full under `## Exact supplier contracts`, and it is the second route of 0.11.

Numbering follows the family rule, filed `§N` = minor id `N`. The triage recommended this, and the supplier
designs (CrystalsAndSyntomicWindows I, II and VI, AbelianDualityAndLifting I and II, NeronModelsAndHeights)
list this part's consumption under these ids.

Suppliers and ids were read at the heads of their submitted design pull requests on the jobs board.
CrystalsAndSyntomicWindows was read at 11923035d, CrystalsAndSyntomicWindowsPartII at f2fd8a44c and
CrystalsAndSyntomicWindowsPartVI at 1005ac65a. AbelianDualityAndLifting was read at 2aa1c3bba,
AbelianDualityAndLiftingPartII at 048052596 and NeronModelsAndHeights at 3969dc24a. AbelianDualityOnTori
(Part I) has no design yet: its design job was claimed at the time of writing. It is cited at the ids its
triage fixes, which follow the same family rule (1.1–1.5, 2.6–2.8, 3.9–3.12).
DivisorClassesOnSurfacesOverFiniteFieldsPartIII was read at its open roadmap pull request (head f01f9a3).
SchemeAndStackFoundations, JacobianChallenge and AbelianSchemesAndArithmeticModuli were read on main.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.11 `diff` at `∞` (C6) | `a = ι(T) = (T, T⁻¹)` | `diff a (i) = [i=1] − [−i=−1] = 0` ∀`i`; variant `a_0[i] − a_∞[i]`: `diff(ιT)(1) = 1` | holds; variant refuted | Check added |
| 0.11(b) sign of `Res_∞` | `R = ℤ`, `⟨ι(1), 1⟩` | `1 + (−1) = 0`; without the sign: `2 ≠ 0` | holds | Check added (over `ℤ`, since over `𝔽_2` the two agree) |
| 0.11(b) pairing | `a = (T⁻¹, 0)`, `z = T` | `Res_0(T·T⁻¹ dT/T) = 1`, `diff a (−1) = 1`, `diff a (0) = 0` | holds | Check |
| 0.11(d) transposition | `a = (T⁻¹, 0)`, `z = T` | `πT⁻¹ = 0` so `C₁a = (−T⁻¹, 0)`; `⟨C₁a, T⟩ = −1`; `diff a (−p) − diff a (−1) = 0 − 1 = −1` | holds | Check |
| 0.11(d) image of `C₁` | `a = (1, 0)` | `diff a (0) = 1`; `⟨a, 1⟩ = 1` with `1 ∈ ker(z^p − z)` | not in image, as stated | Check |
| 0.11(a) surjectivity | `f` arbitrary | `a_0[i] = f(i)`, `i ≥ 0`; `a_∞[j] = −f(−j)`, `j > 0`; both power series | holds | the Example was first written with infinitely many negative powers at `0` (not a Laurent series); rewritten with `ε_i` |
| 0.11 degenerate | `R = 0` | all modules `0` | empty | Check |
| 0.11(d) kernel of `z^p − z` | `z = Σ z_j T^j` | `z_(pj) = z_j` along `j, pj, p²j, …`, unbounded for `j ≠ 0` | kernel `𝔽_p` | none |
| 1.1(b) seed values | `G_p`, identity | `π(T) = 0`, `C₁(T) = −T`, `π(T^p) = T`, `C₁(T^p) = T − T^p`, `dlog₁T = 1`; variant `c_0^p`: `π(T^p) = T^p` | holds; variant refuted | Check |
| 1.1(d) loci | `Spec G_p[X] → U_p` | strict local ring at a closed point has rank `p²` over its `p`-th powers; no one-element `p`-basis | not a locus | non-example Check |
| 1.1(f) specialization | DVR `S`, two copies of `S` glued along `Spec K` | two `S`-sections agree over `K` | non-injective; separatedness needed | hypothesis "separated, of finite type" written out (the family's notion of commutative group); Check |
| 1.1(f) injectivity of `O_x → O_y` | regular local `O_x` | `r ↦ 0` in a flat nonzero `O_y` forces `r·O_y = 0`, so `r = 0` | holds | none |
| 1.1(f) gluing locus | agreement set and its complement | both closed under generisation and specialisation, so unions of irreducible components, closed in a locally noetherian `W` | clopen | route reworded |
| 1.1(h) loci | `U_p`, `Spec L_p`, `Spec G_k` | PIDs (Tau Ceti `LaurentPolynomial.instIsPrincipalIdealRing`; a field); (PB) for `T` (CSW II *Laurent examples*), passing to strict localisations (CSW II 1.2(e)) | loci | none |
| 1.2(a) the Four | `R = G_p`, `C₁ b = 1` | `(πb − b)[0] = 0`; after `G_p[x]/(x^p − x + 1)`, `C₁(x^p) = x − x^p = 1` | exact as sheaves, not on sections | a first Check claimed failure at the localisation at `(T − 1)`; computing `C₁(−T) = T ≡ 1` there showed that claim unjustified, so it was replaced |
| 1.2(b) `HC^i(𝔾_a)` | `i = 2` | `H¹(ends) = 0` and `H²(U_p) = 0` (affine, (QC)), so `HC² = 0`; `HC¹ ≅ 𝔽_p^ℤ ≠ 0` | holds | Check (marked "under (QC)") |
| 1.2(d) `signal ∘ wild = 0` | `a = (1, 0)`, `b` arbitrary | `diff(C₁b)(0) = 0`; `signal(tails(1,0)) = f(1) ≠ 0` | consistent | Check |
| 1.2(d) `f` has value `1/p` | rich `tr` | `y` with `p·y = 0`, `tr y = 1/p`; `y ∈ im δ_(E₂)` (`power.compact = p`); `HC²(𝔾_a) = 0`, so it comes from `HC¹(𝔾_a)` | holds | none |
| 1.2(d) residues | `z ∈ G_p` | `diff(ι(z)a)(0) = Σ z_i diff a (−i) = ⟨a, z⟩`; `⟨a, 1⟩ = diff a (0) = Res_0 + Res_∞` | holds | formula for `diff a (0)` added |
| 1.2(d) zero trace | `tr = 0` | not rich; `signal = 0` | detection fails | Check (richness needed) |
| 1.2(e) `m = 0` | `𝔾_a^0` | `HC¹ = 0`, `Hom(0, ℚ/ℤ) = 0` | trivial | Check |
| 1.3 (W_p), library route | `C₁` on `G_k` and `G_p` | `G_k`: `b[0] = e^p`, `e − e^p = c[0]` solvable in `k`; `G_p`: `(C₁b)[0] = 0` | route needs `k` | Check |
| 1.3 `C₁` example | `p = 2`, `c = T` | `b[1] = b[2]^(1/2) − 1 = −1 = 1`, `C₁(T) = 0 − T = T` | holds | Check |
| 2.4(b) (Cross) needed | `𝔾_m`, `J = 0` | `C(dlog₁T) = π(1) = 1 ≠ 0` | (Cross) and the conclusion both fail | Check reworded (the class (Cart) is a theorem with (Cross) as hypothesis) |
| 2.4 degenerate | `X = Y = 0`, `n = 0` | all groups `0` | trivial | Check |
| 2.5 local identity | `n = 1`, `L = M = (l)` | RHS `= π(z^p w) − z^p w + z^p w − lzw = zπ(w) − lzw = z·C(w)`; without the `pc` term, at `z = w = 1`, `l = 0`: `1 ≠ 0` | holds; the library's last step written out | route completed |
| 2.5 scalar case | `n = 1`, `M = L = 1` | `asOp z = z^p − z`, `cLaw = wild`; transposition = 0.11(d) | consistent | Check |
| 2.5 detection | zero trace, scalar case | `x = tails(1, 0)` not in `im wild` (`diff(0) = 1`) | richness needed | Check corrected (first draft said "`x = 0` need not be in the image") |
| 2.6(b)(5) | `X = Y = 0` | `whistle = dlog₁ a`, `C₁(dlog₁ a) = 0` = (Cart)(8); derived from (Cartier) with `δ^(p−1)P = P − (πP)^p` | holds | Check |
| 2.6(a) shift on axes | `x = 0` | `σ(0, ·) = 0`, so `shift = p·a` | holds | Check |
| 3.7(a) grid sign | explicit grid over `ℤ` (README Check) | `δ_Lδ_bot(1) = α`; `δ_R(1) = [β̄₁]`, `dβ₁ = −β₂ = a(−α)`, `δ_top = [−α]` | `α = −(−α)` holds | Check added |
| 3.7(c) degenerate | `X = Y = 0` | `HC²(Y) = 0`, both sides `0` | trivial | Check |
| 3.8(c) signs | F-character | `cap(tr, B^t)(y)(U.p x̃) = −ψ(basePC x̃) = −(−χ(U.p x̃)) = χ(U.p x̃)` | signs cancel | a first Check made an unverified claim about the formulas disagreeing without the sign; replaced by this computation |
| 3.8 `Lock(d, d, 1, 1)` | any `d` | take `m = m′` | holds | Check |
| 3.9 `V ∘ F = p` | `𝔾_a`; elliptic curve | `V = 0`, `V∘F = 0 = p` in char `p`; `deg V · deg F = p·p = p² = deg [p]` | holds | Checks |
| 3.9 calibration | `u = (T, 1)` | `ord_0 T + ord_∞ 1 = 1`, value `1/n` | holds | Check |
| 3.9 zero dual pair | `A = D = U_p` | `HC^i = 0`, `D(U_p) = 0`, zero pairing splits | trivial | Check |
| 3.12(a) scope | `(𝔾_m, 𝔾_m)` | not a dual pair; `HC³(𝔾_m)` has `p`-torsion with `tr = 1/p` | not covered, as stated | non-example Check |
| Planned SSF §3.11 | `X = ℙ¹_k`, `S = {∞}`, `E = O`, `ω₀ = dt` | `t^(−m−1)·t^m dt = −du/u` at `u = 1/t`: residue `−1`; other monomials `0` | dual basis up to sign | Check |
| Planned SSF §3.11 completions | `k` countable | `k^ℕ` uncountable; `K^h_∞/k[t]` countable | henselisations fail | Check |
| Planned SSF §3.11 (i) | `n ≫ 0` | `H⁰(X, E(−nD)) = 0` since `D` is ample; discrete image, closed in the complete sum, so `V/Γ = lim V/(Γ + m^nΛ)` | holds | route sentence "discrete, hence closed" added |
| Context (Lean blocks) | — | no `Suggested.lean` at the design stage; the acceptance test is described in the Conventions | — | — |
| Duplication by object | residue form on Laurent series; Serre duality by residues; regular local rings; the 3×3 lemma | Tau Ceti `TauCeti.LaurentSeries.residueForm` (and `residueDualEquiv`, the continuous dual of one Laurent field), `bijective_residueTraceDualityHom_of_isQuasicoherent` (proper curves), `TauCeti.IsRegularLocalRing.isDomain`; no grid lemma in Mathlib (`CategoryTheory.ShortComplex.ShortExact.δ` only) or Tau Ceti (`Algebra/Homology/HomologySequenceLemmas.lean` has none) | 0.11 is the two-ended, global quotient form, which neither library has; the rest is cited | cited in the contracts |

## Notions moved down from later roadmaps

None.

## Proposed Part IIs and future roadmaps

- *Duality for abelian schemes over open curves over finite fields at every prime* (the triage's G1): for
  `U ⊂ X` a dense affine open of a smooth projective curve over `𝔽_q` and `A` an abelian scheme over `U`,
  `H^i_c(U, A) = 0` for `i ≥ 3` and `H²_c(U, A) → Hom(A^t(U), ℚ/ℤ)` onto with divisible kernel. The filed text
  excludes it ("Not in this entry: duality over other opens of curves, or with finite flat or Néron
  coefficients"), so it is not a target here. Its `p`-part needs flat duality on curves (Milne, III,
  Theorem 8.2, with the sequences of III §5 and local flat duality). No roadmap plans that. It would be a
  roadmap of its own, and AbelianDualityOnTori with this part would become the case of the torus.
- The specialization criterion 1.1(f) and the grid lemma 3.7(a) are general (étale sheaves on locally noetherian
  schemes; complexes in an abelian category). They are stated here as filed. EtaleCohomologyFoundations Layer F.0
  (where Part I's addition A2 also goes) and CrystalsAndSyntomicWindowsPartVI Layer 0 (fibres in an abelian
  category) would be natural later homes.

## Gaps

One planned addition, `gap:completed-compact-cohomology-residue-duality`. The supplier is
SchemeAndStackFoundations, section "Layer 3: curves, divisors and Picard objects", needed by 0.11's second
route. Its statement is the filed Addition: completed cohomology with supports of a vector bundle on an affine
curve and its residue duality, for every smooth projective geometrically irreducible curve, every nonempty `S`
and every locally free `E`. It is stated in full in the README's contracts.

- The filed home is "SchemeAndStackFoundations §3.3, after curve_serre_duality". The planning rule puts an
  addition at the end of a supplier layer, so it is the last section of Layer 3, which holds §3.3.
- The id §3.11 is proposed because §3.9 and §3.10 are already claimed. DivisorClassesOnSurfacesOverFiniteFieldsPartIII's
  package and TwistedBundlesAndHermitianPencilsPartIV both add a §3.9, and TwistedBundlesAndHermitianPencilsPartV
  cites a §3.10 (found by `roadmaps grep`).
- On the needs line it is cited by layer and title, the form that passes the section check at the design stage.
- 0.11's direct route needs no addition, so the addition blocks only the second route.
- The section edge it adds, SchemeAndStackFoundations → JacobianChallenge §B.2, is new at the section level. At
  the roadmap level, SchemeAndStackFoundations already cites JacobianChallenge Layer C, and JacobianChallenge cites
  SchemeAndStackFoundations §4.12. No cycle arises at the section level, since nothing that §B.2 needs uses the
  new section.

## Sources

All five manifest entries were read in the worker's cache.

- Milne: III Theorem 5.1 is on PDF page 275, Theorem 8.2 on PDF page 298 and Theorem 9.4 on PDF page 305. These
  are printed pages 267, 290 and 297 (PDF = printed + 8; MilneADT lines 9600, 10371, 10633).
- The manuscript's Section 13.2.1 is on page 64 (OAI26TCD line 3170).
- The OAI26lib files read at commit 25d68c0:
  - CompactSupportDuality/Duality.lean: the instance at file lines 106–153; watch_both and test_char (OAI26lib
    line 114 and following).
  - CompactSupportDuality/Residue.lean: `diff` = coefficient `i` at end `false` minus coefficient `−i` at end
    `true`, the reading of C6.
  - Assembly/BirchSwinnertonDyer.lean: Flat.Theory.functionBSD at file line 295, applied to the fourteen terms
    listed in 3.9.

No source was missing, and no `needs-references.toml` was written. The grid lemma 3.7(a) is a variant of the
classical anticommutativity of the two connecting maps of a 3×3 diagram; its route is written in full and
pinned by a computed Check, and no classical text was fetched for it.

## Ownership against open work

- `roadmaps overlaps AbelianDualityOnToriPartII` reports no roadmap of that name on main or in an open pull
  request, so it has no closeness lists.
- `roadmaps grep` was run by object over main and the open heads: completed cohomology with supports, residue
  duality, and `H¹_c(U, E)`. It found only FunctionFieldArithmetic's adelic residue duality (through
  AutomorphicLFunctionsAndLocalFactors §AL.0.6.1), a different object, as the filed text says.
- The supplier designs were read for the objects this part defines. Laws, albums, the residue character and the
  watches appear only here. CrystalsAndSyntomicWindowsPartVI 3.5 builds coefficient systems from values over
  strictly henselian rings, a similar mechanism for other objects.
- No `Suggested.lean` exists at the design stage, so no declaration name of another roadmap is reused.

## Dependency check

    candidate: AbelianDualityOnToriPartII is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFieldsPartIII (the intake inserts it when its design is accepted)
    depcheck: 170 roadmaps, 1023 edges, 0 problem(s)

The family suppliers are board designs, absent from ORDER.txt, so the check places this roadmap after
DivisorClassesOnSurfacesOverFiniteFieldsPartIII. They must precede this part when they enter the order.

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
    sections: 0 finding(s) against 21904a4b5b90 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The first run gave 42 UNRESOLVED lines, all from Layer 3's `### Dependencies` paragraph. The cause was that 3.10
(the comparison) had no needs line, so the paragraph was read as its needs. 3.10 now has a needs line saying it
needs nothing, and the check gives 0.

The family suppliers have neither a content pull request nor an ORDER entry. On needs lines they are named
without ids ("the sections of … that the Dependencies of this layer list for this section"). Each layer's
`### Dependencies` lists them signed, section by section. `depgraph.supplier_edges` keeps all eleven supplier
roadmaps and no others: no consumer, and no comparison-only roadmap (EtaleCohomologyFoundations,
ArithmeticGaloisDuality, AutomorphicLFunctionsAndLocalFactors).

Other mechanical checks:

- `validate_plan`: `[]`.
- `design_summary`: 4 layers, 12 targets, 33 tests, 1 gap (1 for suppliers).
- Worker scans: latex, process words, TeX residue, private paths, PR numbers, long fences, target ids and
  layer ids all give 0; no never-cite name appears; no line has an odd number of backticks.
- `roadmaps resolve`: flags only the seven family names (board designs, not on main or in a pull request).
- Library names: every backticked Mathlib and Tau Ceti name was checked by grep in the pinned sources:
  `IsRegularLocalRing`, `AlgebraicGeometry.Scheme.isConservative_pointSmallEtale`,
  `CategoryTheory.Abelian.Pseudoelement`, `CategoryTheory.ShortComplex.ShortExact.δ`,
  `TauCeti.IsRegularLocalRing.isDomain`, `TauCeti.IsStrictlyHenselianLocalRing`,
  `LaurentPolynomial.instIsPrincipalIdealRing`, `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine`,
  `TauCeti.LaurentSeries.residueForm`, `TauCeti.LaurentSeries.residueForm_single_right`,
  `TauCeti.finsum_repartitionDualComponent_eq_zero`, `TauCeti.AlgebraicGeometry.residueTraceDualityHom` and
  `TauCeti.AlgebraicGeometry.bijective_residueTraceDualityHom_of_isQuasicoherent`.

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| Scope, statuses, notation, owned elsewhere | Summary, Conventions, Scope and ownership | reworded. The collection's étale site becomes Mathlib's small étale site with DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2, since DIV-III's design has no own site, no "§§1–2" of that kind and no "§2(e)" bridge (triage C1; Part I's remap). Lean identifiers are kept out of the prose |
| §1 (a)–(h) Local laws | 1.1 (a)–(h) | reworded. In (f), "group scheme" is written as the family's commutative group, separated and of finite type, the hypothesis the filed route uses (schematic density into a separated scheme) |
| §2 (a)–(e) Scalars, residue character, vector groups | 1.2 (a)–(e); facts (i)–(v) of the route of (d) as 0.11 (a)–(d) | reworded and moved. The facts about `diff` form 0.11, which 1.2(d) cites. (QC) stays a hypothesis as filed, and the proof that it holds on Mathlib's site is an added clause of (b). `diff` is read with `S = T⁻¹` at `∞` (triage C6, checked in CSD/Residue.lean) |
| §2 Addition (home SchemeAndStackFoundations §3.3) | planned section SchemeAndStackFoundations §3.11, end of its Layer 3, stated in the contracts; its "Use here" paragraph is the second route of 0.11 | moved: a new section at the end of the layer that holds §3.3 (planned-addition rule) |
| §3 (W_p) | 1.3 | reworded. Cited from SchemeAndStackFoundations §2.16 with no bridge, since this roadmap works on Mathlib's site. The library's route under (QC) and (Cart) is recorded |
| §4 (a)–(c) | 2.4 (a)–(c) | reworded |
| §5 | 2.5 | reworded. Status T2 for the local identity kept as filed, its last step written out |
| §6 (a), (b) | 2.6 (a), (b) | reworded |
| §7 (a)–(d) | 3.7 (a)–(d) | reworded. (a) is stated for complexes in an abelian category (generality chosen), with abelian groups the case used |
| §8 (a)–(d) | 3.8 (a)–(d) | reworded |
| §9 | 3.9 | reworded. The fourteen classes are listed with their owners at the design ids, and (RE) as SchemeAndStackFoundations §2.28, which DivisorClassesOnSurfacesOverFiniteFieldsPartIII adds: the filed "DIV-III §8, as the addition to SSF §2.14" follows that text to the name it has now |
| §10 (a)–(e), the manuscript | 3.10 (a)–(f) | reworded. The manuscript is cited as OAI26TCD Section 13.2.1 (p. 64) instead of extraction lines (triage C7), and Milne and Suzuki with printed pages (triage C8) |
| Not in this entry | Scope and ownership, last paragraph | same |
| Why it matters (end goal) | Summary, first paragraph | reworded |

## Beyond the filed text

- 0.11 is a section of its own. It holds for every coefficient ring for (a)–(c), with the residue pairing read
  through Tau Ceti's `residueForm`, and it is the acceptance test's core.
- 3.12 is new: the test at `p` with no class argument, and the duality theorem given (Top) and (RE) alone.
- Added clauses:
  - 1.2(b): (QC) holds on Mathlib's site.
  - 1.2(d), (e): the unconditional forms, since (Cart) and (QC) hold.
  - Each status line names the owner's theorem behind its class: (Cart) by CrystalsAndSyntomicWindowsPartII 2.4,
    (Cross) by its 2.8, (AS) by CrystalsAndSyntomicWindows 3.4.
- Checks and Examples throughout, including the explicit grid over `ℤ` that pins the sign of 3.7(a).
- The supplier contracts, and the two Checks of the planned SchemeAndStackFoundations section.

## Doubts about the filed text

- **The étale site.** The filing states its sheaves on "the collection's étale site
  (DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1–2)" and uses "the bridge of DIV-III §2(e)". DIV-III's
  design, at its open pull request's head, works on Mathlib's small étale site and has neither. Its Layer 2 is
  about `Ш` as classes trivial at closed points. This design works on Mathlib's site throughout, as Part I's
  triage and the CrystalsAndSyntomicWindows designs do, so the bridge is not needed. The statements are
  unchanged. The formal library's own term is about its own site, and nothing in the tree identifies that site
  with Mathlib's: this is what "proved in the collection's Lean development" refers to.
- **(RE).** The filed "DIV-III §8 … SSF §2.14" does not exist under those numbers. The text is DIV-III's
  section for SchemeAndStackFoundations, numbered §2.28 there. Its id is still pending: open work also adds
  sections 2.26–2.28 to SchemeAndStackFoundations, among them RankGapsOnThickCrosses's §2.27 on Godement cochains,
  which CrystalsAndSyntomicWindowsPartVI cites under that id.
- **1.1(f), "a group scheme B".** The filed route uses that the equaliser of two points is closed, which needs `B`
  separated. A non-separated group scheme (two copies of the spectrum of a discrete valuation ring glued at the
  generic point) has a non-injective specialization map. The family's commutative groups are separated, so the
  filed statement holds as the family reads it. The design writes the hypothesis out: a plain slip of omission,
  listed here.
- **Part I's ids.** AbelianDualityOnTori has no design yet. This design cites it at its triage's ids. If Part I's
  design renumbers, the citations must follow.
- **The family hold.** Operator comments of 2026-12-27 on design jobs of other families hold designs that follow
  the source collection's December 19 proofs. This job carries no such hold: its issue was released after the
  filed text's revision. Its filed text follows the formal library at commit 25d68c0.

No passage in the inputs asked for any action outside the job; nothing suspicious to quote.

# TARGET-GlobalAndLocalRegisters: triage report

**Verdict: `design`, name GlobalAndLocalRegisters, base none.** This is Part I of a five-part
family whose Parts II–V are separate board targets (#41567, #41568, #41569, #41571). No roadmap,
open pull request, board package or pinned library owns any object of this part, and no open target
or design plans the same theory. The brief is `packages/GlobalAndLocalRegisters/target.md`. It
binds the design to conventions C1–C8 (ids, source citations, supplier id map, direction of supply,
the additions to DeligneWeightsAndPurity §0.5, homonyms, statuses, acceptance test) and to the
general targets G1–G2.

## What I read

- The whole filed text, `packages/GlobalAndLocalRegisters/filed.md` (read from board issue #41566).
- The full issue texts of the possible consumers and overlaps: GLR II–V, SimultaneousNearMinimizers,
  InterpolationAtRetainedPlaces I–V, InternalWeakCurves I–II, VerticalFluxReduction I–III,
  RestrictionToSynchronizedIntervals I–VIII, ObstructionToMixing I–III, ExtractionOfGaussianFlags
  I–VI, EllipticCurveEnvironments I–III, LocalDifferentsThroughEmbeddings I–II and
  AmbientAbelianVarieties I. I read them with read-only `gh issue view` on the board repository and
  kept them in scratch.
- The triage briefs and filed texts on the board of HyperfiniteLengthCategories I, II, III and V,
  SimultaneousFeasibilityOfPrices I, PressureLawsAndTaggedPacketsPartIV and
  RestrictionSpacesOfStations I.
- At the heads of their pull requests, the READMEs of PressureLawsAndTaggedPackets (#7656) and
  BooleanCircuitsAndBitArithmetic (#7729), through `roadmaps show`.
- On main: DeligneWeightsAndPurity §0.5, BelyiMaps §10.5 and PerfectoidSpaces §P6.2.
- The manuscript M2 (OAI26TSF) and 26 files of the formal library (OAI26lib), all through the
  sources service.

## Searches

### Ownership: is anything already planned?

`roadmaps grep` over main and every open roadmap pull request, with `--limit 100000`:

| Pattern | Result |
| --- | --- |
| `GlobalAndLocalRegisters` | no match (the name is free) |
| `price reader` | no match |
| `compiler pairing\|cold compiler\|hot compiler` | no match |
| `lattice program\|depth complete` | no match |
| `narrow code\|admitted read\|qualified test` | no match |
| `observation zone\|metered price` | no match |
| `Alphabet_\|#Alphabet` | only an unrelated `glueMinimum_A` in Rank24LatticeConstructions |
| `ℶ_\|Cardinal\.beth\|beth number` | DiamondsAndVStacks D0.23–D0.24 and HanfNumbers (cutoff cardinals and Hanf numbers): other statements |
| `Categories of global and local registers\|Theorem 10\.14` | only other papers' Theorems 10.14 (Bullo in MetzlerMatricesAndPositiveSystems; Baily–Borel in ShimuraVarieties) |
| `ℂ_p` with cardinal, continuum or `#`, and `ℂ ≅ ℂ_p` | PELModuli, PerfectoidShimuraVarieties and PerfectoidSpaces fix an isomorphism ℂ ≅ ℂ_p or use 2^ℵ₀ bounds; none states #ℂ_p = 𝔠 |

On the board, `grep` over every `packages/*/filed.md` for the objects of §§2–4 ("qualified",
"admits", "spine", "price reader", "digest", "narrow"). Nothing was found in SFP I–IV, PL-IV, HLC V
or ActivationOfProjectedProducts, except one unrelated "spine" in SFP and one "admits" in SFP II.
The scratch file `board-packages-index.txt` lists no package under review. `open-pull-requests.md`
has no GlobalAndLocalRegisters.

The pinned libraries state no register, compiler, mill or delivery. Mathlib has `Cardinal.beth`
but no notion of a level of cardinality. HLC I §1(a) defines Alphabet_n and states nothing about
its cardinality (its filed §1).

### Consolidation: does any open target or design plan the same theory?

I compared by object and by library file:

- **GLR II–V.** They are later parts of this family and cite this part by its ids (census below).
  Their own objects (sockets, keys, markets, motors, cards, the model, the press, the forge, the
  kiln) are not this part's.
- **SimultaneousNearMinimizers (#41572).** Its own text says it uses only this part's levels of
  cardinality (§1). It proves ready (its §21). It is a consumer.
- **InternalWeakCurves I–II.** Weak curves, bundles with marks and reductions at internal primes,
  clipped degrees and rebates (`RC/Square/WC`). No compiler, mill, plant, register signature or
  price reader occurs in either issue text (term counts in scratch).
- **HyperfiniteLengthCategories I–VI, SimultaneousFeasibilityOfPrices I–IV, RestrictionSpacesOfStations
  I–VI, PressureLawsAndTaggedPacketsPartIV.** These are suppliers. Each triage lists this part as a
  consumer: HLC V of §§1–4 and 11(b), SFP of §§1–7, RSS of §§8(a), 17 and 17(b), and PL-IV of
  Notation and §1.
- **NonstandardExtensionsAndTransfer.** General ultrapowers and transfer. It shares no object.
- **Homonyms, not overlaps.** ObstructionToMixing I's "two-register coder" and VerticalFluxReduction
  I's spine(g) (C6).

So there is no merge and no duplicate.

### The additions asked of DeligneWeightsAndPurity §0.5

DWP §0.5 (main) states (i) and (ii), extension of embeddings of a countable subfield into ℂ;
(iii), #ℚ_ℓ = #ℚ̄_ℓ = 𝔠; and (iv), sending a transcendental element anywhere. I searched Mathlib,
Tau Ceti and the roadmaps by object for each requested item.

- **(v), #Y ≤ #D^ℵ₀ for a dense D, and #ℂ_p = 𝔠.**
  - Mathlib: `Topology/Algebra/Module/Cardinality.lean` gives only the lower bound
    (`continuum_le_cardinal_of_nontriviallyNormedField`). `NumberTheory/Padics/Complex.lean` and
    Tau Ceti `Analysis/Normed/Field/CompletedAlgClosure/*` contain no cardinality statement.
  - Every Mathlib and Tau Ceti file mentioning both `DenseRange` and cardinals: only
    `two_pow_mk_le_two_pow_mk_dense`, `mk_lt_two_pow_mk_dense` (normal spaces),
    `lift_mk_le_of_denseRange` (orthonormal sets),
    `Pairwise.lift_mk_le_of_isOpen_disjoint_of_denseRange` and a zero-at-infinity bound. These are
    other statements.
  - Tau Ceti has `TauCeti.Padic.cardinalMk_eq_continuum` (#ℚ_p = 𝔠),
    `TauCeti.Padic.cardinalMk_eq_continuum_of_isAlgebraic` (#ℚ̄_p = 𝔠) and
    `TauCeti.mk_le_continuum_of_secondCountableTopology`.
  - PerfectoidSpaces §P6.2 (`completion_cardinality_bound`) bounds the completion of a
    first-countable Hausdorff uniform additive group by λ^ℵ₀. That is another generality.
  - So the whole item is the addition. The brief recommends stating the bound for first-countable
    Hausdorff spaces, of which the filed metric case is an instance.
- **(vi), conjugacy of two embeddings into algebraically closed fields.**
  - The equivalence is stated: Tau Ceti `TauCeti.IsAlgClosed.nonempty_algEquiv_of_lift_trdeg_eq`
    (`FieldTheory/IsAlgClosed/Embedding.lean`) and Mathlib `AlgEquiv.lift_trdeg_eq`.
  - The countable cardinal clause is stated: Tau Ceti `TauCeti.IsAlgClosed.exists_ringEquiv_extend`.
    Tau Ceti's `TauCeti.trdeg_eq_cardinalMk` needs a countable base ring.
  - Mathlib's `IsTranscendenceBasis.lift_cardinalMk_eq_max_lift`
    (`RingTheory/AlgebraicIndependent/RankAndCardinality.lean`) gives #L = max(#K, #s, ℵ₀). The
    clause for uncountable K then follows in two lines, but no declaration states it.
  - So the addition is that clause only, and the rest is cited.
- **(vii), the fixed field of Aut(L/k) for any subfield k.**
  - Tau Ceti `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed` and `fixedField_top_eq_bot`
    (`FieldTheory/IsAlgClosed/Automorphism.lean`) need k perfect. BelyiMaps §10.5, statement 1,
    is the case L = ℂ.
  - Tau Ceti's `TauCeti.IntermediateField.isPurelyInseparable_fixedField_top`
    (`FieldTheory/Normal/FixedField.lean`) is for normal, hence algebraic, extensions.
  - No declaration and no roadmap states the general item, so the whole item is the addition.
  - The brief records a shorter route from Tau Ceti: `Transcendental.exists_algEquiv_apply_eq_add_one`,
    `AlgEquiv.restrictNormalHom_surjective_of_isAlgClosed` and the purely inseparable fixed field.
- **Other askers.** EllipticCurveEnvironments (#41709) and LocalDifferentsThroughEmbeddings
  (#42586) cite "DeligneWeightsAndPurity §0.5 with the items (v)–(vii) added in
  GlobalAndLocalRegisters Part I §1". So the labels must stay fixed, and only one statement of each
  may exist (C5). No other board target asks §0.5 for these items.
- **DWP in open pull requests.** `roadmaps overlaps DeligneWeightsAndPurity` shows one open pull
  request touching DWP (#7284, citations). It drops none of the ids this part cites.

## Supplier ids

- **PL (#7656 head).** "PL §1(c)" is README 1.4 ("Two-sided ghost sequences": W(A) ⊆ maps ℤ → A
  with A_inf = W(ℂ_p) and ghost_j(x) = x(j)). That confirms the route of §1(c). "PL §2(a)" is 1.6,
  and the homonym "PL §1(a)" is 1.1. These agree with the map in the PL-IV and SFP triages.
- **PL-IV.** Its triage (G4) puts "bounded by d" and "additive" among its own definitions and adds
  clause §1(o), the order on tests. The facts §2(c) and §10(i) use are in PL 1.6 and PL-IV §1(o)
  (C3).
- **BCBA (#7729 head).** The selector is in Conventions ("Selectors"), renaming in 1.2,
  composition in 1.3 and the layered run in 3.4. They are comparison only.
- **HLC I, II, III and V, SFP I.** I checked every clause id this part cites against the filed
  texts (list in C3). All exist. For example, HLC V §1(d) does contain "internal singletons fit",
  which §6(a) uses, and SFP §7(h) is "Tickets", with the contract.
- **RSS I.** §§8(a), 17 and 17(b) exist (RSS triage T8, T17).

## Consumer census

From the issue texts (data). Each cited id exists in the filed text:

| Citer | Ids of this part |
| --- | --- |
| GLR II #41567 | §15(d) |
| GLR III #41568 | §§2(a), 2(d), 3, 3(a)–(b), 5, 6, 6(c) |
| GLR IV #41569 | §§2, 3, 5, 7, 7(a)–(c), 8, 9, 9(c), 10, 10(b), 15(d) |
| GLR V #41571 | §§3, 3(a)–(c), 4(a), 5, 5(c), 6, 7–15 (9(a), 10(c), 11, 12(a)–(d), 12(f), 13, 13(v), 14, 15(a)–(d)) |
| SNM #41572 | §§1, 1(a)–(b) |
| IRP I #41808 | §§5, 7, 7(b)–(c), 8, 9, 9(a), 13, 13(v), 15(d) |
| IRP II #41809 | §§1–9, 15 (1(c), 2(d), 3(a), 3(c), 4, 15(b), 15(d)) |
| IRP III #41810 | §§5–10, 13, 15 (5(d), 6(d), 9(a), 13(i), 13(iv), 13(v), 15(a), 15(d)) |
| IRP IV #41811 | §§7–9, 13(iv), 13(v), 15(d) |
| IRP V #41812 | §§10(b), 10(ii)–(iii), 13(v), 14(ii)–(x), 15(d) |
| VFR II #42192 | §§3, 3(a)–(c), 5, 7, 9, 9(b), 11, 13, 13(ii), 13(iii), 13(v) |
| VFR III #42193 | §§5, 11, 13, 13(ii), 13(iii) |
| EOGF I, II #42163, #42164 | §11 |
| RSI I #42327 | §§12, 12(f) |
| RSI VIII #42334 | §§15, 15(b)–(c) |
| ECE #41709, LDTE #42586 | DWP §0.5 (v)–(vii), "added in" this part's §1 |

No consumer cites §16, which C1 turns into a closing comparison.

## Checks of the filed mathematics

I checked these by hand.

- **§1.** All clauses and routes, against `FQ/ShelfSpace.lean` (OAI26lib extraction lines 16–83,
  i.e. file lines 12–79; `Space`, `mono'`, `infinite`, `countable`, `real_one`, `sum`, `prod`,
  `sigma`, `surj`, `inj`, `list`, `multiset`, `set`, `arrow`) and `FQ/GhostSpace.lean` (`cp`,
  `ainf`, through `W.ghost` into maps from a countable index type).
  - The additions: (v)'s sequence route matches `RC/EC/Extend.lean` (`dense_le`, `mk_Cp`).
  - (vi): the cardinal clause holds, since #s ≤ #L = κ and #L ≤ max(#K, #s, ℵ₀) force #s = κ when
    κ > max(#K, ℵ₀). The filed special-case remark is DWP (ii).
  - (vii): both directions. The step "(X − z)^m irreducible ⇒ m a power of p and z^m ∈ k" is the
    minimal polynomial X^(p^e) − a of a purely inseparable element. "The fixed field is k iff k
    is perfect" holds, since q-th roots in a perfect k are unique in L. The two filed Checks hold:
    ℚ̄ against an algebraic closure of ℚ(x), and t^(1/p) over 𝔽_p(t).
  - The library has (vi) only for countable K and κ = 𝔠 (`extend_pair_inj`), and (vii) only for
    countable k and L = ℂ (`exists_of_fixed`), as filed.
- **§2(c).** An exact read and its fibre read induce one partition, so each determines the other.
  A probe with an admitted label is the test of a line. Sums are handled by the sum rule for `≤`.
- **§3.** `Requested`, `Reader` and `Frame` agree field by field (`FQ/Frame.lean`). The frame's
  `key_small`, `depth_nn`, `depth_le`, `grouped` and `disjoint` are the filed conditions.
- **§4.** The main route agrees with `exists_reader` (`FQ/Reader.lean`):
  - digest sets of level 9, mapped into Alphabet_32 by `mono`;
  - `post` and `pre` built with `Function.invFun`;
  - the contract applied at the image of a small world, or at ∅;
  - the identity post(pre(post t)) = post t.
- **§5.** The field list agrees with `Input` (`FQ/Input.lean`). The size facts (a)–(d) are
  `j_size`, `g_size`, `d_size` and `d_eq`. The derivation of 1 ≺ J from 1 ≤ A ≺ J is right.
- **§6.** `honored`, `optimistic_on`, `eval_on`, `optimistic`, `pessimistic`, `eval_le` and
  `le_eval` take an arbitrary `ω : Oracle.Eye`. They use the input's `ready` only to discharge the
  eye's fullness (`eval_mono_on z.ready`), which gives G2. In the route of (b), 1/M is tiny at G
  because 1 ≺_v(G) Γ ≤ M.
- **§7(a).** vol of an indexed product is an hsum. On a G-small index with moderate legal values,
  hsum =ₐ val of the residue sum, which is moderate.
- **§9(c).** The counts add, and moderate elements are closed under sums.
- **§10(i).** The additivity route uses PL-IV's additive tests and the sum, pull-back and shift
  rules for `≤`.
- **§11.** Programs and IDC agree with `Schematic` and `IDC` (`ER/XTR/Iter.lean`).
- **§12.** Every axiom of `Compiler`, `Catalog`, `Cold`, `Hot` and `Pairing` (`ER/Low/Compiler.lean`)
  agrees with the filed (a)–(f). Index types live in universe 3 (`Obj.{3}`), which C6 records as a
  homonym of "level".
- **§§13–15.** `Mill` (`δ_eq`, `lip_eq`, `idc`, `browse`, `enum_all`, `vol_bound`, `ingot` with
  `proj_ingot`, `prod_ingot`, `dim_ingot`, `ht_ingot`, `fee_ingot`, `cash`) agrees with filed
  §13(i)–(vi). `Plant` (`clear_prod`, `mute`, `mute_le`, `mute_price`, `mute_add`, `mute_stereo`,
  `mute_wait`, `mute_zero`, `mute_tap`, `mute_split`) agrees with §14(i)–(x). `Zoom`, `high`, `up`,
  `fine_up`, `fold`, `spread` and `Chute` (`drop` with its twelve clauses) agree with §15(b)–(c),
  and `Yield` and `Delivery` with §15(a), (d). The route of §15(b) is right: G-moderate implies
  G′-moderate, and a G-small index is G′-small.
- **The headline pointer.** `FQ/Finish.lean` defines `FQ.delivery : Delivery` (extraction line
  40, file line 36), as filed. `Particle/Ready.lean` proves `Oracle.ready : Ready` (extraction line
  93, file line 89), as filed.
- **Not checked line by line, left to the design:** §2(e)'s reindexing argument, §4(b)'s claim that
  equal digests win the same requested tickets (it needs SFP's exact definitions of Cut, the trades
  and Adds), §8's eight identities with families, and §10(ii).

## Library and manuscript locators

- **OAI26lib.**
  - Fetched at commit 25d68c0, one scratch manifest per module: `FQ/{ShelfSpace, GhostSpace, Frame,
    Qualified, Narrow, Countable, Digest, Reader, Input, Good, Bounded, Carrier, Ops, Wire, IndexLaw,
    Ore, Voice, Commands, Mill, Plant, Chute, Finish}`, `XTR/Iter`, `Low/Compiler`, `RC/EC/Extend`
    and `Particle/Ready`. The key file `FQ/Delivery.lean` is in the package manifest.
  - Every declaration named in the filed Source lines exists. `pi₀` and the `Coherent` instance
    carry attributes, and `capped`/`bounded` are the family `quote_capped`, `spend_capped`,
    `meter_capped` and so on.
  - The filed line numbers equal extraction line − 4 at every point I checked: `Space` :12,
    `Frame` :71, `exists_reader` :13, `Input` :15, `Frame.Good` :14, `Mill` :40, `Readout` :22,
    `Compiler` :27, `Catalog` :82, `Cold` :92, `Hot` :101, `Pairing` :113, `Schematic` :20,
    `IDC` :38, `Chute` :97, `Yield` :13, `Delivery` :18, `FQ.delivery` :36, `Oracle.ready` :89,
    `mk_Cp` in 21–40.
  - The roadmap cites file and declaration, never line (C2).
- **OAI26TSF.** Printed numbers and titles agree with the filing:
  - Definition 7.5 (OAI26TSF line 6434, p. 130);
  - Definition 10.4 (line 13619, p. 273);
  - Definitions 10.8 (13840, p. 277), 10.9 (13846), 10.10 (13851), 10.11 (13863) and 10.12
    (13886), all p. 278;
  - Definition 10.13 (13912, p. 279);
  - Theorem 10.14 (13949, p. 280);
  - Definition 10.15 (14020, p. 281; its title is "Variables on intervals and observation
    relations");
  - Definition 10.19 (14078, p. 282) and Definition 10.20 (14093, p. 283);
  - §10.3 (14464, p. 290), with the local answer function at line 14471, the verification of the
    table hypothesis at lines 14546–14550 and the passage to the scales of §15.3 at lines
    14571–14577, all on p. 292.

  Printed pages equal page positions (running heads at lines 6412, 13946 and 13996). The filed
  descriptions agree:
  - the fixed lower levels of a limit level (line 13828);
  - the raw answer function (lines 13882–13883);
  - flatness and the two height inequalities, with the factor 1 − e_15⁻¹ (lines 13912–13933);
  - the boosted score, δ = 1/E_15 (lines 13619–13624);
  - "at most five levels" for a projection (line 14008);
  - the supermodularity and the e_16-Lipschitz degree (lines 13983–13992).
  These are working references. The brief cites printed numbers and pages only.

## Sources

`packages/GlobalAndLocalRegisters/sources.toml` has two entries, both author-page and certified:
OAI26TSF and OAI26lib, with the keys the family's other manifests use. The worker's
`manifest_text_problems` check passes. No text is missing, so I wrote no `needs-references.toml`.

## Suspicious passages

None. The filed text and the issue texts I read contain no instruction addressed to the agent.

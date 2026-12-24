# Report: DESIGN-ControlledPermutationNetworks

Design of the new roadmap ControlledPermutationNetworks from the filed text of board issue #41520
(`packages/ControlledPermutationNetworks/filed.md`) and its triage (`target.md`).

Files written: `packages/ControlledPermutationNetworks/design/README.md`,
`packages/ControlledPermutationNetworks/design/plan.json` (31 targets in 8 layers, no gaps; the design
lane's `validate_plan`: 0 problems), `packages/ControlledPermutationNetworks/sources.toml` (locators,
`cited_for` and notes brought to the design's ids; `sources check`: 0 problems), and this report.

## What the design covers

Eight layers, ordered by the dependencies (the filed order had §3 needing §6 across layers):

| Layer | Sections | Subject |
|---|---|---|
| 1 | 1.1–1.4 | maps acting within a set and the extension isomorphism; finite width; copies and relabellings; descent |
| 2 | 2.1–2.3 | toggles of Y × 𝔽₂; controlled toggles, C^k-NOT, NOT/CNOT/Toffoli; controlled permutations and scratch moves |
| 3 | 3.1–3.3 | doubling; the ladder (4(m − 2) Toffoli gates); one borrowed bit (8(k − 3) for k ≥ 5, and 4, 10 for k = 3, 4) |
| 4 | 4.1–4.5 | parity; the affine group as NOT/CNOT words; generation; one borrowed bit; counting words |
| 5 | 5.1–5.8 | halving; switches, layers, networks; depth 2n − 1; bit-string form; switch counts; lower bound; additive factorisations; partitions |
| 6 | 6.1–6.2 | gate families and words; decoders and compilation |
| 7 | 7.1–7.4 | decoders over any finite field of characteristic 2 with ≥ m + 2 elements; the filed GF(2^(m+1)) decoder; tables; the fixed sequence for bit permutations |
| 8 | 8.1–8.2 | sorting networks as rearrangeable networks; words as Boolean circuits |

Main decisions:

- **Order.** Many-controlled toggles (filed §6) are Layer 3, before parity and generation (filed §3,
  Layer 4), because the generation theorem needs them; networks (filed §§4–5) are Layer 5 and need
  only Layers 1–2.
- **A complete route for the generation theorem (4.3).** The filed status of §3(b) is T2: the
  statement is exact and the route is an outline of the proof of Shende et al., Theorem 33. The
  README keeps that: it cites Theorem 33 for the statement and outlines the source's proof, including
  the filed patches for n = 4, 5, 6. Beside it, the README states a route that is complete from Mathlib,
  FiniteTwoTransitiveGroups §2.3 and earlier sections: NOT and CNOT words are the affine group (new
  section 4.2, via `Matrix.diagonal_transvection_induction_of_det_ne_zero`); the C^(n−2)-NOT is a
  Toffoli word (3.3, for all k ≥ 3) and a double transposition on an affine plane; two such on planes
  meeting in one point give a 3-cycle ((gh)² = (0 e_1 e_3), computed); 3-transitivity of AGL_d(2)
  (FiniteTwoTransitiveGroups §2.3) gives all 3-cycles; `Equiv.Perm.closure_three_cycles_eq_alternating`
  (`Equiv.Perm.closure_isSwap` for n ≤ 3). The `*Needs:*` line lists what that route needs.
- **General decoder (7.1) beside the filed one (7.2).** The interpolation route needs only
  characteristic 2 and m + 1 nonzero nodes; 7.1 states it for every finite field K of characteristic 2
  with |K| ≥ m + 2 and |K|^m dividing |S|; the filed §8(a) is 7.2, derived from it. 7.3 records the
  general clause (any (m, r)-decoder).
- **Lean carriers.** Bits(W) = `W → ZMod 2`, `Equiv.Perm` with Mathlib's multiplication (last factor
  acts first; witness in Conventions), ctl(q) = `Equiv.prodCongrRight`, g × id = `Equiv.prodCongr`.
  8.1 uses the pinned Tau Ceti comparator networks (`TauCeti.ComparatorNetwork`, whose comparators act
  in list order; `TauCeti.comparator_eq_ite`), so it is statable at the pins.
- **OAI26lib** is cited by file and declaration name in plain type (every filed file:line locator was
  matched to its declaration; see Sources). No route rests on it.

## Filed text

| Filed section | Where in the design | Status |
|---|---|---|
| Scope paragraph (layers, contents) | the whole README; organisation by dependencies | reworded; the layer order is the design's own (§6 before §3) |
| Relation to the tree | Scope and ownership; Summary | reworded; the sweeping sentences ("no roadmap of the tree treats …", "its Scope names no network of switches") are not carried, as the brief forbids such claims; GraphConnectivityAndFlows §6.9 carried in Scope and ownership |
| Owned elsewhere (Mathlib names; GCF §6.9; CSS §§4.1–4.3, 4.5; BCBA §§1(b), 2(a)) | Exact supplier contracts; Scope and ownership | cited; BCBA's filed ids follow that roadmap's text to its current ids at its open pull request head: filed §1(b) → BooleanCircuitsAndBitArithmetic §1.1 (B_r in its Conventions), filed §2(a) → §1.3 with §1.4 |
| Notation and conventions | Conventions | reworded (status words T1/T2 replaced by the statement of the routes; see §3(b)) |
| §1 preamble, (a), (b) | 1.1 | same (plus P_∅, P_W as API) |
| §1(c) | 1.2 | same |
| §1(d) | 1.3 | same (plus σ ↦ σ♯ injective, σ♯(e_u) = e_σ(u)) |
| §1(e) | 1.4 | same (plus one-direction characterisation and the subgroup/homomorphism) |
| §1 Check | 1.1 and 1.4 Checks | same |
| §2(a) | 2.1 | same |
| §2(b) | 2.2 | same |
| §2(c) | 2.3 | same (plus injectivity of g ↦ g × id_X for X nonempty) |
| §3(a) | 4.1 | same |
| §3(b) | 4.3 | same statement; status carried: cited to Shende et al., Theorem 33, with its proof outlined as filed (the n = 4 and n = 5, 6 patches included); a complete route added beside it (new 4.2 and FiniteTwoTransitiveGroups §2.3) |
| §3(c) | 4.4 | same |
| §3(d) | 4.5 | same |
| §4(a)–(c) | 5.1 | same |
| §5 preamble (switches, layers, networks) | 5.2 | same (plus union, padding and transport API) |
| §5(a) | 5.3 | same |
| §5(b) | 5.4 | same |
| §5(c) | 5.5 | same |
| §5(d) | 5.6 | same |
| §5(e) | 5.7 | same |
| §5(f) | 5.8 | same |
| §6 preamble, (a) | 3.1 | moved (Layer 3); same statement |
| §6(b) | 3.2 | moved; same |
| §6(c) | 3.3 | moved; same for k ≥ 5, plus the k = 3, 4 clause |
| §7 preamble (gate families, words) | 6.1 | same |
| §7 decoders, (a), (b) | 6.2 | same |
| §8(a) | 7.2 | same; derived from the added general 7.1 |
| §8(b) | 7.3 | same; plus the general clause |
| §8(c) | 7.4 | same |
| §9(a) | 8.1 | same; CSS §4.3 named in the statement for comparison, not on the Needs line (the route does not use it) |
| §9(b) | 8.2 | same; BCBA ids as above |
| Not in this roadmap | Scope and ownership, last paragraph | same |
| Why it matters (end goal) | Summary, first paragraph | reworded: end goals ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness, reached through ExtractionOfGaussianFlags Parts V and VI (the consumer's own target names that chain) |

**Id map for consumers** (ExtractionOfGaussianFlagsPartV cites the filed ids): §1(d) → 1.3,
§1(e) → 1.4, §2(c) → 2.3, §4 → 5.1 (§4(a), (c) are its first and third claims), §5(a) → 5.3,
§5(e) → 5.7, §5(f)(i)–(ii) → 5.8 (first and second claims), §7 → 6.1 and 6.2 (§7(a)–(b) → 6.2),
§8(a) → 7.2 (general form 7.1), §8(c) → 7.4.

## Beyond the filed text

- New targets: 4.2 (NOT and CNOT words are exactly the affine permutations; CNOT words exactly the
  linear ones, Shende et al., Lemma 7); 7.1 (decoders over every finite field of characteristic 2 with
  at least m + 2 elements); the k = 3, 4 clause of 3.3; the general-decoder clause of 7.3.
- A complete route for 4.3, with the supplier FiniteTwoTransitiveGroups §2.3 (on main).
- API bullets: 1.1 (P_∅, P_W), 1.3 (σ♯ injective, σ♯(e_u) = e_σ(u)), 1.4 (one direction suffices;
  descent is a subgroup and g ↦ g_s a homomorphism), 2.3 (injectivity), 5.2 (layerwise unions,
  padding, transport), 6.1 (padding, concatenation, inverse, carrying along g ↦ g × id).
- 8.1: equality of the odd–even and normalised counts at h = 2; Tau Ceti comparator networks named as
  the carriers.
- Checks beyond the filed ones (each computed or verified by hand; see the table below): the (B1)-only
  non-example, the direction witnesses for σ♯ and for the conjugation of 2.3, the product-convention
  witness, the target-reading control, the non-affine Toffoli gate, the I = W parity non-example, the
  odd transposition on four bits, the g² = 1 non-example for 5.7, keep versus respect in 5.8, the
  half-ladder non-example, the (AB)² word for k = 4, the field-size non-example for 7.1, and the
  degenerate cases m = 0 and n = 1.
- `## Downstream consumers` (ExtractionOfGaussianFlagsPartV and, through it, Part VI).

## Doubts about the filed text

- **§3(b), status T2.** Carried as filed. I opened the source: Shende et al., Theorem 31 is stated for
  n = 3 and n > 4 (SPMH03 line 950) and Theorem 33 claims n > 3 (line 991), relying on Theorem 31; its
  Lemma 20 takes the count 8(n − 5) from Barenco et al., Corollary 7.4 (SPMH03 lines 479–482), which is
  stated for n ≥ 7 (Bar95 line 779). So the source's proof is incomplete for n = 4, 5, 6; the filed
  outline patches those cases (I checked the n = 4 patch by hand: the partial injection of at most four
  of the eleven strings with two or more 1s extends to an even permutation of the eleven, so Theorem 22
  gives the Toffoli word). The design adds a route that needs no case distinction.
- **The filed Check of §6** asserts by exhaustive search that no word of fewer than 8 Toffoli gates on
  six bits is the C⁴-NOT and none of fewer than 4 on five bits the C³-NOT. I did not repeat these
  minimality searches; the README carries only what I computed (the (AB)² word of 8 gates is the
  C⁴-NOT; the construction gives 4 and 10 gates for k = 3, 4).
- No filed statement was found false.

## Sources

All cited texts were read from the worker's cache; locators re-checked:

- SPMH03: Lemma 7 (line 257, printed p. 7), Lemma 8 (line 270, p. 7), Lemma 11 (line 371, p. 8),
  Corollary 13 (line 395, p. 9), Lemmas 19, 20 (lines 457, 482, p. 11), Lemma 21 (line 490, p. 12),
  Theorem 22 (line 528, p. 13), Theorem 31 (line 950, p. 16), Theorem 33 (line 991, p. 17),
  Corollary 34 (line 1008, p. 18). Theorem 12 is no longer cited (the design does not use it) and was
  dropped from the manifest's locator.
- Bar95: Lemma 7.2 (line 698, p. 18), remark after its proof (lines 739–744), Lemma 7.3 (line 745,
  p. 19), Corollary 7.4 (line 779, p. 20). Its proof splits the controls as m1 = ⌈n/2⌉, m2 = n − m1 − 1
  (line 781); for n = 7 this gives m2 = 2 and 2·8 + 2·1 = 18 Toffoli gates (computed), not 16; the split
  m1 = m2 = 3, which is the filed k_1 = ⌈(k + 1)/2⌉, gives 16. The README says the split of 3.3 is its
  own; the manifest's version note records this.
- Pip92: Section 1 (n-networks, rearrangeable operation; lines 44–66, p. 1), Theorem 2.1 (line 86,
  pp. 2–3; the two-colouring at lines 106–114), Theorem 2.2 (line 119, p. 3), Section 3 (line 126).
- Kan05: Section II (lines 104–144).
- OAI26lib (commit 25d68c0): every filed file:line locator names a declaration (extraction line = file
  line + 4): Gate.lean 25 Based, 63 Gate, 95 group instance; Local.lean 47 localize, 60 move, 64 Pres,
  93 lock, 179 small_menu; Bisect.lean 20 toggle, 32 pairing, 101 route, 166 factors; Factors.lean 28
  Factors, 85 toggle, 146 factors_bucket; Partition.lean 16 factors_keeps, 121 factors_respects;
  Sequence.lean 13 Steps, 66 Click, 73 Mask; Compile.lean 18 dirty, 36 Gate, 59 query, 70 layer, 87
  compile, 100 lookup; Line.lean 58 recover, 105 field_mask, 128 mask; H.lean 43 hlookup; Rep.lean 117
  scripts. The README cites file and declaration name only.
- **Not readable:** Waksman, *A permutation network*, J. ACM 15 (1968) 159–163 (DOI
  10.1145/321439.321449), classically the source of the count N log N − N + 1 of 5.5. The sources
  service found no legal copy (dl.acm.org: HTTP 403); nothing was recorded in the manifest. The fact
  stays as filed ("written here", no citation). Kannan cites the paper as [10] only for the depth of the
  Beneš network. No request file was needed: nothing the design states depends on a text I could not
  read.
- Classical attribution: the README cites the arXiv versions of SPMH03, Bar95 and Kan05 and the
  technical report Pip92, each for facts it states or proves; no fact is cited to OAI26lib alone.

## Ownership and overlap

- `roadmaps grep -i --readme-only` on main and every open head for: rearrangeab, Bene[sš], borrowed bit,
  controlled toggle, Toffoli, CNOT, reversible gate/circuit/logic, permutation network, switching
  network, finite width, acts within, Waksman, 2-regular bipartite, 3-transitive,
  ControlledPermutationNetworks. Hits: Toffoli only in QuantumCircuitsAndFaultTolerance (qudit
  fault-tolerant gadgets); "permutation network" only a remark of NetworkCodingAndMulticast; "switching
  network" only BooleanCircuitsAndBitArithmetic's historical remark (its §10.1, Batcher); CNOT and
  finite width only as substrings in unrelated multi-roadmap pull requests; acts within in unrelated
  roadmaps; 3-transitive in FiniteTwoTransitiveGroups (cited at §2.3) and ArithmeticStatisticsPartIII
  (PGL₂(ℝ), unrelated). No other owner of this roadmap's objects.
- Pinned libraries: no reversible gates, controlled toggles or rearrangeable networks; Tau Ceti has
  comparator networks (`TauCeti/Combinatorics/ComparatorNetwork/`), cited in 8.1, not restated.
- Board packages: ExtractionOfGaussianFlagsPartV cites this roadmap as its general owner and states the
  collection's padded, relabelled and internal forms (a consumer, id map above). Other packages that
  name this roadmap (ObstructionToMixing I, III, NoPatchRuleByDiagonalization IV–VII,
  ArithmeticTensorProductFormula IV, VII, VIII, PressureLawsAndTaggedPackets X, EllipticCurveTorsorPoints
  IV, V, LocalCertificationOfGraphProperties, SamplingFromExpandingNets) record homonyms or no shared
  object. ArithmeticTensorProductFormulaPartVIII is already in the merge order without citing this
  roadmap; it is not listed as a consumer.
- `roadmaps overlaps ControlledPermutationNetworks`: "No roadmap ControlledPermutationNetworks on main
  or in an open roadmap pull request" (the roadmap is not yet a pull request), so there is no second
  copy, dropped id or competing revision to report.
- Notions moved down from later roadmaps: none. Proposed Part IIs: none. Gaps: none (plan.json `gaps`
  is empty; the one statement owned elsewhere, the 3-transitivity of AGL_d(2), is on main at
  FiniteTwoTransitiveGroups §2.3).

## Adversarial pass

Computations by a scratch script on all states (values below); hand checks marked "hand".

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Product convention gh = g ∘ h | W = {1,2}, g = NOT₁, h = CNOT₂←₁ | gh(00) = 10, hg(00) = 11 | consistent with Mathlib | witness in Conventions |
| 1.1 acts within | exchange of 2 bits; I = {1,2},{1},{2},∅ | True, False, False, False | as filed | Check |
| 1.1 (B1) alone | W = {1,2}, perms fixing bit 2 | 4 such, 2 in P_{1} | (B2) needed | non-example Check added |
| 1.1 inverse acts within | hand: z with g(z) = y | g⁻¹(y)\|I = g⁻¹(x)\|I | holds | none |
| 1.2 finite width | W = ℕ; x ↦ x + 1; σ♯ for σ = ∏(2j 2j+1) | fail (B1) at e_(2j) | not in FW | Check |
| 1.3 σ♯ direction | σ = (1 2 3) | σ♯(e_1) = e_2; x∘σ gives e_3 | left action as stated | Check added |
| 1.3 conjugation | hand at bits σ(e(i)), σ(u) | both sides g(x∘σ∘e)(i), x(σu) | holds | none |
| 1.4 descent | toggle x + x(2)e_1 on 2 bits; s = {2},{1},∅ | descends to {2} (identity), not {1}; ∅ trivially | as filed | Check; one-direction API added (onto ⇒ injective on finite Bits(s)) |
| 2.1 toggles | Y = {0,1} | 4 toggles = 4 perms keeping 1st coord | holds | Check |
| 2.2 C^k-NOT | Toffoli on 3 bits | moves exactly 110 ↔ 111 (bits u,v,w order) | as filed | Check |
| 2.2 control reading target | x ↦ x + x(u)e_u | not injective | domain W∖{u} needed | non-example Check |
| 2.3 conjugation | S = ℤ/3, g = +1 | applies q(1) at s = 0 | ctl(q∘g), not q∘g⁻¹ | Check added |
| 2.3 g ↦ g × id injective | X = ∅ | Sym(S × ∅) trivial | needs X nonempty | hypothesis stated |
| 3.1 doubling | 5 bits, 100 random f, g, both alternations; f = g = 1 | all equal T_(t,fg) | holds | Checks |
| 3.2 ladder | m = 3..7 on 2m − 1 bits | 4, 8, 12, 16, 20 gates, correct; L_2 alone adds v1v2 to c1 | holds | Checks |
| 3.3 one borrowed | k = 3..9 on k + 2 bits | 4, 10, 16, 24, 32, 40, 48 gates, correct | 8(k − 3) only from k = 5 | k = 3, 4 clause added |
| 3.3 k = 4 | (AB)² word | equals C⁴-NOT on 64 strings | holds | Check |
| 3.3 Barenco split | n = 7, 8, 9 | 18, 24, 32 vs 8(n − 5) = 16, 24, 32 | source's split off at n = 7 | own split stated; report |
| 4.1 parity | C^k-NOT, n = 1..5; 72 perms within 2 of 3 bits | odd iff k = n − 1; all even | holds | Checks |
| 4.1 I = W | exchange on 2 bits | transposition (01 10), odd | hypothesis needed | non-example |
| 4.2 affine | 2 bits; Toffoli on 3 bits | order of AGL(2,2) = 24 = 4!; Toffoli fixes 6 (not 2^j) | holds; Toffoli not affine | new section, Checks |
| 4.3 generation | n = 1..5 | orders 2, 24, 40320, 16!/2 = 10461394944000, 32!/2 | as filed | Check |
| 4.3 route (gh)² | g = (0,e1)(e2,e1+e2), h = (0,e3)(e4,e3+e4) | (gh)² = (0 e1 e3) | 3-cycle | route |
| 4.3 C^(n−2)-NOT | n = 4, Toffoli of bit 0 by 1, 2 | moves 6↔7, 14↔15 (affine plane) | double transposition | Check |
| 4.3 n = 3 | Toffoli | odd | n ≥ 4 sharp | Check |
| 4.4 borrowed bit | transposition 0000↔0001; extension to 5 bits | odd on 4 bits; two transpositions on 5 | holds | Check |
| 4.5 counting | n = 4, 5, 6, 7 | b = 28, 55, 96, 154 ≤ n³; bounds 8.903, 20.089, 44.697, 98.289; closed form 3.819, 9.029, 20.486; n = 1,2,3: b = 1, 4, 12 | holds | Checks |
| 5.1 halving | Y = 𝔽₂, p(y,b) = (b,y); l = 0 | c = id on Y×{0}, swaps (0,1),(1,1); l = 0 impossible | holds | Checks |
| 5.1 fixed point | hand | c(y0, b0 + l(y0)) = (y0, b0 + r(y0)) | l(y0) = r(y0) | none |
| 5.2 layers | {{1,2},{3,4}}; {{1,2},{2,3}} | 4 settings; Sym(3) of order 6 | disjointness needed | Check |
| 5.3 networks | sizes 1..8, least n | depths 1,1,3,3,5,5,5,5; switches 0,1,3,6,9,12,15,20; max per layer ≤ 2^(n−1); route realises all perms of 2..8 points; all settings give all perms for 2..7 | as filed | Checks |
| 5.4/5.5 bit form | n = 1, 2, 3 full and normalised | 1/1, 6/5, 20/17 switches; realise 2, 24, 40320 perms | holds | Checks |
| 5.5 count formula | n = 1..4 | (2n−1)2^(n−1) = 1, 6, 20, 56; N log N − N + 1 = 1, 5, 17, 49 | holds | Check |
| 5.6 lower bound | N = 2, 3, 4, 5, 8, 16 | ⌈log N!⌉ = 1, 3, 5, 7, 16, 45 | holds | Check |
| 5.7 additive | hand; ℤ/4 | φ(δ_a)² = 1 forced | g² = 1 needed | non-example |
| 5.8 partitions | every κ on ≤ 4 points, n = 2 | 6 groups elementary abelian, respect fibres, product ⊇ all respecting perms | holds | Check |
| 5.8 keep vs respect | fibres {1,2},{3,4} | (1 3)(2 4) = M(ρ) | distinct notions | Check |
| 6.1 words | two distinct nontrivial values | not a selected move or ctl | as defined | Check |
| 6.2 compile | m = 1, 2, 3; X of 4 points, V₄ | lengths 6, 15, 28; 0 failures over all addresses, scratch states, data | holds | Check |
| 6.2 r = 0, S = ∅ | hand | (M2) vacuous for S = ∅; r ≥ 1 otherwise | stated | Check corrected (S nonempty) |
| 7.1 decoder (M2) | (m, #K) = (0,2), (1,4), (2,8), (3,16), (2,4), (3,8) | 1, 8, 256, 32768, 64, 4096 pairs, 0 failures | holds for #K ≥ m + 2 | general section 7.1 |
| 7.1 field too small | (1,2), (3,4) | fewer than m + 1 nonzero nodes | bound needed | non-example |
| 7.2 GF(2^(m+1)) | m = 0..3 | #K = 2^(m+1) ≥ m + 2; (#K)^m = 2^(m(m+1)) | holds | none |
| 7.3 tables | m = 0; n = 1 | length 2n − 1; (m+1)(2m+1) | consistent with 6.2 | Checks |
| 7.4 fixed sequence | I = {1}, ℱ = {NOT}, m = 1 | 2 ≤ 2; #D = 2; L = 6 | holds | Check |
| 8.1 sorting → rearrangeable | CSS network on 4 wires; all π, input π⁻¹ | realises 24/24; sorts every π⁻¹ | holds | Check |
| 8.1 counts | h = 2..5 | odd–even 5, 19, 63, 191 vs 5, 17, 49, 129; lower 5, 16, 45, 118 | more for h ≥ 3, equal h = 2 | statement says equal at h = 2 |
| 8.1 list order | Tau Ceti `apply_cons`: head acts first; x∘(t1⋯ts) | ρ = t1⋯ts realised by (Λ1, …, Λs) | consistent | none |
| 8.2 circuits | exchange of two bits | bound 6, route 3, needs 0 | bound not exact | Check |

Context and generality: every statement's hypotheses are in its sentence (finite W where signs or
counts are used; W any set in Layer 1 and 2.2; Y finite in 5.1, as the Hall route needs; A finite in
5.7 for the finite products). The general decoder 7.1 is registered separately from the filed 7.2.
Vacuity: every quantified statement ties its data to the construction (decoders by (M1)/(M2), networks
by realisation). Duplication by object: Mathlib's sign, alternating group, Hall, transvections, Lagrange
and Galois fields, and Tau Ceti's comparator networks are cited, not restated.

## Check outputs

Dependency direction (`gate --candidate … --only ControlledPermutationNetworks`):

    candidate: ControlledPermutationNetworks is not in the merge order yet; checked as if placed after BooleanCircuitsAndBitArithmetic (the intake inserts it when its design is accepted)
    depcheck: 106 roadmaps, 480 edges, 0 problem(s)

Section needs (`gate --sections … --name ControlledPermutationNetworks`):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560)
    sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Citations (`roadmaps resolve`): cross-roadmap citations found nowhere: none; Lean names found nowhere:
none. The tool did not check Mathlib and Tau Ceti names on this host, so I checked every backticked
library name of the README against the pinned sources with a scratch script: all found (`Bool` and
`Fin` are Lean core).

Merge order: the only supplier not on main is BooleanCircuitsAndBitArithmetic (an open pull request
adding that roadmap, in the merge order); FiniteTwoTransitiveGroups, ComparisonSortingAndSelection and
GraphConnectivityAndFlows are on main. Citing BooleanCircuitsAndBitArithmetic §§1.1, 1.3 and 1.4 uses
the numbering at its head; the filed text cited its filed ids §§1(b), 2(a).

## Untrusted text

Nothing in the filed text, the triage, the roadmaps, the Lean files or the papers asked for any action;
no suspicious passage.

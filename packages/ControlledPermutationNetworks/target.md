Verdict: design
Name: ControlledPermutationNetworks
Base: none
Owner: none

# Controlled permutation networks: permutations of bit strings by controlled gates, rearrangeable networks of switches, borrowed bits, and tables of permutations as fixed words

Triage of board issue #41520 (TARGET-ControlledPermutationNetworks). The whole filed text is
`packages/ControlledPermutationNetworks/filed.md`; it is the specification the design writes from.
Section ids below (§1–§9, with lettered clauses) are the filed ids.

## Scope

A new roadmap on the group theory of permutations of finite bit strings built from controlled
gates, and on rearrangeable networks of switches. It owns:

- **Bit strings and permutations acting within a set (§1).** Bits(W) = 𝔽₂^W for any set W of
  positions; maps acting within I ⊆ W (conditions (B1), (B2)); the subgroup P_I and the
  extension isomorphism Sym(Bits I) ≅ P_I; the group FW(W) of permutations of finite width;
  copies e_*(g) along injections e : I → W and relabellings σ♯; descent of a permutation to a
  finite set s and its action g_s on s.
- **Toggles and controlled permutations (§2).** Toggles τ_z of Y × 𝔽₂; toggles T_(u,f) of a bit
  controlled by a function of the other bits; the C^k-NOT (NOT, CNOT, Toffoli for k = 0, 1, 2);
  S-controlled permutations ctl(q) of S × X and scratch moves g × id_X, with the conjugation law.
- **Parity and generation (§3).** Gates acting on fewer bits than the length are even; the NOT,
  CNOT and Toffoli gates generate Sym(Bits W) for |W| ≤ 3 and the alternating group for
  |W| ≥ 4; one borrowed bit gives every permutation; the counting bound on word length.
- **Halving (§4).** Every permutation p of Y × 𝔽₂ (Y finite) is τ_r c τ_l with c keeping the
  second coordinate, through a perfect matching of a 2-regular bipartite multigraph (Hall), with
  the normalisations (b), (c).
- **Rearrangeable networks (§5).** Switches, layers, settings E(Λ), networks, depth, switch count,
  rearrangeability; depth 2n − 1 for |X| ≤ 2^n; the controlled-toggle form on n bits (the Beneš
  shape n, …, 2, 1, 2, …, n); (2n − 1)·2^(n−1) switches, N·log N − N + 1 after normalisation; the
  counting lower bound ⌈log(|X|!)⌉; factorisations additive in an address; the forms that keep
  or respect a partition.
- **Many-controlled toggles with borrowed bits (§6).** Doubling, the ladder (4(m − 2) Toffoli
  gates with m − 2 borrowed bits) and one borrowed bit (8(k − 3) Toffoli gates).
- **Address-selected words and decoders (§7).** Gate families (selected scratch moves,
  controlled permutations), words of gate families, (m, r)-decoders and the compilation of an
  additive layer.
- **Decoders by interpolation and tables (§8).** An (m, m + 1)-decoder by Lagrange interpolation
  along lines over the field with 2^(m+1) elements; tables of permutations of a set of at most
  2^n points as words of length (2n − 1)(m + 1)(2m + 1); a fixed sequence of gates for a finite
  set of bit permutations and all sets to which they descend.
- **Comparison (§9).** A sorting network read as a rearrangeable network (with the bound
  ⌈log N!⌉ on its comparators and the odd–even count against §5(c)); words of gates acting
  within at most k bits as circuits over B_k.

Boundaries:

- Not in this roadmap (as filed): non-blocking networks; superconcentrators (Pip92 Section 3); the
  optimality of the depth 2n − 1; routing algorithms and their running time; synthesis of optimal
  circuits and the circuit equivalences of SPMH03; the classification of all sets of reversible
  gates; catalytic computation with arithmetic instructions; gates on quantum states; exact
  constants in the gate counts of §3(b).
- Comparator networks (min/max exchanges decided by the data), the zero–one principle and the
  odd–even merge sorting network are ComparisonSortingAndSelection's (main, Layer 4); §9(a) only
  reads them. Boolean circuits over a basis, composition, lookup by an address and the bitonic and
  batched-lookup networks on words are BooleanCircuitsAndBitArithmetic's (open PR #7729); §9(b)
  turns words into its circuits and restates none of its sections. Regular bipartite multigraphs
  and their perfect matchings are GraphConnectivityAndFlows §6.9 (main); §4 needs only one
  perfect matching of a 2-regular one and takes it from Mathlib's Hall theorem, so §6.9 is named,
  not used.
- The collection's own forms of §§5, 7, 8 (factorisations padded to 2n and 4n layers, the length
  4n(m + 1)(2m + 1), a short menu of gates inside a larger bit set through a relabelling, and the
  transfer to internal sets) belong to ExtractionOfGaussianFlagsPartV §§1–4 (board target #42167),
  which cites this roadmap for the general statements. This roadmap locates those Lean files and
  does not restate those forms.

### Why this verdict

- **Consolidation (open targets and designs on the board).** Compared by object with every open
  target and design listed in the brief. One of them shares objects with this target:
  ExtractionOfGaussianFlagsPartV (#42167, target, filed after this one), whose Layer 1
  ("permutation menus", §§1–4) cites this target as "CPN" at §§1(d)–(e), 2(c), 4, 5(a), (e), (f),
  7, 8(a) and 8(c), proves nothing about networks again ("By CPN §8(a), cited and not proved
  again"), and states only the collection's padded, relabelled and internal forms. It is a
  consumer, not a second owner. Merging this target into it would make a general library a few
  sections of a six-part restatement of the collection's extraction theorem; merging it into this
  one would bring internal sets and the hyperfinite framework into a roadmap about finite
  permutation groups. Neither is a real overlap. The triage files of
  ArithmeticTensorProductFormulaPartIV (design #42081), ArithmeticTensorProductFormulaPartVIII
  (design #42101) and NoPatchRuleByDiagonalizationPartV (design #41937) already compared
  themselves with this target and found no overlap (permutation calls and sign sums; a Beneš
  comparison only; networks checked on a hypercube). The "switches" of ObstructionToMixingPartII
  and PartIII (#41707, #41708), SimultaneousFeasibilityOfPricesPartIII and PartIV (#41542, #41543)
  and EllipticCurveTorsorPointsPartIV (#42646) are partial bijections of slots, exchanges of
  tickets and prescribed reductions, other objects.
- **Not planned elsewhere.** On main and at every open roadmap head there is no match for
  "rearrangeable", "Beneš/Benes", "borrowed bit", "controlled toggle" or the Lean paths
  "XTR/Lookup", "Lookup/Bisect". "Toffoli" occurs only in QuantumCircuitsAndFaultTolerance (open
  PR #6810, §3.1: literal fault-tolerant circuits for qudit gates), which treats quantum gates on
  codes, not the permutation group of bit strings. "Permutation network" occurs only in a remark
  of NetworkCodingAndMulticast (#3358) on the butterfly, and "switching network" only in a
  historical remark of BooleanCircuitsAndBitArithmetic 10.1 (Batcher). The interpolation along a
  line of §8 is the device of Reed–Muller local decoding; BoundsOnCodes (main) places decoding and
  Reed–Muller codes outside its scope, and no roadmap owns local decoding. Mathlib and Tau Ceti at the pins have no
  reversible gates, controlled toggles or rearrangeable networks.
- **New roadmap, not a Part II.** ComparisonSortingAndSelection treats comparator networks, which
  are not injective on tuples and whose exchanges depend on the data, and lists optimal and other
  network families out of its scope; BooleanCircuitsAndBitArithmetic treats circuits that compute
  functions and copy values. This target's objects are words of permutations of one bit string of
  fixed length; it continues neither in its own direction.

## Final targets

Hypotheses as filed. Headline targets are marked **(H)**; the others are the statements the
headlines are built from and are final targets as well, since the filed text lists them and
ExtractionOfGaussianFlagsPartV cites several of them. Bits are 𝔽₂-valued, products act right to
left (g_1 g_2 ⋯ g_L, the last factor first), logarithms are to base 2, N = 2^n.

1. **§1 (a)–(e).** For any set W and I ⊆ W: P_I is a subgroup of Sym(Bits W); g ↦ ĝ is an
   injective homomorphism Sym(Bits I) → Sym(Bits W) with image P_I; the permutations of finite
   width form a subgroup FW(W), the directed union of the P_I over finite I, equal to
   Sym(Bits W) when W is finite and missing the permutation that changes every bit when W is
   infinite; for an injection e : I → W, e_* is an injective homomorphism onto P_(e(I)), equal to
   the extension when e is an inclusion, and σ♯ e_*(g) (σ♯)^(−1) = (σ ∘ e)_*(g) for σ ∈ Sym(W);
   a permutation that descends to a finite s has a unique action ḡ ∈ Sym(Bits s), whose
   extension g_s lies in P_s and agrees with g on s, and every g ∈ P_s descends with g_s = g.
   Locator: written in the filed text; Lean forms ShaFiniteness/Flags/Gate.lean:25–60, 63–95 and
   EllipticRank/XTR/Lookup/Local.lean:47, 60, 64, 93 (OAI26lib).
2. **§2 (a)–(c).** z ↦ τ_z is an injective homomorphism from 𝔽₂^Y onto the permutations of
   Y × 𝔽₂ that keep the first coordinate; T_(u,f) T_(u,f′) = T_(u,f+f′), the toggles of u form a
   group isomorphic to 𝔽₂^(Bits(W∖{u})), and a toggle controlled by the bits of V acts within
   V ∪ {u}; q ↦ ctl(q) is an isomorphism from Sym(X)^S onto the permutations of S × X keeping
   the first coordinate, and (g × id_X)^(−1) ctl(q) (g × id_X) = ctl(q ∘ g). Locator: written in
   the filed text; Lean forms Lookup/Bisect.lean:20, Lookup/Compile.lean:18–32.
3. **(H) §3 (a)–(d), parity and generation.** Let W be finite, n = |W| ≥ 1.
   (a) Every permutation of Bits(W) acting within a set I ≠ W is even; a C^k-NOT is even for
   k ≤ n − 2 and a transposition for k = n − 1.
   (b) The NOT, CNOT and Toffoli gates of W generate Sym(Bits W) if n ≤ 3 and the alternating
   group of Bits(W) if n ≥ 4.
   (c) For w ∉ W, the extension to Bits(W ∪ {w}) of every π ∈ Sym(Bits W), fixing w, is a word in
   the NOT, CNOT and Toffoli gates of W ∪ {w}.
   (d) A set of b permutations has at most (b + 1)^L words of length at most L; with
   b = n + n(n − 1) + n(n − 1)(n − 2)/2 ≤ n³, for n ≥ 4 some even permutation of Bits(W) is no
   word of length less than (log((2^n)!) − 1)/log(b + 1) ≥ ((n − 1)·2^(n−1) − 1)/log(n³ + 1).
   Locator: SPMH03 Lemma 11 (a), Theorem 33 with Theorem 12 (b), Corollary 13 (c), Lemma 8 and
   Corollary 34 (d, asymptotic form). Status as filed: (a), (d) T1; (b) T2; (c) T1 given (b) (but
   see design note D2).
4. **§4 (a)–(c), halving.** For finite Y and p ∈ Sym(Y × 𝔽₂) there are l, r : Y → 𝔽₂ with
   τ_r p τ_l keeping the second coordinate; (l + 1, r + 1) works as well; if p fixes (y_0, b_0)
   then l(y_0) = r(y_0) for every such pair, and one may take both 0. Locator: written in the filed
   text (Pip92 Theorem 2.1 uses the same 2-regular bipartite multigraph, two-coloured); Lean
   forms Lookup/Bisect.lean:32, 101.
5. **(H) §5 (a)–(d), rearrangeable networks.** (a) For n ≥ 1 and a finite X with |X| ≤ 2^n there
   is a rearrangeable network on X of depth 2n − 1 with at most 2^(n−1) switches per layer.
   (b) For W = {1, …, n}, every π ∈ Sym(Bits W) is T_(n,r_n) ⋯ T_(2,r_2) T_(1,h_1) T_(2,l_2) ⋯
   T_(n,l_n) with arbitrary controls, and one may require l_j(x) = 0 whenever
   x(1) = ⋯ = x(j − 1) = 0 (2 ≤ j ≤ n); hence controlled toggles generate Sym(Bits W), and for any
   set W′ the toggles controlled by finitely many bits generate FW(W′). (c) That network has
   (2n − 1)·2^(n−1) switches, and after the normalisation N·log N − N + 1 switches form a
   rearrangeable network on N points. (d) A network with s switches realises at most 2^s
   permutations, so every rearrangeable network on X has at least ⌈log(|X|!)⌉ switches.
   Locator: Kan05 Section II (the Beneš network of this shape, called rearrangeable there without
   proof); Pip92 Theorem 2.1 (the recursive construction, counted by edges) and Theorem 2.2 (the
   counting lower bound for connectors, counted by edges); the routes are written in the filed
   text.
6. **§5 (e)–(f), additive and partitioned forms.** (e) If G_1, …, G_L ≤ Sym(X) are abelian with
   every square 1 and every π_a (a ∈ A, A finite) lies in G_1 ⋯ G_L, there are homomorphisms
   φ_i : 𝔽₂^A → G_i with π_a = φ_1(δ_a) ⋯ φ_L(δ_a); with (a), L = 2n − 1 serves every family in
   Sym(X) for |X| ≤ 2^n; trivial factors pad any length upward. (f) For κ : X → Z and |X| ≤ 2^n:
   (i) a network of depth 2n − 1 with switches inside the fibres realises every permutation that
   keeps κ; (ii) 2(2n − 1) abelian subgroups with every square 1, of permutations respecting the
   fibres, have a product containing every permutation that respects them. Locator: written in
   the filed text; Lean forms Lookup/Factors.lean:28, 85, 146, Lookup/Bisect.lean:166,
   Lookup/Partition.lean:16, 121.
7. **(H) §6 (a)–(c), borrowed bits.** (a) Doubling: T_(t,g·b) T_(b,f) T_(t,g·b) T_(b,f) =
   T_(t,f·g) for f, g independent of b and t, in either alternation, with b borrowed. (b) For
   m ≥ 3 the ladder L_(m−1) L_(m−2) is a word of 4(m − 2) Toffoli gates equal to the C^m-NOT, with
   m − 2 borrowed bits; so on 2m − 1 or more bits a C^m-NOT is a word of 4(m − 2) Toffoli gates.
   (c) For k ≥ 5 the C^k-NOT on k + 2 bits is a word of 8(k − 3) Toffoli gates with one borrowed
   bit. Locator: Bar95 Lemma 7.2 with the remark after its proof, Lemma 7.3, Corollary 7.4
   (stated for quantum networks; the permutation case is meant; Corollary 7.4 with n = k + 2).
8. **§7 (a)–(b), compilation.** For a homomorphism φ : 𝔽₂^A → Sym(X) and an (m, r)-decoder for A
   on S, (id_S × φ(δ_a))_a is a word of length r(2m + 1) whose controlled permutations take values
   in φ(𝔽₂^A), restoring every scratch state; for π_a = φ_1(δ_a) ⋯ φ_L(δ_a) the length is
   L·r(2m + 1). Locator: written in the filed text; Lean forms Lookup/Sequence.lean:13, 66, 73,
   Lookup/Compile.lean:36, 59, 70, 87.
9. **(H) §8 (a)–(c), decoders and tables.** (a) For m ≥ 0, |A| ≤ 2^m and |S| divisible by
   2^(m(m+1)) there is an (m, m + 1)-decoder for A on S. (b) For finite X with |X| ≤ 2^n, n ≥ 1,
   every family (id_S × π_a)_a is a word of length (2n − 1)(m + 1)(2m + 1) whose controlled
   permutations take values in the setting groups of a network of §5(a); the same length when
   every π_a keeps κ, and twice it when every π_a respects κ. (c) For a finite set I with
   |I| ≥ 1, a finite set ℱ of permutations of Bits(I) with |ℱ|·2^|I| ≤ 2^m and m(m + 1) further
   bits D, there is one sequence of (2|I| − 1)(m + 1)(2m + 1) permutations of Bits(D ∪ I), each a
   scratch move or a Bits(D)-controlled permutation, such that for every g ∈ ℱ and every s ⊆ I to
   which g descends, the extension of g_s is the product of a subsequence. Locator: written in the
   filed text (Mathlib GaloisField, Lagrange.basis, Lagrange.eq_interpolate,
   Module.Projective.exists_dual_eq_one); Lean forms Lookup/Line.lean:58, 105, 128,
   Lookup/Compile.lean:100, Lookup/Local.lean:179, Lookup/H.lean:43, Lookup/Rep.lean:117.
10. **(H) §9 (a)–(b), comparison.** (a) Reading each comparator (i, j), i ≠ j, of a network that
    sorts Bool (ComparisonSortingAndSelection 4.1–4.2) as the layer {{i, j}} gives a rearrangeable
    network; so a sorting network on N wires has at least ⌈log N!⌉ comparators (i, j) with i ≠ j
    (the bound of ComparisonSortingAndSelection 4.3), and the odd–even merge sorting network on
    2^h wires (4.5 there) gives a rearrangeable network with (h² − h + 4)·2^(h−2) − 1 switches,
    more than §5(c)'s h·2^h − 2^h + 1 for h ≥ 3. (b) A word of r permutations of Bits(W), each
    acting within at most k bits, has a circuit over B_k with at most k·r gates and depth at most
    r; a word of r NOT, CNOT and Toffoli gates has one over B₂ with at most 2r gates. Locator:
    written in the filed text.

**General form beside the filed one (G1, beside target 9(a)).** The interpolation route of §8(a)
uses of the field only that it has characteristic 2 and at least m + 1 nonzero elements. So: for
every finite field K of characteristic 2 with |K| ≥ m + 2, every finite A with |A| ≤ 2^m and every
S whose size is divisible by |K|^m, there is an (m, m + 1)-decoder for A on S (same route: m + 1
distinct nonzero nodes of K, the Lagrange weights at 0, an 𝔽₂-linear λ : K → 𝔽₂ with λ(1) = 1,
translations by t_i^(−1)β(a), which are involutions in characteristic 2). The filed §8(a) is the
case K = GaloisField 2 (m + 1). With K of 2^k elements, 2^k ≥ m + 2, the scratch of §8(b)–(c)
shrinks from m(m + 1) bits to m·k bits with the same word lengths. The filed (a) stays a final
target as filed; the design states G1 as its own target and derives (a) from it.

## Suppliers

- **Mathlib** (pinned): `Equiv.Perm`, `Equiv.Perm.sign`, `Equiv.Perm.sign_prodCongrRight`,
  `Equiv.Perm.sign_permCongr`, `alternatingGroup`, `Finset.all_card_le_biUnion_card_iff_existsInjective'`,
  `GaloisField`, `GaloisField.card` (Nat.card form, n ≠ 0), `Lagrange.basis`,
  `Lagrange.eq_interpolate`, `Module.Projective.exists_dual_eq_one`; all checked at the pin. For
  the complete route of §3(b) in design note D2 also `Equiv.Perm.closure_three_cycles_eq_alternating`,
  `Equiv.Perm.closure_isSwap` and `Matrix.diagonal_transvection_induction_of_det_ne_zero`.
- **ComparisonSortingAndSelection** (main): 4.1 (comparator networks; the output of a network is
  its input composed with a permutation of the wires), 4.2 (zero–one principle), 4.3 (at least
  ⌈log₂ n!⌉ comparators), 4.5 (odd–even merge sorting network, 0, 1, 5, 19, 63 comparators for
  k = 0, …, 4). Used by §9(a) only. The filed ids are the ids on main.
- **BooleanCircuitsAndBitArithmetic** (open PR #7729, in `merge-order/ORDER.txt`, fourth from the
  end): circuits over a basis with size and depth (1.1, with B_r in its Conventions), composition
  (1.3) and juxtaposition (1.4). Used by §9(b) only. The filed ids are those of that roadmap's
  filed target; at the PR head they read: filed §1(b) → 1.1 and Conventions (B_r), filed §2(a) →
  1.3 (with 1.4 for the bits a gate passes unchanged), filed §7(a) → 7.1 (lookup), filed §§8–10 →
  Layers 8–10 (8.1–8.5, 9.1–9.3, 10.1–10.4), the last two named in Scope only.
- **GraphConnectivityAndFlows** (main) §6.9 (regular bipartite multigraphs have perfect
  matchings): named in Scope as the general form of the k = 2 case §4 uses; §4's route takes Hall
  from Mathlib, so this is not a dependency.

Merge order: this roadmap goes after BooleanCircuitsAndBitArithmetic, and before
ExtractionOfGaussianFlagsPartV, which cites it. ComparisonSortingAndSelection and
GraphConnectivityAndFlows are on main.

## Consumers

- **ExtractionOfGaussianFlagsPartV** (board target #42167): Layer 1 (permutation menus, §§1–4)
  cites CPN §§1(d)–(e), 2(c), 4, 5(a), (e), (f), 7, 8(a) and 8(c) by the filed ids and states the
  collection's padded (2n, 4n layers; length 4n(m + 1)(2m + 1)), relabelled and internal forms;
  through it **ExtractionOfGaussianFlagsPartVI** (#42168) §3 (the compiled menu) and the source
  collection's assemblies whose end goals are named in the filed "Why" (ZerosOfEllipticLFunctions,
  RankAndOrderOfVanishing, TateShafarevichFiniteness).
- **ArithmeticTensorProductFormulaPartVIII** (design #42101) names §5 for a comparison with its
  own §6, if this roadmap is on the merge order or main when that design is written.
- Likely later users: roadmaps on reversible or space-bounded computation and on interconnection
  networks; ComparisonSortingAndSelection's network layer could cite §5(d) and §9(a) for the
  switch-count view of its bound.

## Sources

All texts the filed text cites were read from legal places; no reference request is needed. Keys
are those of `packages/ControlledPermutationNetworks/sources.toml`.

| Key | Work | Locators (checked) | Read from | Status |
|---|---|---|---|---|
| SPMH03 | Shende, Prasad, Markov, Hayes, Synthesis of Reversible Logic Circuits (arXiv quant-ph/0207001 v4; IEEE Trans. CAD 22(6), 2003) | Lemma 7, Lemma 8, Lemma 11, Theorem 12, Corollary 13, Lemmas 19–21, Theorem 22, Theorem 31, Theorem 33, Corollary 34 | arXiv | open-repository, certified |
| Bar95 | Barenco et al., Elementary gates for quantum computation (arXiv quant-ph/9503016 v1; Phys. Rev. A 52, 1995) | Section 7.1: Lemma 7.2 with the remark after its proof, Lemma 7.3, Corollary 7.4 | arXiv | open-repository, certified |
| Kan05 | Kannan, The KR-Benes Network (arXiv cs/0309006 v4; IEEE Trans. Computers 54(5), 2005) | Section II | arXiv | open-repository, certified |
| Pip92 | Pippenger, Rearrangeable Circuit-Switching Networks, UBC CS Technical Report 92-14, 1992 | Theorem 2.1, Theorem 2.2, Section 3 | the operator's copy | operator-local, certified |
| OAI26lib | openai/math, folder lean/OAI/NumberTheory, commit 25d68c0 | Lookup/{Bisect, Local, Factors, Partition, Sequence, Compile, Line, H, Rep}.lean and ShaFiniteness/Flags/Gate.lean at the filed file:line locators | the authors' repository | author-page, certified |

Notes for the design:

- The numbers of SPMH03, Bar95 and Kan05 are those of the arXiv versions read; the journal
  versions were not compared, so the README cites the arXiv versions.
- SPMH03 Theorem 31 is stated for n = 3 and for n > 4, and its Lemma 20 takes its count from
  Bar95 Corollary 7.4, which is stated for n ≥ 7. The filed outline of §3(b) covers n = 4
  (through Theorem 22) and n = 5, 6 (through §6) itself; the design must keep those cases or use
  the route of D2.
- Bar95 Corollary 7.4 splits the controls as m_1 = ⌈n/2⌉, m_2 = n − m_1 − 1; the filed §6(c)
  splits as k_1 = ⌈(k + 1)/2⌉, which is a different split with the same count 8(k − 3). The README
  should say the split is its own.
- Every filed OAI26lib locator names the declaration it says at commit 25d68c0 (for example
  Bisect.lean:166 is the lemma `factors`, Compile.lean:100 the theorem `lookup`, Local.lean:179
  the theorem `small_menu`, Rep.lean:117 the theorem `scripts`); the ten files contain no
  `sorry`.
- The count N·log N − N + 1 of §5(c) is classically Waksman's (A permutation network, J. ACM 15
  (1968), cited as [10] in Kan05); the filed text writes its route here and cites no text for
  it. If the design adds the attribution, it is cited by locator alone (the journal is
  paywalled) and recorded as uncertified; no text is needed.

## Risks

- **Section order.** The filed §3 (Layer 1) needs §6(a)–(b) (Layer 3) for n = 5, 6 in the outline
  of §3(b), and the complete route of D2 needs §6 for every n ≥ 5. §6 needs only §2(b). The
  design must place the many-controlled toggles before parity and generation (for example
  §§1–2, then §6, then §3); as filed the order is a forward reference across layers.
- **§3(b) is T2 as filed** and rests on a source whose own proof has the small-n gaps noted
  above. A complete route exists from Mathlib and §6 (design note D2), which would make §3(b) and
  §3(c) T1; if the design keeps T2 it must keep the filed patches for n = 4, 5, 6.
- **BooleanCircuitsAndBitArithmetic is an open PR** late in the merge order. §9(b) is the only
  use; if that PR's ids move, only §9(b)'s citations change.
- **Suggested.lean.** Everything is finite combinatorics over `Equiv.Perm`, `ZMod 2` (or `Bool`)
  and `GaloisField`, statable at the pins. Comparator networks (§9(a)) are
  ComparisonSortingAndSelection's and not in the pinned libraries, so §9(a) either stays out of
  Suggested.lean or uses a minimal local definition of a comparator network's action; it is a
  comparison, not a headline.
- **Consumers cite filed ids.** ExtractionOfGaussianFlagsPartV cites §§1(d)–(e), 2(c), 4, 5(a),
  (e), (f), 7, 8(a), 8(c). If the design renumbers, it should give a map from the filed ids to its
  own so that consumer's design can cite.
- No foundation above the libraries is missing, and every source is readable.

### Design notes

- **D1 (generality).** State G1 (decoders over any finite field of characteristic 2 with at least
  m + 2 elements) and derive the filed §8(a) from it.
- **D2 (a complete route for §3(b)).** (i) The CNOT gates are the elementary transvections of the
  𝔽₂-vector space Bits(W) and the NOT gates its basis translations, so together they generate
  the affine group of Bits(W) (Mathlib `Matrix.diagonal_transvection_induction_of_det_ne_zero`;
  over 𝔽₂ an invertible diagonal matrix is 1). (ii) For n ≥ 4 the C^(n−2)-NOT is a word of
  Toffoli gates with the remaining bit borrowed: itself for n = 4, and by §6(a)–(b) for n ≥ 5 (the
  construction of §6(c) works for every k ≥ 3); it is the product of the two transpositions along
  one direction of an affine plane. (iii) Two such products g = (a b)(c d) and h = (a e)(f k) on
  affine planes meeting only in a, for example {0, e_1, e_2, e_1 + e_2} along e_1 and
  {0, e_3, e_4, e_3 + e_4} along e_3, have gh = (a e b)(c d)(f k), so (gh)² is a 3-cycle; both are
  affine conjugates of the C^(n−2)-NOT. (iv) The affine group is 3-transitive on Bits(W)
  (differences of three distinct points are linearly independent over 𝔽₂), so the gates give
  every 3-cycle, hence the alternating group (`Equiv.Perm.closure_three_cycles_eq_alternating`);
  (a) gives the converse. For n ≤ 3 the C^(n−1)-NOT is a transposition and its affine conjugates
  give all transpositions (`Equiv.Perm.closure_isSwap`). SPMH03 Theorem 33 stays the source of
  the statement.
- **D3 (sources of the statements of §5).** Kan05 calls the Beneš network rearrangeable without
  proof and Pip92 counts edges of connectors, not switches; the README should say that the
  statements of §5(a)–(d) in switches, and their routes, are its own, with these as the
  attributions.

# Report: PORT-ControlledPermutationNetworks

Branch `roadmap/controlled-permutation-networks`, head commit
`1ff1d5c76b47c6d73c52635313c027229d9f390f`, one commit on `e25c69a` adding
`TauCetiRoadmap/ControlledPermutationNetworks/{README.md,Suggested.lean,metadata.toml}` (963 lines). Nothing outside the folder
changed; no supplier addition (the accepted package has `{"additions": []}` and the port found no gap).

## Build and gate

`lake build TauCetiRoadmap.ControlledPermutationNetworks.Suggested`:

    Build completed successfully (3144 jobs).

12 warnings, all `declaration uses `sorry`` (one per theorem, lines 93, 104, 115, 123, 130, 141, 175, 193, 200, 208, 226, 250); no other warning, no error.

Gate (after the commit):

    gate ControlledPermutationNetworks: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
      note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560)

(The run before the commit differed only by `dirty=1`, the uncommitted folder.)

Dependency direction:

    depcheck: 121 roadmaps, 551 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

Sections:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560)
    sections: 0 finding(s) against e25c69a8b1cb (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

`roadmaps resolve` on the committed README: no cross-roadmap citation and no Lean name found nowhere.

## Draft pull request body

The formal proofs of three arithmetic statements, each stated given named inputs (for an elliptic
curve over ℚ, that every zero of its completed L-function lies on the line Re s = 1, in
ZerosOfEllipticLFunctions, and that its rank equals the order of vanishing of its L-function at
s = 1, in RankAndOrderOfVanishing; for an abelian variety over a number field, that its
Tate–Shafarevich group is finite, in TateShafarevichFiniteness), use tables of permutations with
borrowed bits, which reach them through the ExtractionOfGaussianFlags family by way of its Parts V
and VI. This roadmap is the general mathematics behind those tables, and proves no arithmetic
statement itself. It builds the group theory of permutations of bit strings made from controlled
gates and the theory of rearrangeable networks of switches: permutations acting within a set of
positions, controlled toggles, and scratch-controlled permutations of S × X; Toffoli words for
toggles controlled by many bits, with 4(m − 2) gates and m − 2 borrowed bits, or 8(k − 3) gates and
one borrowed bit; parity, with the generation theorem (the NOT, CNOT and Toffoli gates generate
Sym(Bits W) for 1 ≤ |W| ≤ 3 and the alternating group for |W| ≥ 4, and one borrowed bit gives every
permutation); rearrangeable networks of depth 2n − 1 on at most 2^n points through Hall's theorem,
their form as 2n − 1 controlled toggles, N log₂ N − N + 1 switches against the bound ⌈log₂ N!⌉,
and factorisations additive in an address; and decoders built by Lagrange interpolation along lines
over a field of characteristic 2, which turn any table of at most 2^m permutations of a set of at
most 2^n points into one fixed sequence of (2n − 1)(m + 1)(2m + 1) scratch moves and
scratch-controlled permutations, in which each address chooses only which scratch moves are applied.
It closes by reading sorting networks (ComparisonSortingAndSelection) as rearrangeable networks
and words of gates as Boolean circuits (BooleanCircuitsAndBitArithmetic). `Suggested.lean` states
the twelve headline theorems against the pinned Mathlib alone.

## Roadmaps this one depends on that are still pull requests

- BooleanCircuitsAndBitArithmetic (§§1.1, 1.3 and 1.4, cited by 8.2; its §7.1 and Layers 8–10 named
  in Scope and ownership). It is earlier in the merge order (line 570; this roadmap is line 571).

The other suppliers are on main: FiniteTwoTransitiveGroups (§2.3), ComparisonSortingAndSelection
(§§4.1, 4.2, 4.5; §4.3 named for comparison). GraphConnectivityAndFlows §6.9 (on main) is named in
Scope and ownership only. The roadmaps named in the Summary's end goal (ZerosOfEllipticLFunctions,
RankAndOrderOfVanishing: open pull requests; TateShafarevichFiniteness: on main) and the
ExtractionOfGaussianFlags family (board packages at the target stage) are not suppliers and carry no
`*Needs:*` edge.

## What the port changed

- **README, Summary only.** The package README was already in the upstream order (Summary, How to
  read the build, Conventions, Layers 1–8, Downstream consumers, Scope and ownership, Exact supplier
  contracts, References); no section moved. The overview ran to about 550 words of prose (686
  tokens); it is tightened to about 500, keeping its first two sentences (the end goal and the chain)
  unchanged and adding no claim. Two wordings were made to match the layers exactly:
  - Generation bullet: "Every word in gates acting on fewer than n bits is an even permutation" →
    "A product of permutations of Bits(W), each acting within fewer than n of the bits, is even",
    which is 4.1 (a permutation acting within I ≠ W is even), not a statement about "gates".
  - Tables bullet: the closing gloss after the colon ("the controlled permutations are applied at
    every address, and the address chooses only …") is dropped; it restated "omits only
    permutations of the scratch alone", which stays.
- **`Suggested.lean`**: unchanged from the package. It already has the Lean form: one module
  docstring, twelve headline theorems with `sorry`, the twelve definitions they need with real
  bodies, two Mathlib imports, no `TauCeti.*` import (none is used), no `set_option`, no line over
  100 characters.
- **`metadata.toml`**: unchanged, `topic = "math.CO"`, `core = true` (see Unresolved).

## Review remarks applied

The accepting review (`REV-PKG`) raised three small corrections and one format note. All were
already applied in the package text the port started from, and the port checked each one:

| remark | state in the port |
|---|---|
| C01, the minimality facts of the filed §6 Check | in the second Check of 3.3: no word of fewer than 8 Toffoli gates on six bits is the C⁴-NOT, none of fewer than 4 on five bits is the C³-NOT (exhaustive search) |
| C02, the file of `Submonoid.exists_list_of_mem_closure` | From Mathlib names `Mathlib/Algebra/Group/Submonoid/Membership.lean` for it; checked at the pin |
| C03, the hypotheses `1 ≤ Fintype.card W`, `2 ≤ Fintype.card W` | kept so the Lean reads as the README does (the review's second option); both docstrings and 4.3, 4.4 say the hypothesis excludes only a true case |
| N01, a 101-character Lean line | no line of `Suggested.lean` exceeds 100 characters (checked by character count) |

## Moved from the Lean to the README

Nothing. Every declaration of the package's `Suggested.lean` is a headline theorem of the Summary
(4.1, 4.3 twice, 4.4, 3.2, 3.3, 5.3, 5.4, 5.5, 5.6, 7.3, 7.4) or a definition one of them needs
(`Bits`, `ActsWithin`, `controlledToggle`, `controlledNot`, `gates`, `toffoliGates`, `IsLayer`,
`settings`, `Realises`, `Rearrangeable`, `numSwitches`, `toggleBit`). No API lemma, boundary case,
`example` or sorry'd data. No headline that is statable at the pins is missing: the decoders (6.2,
7.1, 7.2), the factorisations (5.7, 5.8), 4.2, 4.5 and Layer 8 are README targets and not headlines
of the Summary.

## Supplier replacements and duplication removals

None. Searched by object, at the pins and on main and at the open heads (index of
2026-12-24T20:30:14Z, 492 open roadmap pull requests):

- Pinned Mathlib (`9a422c5`) and Tau Ceti (`f98bd9c`), case-insensitive, for Toffoli,
  rearrangeab, Beneš/Benes, Waksman, controlled-NOT, CNOT, reversible gate or circuit, permutation
  network: no line. Tau Ceti's `TauCeti/GroupTheory/Perm/Recognition.lean` (Jordan-type recognition
  of symmetric and alternating groups) states nothing about gates; its comparator networks are cited
  in 8.1. The library-matches file has no real candidate (Loogle hits are the topological `closure`,
  `List.ofFn` and `Fintype.card` lemmas; LeanSearch was unavailable).
- `roadmaps grep -i --readme-only`: Toffoli and CNOT only in QuantumCircuitsAndFaultTolerance (open;
  unitary gates on qudits, excluded here as "gates on quantum states"); "permutation network" only
  a remark of NetworkCodingAndMulticast (open; the butterfly network of network coding); "switching
  network" only a historical remark of BooleanCircuitsAndBitArithmetic (Batcher); "decoder for" only
  NoPatchRuleByDiagonalizationPartVI (open; decoder trees of a tensor-network calculus, a different
  object); "finite width" in ArithmeticTensorProductFormulaPartIV and VIII (encodings of finite
  width, batched lookup: other objects) and in unrelated analytic uses; rearrangeab, Beneš, Waksman,
  borrowed bit, controlled toggle, reversible gate/circuit/logic, scratch register/move and
  "2-regular bipartite" match nothing.
- The overlap report of the tools: no open pull request changes this roadmap, no dropped id, no id defined only
  by a revision, no second copy, nothing in the closest-results list. The closest in vocabulary were
  read for ownership: BooleanCircuitsAndBitArithmetic (supplier; owns circuits, lookup and comparator
  networks on words, cited), ComparisonSortingAndSelection (supplier; owns comparator networks and
  their ⌈log₂ N!⌉ bound, cited), AlgebraicCircuitsAndValiantsClasses (arithmetic circuits),
  ArithmeticTensorProductFormulaPartIV and VIII and NoPatchRuleByDiagonalization Parts IV and V
  (homonyms). No object has two owners; no declaration of `Suggested.lean` shares a fully qualified
  name with another roadmap's.

Ownership against open work was checked with these tools against all open heads; this roadmap is
the owner of what it states (no roadmap on main or open plans permutation gates on bit strings,
borrowed bits, rearrangeable networks of switches or these decoders).

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.3 | FiniteTwoTransitiveGroups §2.3 | yes, on main (heading at line 349, bullet at 384, before §2.4 at 401) | yes: for `K = ZMod 2`, `AGL_d(2)` is 3-transitive on `2^d` points | 2-transitivity on ≥ 3 points follows; n = 1 is treated apart in 4.3 |
| 8.1 | ComparisonSortingAndSelection §4.1 | yes, on main | yes: comparators (min at the first wire, max at the second), output `x ∘ π`, the first Check network `(0,1),(2,3),(0,2),(1,3),(1,2)` | |
| 8.1 | ComparisonSortingAndSelection §4.2 | yes, on main | yes: a network sorting `Bool` sorts every linear order | |
| 8.1 | ComparisonSortingAndSelection §4.5 | yes, on main | yes: `(k² − k + 4)·2^(k−2) − 1` comparators for `k ≥ 2`, standard (so no comparator `(i, i)`) | |
| 8.2 | BooleanCircuitsAndBitArithmetic §1.1 | yes, at the head 9cb6560 of its open pull request | yes: bases, circuits over a basis, size, depth; `B_r` in its Conventions | |
| 8.2 | BooleanCircuitsAndBitArithmetic §1.3 | yes, same head | yes: composition, sizes add, depths add at most | |
| 8.2 | BooleanCircuitsAndBitArithmetic §1.4 | yes, same head | yes: juxtaposition on the same inputs, `s + s′` gates, depth `max(d, d′)` | |

Tau Ceti at the pin (`TauCeti/Combinatorics/ComparatorNetwork/Basic.lean`): `TauCeti.ComparatorNetwork`
(line 57), `TauCeti.comparator` (64), `TauCeti.comparator_eq_ite` (129),
`TauCeti.ComparatorNetwork.apply` (145), `.Sorts` (193), `.sorts_of_sorts_bool` (207);
`ComparisonTree.lean`: `TauCeti.ComparatorNetwork.clog_factorial_le_length` (105). Every Mathlib
name of From Mathlib was found in the file the contract gives (for example `Equiv.prodCongrRight` at
`Logic/Equiv/Prod.lean` 277, `Equiv.Perm.closure_isSwap` at `GroupTheory/Perm/Sign.lean` 121,
`Finset.all_card_le_biUnion_card_iff_existsInjective'` with `[Finite ι]` at
`Combinatorics/Hall/Finite.lean` 242, `GaloisField.card` (`n ≠ 0`, stated with `Nat.card`) at
`FieldTheory/Finite/GaloisField.lean` 116, `CharP` at `Algebra/CharP/Defs.lean` 48,
`Submonoid.exists_list_of_mem_closure` in `Algebra/Group/Submonoid/Membership.lean`). The checkouts
are at the manifest pins (Tau Ceti `f98bd9c3c208`, Mathlib `9a422c5b432b`).

## Signatures

All 24 declarations were elaborated once as `#check @name` (appended to `Suggested.lean`, built,
then removed; the committed file is byte-identical to the package's). Every elaborated type carries
the hypotheses of its README statement: `Fintype`/`DecidableEq` instances, `3 ≤ m` and
`2 * m - 1 ≤ Fintype.card W` (3.2), `5 ≤ k` and `k + 2 ≤ Fintype.card W` (3.3), `I ≠ Set.univ`
(4.1), `1 ≤ card W ≤ 3` and `4 ≤ card W` (4.3), `2 ≤ card W` (4.4), `1 ≤ n` (5.3, 5.4, 5.5, 7.3),
`Fintype.card X = 2 ^ n` (5.5), `Rearrangeable N` (5.6), `Fintype.card A ≤ 2 ^ m`,
`2 ^ (m * (m + 1)) ∣ Fintype.card S` (7.3), `1 ≤ Fintype.card I`, `ℱ.card * 2 ^ Fintype.card I ≤ 2 ^ m`,
`Fintype.card D = m * (m + 1)` (7.4). The file has no `variable` line, so no binder can be lost;
nothing changed after the comparison. They agree with the elaborated signatures the worker supplied.

## Adversarial pass

Values computed by a script over all states (bit strings as integers, permutations as tuples,
products with the last factor acting first), and by hand where marked. Every Check was evaluated
against the theorem of its section.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, product order | W = {1,2}, g = NOT of bit 1, h = CNOT of bit 2 by bit 1 | gh(00) = 10, hg(00) = 11 | as the witness says | none |
| 1.1 P_∅, P_I ∩ P_J | I = ∅; W = {1,2,3}, the three 2-subsets (hand: new bit 2 depends only on x|{1,2} and only on x|{2,3}, hence only on x(2)) | P_∅ = {1} by (B1); union of the three P_I has 3·24 − 3·2 + 1 = 67 elements, computed 67 | true | none |
| 1.2 Check | σ exchanging 2j, 2j + 1 on ℕ (hand) | σ♯(e_(2j))(2j) = 0 ≠ 1 at a pair outside any finite I | fails (B1), as stated | none |
| 1.3 direction of σ♯ | σ = (1 2 3) (hand) | e_1 ∘ σ⁻¹ is 1 at σ(1) = 2; e_1 ∘ σ is 1 at 3 | σ♯(e_1) = e_2, as stated | none |
| 1.4 Check | x ↦ x + x(2)e_1 on {1,2} (hand) | 00 ↦ 00, 01 ↦ 11: agree on {1} before, differ after | descends to {2}, not {1} | none |
| 2.3 conjugation | S = ℤ/3, g(s) = s + 1 (hand) | (0,x) ↦ (1,x) ↦ (1, q(1)x) ↦ (0, q(1)x) | q ∘ g, not q ∘ g⁻¹ | none |
| 3.1 doubling | six bits, 200 random pairs f, g of four bits, both alternations; f = g = 1 | 200/200 and 200/200 equal T_(t,fg) on all 64 strings; f = g = 1 gives the NOT of t | true | none |
| 3.2 ladder | m = 3, …, 7 on 2m − 1 bits; every L_k; m = 3 on 7 bits; L_2 alone at m = 3 | 4, 8, 12, 16, 20 gates = 4(m − 2), word = C^m-NOT on all states; L_k adds v_1⋯v_(j+1) to c_j for all j ≤ k; also on 7 bits; L_2 ≠ C³-NOT and changes c_1 | true; the Check's negative control holds | none |
| 3.3 one borrowed bit | k = 3, …, 9, both alternations; k = 4 word (AB)² | (k_1, k_2) = (2,1), (3,1), (3,2), (4,2), (4,3), (5,3), (5,4); gates 4, 10, 16, 24, 32, 40, 48 against 8(k − 3) = 0, 8, 16, 24, 32, 40, 48; all equal the C^k-NOT; (AB)² of 8 gates = C⁴-NOT | 8(k − 3) exactly from k = 5; `hk : 5 ≤ k` needed at k = 3 (length 0) | none |
| 4.1 parity | C^k-NOT on n = 1, …, 5 bits; exchange of two bits on 2 bits | signs [−1], [1,−1], [1,1,−1], [1,1,1,−1], [1,1,1,1,−1]; exchange: −1 | odd exactly at k = n − 1; I ≠ W needed | none |
| 4.2 | Toffoli on three bits | 6 fixed points, not a power of 2 | not affine, as stated | none |
| 4.3 generation | n = 1, 2, 3 by closure; (gh)² on four bits; n = 0 (hand) | orders 2, 24, 40,320 = (2^n)!; 1, 4, 12 gates; (gh)² moves exactly 0 ↦ e_1 ↦ e_3 ↦ 0; n = 0: one point, trivial group | true; `h1` only excludes a true case | none |
| 4.4 Check | transposition (0000 0001) on four bits, extended to five | sign −1 on four bits, +1 on five; moves 00000, 00010, 00001, 00011 | as stated | none |
| 4.5 counting | n = 1, …, 6 | b = 1, 4, 12, 28, 55, 96 ≤ n³; bounds 8.903, 20.089, 44.697; closed form 3.819, 9.029, 20.486 | as the Check says | none |
| 5.1 halving | Y = 𝔽₂, p(y,b) = (b,y) (hand) | l = r = id: c(y,b) = (y + b, b); with l = 0, y + r(b) = b for both y impossible | as stated | none |
| 5.3 networks | route at the least n, 2 to 8 points; all products for 2 to 7 | depths 1,3,3,5,5,5,5; switches 1,3,6,9,12,15,20; at most 2^(n−1) per layer; realised 2, 6, 24, 120, 720, 5040 = N! | rearrangeable, as stated | none |
| 5.4 / `toggleBit` | n = 1, …, 4 | [0], [1,0,1], [2,1,0,1,2], [3,2,1,0,1,2,3] | the bits n, …, 1, …, n, 0-based; palindromic | none |
| 5.5 counts | n = 1, …, 4; full and normalised networks along the bits; n = 0 in Lean (hand) | switches 1, 6, 20, 56 and normalised 1, 5, 17, 49 = n·2^n − 2^n + 1; for n ≤ 3 both realise 2, 24, 40,320 permutations; at n = 0 the truncated count is 1 | true; `hn` needed | none |
| 5.6 bound | N = 0, 1, 2, 3, 4, 8, 16 | ⌈log₂ N!⌉ = 0, 0, 1, 3, 5, 16, 45 | as in the Checks of 5.6 and 8.1 | none |
| 5.7 Check | cyclic group of order 4 (hand) | a homomorphism from 𝔽₂^A sends δ_a to an element of order ≤ 2 | g² = 1 needed | none |
| 5.8 Check | fibres {1,2}, {3,4}, π = (1 3)(2 4) (hand) | κ ∘ π ≠ κ, fibres respected; M(ρ) for ρ the exchange of the two values | keeping ≠ respecting | none |
| 6.2 compilation | r = 0 with A, S nonempty (hand); lengths m = 1, 2, 3 | empty sum 0 ≠ δ_a; (m + 1)(2m + 1) = 6, 15, 28 | as stated | none |
| 7.1 decoder | (m, \|K\|) = (1,4), (2,8), (2,4), (3,8), (3,16), with K = 𝔽₂[x]/(irreducible), nodes 1, …, m + 1, λ = coefficient of 1 | (M2) at 8, 256, 64, 4,096 and 32,768 pairs, 0 failures | true; \|K\| ≥ m + 2 used for the nodes | none |
| 7.2 | m = 0, …, 3 (hand) | 2^(m+1) ≥ m + 2; (2^(m+1))^m = 1, 2², 2⁶, 2¹² | as the Check says | none |
| 7.3 lengths and third Check | (n,m) = (1,0), (1,1), (2,1), (2,2), (3,3); the six transpositions of ({1,2},{3,4}), ({1,3},{2,4}), ({1,2},{3,4}) | 1, 6, 18, 45, 140; subsequence products give 24 of 24 permutations | true; the scratch hypothesis matters only for the word form | none |
| 7.4 Check | I = {1}, ℱ = {NOT}, m = 1 (hand) | \|ℱ\|·2^\|I\| = 2 ≤ 2; \|D\| = 2; (2 − 1)·2·3 = 6 | as stated | none |
| 8.1 | network (0,1),(2,3),(0,2),(1,3),(1,2); h = 2, 3, 4 | 2⁵ subsets give 24 distinct permutations, ⌈log₂ 24⌉ = 5; odd–even 5, 19, 63 against normalised 5, 17, 49 and bounds 5, 16, 45 | as stated; (h² − 5h + 8)2^(h−2) − 2 > 0 for h ≥ 3, = 0 at h = 2 | none |
| 8.2 | NOT, CNOT, Toffoli over B₂; exchange of two bits (hand) | 1, 1, 2 gates; 3 CNOT gates against the bound 6 | as stated | none |
| Summary (rewritten) | each bullet against its section | Generation = 4.1, 4.3, 4.4; networks = 5.3, 5.4, 5.5, 5.6; borrowed bits = 3.2, 3.3 (first bullets); tables = 7.3 | same hypotheses as the layers | reworded (above) |

Context: no statement depends on a `variable`/`include` block (the file has none). Generality: the
README and the Lean agree, with the equivalent forms the README spells out at 3.2, 3.3 (at least
2m − 1, k + 2 bits), 4.4 (acting within W′ ∖ {w}), 5.4 (without the normalisation), 5.5 (any set of
2^n points), 7.3 (the network named) and 7.4 (the refined form with p acting within s).

## Unresolved

- **Core key.** `metadata.toml` keeps `core = true` under `math.CO`. The roadmap builds permutation
  group theory (generation of Sym and Alt of 𝔽₂^n by gates, the affine group, parity), combinatorics
  of rearrangeable networks (Hall's theorem, switch counts, the counting bound) and interpolation
  over finite fields; that is combinatorics and algebra, not circuits as a model of computation. The
  accepting review left the key to the human reviewers, noting that ComparisonSortingAndSelection and
  AlgebraicCircuitsAndValiantsClasses (both `math.CO` on main) leave it out, and that Layers 3, 6
  and 7 are reversible-circuit constructions. If the reviewers class the roadmap as theoretical
  computer science, the line is removed; nothing else depends on it.
- **The consumer is not yet a roadmap.** Downstream consumers and the Summary's chain name
  ExtractionOfGaussianFlagsPartV and the ExtractionOfGaussianFlags family, which are board packages
  at the target stage, neither on main nor open pull requests. Their filed texts name this roadmap
  as a supplier (Part V: "permutation tables as words in a short gate list on internal sets
  (ControlledPermutationNetworks applied)"), so the chain is given, not guessed; the names carry no
  `*Needs:*` edge.
- The journal versions of Shende et al., Barenco et al. and Kannan were not compared; the README
  cites the arXiv numbering, as its References say.
- The Checks resting on computations not repeated here (orders 16!/2 and 32!/2 by a stabiliser
  chain; the route of 5.3 on every permutation of 8 points; the six groups of 5.8 for every map on
  four points; the exhaustive searches of 3.3) are consequences of theorems whose routes were
  checked; their quoted counts were recomputed where small.

## Untrusted text

Nothing read (filed text, reviews, reports, other roadmaps, tool output) asked for an action outside
the job; nothing to quote.

## Filed text

Board issue #41520. One row per numbered section of the filed text; no repair report has a
`corrected:` row, so none is corrected.

| filed section | where in the roadmap | status |
|---|---|---|
| Scope paragraph | the whole README; layers ordered by their needs (filed §6 before §3) | reworded |
| Relation to the tree | Scope and ownership; Summary | reworded; GraphConnectivityAndFlows §6.9 cited in Scope and ownership |
| Owned elsewhere and not restated | Exact supplier contracts; Scope and ownership | cited: Mathlib names in From Mathlib; ComparisonSortingAndSelection §§4.1–4.3, 4.5; BooleanCircuitsAndBitArithmetic filed §1(b) → its §1.1, filed §2(a) → its §§1.3 and 1.4 (that text's present numbering at its open head) |
| Notation and conventions | Conventions | reworded; the status words T1/T2 are carried by the routes (filed §3(b) below) |
| §1 preamble, (a), (b) | 1.1 | same |
| §1(c) | 1.2 | same |
| §1(d) | 1.3 | same |
| §1(e) | 1.4 | same |
| §2(a) | 2.1 | same |
| §2(b) | 2.2 | same |
| §2(c) | 2.3 | same |
| §3(a) | 4.1 | same; `sign_eq_one_of_actsWithin` |
| §3(b) | 4.3 | same statement and status: Shende et al., Theorem 33, with the source's proof outlined as filed (the n = 4 and n = 5, 6 patches included) and a complete route beside it; `closure_gates_eq_top`, `closure_gates_eq_alternatingGroup` |
| §3(c) | 4.4 | same; Lean in the equivalent form of 1.1 |
| §3(d) | 4.5 | same |
| §4(a)–(c) | 5.1 | same |
| §5 preamble | 5.2 | same |
| §5(a) | 5.3 | same |
| §5(b) | 5.4 | same |
| §5(c) | 5.5 | same, with the form on any set of 2^n points |
| §5(d) | 5.6 | same |
| §5(e) | 5.7 | same |
| §5(f) | 5.8 | same |
| §6 preamble, (a) | 3.1 | moved (Layer 3) |
| §6(b) | 3.2 | moved; same ("on 2m − 1 or more bits" is the Lean form too) |
| §6(c) | 3.3 | moved; same for k ≥ 5, with the k = 3, 4 clause and the form on at least k + 2 bits |
| §6 Check | 3.1 and 3.3, Checks | same, including the two minimality facts |
| §7 preamble | 6.1 | same, with the exact two-way form of a word beside the filed sentence |
| §7 decoders, (a), (b) | 6.2 | same |
| §8(a) | 7.2 | same; follows from the general 7.1 |
| §8(b) | 7.3 | same (the word form); the network of the first claim named |
| §8(c) | 7.4 | same: the filed subsequence form is the target, with the refined form beside it from which it follows (`exists_fixed_sequence`) |
| §9(a) | 8.1 | same |
| §9(b) | 8.2 | same |
| Not in this roadmap | Scope and ownership, last paragraph | same |
| Why it matters (end goal) | Summary, first two sentences | reworded: ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness, through the ExtractionOfGaussianFlags family, Parts V and VI |

The port touched only the Summary; no filed section's statement changed.

## Beyond the filed text

Carried from the accepted package, not added by the port: 4.2 (the affine group as words in NOT and
CNOT gates); 7.1 (decoders over every finite field of characteristic 2 with at least m + 2
elements); the k = 3, 4 clause of 3.3 and its form on at least k + 2 bits; the general-decoder
clause of 7.3; the complete route of 4.3 through FiniteTwoTransitiveGroups §2.3; the exact form of
words in 6.1 and the refined form of 7.4; `Suggested.lean` with its twelve headline theorems; the
API bullets, Checks, worked examples and the Downstream consumers section. The port adds nothing
beyond the filed text: its only change is the shorter Summary.

## Doubts about the filed text

- §3(b), status T2: carried as filed. The source's proof (Shende et al., Theorem 33) rests on its
  Theorem 31, stated for n = 3 and n > 4, and its Lemma 20 takes its count from Barenco et al.,
  Corollary 7.4, stated for n ≥ 7. The filed outline patches n = 4, 5, 6, and the README adds a
  route with no case distinction.
- No filed statement was found false.


Pull request: #8661 (roadmap/controlled-permutation-networks at 1ff1d5c)

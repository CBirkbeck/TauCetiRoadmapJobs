# FIX-RT-ControlledPermutationNetworks~1

Repair of red-team round 1 (passes a and b) of `ControlledPermutationNetworks`. Files changed: `packages/ControlledPermutationNetworks/README.md` and `packages/ControlledPermutationNetworks/Suggested.lean`. `metadata.toml`, `sources.toml`, `design/plan.json` and `additions.json` (still `{"additions": []}`) are unchanged.

## RT-ControlledPermutationNetworks~1a/F01 (P2) — applied

Old → new. `exists_table_sequence`, `exists_fixed_sequence`: each address's `sel` now also satisfies `∀ j, sel j = false → ∃ g, h j = g.prodCongr (Equiv.refl _)`. README: the Summary's Tables bullet and the "Read as in 6.1" sentence of 7.3 now say that an address omits only scratch moves. In 7.4 the filed subsequence form stays, with the refined form beside it as the target it follows from.

Verification. The finding is right. In 6.1 a gate family of the controlled kind is one ctl(q) at every address. The old Lean conclusion let each address skip any step. I recomputed the witness by script: the six single transpositions of the network ({0,1},{2,3}), ({0,2},{1,3}), ({0,1},{2,3}) on four points give all 24 permutations as products of subsequences, within 3·2·3 = 18 steps. So with n = 2, m = 1, #S = 1 and #A = 24, the old conclusion holds although neither `hS` nor `hA` does. With the added clause, a scratch of one point makes every scratch move 1. The product is then the same at every address, so two different π_a refute the conclusion, as they should.

The added clause is equivalent to "is a word in the sense of 6.1". If a step is omitted by some address, it is a scratch move, and the addresses taking it form the A′ of a selected move. A step that every address takes is a selected move with A′ = A (if it is a scratch move) or a controlled permutation. The repaired 7.3 follows from the route as written: in 6.2, each Q_i(a) applies ctl(φ ∘ ρ_i) at every address, and only the μ steps, which are selected moves, depend on a. The repaired 7.4 follows from the repaired 7.3 by the route of 7.4.

Pattern. The other sentences of this shape:
- 6.1, second bullet (filed §7 wording, true as a one-way statement): kept, with the exact two-way form added after it, and a new Check showing that omitting a controlled permutation is not allowed.
- 7.3: a new Check. It shows that some hypothesis on S is needed in the word form, and that the reading with free subsequences needs none, using the instance above.
- 7.4: a new Check telling the two forms apart on the reviewer's instance (I = {1}, ℱ = {NOT}, m = 1). The first Check now names the word of the Layer 7 Examples as a sequence in the refined form; I verified it by script on all 4·2 states for both addresses.
- The module docstring and both Lean docstrings follow.
- *Needs* of 7.3 and Layer 7's Dependencies now list 6.1, whose notion of word the statement uses.

## RT-ControlledPermutationNetworks~1a/C01 (small correction) — applied

Old → new. The second Check of 3.3 ended "the word (A B)² of 8 gates is the C⁴-NOT, computed on all 64 strings". It now adds that no word of fewer than 8 Toffoli gates on the six bits is the C⁴-NOT, and that for k = 3 no word of fewer than 4 Toffoli gates on the five bits is the C³-NOT (exhaustive searches), as filed in §6.

Verification, by my own meet-in-the-middle search over permutations of 2^6 and 2^5 strings:
- Six bits, the 60 Toffoli gates: the ball of radius 4 has 4,745,711 elements and the ball of radius 3 has 117,091. No word of length ≤ 7 equals the C⁴-NOT; at length ≤ 8 one exists.
- Five bits, the 30 Toffoli gates: no word of length ≤ 3 equals the C³-NOT; at length ≤ 4 one exists.

## RT-ControlledPermutationNetworks~1a/C02 (small correction) — applied

Old → new. I took the reviewer's second option. The hypotheses stay, mirroring the filed standing hypothesis n ≥ 1 of §3. The docstrings of `closure_gates_eq_top` and `mem_closure_gates_of_actsWithin_compl_singleton` now say that the hypothesis excludes only a true case. 4.3 and 4.4 say the same in one sentence each, so the README and the Lean file still have the same generality.

Verification. For W empty, `Bits W` is a one-point type, its permutation group is trivial, and the closure is ⊤. For W = {w}, P_∅ = {1} (1.1), and 1 lies in every submonoid.

## RT-ControlledPermutationNetworks~1a/C03, RT-ControlledPermutationNetworks~1b/C01 (small correction) — applied

Old → new. Under From Mathlib, `Submonoid.exists_list_of_mem_closure` now stands after `Mathlib/Algebra/Group/Submonoid/Membership.lean`; `Submonoid.closure` keeps `Basic.lean`.

Verification. At the pin it is declared at `Mathlib/Algebra/Group/Submonoid/Membership.lean` line 265, inside `namespace Submonoid`, and `Submonoid.closure` at `Basic.lean` line 116.

Pattern. I checked the other 31 Mathlib names of the contracts against the files the README gives, at the pin: all are there.

## RT-ControlledPermutationNetworks~1a/N01, RT-ControlledPermutationNetworks~1b/N01 (format note) — applied differently

Old → new. Where the mark creates no cycle, *Needs* lines now carry it: 1.2 (§1.3), 5.6 (§5.5), 8.2 (§5.1), each "(for the Check only)". The Checks of 6.2 and the Layer 1 example are made self-contained or say they need nothing, since a mark there would cycle or point into a later layer.

Details:
- 6.2 cannot list 7.2: 7.2 needs 6.2 through 7.1, so the mark would close a cycle. Its Check now says that it takes the decoders of 7.2 as test data and that 6.2 does not need 7.2.
- The Layer 1 example now gives the Toffoli gate as the formula x ↦ x + x(2)x(3)·e_1 (and its copy as x ↦ x + x(4)x(5)·e_3), with 2.2 named for the term only.
- The Check of 1.2 now writes x ↦ x + x(5)·e_0 instead of "the toggle of bit 0 controlled by bit 5", a term of 2.2.

Pattern. Same construction found elsewhere and marked:
- 5.1, first Check (CNOT gates of 2.2): §2.2.
- 5.4, Check (networks and settings of 5.2): §5.2. Its sentence now reads each toggle as a setting of a layer itself, so it no longer leans on 5.5, which needs 5.4.
- 8.1, the comparison in its third claim and its second Check (5.5): §5.5.
- The Dependencies paragraphs of Layers 1, 5 and 8 say the same.

The section check confirms that no cycle arose.

## RT-ControlledPermutationNetworks~1b/C02 (small correction) — applied

Old → new. In the route of 7.1, "(Written here; the interpolation along a line is the device of local decoding of Reed–Muller codes. OAI26lib: …)" becomes "(Written here. OAI26lib: …)".

Verification. The clause is a statement about the literature that the filed text does not make, and no source of `sources.toml` gives it a locator. It carries no statement of the roadmap, so it is removed rather than sourced.

## RT-ControlledPermutationNetworks~1b/N02 (format note) — applied

Old → new. The route of 7.1 now says, after defining ρ_i and μ_(i,a), that the m + 1 maps and permutations of the decoder are indexed by the nodes, i = 0, …, m, where 6.2 writes 1, …, r. The Check that writes ρ_0 for m = 0 then reads correctly.

## Checks

**Elaboration.** `lake env lean packages/ControlledPermutationNetworks/Suggested.lean`, run from the content checkout: no errors. There are 12 warnings "declaration uses `sorry`", one per theorem (lines 92, 102, 113, 121, 128, 139, 170, 186, 193, 201, 217, 239). The file has no `TauCeti.*` import.

**Signatures.** I put `#check @name` for all 24 declarations in one scratch copy of the file and elaborated it once. Compared with the worker's `signatures.md`:
- 22 declarations are unchanged.
- `exists_table_sequence` and `exists_fixed_sequence` differ only by the added conjunct `∀ j, sel j = false → ∃ g, h j = prodCongr g (Equiv.refl _)`.
- No binder was lost; the file has no `variable` line.
- The elaborated types agree with the README statements of 4.3, 4.4, 7.3 and 7.4 as changed.

**Dependency check:**

    depcheck: 119 roadmaps, 534 edges, 0 problem(s)

No UPWARD, CYCLE or moved line.

**Section check:**

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560)
    sections: 0 finding(s) against 809ab5ffa5e4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Full gate on a scratch copy** of the three package files. Every count is 0 except `git=1`, which says the scratch copy is not a git repository; that comes from the copy, not from the package.

    gate ControlledPermutationNetworks: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL

No gate failures were listed in the brief.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.3 | FiniteTwoTransitiveGroups §2.3 | yes, on main | yes | last bullet: for K = ZMod 2, AGL_d(2) is 3-transitive on 2^d points; only a sentence on n = 0 was added to 4.3 |
| 8.1 | ComparisonSortingAndSelection §4.1 | yes, on main | yes | networks, sorting, the first Check network |
| 8.1 | ComparisonSortingAndSelection §4.2 | yes, on main | yes | zero–one principle |
| 8.1 | ComparisonSortingAndSelection §4.5 | yes, on main | yes | (k² − k + 4)·2^(k−2) − 1 comparators for k ≥ 2; only a Check-only own id was added to the Needs line of 8.1 |
| 8.2 | BooleanCircuitsAndBitArithmetic §1.1 | yes, at the head of its open pull request | yes | bases, circuits, size and depth; B_r in its Conventions |
| 8.2 | BooleanCircuitsAndBitArithmetic §1.3 | yes, at the head of its open pull request | yes | composition |
| 8.2 | BooleanCircuitsAndBitArithmetic §1.4 | yes, at the head of its open pull request | yes | juxtaposition; only a Check-only own id was added to the Needs line of 8.2 |

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 6.1, a word is exactly a sequence with subsequences omitting only scratch moves | both directions; a step omitted by some address; a step taken by all | omitted step is a scratch move g × id, A′ = addresses taking it; step taken by all is a selected move with A′ = A or a controlled one | equivalence holds | added beside the filed sentence |
| 6.1 new Check | S a point, A = {a, b}, g ≠ 1 in Sym(X) | every scratch move is 1, so every word is constant in a; P_a = id × g ≠ 1 = P_b | no word, yet a subsequence product of the one step ctl(s ↦ g) | added |
| 7.3 Lean, old conclusion | n = 2, m = 1, #S = 1, #A = 24 | six single transpositions give 24 of 24 permutations as subsequence products; 6 ≤ 18 steps | old form holds without hS and hA | repaired |
| 7.3 Lean, new conclusion | same; S empty; m = 0 | #S = 1: product constant in a, two distinct π_a refute it; S empty: Perm (S × X) trivial; m = 0: 2n − 1 controlled steps, #A ≤ 1 | fails without the scratch, holds in the degenerate cases | none |
| 7.3 new Check | n = 1, m = 1, #S = 1, π_a = 1, π_b = exchange | 1 is not divisible by 2^2; no word, as above; the second half recomputed: 24 products | true | added |
| 7.4 refined form | address (g, s) with g descending to s; p acting within s agreeing with g on s | p(x) restricted to s depends only on x restricted to s, so g descends; p and g_s both in P_s agreeing on s, so p = g_s | follows from repaired 7.3 | added beside the filed statement |
| 7.4 first Check, refined | I = {1}, ℱ = {NOT}, m = 1, scratch K = GF(4), nodes 1 and ω | w_0 = ω², w_1 = ω, w_0 + w_1 = 1, w_0·1 + w_1·ω = 0; word of 6 steps on 4·2 states, both addresses, by script | (s, π(x)) at every state | sentence added |
| 7.4 second Check | the single constant step NOT plus five identities | meets the subsequence form; scratch moves commute with constant controlled steps, so the product's action on data is NOT at both addresses | fails the refined form, 1 ≠ NOT | added |
| 3.3 Check, restored clauses | C⁴-NOT on 6 bits, C³-NOT on 5 bits | balls 4,745,711 and 117,091 (6 bits), no word of length ≤ 7; length ≤ 8 found; 5 bits: none of length ≤ 3, one of length ≤ 4 | true | restored |
| 4.3 / 4.4 sentences on n = 0 | W empty; W′ = {w} | Bits(∅) one point, Sym trivial; P_∅ = {1} | true | sentences added |
| 7.1 indexing sentence | m = 0 | one node t_0 = 1, ρ_0 constant 1 | consistent with the Check | sentence added |
| 1.2 Check, rewritten | x ↦ x + x(5)·e_0 on W = ℕ | (B1): only bit 0 changes; (B2): new bit 0 = x(0) + x(5) | in P_({0,5}) | reworded |
| Layer 1 example, rewritten | x ↦ x + x(2)x(3)·e_1; copy along i ↦ i + 2 | within {1,2} fails (B2), as bit 1 reads bit 3; copy: new bit 3 = x(3) + x(4)x(5) | as stated | reworded |
| 5.4 Check, rewritten | n = 2, layers along bits 2, 1, 2 | each toggle swaps a subset of the 2 switches of its layer; 6 switches, 24 permutations; normalised 5 switches, 2^5 = 32 settings | as stated | reworded |

## Filed text

| filed section | where | status |
|---|---|---|
| §6 Check | 3.3, second Check | same: the two clauses on shorter words, previously left out, are carried as filed |
| §7 | 6.1 | same; one sentence added after the filed second bullet (the exact two-way form) and one Check; the filed sentence stays |
| §8(b) | 7.3 | same (the word form, as filed); the non-filed "Read as in 6.1" sentence and the Lean form now agree with it |
| §8(c) | 7.4 | same: the filed statement stays as the README target; the refined form is added beside it as the target from which it follows, and `exists_fixed_sequence` states the refined form |
| §3(b), §3(c) | 4.3, 4.4 | same; one sentence each on the trivial case n = 0 |

## Beyond the filed text

- 6.1: the exact form of words (a subsequence for each address that omits only scratch moves), and a Check that omitting a controlled permutation is not allowed.
- 7.3: a Check that a hypothesis on the scratch is needed in the word form, with the reviewer's instance showing that the reading with free subsequences needs none.
- 7.4: the refined form, which `exists_fixed_sequence` now states; a Check telling it apart from the subsequence form; and the Layer 7 example named as an instance of it.
- 4.3, 4.4: a sentence each that n ≥ 1 excludes only a true case.
- 7.1: a sentence on the indexing of the decoder by the nodes.

## Doubts about the filed text

None.

## For the maintainer

- `exists_table_sequence` and `exists_fixed_sequence` keep their names. Their conclusions are now the word form (stronger). A consumer that used the old conclusion gets it from the new one by dropping the added conjunct. ExtractionOfGaussianFlagsPartV is named in Downstream consumers, but that roadmap has no text yet, so no other roadmap cites the old form.
- Pass b's question for the author (a locator for the count N log N − N + 1, often credited to Waksman) is not a finding. I did not open Waksman's paper, so 5.5 stays "Written here".
- No suspicious text was found in the reviews or in any file read.

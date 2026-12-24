# FIX-RT-NonstandardExtensionsAndTransfer~2

Repair of red-team round 2, pass a (`RT-NonstandardExtensionsAndTransfer~2a`, verdict
"needs_changes") and pass b (`RT-NonstandardExtensionsAndTransfer~2b`, verdict "accepted"), both
of head 6866b3d.

There is one finding, a/F01 (P2). Pass b raises the same defect as its small correction b/C01, so
the two are settled once. Pass a also has two small corrections (C01, C02). Each pass has one
format note (a/N01 and b/N01), and they are the same note, settled once. Every item was checked
against the README, the sources and the pinned Mathlib, and all are applied; none is disputed.
Only `README.md` changed: `Suggested.lean`, `design/plan.json`, `additions.json`, `metadata.toml`
and `sources.toml` are as they were.

## RT-NonstandardExtensionsAndTransfer~2a/F01, RT-NonstandardExtensionsAndTransfer~2b/C01 (P2) — applied

§5.11(g): "Then (e), and (f) without (2) and (3), hold …" → "Then (e) without its last sentence,
and (f) without (2) and (3), hold …; the last sentence of (e) holds, with (a)–(d) read in *K, when
there is an ordered ring embedding ι : ℝ → K, with j = d_K ∘ ι in §0.13(e)". The route of (g) now
names this exception. A negative-control Check (K = ℚ) is added.

Verified. The last sentence of (e) composes π_A with the isomorphism of §0.13(e), and §0.13(e)
assumes an ordered ring embedding j : ℝ → K. Take K = ℚ in a standard universe that contains it.
For U principal, d_ℚ is onto (§1.1(c)), every element of ℚ is finite and m_A = {0}, so the residue
field is ℚ, which is not ℝ (ℚ is countable). For every U, ℚ ⊨ ∀x (x·x ≠ 2) transfers to *ℚ. An
ordered ring embedding j : ℝ → *ℚ would give j(√2)² = 2, so none exists and §0.13(e) never
applies. The laws of (e) do carry over. Their route uses only an ordered field, the sums of §3.6(d)
and §0.13(a)–(c), and both passes recomputed this for K = ℚ.

The wording is the repair pass a proposes, written with an embedding ι rather than "ℝ ⊆ K": a K ∈ 𝒮
contains ℝ as an ordered subfield only up to such an embedding, and every map between sets of 𝒮 is
a map of 𝔉. The route sentence added: d_K is an ordered ring embedding (§1.2(b)), so j = d_K ∘ ι is
one, and §0.13(e) applies to the ordered field *K with it. Pass b's form, which drops the last
sentence for every K, is the special case of this repair with no embedding.

Pattern. §5.15(a) lists §5.11(a)–(g). It now inherits the corrected (g), with e in place of d, so
no change is needed there. No other sentence applies §0.13(e) without its embedding. The
Conventions say that st is the real infinitely close to x "when ℝ embeds in K", and §5.10 works in
*ℝ with j = d_ℝ. `Suggested.lean` states nothing from (g).

## RT-NonstandardExtensionsAndTransfer~2a/C01 (small correction) — applied

§0.13(d): the statement gains "(by (a), Mathlib `ValuationSubring.nonunits_le_nonunits`)". Its
route "Let x ∈ m_(A′). If x ∉ A, then x⁻¹ ∈ A ⊆ A′ …" becomes: by (a), A ⊆ A′ are valuation
subrings, whose non-units are their `ValuationSubring.nonunits`
(`ValuationSubring.mem_nonunits_iff_exists_mem_maximalIdeal`), and `nonunits_le_nonunits` gives
m_(A′) ⊆ m_A. The *Needs:* line and the Mathlib supplier contracts name the lemmas.

Verified at the pinned Mathlib (`Mathlib/RingTheory/Valuation/ValuationSubring.lean`):
- `ValuationSubring` is a structure at line 35, and `nonunits` is defined at line 549 with carrier
  {x : A.valuation x < 1}.
- `nonunits_le_nonunits {A B : ValuationSubring K} : B.nonunits ≤ A.nonunits ↔ A ≤ B` is at line 569.
- `mem_nonunits_iff_exists_mem_maximalIdeal` (line 612) identifies `A.nonunits` with the maximal
  ideal of A, which is m_A.

The clause stays as a statement and the Check "Nesting reverses the ideals" is unchanged. §5.11(f)(4)
cites §0.13(d) as before.

## RT-NonstandardExtensionsAndTransfer~2a/C02 (small correction) — applied

- Layer 0 opening and Scope and ownership: "in the roadmap ValuationsOfOrderedFields" → "in the
  planned roadmap ValuationsOfOrderedFields".
- Summary: "reached through the HyperfiniteLengthCategories and SimultaneousNearMinimizers
  roadmaps" → "through the planned HyperfiniteLengthCategories and SimultaneousNearMinimizers
  roadmaps".

This agrees with "The planned roadmaps …" of Downstream consumers.

Verified:
- None of the three is on the content repository's main branch, in `ORDER.txt` or among the open
  roadmap pull requests.
- On the board, `packages/ValuationsOfOrderedFields`, `packages/HyperfiniteLengthCategories` and
  `packages/SimultaneousNearMinimizers` hold only `filed.md`, `target.md`, `sources.toml` and reports.
- The end-goal roadmaps named in the Summary are left as they are. TateShafarevichFiniteness is on
  main. ZerosOfEllipticLFunctions and RankAndOrderOfVanishing are in the merge order.

## RT-NonstandardExtensionsAndTransfer~2a/N01, RT-NonstandardExtensionsAndTransfer~2b/N01 (format note) — applied

5.10 *Needs:* "§§1.2, 3.4 and 3.5; …" → "§§1.2, 2.3, 3.4 and 3.5; …". Layer 5 Dependencies "5.10
needs 1.2, 3.4, 3.5 and …" → "5.10 needs 1.2, 2.3, 3.4, 3.5 and …". §5.10(d) is stated for an
internal X and an internal F (2.3). 2.3 is earlier and needs only §§1.1 and 1.2, so no cycle
arises, and the section check confirms it.

## Adversarial pass on the changed text

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §5.11(g), laws of (e) | K = ℚ, U principal; K = ℚ, U non-principal on ℕ | principal: A = ℚ (its only convex subring), m_A = {0}, π_A = id, the laws are the finite-sum laws of ℚ. Non-principal: A = finite elements of *ℚ; 1/N ∈ m_A; for F = 1 and w = 1/N on {1, …, N}, I(F) = 1 and π_A I(F) = π_A(1) | hold | none |
| §5.11(g), last sentence of (e) | K = ℚ (any U); K = ℝ, ι = id; K = ℝ(t) with t a positive infinitesimal, ι the inclusion | ℚ: no ι, since ℝ is uncountable and ℚ countable; nothing is claimed, and no j : ℝ → *ℚ exists (x² = 2 has no root in *ℚ). ℝ: j = d_ℝ, (e) unchanged. ℝ(t): d_K(t) < 1/n for every n by transfer, so its residue is 0 = st d_K(t); for x = d_K(2 + t), st x = 2, and the inverse of `ofArchimedean` j sends the residue to 2 | true with the new condition; false before for K = ℚ | corrected |
| §5.11(g), (f)(2)–(3) | K = real algebraic numbers (real closed, countable) | square roots exist; the last sentence of (e) is not claimed (no ι), so the two conditions are independent | true | none |
| route of (g), "d_K is an ordered ring embedding" | K = ℚ, x = 1/2, y = 1/3 | d(x + y) = [i ↦ 5/6] = d x + d y; d(xy) = d(1/6); x > y gives d x > d y, since the set of all i lies in U; injective (§1.1(b)) | true | new text |
| §5.15(a), item §5.11(a)–(g) | trivial extension (identity of 𝔉), K = ℚ | (g) in 𝔐 = 𝔉: residue field of ℚ is ℚ; the corrected (g) claims no isomorphism with ℝ | consistent | none |
| New Check (g), K = ℚ | U principal at i₀; every U | d_ℚ onto, with inverse [x] ↦ x(i₀); every rational is at most ⌈abs(q)⌉ in absolute value, so finite; ℚ has no nonzero infinitesimal, so m_A = {0}; residue field ℚ, countable, not ℝ; ∀x (x·x ≠ 2) holds in ℚ and transfers | true | new Check |
| §0.13(d) via Mathlib | A = finite elements of ℝ(t) ⊆ A′ = ℝ(t); A = A′ | A′.nonunits = {0} (its valuation is trivial); A.nonunits = the infinitesimals; t ∈ A.nonunits, since t⁻¹ ∉ A (`mem_nonunits_iff_or`); {0} ⊆ infinitesimals; for A = A′ both sides are equal | true | route replaced by the lemma |
| §0.13(d), converse (not stated) | the iff of `nonunits_le_nonunits` | m_(A′) ⊆ m_A forces A ⊆ A′; the README states only the direction it uses, and the Check "Nesting reverses the ideals" is unchanged | consistent | none |
| 5.10 *Needs:* + 2.3 | §5.10(d) with X = ℕ internal and U principal (the Check) | "internal" is a notion of 2.3; 2.3 needs §§1.1 and 1.2, not Layer 5 | no cycle (section check) | Needs line |
| "planned" in Summary, Layer 0 and Scope | the three named roadmaps | on main: none; in `ORDER.txt`: none; open roadmap pull requests: none; board packages: `filed.md` and `target.md` only | wording true | text |

The Checks and Examples that use the changed objects were recomputed:
- The §0.13 Check "Nesting reverses the ideals" ({0} ⊆ infinitesimals) agrees with the Mathlib
  lemma.
- The §5.11 Check "Nullity depends on the ring, in one direction" (1/N ∈ m_A, a unit of P_N)
  agrees with (f)(4), and through it with §0.13(d).
- The Layer 5 Example of the ring at the scale N (N^N ∉ P_N) is unaffected.

## Supplier citations of the changed sections

The *Needs:* line of 5.10 changed (2.3 added), so its citations of other roadmaps are listed. No
other changed section cites another roadmap on a *Needs:* line. ValuationsOfOrderedFields is named
in prose (Layer 0, Scope) as where 0.13 belongs, not as a supplier, and the dependency check finds
no edge to it.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.10 | MetricUltraproductsOfNormedRings §3.1 | yes, at the head of its open pull request (bab5dad, heading "3.1 Limits along an ultrafilter") | yes: a real family bounded for U-most i has exactly one limit lim_U along U | used in §5.10(c); unchanged |
| 5.10 | MetricUltraproductsOfNormedRings §3.5 | yes, same head (heading "3.5 Countably complete ultrafilters") | yes: along a countably complete U every family is bounded for U-most i and the norm is attained, so [x] = 0 exactly when the terms vanish for U-most i | used in §5.10(b); unchanged |

## Checks

**Elaboration.** `lake env lean` on `packages/NonstandardExtensionsAndTransfer/Suggested.lean`, run
from the content checkout (about 5 s), exits 0. It gives no errors and exactly ten warnings
"declaration uses `sorry`", at lines 50, 60, 94, 113, 132, 147, 165, 181, 202 and 221. The file is
unchanged in this round (`git diff` is empty), so its 16 elaborated types are those of the
worker's `signatures.md`. They were compared there with the README: the round changed no README
statement that a declaration carries (§5.11(a)–(c) and (f)(1)–(2) are untouched), and no new Lean
name was introduced.

**Dependency check.**

```
depcheck: 113 roadmaps, 508 edges, 0 problem(s)
```

**Section check.**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: LengthSpacesAndPointedLimitsDictionary (#6314 at 53b7c0e); MetricUltraproductsOfNormedRings (#7675 at bab5dad)
sections: 0 finding(s) against 6036233fd875 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Citation resolver.** `roadmaps resolve` on the README finds no cross-roadmap citation and no
Lean name unresolved. It does not check names outside TauCetiRoadmap on this host, so the four
Mathlib names added (`ValuationSubring`, `ValuationSubring.nonunits`,
`ValuationSubring.mem_nonunits_iff_exists_mem_maximalIdeal`,
`ValuationSubring.nonunits_le_nonunits`) were checked by hand at the pin, at the lines given above.

No gate failures were listed for this round.

## For the maintainer

- No Lean name and no section id changed. Nothing other roadmaps cite is affected.
- §5.11(g) is narrower than before. Its last sentence (π_A followed by the isomorphism with ℝ is
  st) now holds only when ℝ embeds in K. A consumer that reads §5.11(g) for a field without such an
  embedding (ℚ, the real algebraic numbers) gets the laws of (e) and (f)(1), (f)(4), but not the
  identification with st.
- ValuationsOfOrderedFields is at the design stage on this worker. Its draft design states convex
  subrings in its §2.1 and lists this roadmap as a planned consumer. When it is placed in the merge
  order, one of the two must cite the other for the content of 0.13. Both reviews raise this for the
  human reviewers, and no edit of this package can settle it now.
- The "For the human reviewers" sections and pass a's scope warning (§§5.11(f)–(g) and 1.1(e)
  rest on no printed source; GN is unrefereed) were not acted on, as the brief requires.
- Source issues reported by the reviews: the GN Theorem 8.21 gap (B nonempty or A empty) is already
  carried by §4.9(a) ("let Y ≠ ∅ or X = ∅"). The misprints in GN 8.11 and DGL 2.67, 2.75 and the
  Notation affect no statement here.
- No source was fetched, and `needs-references.toml` was not written.

## Beyond the filed text

- §5.11(g), already beyond the filed text: corrected to exclude the last sentence of (e) unless
  ℝ embeds in K, with the route sentence for that case.
- A new §5.11 Check: the standard part in (g) needs an embedding of ℝ (K = ℚ).
- §0.13(d) (the planned supplier statement): Mathlib `ValuationSubring.nonunits_le_nonunits` and
  `ValuationSubring.mem_nonunits_iff_exists_mem_maximalIdeal` cited as its route, and listed in the
  Mathlib supplier contracts.
- The word "planned" before ValuationsOfOrderedFields (Layer 0, Scope) and before the two
  intermediate roadmaps (Summary).

## Filed text

| Filed | Where in the roadmap | Status |
|---|---|---|
| §10 | 5.10 | same statement; its *Needs:* line gains 2.3 (filed §3), whose notions clause (d) uses |
| §11 | 5.11 | same: (a)–(f) as filed. The change is in (g), which the filed text does not have, and in a new Check |
| §11(f)(4) route (ValuationsOfOrderedFields §3(a)) | §0.13(d), cited by §5.11(f)(4) | same statement; the route of §0.13(d) is now the Mathlib lemma |
| Neighbours (ValuationsOfOrderedFields citations) | Layer 0 opening, Scope and ownership | reworded: "the planned roadmap ValuationsOfOrderedFields" |
| Why it matters for the library (end goal) | Summary, first paragraph | reworded: the intermediate roadmaps are called planned; the end goal is unchanged |

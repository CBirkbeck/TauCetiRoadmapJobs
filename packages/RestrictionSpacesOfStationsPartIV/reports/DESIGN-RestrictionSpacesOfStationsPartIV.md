# Design report: RestrictionSpacesOfStationsPartIV

Files written: `packages/RestrictionSpacesOfStationsPartIV/design/README.md`,
`packages/RestrictionSpacesOfStationsPartIV/design/plan.json` (23 targets in 5 layers, no gaps),
`packages/RestrictionSpacesOfStationsPartIV/sources.toml` (`cited_for` moved to the README ids;
`sources check`: 0 problems). No `needs-references.toml` was written: every cited text is in the
manifest and was read.

## What the design covers

Part IV of the six-part family RestrictionSpacesOfStations (triage verdict `part-ii`, parent
RestrictionSpacesOfStations). Five layers, the filed ones, with the minor id equal to the filed
section number (triage C1): Layer 1 = 1.1–1.5 (relative indices, lengths and gaps; two-element ideals,
bi-regular pairs, counts and coats; counts at a prism; the localised ring F = T[1/(πU)]; congruences
and clean elements), Layer 2 = 2.6–2.9 (canonical and cut lattices; forks and the Chinese remainder
theorem in F; relaxed lattices; crates), Layer 3 = 3.10–3.14 (branch powers and stitching;
interpolation at nodes; the separated lattice; the conductor and the exact gap of separation; the
ratio lattice), Layer 4 = 4.15–4.17 (matrix maps and masts; cabins, lattice options and power lattices;
letters), Layer 5 = 5.18–5.21 (joint lattices and node cuts of two shifts; one realisation at two
shifts; cables and lifted units; trims and the boost). Filed §22, the comparison with the manuscripts,
is the README's `## Provenance` section (a section the layout allows after the supplier contracts),
with its ten items reworded.

Every filed statement is carried with its hypotheses and clause letters; every filed status (T1,
"proved in the collection's Lean development", the clauses "under PrismAPI") is carried. Two general
statements are added beside the filed ones (triage G1, G2), as new clauses that do not displace the
filed ones:

- **1.3(g)**: every prism forces K Galois (#Gal(K/ℚ) = n_K, by counting (U, X_j) as q^(#Gal) and as
  q^(n_K)); with it the primed clauses 1.3(e′), 3.13(e′), 4.16(d′), 5.18(c′) state the filed
  "K Galois" clauses for every prism. 5.19 keeps "Let K be Galois" (its (a) involves no prism).
- **Primed clauses without PrismAPI**: 3.11(b′), (c′), 3.12(c′), 4.17(e′), 5.19(c′), 5.20(d′), (e′),
  5.21(b′), (c′), each T1 from the filed clause and PressureLawsAndTaggedPacketsPartIII §3.8 (which
  proves PrismAPI; only its clause on local fractions enters, through 3.11(b)). Only 3.11 needs
  PressureLawsAndTaggedPacketsPartIII §3.8 directly; the other primed clauses chain through 3.11(c′)
  and 5.20(e′).

Conventions fixed up front, each with a witness: the sign of steps (U acts on lat(Ξ_j) over ℚ with
step +μ, p with step e_j·μ, ρ_j with step 0); the e_max convention for overlaps between shifts (model
ring ℤ_3[[u]], count 3^54 against the e_min variant 3^162); junk values (index 0 when infinite,
log 0 = 0, truncated subtraction in 5.18(c)); index types written Λ (the filed text used ι for both the
map T → F and index types) and the lattice of filed §5(e) renamed M (the filed N clashed with counts,
triage C6).

## Suppliers, consumers and the merge order

- **PressureLawsAndTaggedPacketsPartIII** (open roadmap pull request, in `merge-order/ORDER.txt` at
  line 545): its Conventions (Frobenius at v, Frob_v, diffLog), §3.6 (clause (a), existence of a
  Frobenius for K Galois), §3.7 (prisms, conditions, consequences, the statement PrismAPI), §3.8
  (PrismAPI holds). The filed "PL-III §6(a), §7, §8" map to 3.6(a), 3.7, 3.8, which its README's
  numbering table states. Cited with signs; the section check reads them against the pull request's
  head, and a control copy with a bogus `PressureLawsAndTaggedPacketsPartIII §3.99` on the Needs line
  of 3.11 was refused (`UNRESOLVED ... §3.99: not in the README`), so these edges are really checked.
- **RestrictionSpacesOfStationsPartII** (board target with a triage, no design, not in the merge
  order, not on main or in a pull request): its lattice modes (filed there §6(a)) and its tensor
  lifts, tensor units and universal orders (filed there §18(a)), cited as **1.6** and **4.18**, the
  ids its triage recommends (minor id = filed number, its C1). Cited in the bare form on the three Needs
  lines that use it (4.16, 5.20, 5.21) and in the Dependencies paragraphs (`RestrictionSpacesOfStationsPartII
  1.6`, `RestrictionSpacesOfStationsPartII 4.18`), with § in prose. A control copy with the signs gave
  three `UNRESOLVED: RestrictionSpacesOfStationsPartII §1.6 / §4.18: no roadmap has that name`; its
  depcheck gave 123 roadmaps, 547 edges, 0 problems, again placing this roadmap after
  PressureLawsAndTaggedPacketsPartIII, so neither form lets the depcheck see Part II. **The intake must
  place this roadmap after RestrictionSpacesOfStationsPartII**, and the citations should be signed and
  their ids rechecked once Part II has a README in a pull request. Part II's filed text and triage cite
  no Part IV section, so there is no cycle.
- Not suppliers: PressureLawsAndTaggedPacketsPartIV (its rebates use the normalisation of 1.1 inline
  in their route; it precedes this roadmap and cites nothing of it; named in prose only, triage C4);
  RestrictionSpacesOfStations Part I (nothing of it is cited); GroebnerEliminationAndBezout §6.4 and
  the completed LocalFieldsRamification (comparisons in prose).
- Consumers (board targets citing filed ids, all kept): RestrictionSpacesOfStationsPartV,
  RestrictionSpacesOfStationsPartVI, InterpolationAtRetainedPlaces (its Part I). The end goals named
  in the Summary (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness) are
  those of the filed "Why it matters" paragraph and appear in the Summary only.

## Dependency check

```
candidate: RestrictionSpacesOfStationsPartIV is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIII (the intake inserts it when its design is accepted)
depcheck: 125 roadmaps, 564 edges, 0 problem(s)
```

(An earlier run of the same command on the draft gave 122 roadmaps, 544 edges, 0 problems; the
totals are those of the whole graph at the time of the run.)

No UPWARD or CYCLE line. The placement "after PressureLawsAndTaggedPacketsPartIII" does not see
RestrictionSpacesOfStationsPartII (see above).

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8)
sections: 0 finding(s) against 7195cffffbbe (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Other checks run: `roadmaps resolve` (cross-roadmap citations and Lean names found nowhere: none;
library names are not checked on this host, so every Mathlib and Tau Ceti name was read in the pinned
sources: `Mathlib/GroupTheory/Index.lean` lines 89–487 (each lemma `@[to_additive]`),
`Mathlib/GroupTheory/Commensurable.lean` (equivalence additive; `map`, `comap`, `inf_left` not),
`Mathlib/RingTheory/OrderOfVanishing/Basic.lean` 62–111, `Mathlib/FieldTheory/Galois/Basic.lean` 516,
`Mathlib/RingTheory/Localization/Away/Basic.lean` 54, `Mathlib/RingTheory/Ideal/Quotient/Operations.lean`
202, `Mathlib/RingTheory/Coprime/Basic.lean` 130, `Mathlib/LinearAlgebra/Pi.lean` 318,
`Mathlib/RingTheory/TensorProduct/Free.lean` 65, `Mathlib/NumberTheory/NumberField/Basic.lean` 338;
Tau Ceti `TauCeti/RingTheory/Intersection/Basic.lean` 215, `TauCeti/Algebra/Category/ModuleCat/Quotient.lean`
120, `TauCeti/RingTheory/Frobenius.lean` 151, `TauCeti/NumberTheory/LocalField/Different/Monogenic.lean`
38); the process-residue scan (`[]`); the never-cite names of `dropped-names.txt` (no mention); no
LaTeX delimiters and no paths.

## Adversarial pass

Numerical rows were computed in pure Python (scratch `tools/adv.py`, `tools/transfer.py`).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) transfer | all linear maps x ↦ ax from ℤ/n to ℤ/m for (n, m) ∈ {(12,6), (8,4), (18,6), (12,12), (6,3)} and all subgroups X, Y, X′, Y′ meeting the three hypotheses | 8146 instances, ind(X, Y) = ind(X′, Y′) in all 8146 | holds | none |
| 1.1(a) lanes, monotonicity | subgroups of ℤ/12, ℤ/8, ℤ/24, #Λ = 0, 1, 2 | ind(X^Λ, Y^Λ) = ind^#Λ in every case; ind(A, B) ≤ ind(X, Y) in every case | holds; Λ = ∅ gives 1 = ind^0 | Check (empty Λ) added |
| 1.1(a) intersection/sum | X = 2ℤ, Y = 3ℤ | ind(6ℤ, 3ℤ) = 2 = ind(2ℤ, 3ℤ) = ind(2ℤ, ℤ) | holds | none |
| 1.1(d) gap additivity | 2ℤ, 3ℤ, 5ℤ; and 0, ℤ, 2ℤ | log(2/3) + log(3/5) − log(2/5) = 0; non-commensurable: −0.693147 vs gap(0, 2ℤ) = 0 | holds; hypothesis needed | Check added |
| 1.1 junk | ind(0, ℤ) | 0 (infinite), len = 0 | as convention | Conventions state log 0 = 0 |
| 1.2(a) symmetry, closure | (2, t) in ℤ[t]; (1, y); n = 0 powers | bi-regular both orders; (1, y^m) bi-regular | holds | none |
| 1.2(b) multiplicativity | ℤ[t]: N(2, t(t²+t+1)); N(4, t³); (2, 2) in ℤ | 8 = 2·4; 64 = 2^6; N(2, 4) = 2 ≠ 4 = N(2, 2)² | holds; bi-regularity needed | Checks added |
| 1.2(c) binomial clause | (x+y)^k in ℤ[x, y], k ≤ 9, 1 ≤ n, m ≤ 7 | membership ⟺ n + m ≤ k + 1 in every case | holds, sharp | Check added |
| 1.2(c) equal counts | x = 0, y = t², z = t in ℤ[t] | N = 0 = 0, (t²) ≠ (t) | "≠ 0" needed | Check added |
| 1.3(c)–(d) e_max | ℤ_3[[u]], Ξ_j = 3 − u^(e_j), e_0 = 162, e_1 = 54, e_2 = 18 | N(Ξ_0, Ξ_1) = 3^54; e_min variant 3^162; e_0 = 3·e_1 | holds | Check added |
| 1.3 mesh | p = 3, e = 2, μ = (log 3/2)·3^(−4), j = 4, 2, 0, −1 | e_j·μ − 3^(−j)·log 3 = 0 (to 1e−12) | consistent | none |
| 1.3(f) | e ≤ 4, m ≤ 5, a ≤ 7, b ≤ 19 | e·m + b ≤ e·a ⇒ m ≤ a and b ≤ e(a − m): 0 failures | route valid | none |
| 1.3(g) (new) | ℚ(∛2): #Aut = 1, n_K = 3 | q^1 = q^3 impossible for q > 1 | no prism over a non-Galois field | clause and Check added |
| 1.4(a) κ | K = ℚ, κ(1/ℓ), κ(1/p) | κ(1/ℓ) ∈ ι(T); κ(1/p) = p^(−1) ∉ ι(T) since π ∈ m_R·T | κ needs F | Check added |
| 1.4(c) steps | K = ℚ, U on lat(Ξ_j) | U: +μ; U²: 2μ; U^(−1): −μ; ρ_j: e_j·μ − e_j·μ = 0 | holds | witness in Conventions |
| 1.5(b)–(c) clean | x = π | πU ∣ π·U, πU ∤ U; ι(1) ≡ ι(0) mod π, π ∤ 1 | π not clean; hypothesis needed | Check added |
| 2.6(c) index | x clean, y = x and y = 1 | cut(x, x) = I(x), index #T/(x) (0 for R/(Ξ_j) infinite, e.g. ℤ_p[[u]]/(p − u^e)); cut(x, 1) = lat(x), index 1 | holds; junk 0 | Check added |
| 2.7 forks | β(i), β(i); β(i), 1 | not coprime in F; focus 1 valid | holds | Check added |
| 2.8(b), (d) | y = 1; K = ℚ, Ξ_j, Ξ_k (j < k) | index 1 = N(x, 1); index q^(e_k) | holds | Checks added |
| 2.9(b) | C(0, d); C(1, 1) over ℚ | index 1 = q^0; index q, length μ | holds | Check added |
| 3.10 | K = ℚ; m = 0 | O_σ = 1, st(a) ≡ a; all congruences mod 1 | holds | Check added |
| 3.11(a) coprimality | K = ℚ, j ≠ k | c = e_max > 0, (Ξ_j, Ξ_k) ⊆ (p, u) proper | coherence needed | Check added |
| 3.11(c) route | correction r′ = r + w·d·(b − a·r) | mod f_t: ι(r) + ι(wda)(κ(y_t) − ι(r)) with ι(wda) ≡ 1, giving κ(y_t); mod f_t′: 0 or f_t′ ∣ d | holds | none |
| 3.12 | K = ℚ; m = 0 | sep = lat(X_j^m); sep(j, 0) = F | holds | Check added |
| 3.13(a)–(e) | ℚ(i) at 2; ℚ(√−3) at 3; cubic field of discriminant −23 at 23 (for cl only); unramified p | diffLog = 0.693147, 0.549306, 1.045165; cl = 1, 1, 1; floor = 1, 0, 0; gap for ℚ(i), j = 0, m = 1, 2, 3: 0.693147, 2.772589, 6.238325 = m²·log 2 | holds; floor variant fails (a) | Checks added |
| 3.13(d) induction | contact(s ∪ {σ}) = contact(s) + 2Σ_(τ∈s)c + c(σ, σ) | c(σ, σ) = 0, index multiplied by q^(m²Σc), squared q^(2m²Σc) | consistent | none |
| 3.14(a)–(b) | sign cases of (a, b); p^m·ρ_j^i | e ≤ 4, m ≤ 4, i ∈ [−6, 6]: e·m ≤ e(m + i) − e·i always | holds | Check added (boundary exchanges, m = 0) |
| 4.15(c) masts | M(p, 1)·O | p·O ≠ O | ℓ ≠ p needed | Check added |
| 4.16(d) steps | K = ℚ, m = 1; m = 0 | U: μ, p: e_j·μ, ρ_j: 0; all 0 at m = 0 | holds | Checks added |
| 4.17(b), (d) | one colour; m_X = 0 | AB ≡ κ(MN); every map realises every message, g_X^Λ = F^Λ | holds | Checks added |
| 4.17(e) route | inertia coherence from c > 0 via the colour condition with m = 0 | |v(τx) − v(σx)| < 1 ⇒ τσ^(−1) inertial | holds | none |
| 5.18 room | e ≤ 5, d ≤ 19, m, n ≤ 7 | 0 failures; e = 2, d = 3, m = 1, n = 3, k = 2 | holds | Check added |
| 5.18(c) index | K = ℚ, X = (j, 1), Y = (k, 1), j < k | both sides q^(e_k) | holds | Check added |
| 5.18(c) last clause | π^(m_X+n) ∈ (X_(j_Y)^(fn), c_X) via exponents n, m_X | n + m_X ≤ m_X + n + 1 | route valid | none |
| 5.19(a) | ℚ(i) at 3 (inert), at 5 (split) | i³ = −i = conj(i); i^5 = i | holds (equality) | Check added |
| 5.19(b) route | g = Frob^k·σ·τ^(−1) | colour condition + (a) + ultrametric | holds | none |
| 5.20(b) | r = π, U, 1 | |eval(π)| = 1/p; |eval(U)| = p^(−1/e_j) = e^(−p^j μ) (from ζ_j(Ξ_j) = 0) | hypothesis excludes non-units | Check added |
| 5.21(c) exponent inequality | m, h, n ≤ 14 | 0 failures; m = 2, h = 3, n = 0: 2 ≤ 3 | holds | Check added |
| 5.21 degenerate | h = 0; m_X = 0 | springs map into themselves; springs = F | consistent | Check added |

Context (item 2): every clause that needs "K Galois" carries it in its statement (1.3(e), 3.13(e),
4.16(d), 5.18(c), 5.19), and every clause "under PrismAPI" carries it; the primed clauses drop exactly
these, by 1.3(g) and PressureLawsAndTaggedPacketsPartIII §3.8. Generality (item 3): 1.1 is stated for
every module over every ring (the filed text said a commutative ring; nothing in its routes uses
commutativity), 1.2 for every commutative ring, lengths for every μ > 0 and q > 1. Duplication (item 9):
Mathlib's relative-index and commensurability lemmas are cited, not restated, in 1.1(a)–(b); the
length form of 1.2(b), the Mayer–Vietoris sequence and the Frobenius iterate are cited as Tau Ceti's;
counts (cardinalities), forks, foci and every lattice are absent from both pinned libraries (searched
by object: relative index of submodules, two-element quotients, localisations away from a product in a
tensor product with O_K).

## Notions moved down from later roadmaps

None.

## Proposed Part IIs

- Partial lattice options: M2 Definition 16.9 splits branches along any Galois subfield, nested, with a
  ratio option on each (Provenance, item 4). The library, and this roadmap, have only the canonical,
  fully separated and ratio-over-separated options. A roadmap that needs the partial options would
  extend this one in its own direction ("RestrictionSpacesOfStationsPartIV, Part II" in the board's
  terms); no source gives routes for them, so nothing is planned here.

## Gaps

None. `plan.json` has `"gaps": []`.

## Sources

All three manifest entries (OAI26TSF, OAI26BSD, OAI26lib) were read from the worker's cache. Page
locators were rechecked against the running heads: M2 Definition 16.9 (OAI26TSF line 21988, head
"441"), 16.3.4 (line 22444, head "450"), Definition 16.14 (page marker 447, line 22293), 16.3.3 (449),
Definitions 16.6 and 16.8 (439, 440); M1 Definition 3.35 (OAI26BSD line 2605, head "54"), §3.4.4 (58),
"Characters on the full module" (line 2856, head "59"), Definitions 3.33 (52) and 3.81 (104), §3.4.1
(50). The library files (37) were read at commit 25d68c0 through the cache, and every Locators line
names declarations found there (e.g. RL/Box.lean `Bi` with fields `left`, `right`, `cancel`;
RL/Conduct.lean `clearance` = ⌈diffLog/log p⌉₊; RL/Sep.lean `sep` = ⨅ σ, lat(B σ); RR/Lens/Side.lean
`lock_vol`, `slit_layer` under `[IsGalois ℚ K]`; RankCircuits/Prism.lean `WPrism` with no Galois
field, `PrismAPI.local_frac`).

Sources not read: none. The classical facts the README uses (relative indices, regular sequences, the
Chinese remainder theorem, the Mayer–Vietoris sequence, the Galois criterion by automorphisms,
Frobenius congruences, the monogenic different) are cited to their Mathlib and Tau Ceti declarations;
no further text was fetched, so nothing was added to the manifest.

**New with the source.** References lists only the collection's texts. The statements new with them
(not classical) are: lengths and gaps of submodules normalised by a mesh (1.1(c)–(d)), counts and
coats of two-element ideals as stated (1.2(b)–(c)), and everything built on the prisms of
PressureLawsAndTaggedPacketsPartIII: 1.3–5.21. The relative-index clauses of 1.1(a)–(b), the
bi-regularity calculus of 1.2(a) and the Chinese remainder theorem of 2.7 are classical and cited to
Mathlib.

## Ownership against open pull requests

Checked with `roadmaps grep` over main and the open roadmap pull requests at their heads, by object:
`relIndex_comap|relIndex_map_map` (uses in UnimodularTriangulationsAndKnudsenMumfordWaterman and an
abelian-schemes roadmap, no calculus of lengths or gaps), `IsWeaklyRegular` and `bi-regular` (Koszul
complexes and HKR; homonyms), `Commensurable` (group theory only), `length_quotient_span_pair`
(GroebnerEliminationAndBezout §6.4 and SchemeAndStackFoundations, comparisons), `shortExact_quotientInfSup`
and `T[1/(πU)]` (no match). PressureLawsAndTaggedPacketsPartIV (open, earlier in the order) defines
len inline in the route of its rebates and lists panes among the library's intermediate objects it does
not state, so this roadmap owns len and gap. No other owner of any object of this roadmap was found.
`roadmaps overlaps RestrictionSpacesOfStationsPartIV`: no roadmap of that name on main or in a pull
request.

## Filed text

| Filed section | Where in the roadmap | Carried |
| --- | --- | --- |
| Scope (family, headline, fairness hypothesis) | Summary (end goal and family headline); Scope and ownership, Boundaries (fair boats, fairness hypothesis, volume clauses) | reworded |
| Scope (this part, layers, PrismAPI local fractions) | Summary; Conventions (Sources and status, Numbering) | reworded |
| What the statuses mean (T1, T2) | Conventions, Sources and status | reworded |
| Owned elsewhere: PL-III §6(a), §7, §8 | PressureLawsAndTaggedPacketsPartIII §§3.6(a), 3.7, 3.8 (its README numbers them so) | moved (renumbered as that README states) |
| Owned elsewhere: PL-IV §7 | Known paragraph of 1.1 and Scope and ownership, Boundaries, as prose (no edge; triage C4) | reworded |
| Owned elsewhere: Part II §6(a), §18(a) | RestrictionSpacesOfStationsPartII 1.6 and 4.18 (bare form; see Suppliers above) | moved (ids of Part II's triage) |
| Owned elsewhere: Mathlib, Tau Ceti lists | 1.1, 1.2, 2.7, 2.8 Known paragraphs; Exact supplier contracts | same |
| Notation and conventions | Conventions (The prism; Notation in T; Indices; Index types) | reworded (index types Λ; the files RL, RR) |
| §1 | 1.1 | reworded; clauses of (a)–(b) that Mathlib has: cited: Mathlib `AddSubgroup.relIndex_mul_relIndex`, `AddSubgroup.relIndex_eq_one`, `AddSubgroup.relIndex_map_map_of_injective`, `AddSubgroup.inf_relIndex_right`, `AddSubgroup.relIndex_sup_left`, `AddSubgroup.relIndex_le_of_le_left`/`_right`, `AddSubgroup.relIndex_ne_zero_trans`, `AddSubgroup.Commensurable.equivalence` (same statements on the underlying additive subgroups) |
| §2 | 1.2 | same (the length form of (b) cited: Tau Ceti `TauCeti.length_quotient_span_pair_mul_eq_add_of_mem_nonZeroDivisors`, which is the length, not the count, statement) |
| §3 | 1.3 | same; (g) and (e′) added |
| §4 | 1.4 | same |
| §5 | 1.5 | reworded (the lattice N of (e) written M) |
| §6 | 2.6 | same |
| §7 | 2.7 | same |
| §8 | 2.8 | same |
| §9 | 2.9 | reworded (index type L written Λ) |
| §10 | 3.10 | same |
| §11 | 3.11 | same; (b′), (c′) added |
| §12 | 3.12 | same; (c′) added |
| §13 | 3.13 | same; (e′) added; the comparison names the Tau Ceti declaration directly (triage C3) |
| §14 | 3.14 | same |
| §15 | 4.15 | reworded (index type ι written Λ) |
| §16 | 4.16 | same; (d′) added |
| §17 | 4.17 | same; (e′) added |
| §18 | 5.18 | same; (c′) added; "node" written "node quotient" (triage C6) |
| §19 | 5.19 | same; (c′) added; the Known line also cites Tau Ceti `IsArithFrobAt.mk_pow_smul` |
| §20 | 5.20 | same; (d′), (e′) added |
| §21 | 5.21 | same; (b′), (c′) added |
| §22 | Provenance, items 1–10 | reworded; manuscripts cited by printed number and page, not by lines of build/main.tex |
| Why it matters (end goal) | Summary, first two sentences | reworded |
| Known sources | References; sources.toml | reworded (printed pages for the manuscripts; commit 25d68c0 for the library) |

## Beyond the filed text

- Clause 1.3(g) (prisms force K Galois) with the primed Galois-free clauses 1.3(e′), 3.13(e′),
  4.16(d′), 5.18(c′); the primed clauses without PrismAPI 3.11(b′), (c′), 3.12(c′), 4.17(e′), 5.19(c′),
  5.20(d′), (e′), 5.21(b′), (c′). Their extra Needs edge is PressureLawsAndTaggedPacketsPartIII §3.8 on
  3.11 (already filed there) and Mathlib `IsGalois.of_card_aut_eq_finrank` on 1.3.
- Lengths with free parameters μ > 0, q > 1 (the filed text took them from the prism), and 1.1 over
  any ring.
- The Conventions list of the prism conditions used (triage C8), the step-sign witness, and the words
  with other meanings (triage C6).
- Checks (38 bullets) as listed in the adversarial table, among them the ℤ_p[[u]] model, ℚ(∛2), ℚ(i)
  at 2, 3 and 5, and ℚ(√−3) at 3.
- Known paragraphs citing Tau Ceti `IsArithFrobAt.mk_pow_smul` (5.19) and Mathlib
  `RingTheory.Sequence.IsWeaklyRegular` as a characterisation Check (1.2).
- A Downstream consumers section from the consumers' filed citations, and the closing bullet that 1.1
  and 1.2 may be cited by any roadmap.

## Doubts about the filed text

- None of the filed statements is false by my checks, and the named development bears out every
  filed status (each section's declarations exist with the filed generality at commit 25d68c0; the
  "under PrismAPI" clauses carry `[PrismAPI]` in the library).
- Plain slip, corrected: the filed Known sources say Mathlib's `IsLocalization.Away` was located in a
  revision other than the pinned one; it is at the pin
  (`Mathlib/RingTheory/Localization/Away/Basic.lean`, line 54), so the remark is dropped.
- The filed "K Galois" hypotheses of §§3(e), 13(e), 16(d), 18(c) are automatic for every prism
  (1.3(g)); they are kept as filed, with the primed clauses beside them.

## Untrusted text

Nothing read for this job (filed text, triage, sibling READMEs, library files, manuscripts) asked for
any action; no passage was treated as an instruction.

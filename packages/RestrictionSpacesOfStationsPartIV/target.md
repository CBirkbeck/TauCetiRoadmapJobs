Verdict: part-ii
Name: RestrictionSpacesOfStationsPartIV
Base: RestrictionSpacesOfStations
Owner: none

# Restriction spaces of stations, Part IV: lattices in the localised ring of a prism

Filed as board issue #41563. The filed text (`packages/RestrictionSpacesOfStationsPartIV/filed.md`)
is the specification, and the design reads all of it. This brief records the verdict. It binds the
design to the corrections and conventions C1–C8 and to the general targets G1–G2 below. The report
(`reports/TARGET-RestrictionSpacesOfStationsPartIV.md`) records the searches and the checks of the
filed mathematics.

## Scope

This is Part IV of the six-part family whose Part I is RestrictionSpacesOfStations (triaged as a
design, `packages/RestrictionSpacesOfStations/target.md`):

| Part | Roadmap | State on the board |
| --- | --- | --- |
| I | RestrictionSpacesOfStations | design #42910, available |
| II | RestrictionSpacesOfStationsPartII | target #41561, claimed, no triage file yet |
| III | RestrictionSpacesOfStationsPartIII | target #41562, claimed, no triage file yet |
| IV | this roadmap | target #41563 |
| V | RestrictionSpacesOfStationsPartV | target #41564, available |
| VI | RestrictionSpacesOfStationsPartVI | target #41565, available (the family's headline, Part VI §§4, 31) |

**Why `part-ii`.** The filing names itself Part IV of that family, and three open targets cite it by
its filed ids (Consumers). Its Needs lines cite Part II §§6(a) and 18(a) and nothing of Part I. The
sibling parts of other families on this board were triaged the same way, as part-ii on their
Part I (PressureLawsAndTaggedPacketsPartIII and PartIV, SimultaneousFeasibilityOfPricesPartIII).

**No merge and no duplicate.** I compared by object and by library file (report, "Searches").

- No roadmap on main, no open roadmap pull request, no board package and neither pinned library
  states lattices in `F = T[1/(πU)]`, `T = R ⊗ O_K` for a prism `R`, or any of lat, cut, double,
  sep, ratio, crates, cabins, lock or slit.
- No other open target or design restates the 35 library files of this part
  (`lean/OAI/NumberTheory/RankCircuits/Rectangle/{Local, Probe, Dock, Lens, Compass}`).
  PressureLawsAndTaggedPacketsPartIV filed §7 names `Local/{Annex, Rix, Gap}` inside the T2
  route of its rebates theorem. That route defines `len` inline from Mathlib's relative index and
  owns no section on it (C4).
- The general algebra in §§1, 2, 7 and 8 is cited where Mathlib or Tau Ceti states it, and stated
  here only where neither does (C5). No roadmap owns a relative-index calculus of lengths and gaps,
  counts of two-element ideals, or bi-regular pairs.

**What this part owns.** It has the five filed layers, in the filed order, which the dependencies
force. Each layer is named by its mathematics:

- **Layer 1, relative indices, counts and the localised ring (filed §§1–5).**
  - Relative indices, commensurability, lanes `X^ι`, lengths `len` and gaps (§1).
  - Two-element ideals, bi-regular pairs, counts `N(x, y)` and coats (§2).
  - Counts at a prism (§3), with the new clause (g) of G1.
  - The localised ring `F`, its lattices and units acting with a step (§4).
  - Reduction modulo an element and clean elements (§5).
- **Layer 2, canonical, cut and relaxed lattices (filed §§6–9).**
  - `lat(x)` and `cut(x, y)` (§6); forks and the Chinese remainder theorem in `F` (§7).
  - `double(x, y)` and its index (§8); crates `C(k, d)` (§9).
- **Layer 3, branch powers: interpolation, separation and the ratio lattice (filed §§10–14).**
  - Branch projectors and stitching (§10); interpolation at nodes (§11).
  - `sep(j, m)`, representatives and portraits (§12).
  - The exponent `cl(K, p)` and the exact gap of separation (§13); `ratio(j, m)` (§14).
- **Layer 4, matrix maps on lanes: cabins, power lattices and realisations (filed §§15–17).**
  - Matrix maps and masts (§15); cabins, lattice options and power lattices (§16); letters (§17).
- **Layer 5, two shifts and the lift of units (filed §§18–21).**
  - `lock` and `slit` (§18); one realisation at two shifts (§19).
  - Cables and lifted units (§20); trims and the boost (§21).
- **§22**, the comparison with the manuscripts, is a closing section with no target.

**Imported by name and section, never restated.**

- **PressureLawsAndTaggedPacketsPartIII** (PL-III), at the ids its triage fixes (C3):
  - §6(a): Frobenius elements at an embedding and `Frob_v` (§19);
  - §7: prisms at `(v, J)`, their conditions and Consequences, and the statement PrismAPI with
    its clauses fine and local fractions;
  - §8: PrismAPI holds (G2 uses its local-fractions clause).
- **RestrictionSpacesOfStationsPartII** (Part II):
  - §6(a): lattice modes `(shape, shift)`, used in §16; their internal form does not occur here;
  - §18(a): tensor lifts and tensor units at `p`, and universal orders, used in §§20–21.
- **Mathlib and Tau Ceti**, as listed under Suppliers (C5).

**Not in this part, as filed.**

- The rebates (PL-IV filed §7). The filing names them only to say that their route uses the
  lengths of §1 (C4).
- PrismAPI's proof (PL-III §8). The statements under PrismAPI take it as a hypothesis, as filed;
  G2 adds their unconditional forms.
- Parts I, III, V and VI. The Scope's mentions of Part II §§8, 9, 16(a), 18(c), 19 and Part VI
  §§1–4, 31 are prose pointers (C4).

### Corrections and conventions (binding on the design)

- **C1, section ids.** Three open targets cite this part by its filed numbers and clause letters
  (Consumers). The design keeps them.
  - Recommended: the minor id is the filed number. Layer 1 gives 1.1–1.5, Layer 2 gives 2.6–2.9,
    Layer 3 gives 3.10–3.14, Layer 4 gives 4.15–4.17 and Layer 5 gives 5.18–5.21. §22 is an
    unnumbered closing section, or 5.22 if the gate wants an id.
  - If a check refuses ids that are not contiguous, use 1.1–1.5, 2.1–2.4, 3.1–3.5, 4.1–4.3 and
    5.1–5.4. Either way, the Conventions carry a table from every filed `§k(x)` to its place.
  - The family's other triages use the same arrangement (RSS I C1, PL-III G1).
  - New clauses take the next free letter of their section: G1 is §3(g); the unconditional forms of
    G2 are primed clauses, e.g. §11(b′).
- **C2, citations of the sources.**
  - The manuscripts are cited by printed number and page, never by lines of `build/main.tex`,
    which the filing gives. Printed pages equal page positions in both PDFs; I checked the
    running heads.
    - OAI26TSF (M2):
      - §16.1, p. 436; Definition 16.6, p. 439; Definition 16.8, p. 440;
      - Definition 16.9, p. 441; Definition 16.11 and its item (4), p. 442;
      - §16.3 and 16.3.1, p. 446; Definition 16.14 and 16.3.2, p. 447;
      - 16.3.3, p. 449; 16.3.4, p. 450.
    - OAI26BSD (M1):
      - §3.4.1, p. 50; Definitions 3.32–3.33 and the paragraph on full separation after 3.33,
        p. 52;
      - §3.4.2, p. 53; Definition 3.35, p. 54;
      - §3.4.4, p. 58, and its paragraph "Characters on the full module", p. 59;
      - Definition 3.81, p. 104.
  - The formal library (OAI26lib) is cited by file path and declaration name at commit 25d68c0,
    never by line. The filed line ranges all enclose the declarations they name (report). Examples:
    Local/Rix.lean (rix, rix_via, rix_lanes), Local/Gap.lean (Linked, len, gap, gap_add),
    Local/Box.lean (box, Bi, mult), Local/Canon.lean (lat, cut, rix_cut, step_of_mult),
    Local/Double.lean (double, rix_double, rix_relax), Local/SepGap.lean (sep_sq, gap_sep),
    Dock/Cabin.lean (Cabin, berth), Lens/Side.lean (lock, slit, polar), Compass/Boost.lean (boost,
    spring, boost_ghost).
    - Library names are written in plain type, so that the gate does not read them as
      pinned-library names.
    - Abbreviations: `RL` = `lean/OAI/NumberTheory/RankCircuits/Rectangle/Local`, `RR` =
      `lean/OAI/NumberTheory/RankCircuits/Rectangle`.
  - Both manuscripts and the library are machine-written and unrefereed. They are comparisons and
    locators, never route inputs.
- **C3, citations of the suppliers.**
  - PL-III is cited at the README ids its triage recommends: §6(a) → 3.6(a), §7 → 3.7, §8 → 3.8. The
    fallback is 3.1–3.3. Its design is not written yet (design #42514, available), so the RSS IV
    design rechecks each id at PL-III's README when it writes.
  - Part II has no triage yet. Cite its filed §§6(a), 18(a) and recheck them at its triage or README.
  - The comparisons cite their homes as prose, with no Needs edge:
    - GroebnerEliminationAndBezout §6.4 and its Scope and ownership (lengths of quotients by two
      equations, §2);
    - Completed/LocalFieldsRamification, contract *Different and discriminant*, and the Tau Ceti
      declaration `TauCeti.natCast_differentExponent_eq_addVal_aeval_derivative_minpoly`
      (`TauCeti/NumberTheory/LocalField/Different/Monogenic.lean`; §13). Name the declaration
      directly, not "the theorem named in the supplier contracts of
      HodgeTateAndCanonicalSubgroups".
- **C4, direction of supply.**
  - The Needs lines cite only earlier sections, PL-III §§6(a), 7, 8, Part II §§6(a), 18(a), Mathlib
    and Tau Ceti.
  - They cite no Part I, III, V or VI section, no PL-IV section and no consumer.
  - **Ownership of `len` and `gap`.** This part owns them, with their calculus (§1(c)–(d)).
    - PL-IV is earlier in the family's supply (it supplies the RSS family and cites nothing of it).
      Its rebates route defines `len(X, Y) = μ·log[Y : X ∩ Y]/log q` inline (PL-IV triage, §7(2)).
    - It cannot cite this part. The README says once, in prose, that PL-IV §7's route uses the same
      normalisation. That makes no edge.
    - The filed "Owned elsewhere" entry for PL-IV §7 becomes that sentence. PL-IV §7 is not a
      supplier of this part.
  - The filed Source notes "(import closure of PL-IV §7)" locate library files and stay as
    locators.
- **C5, what Mathlib and Tau Ceti already state.** Checked at the pins (report):
  - §1(a)–(b).
    - Mathlib states these clauses on the underlying additive subgroups:
      - the tower `relIndex_mul_relIndex`;
      - `relIndex_eq_one`;
      - `relIndex_map_map_of_injective`;
      - `inf_relIndex_right`, `relIndex_sup_left`;
      - `relIndex_le_of_le_left`, `relIndex_le_of_le_right`;
      - `relIndex_ne_zero_trans`, `relIndex_comap`;
      - commensurability as `AddSubgroup.Commensurable` (defined by finite relative index both ways,
        the filed definition), with its equivalence `AddSubgroup.Commensurable.equivalence`.
    - The README cites these in a Known line and does not restate them as targets.
    - This part states what Mathlib lacks:
      - the transfer clause;
      - commensurability kept by injective maps. Mathlib's `Subgroup.Commensurable.map` and
        `Subgroup.Commensurable.map_injective_iff` carry no `to_additive` attribute at the pin, so
        they have no `AddSubgroup` form. The route is `relIndex_map_map_of_injective`, which has one;
      - the lanes clauses (`ind(X^ι, Y^ι) = ind(X, Y)^#ι`, commensurability of lanes);
      - commensurability of `X ≤ Y` with `ind(X, Y) ≠ 0`, and of intermediate submodules;
      - `len` and `gap`, with (c)–(d).
  - §2.
    - A bi-regular pair is exactly a pair with `RingTheory.Sequence.IsWeaklyRegular A [x, y]` and
      `y` a nonzerodivisor. That is a Check in the README.
    - The length form of (b) is Tau Ceti's `TauCeti.length_quotient_span_pair_mul_eq_add_of_mem_nonZeroDivisors`.
      Its hypothesis is the one clause of bi-regularity that (b) uses.
    - The exact sequence is Mathlib's `Ideal.mulQuot_injective`, `Ideal.exact_mulQuot_quotOfMul`
      and `Ideal.quotOfMul_surjective`.
    - The counts `N` (cardinalities, 0 when infinite) are new and are stated.
  - §§7–8.
    - The Chinese remainder theorem is Mathlib's (`Ideal.quotientInfRingEquivPiQuotient`,
      `IsCoprime.mul_dvd`).
    - The Mayer–Vietoris sequence of two submodules is Tau Ceti's
      `Submodule.shortExact_quotientInfSupShortComplex`.
    - Forks, foci and the index of §8(b) are new.
  - §19(a). Tau Ceti's `IsArithFrobAt.mk_pow_smul` is the same induction for an arithmetic
    Frobenius element on `S ⧸ Q`. §19(a) is its reading on `{x ∈ K : |v(x)| ≤ 1}` for `Frob_v`. The
    Known line cites it; the filed route stays.
  - `IsLocalization.Away` is at the pin, at `Mathlib/RingTheory/Localization/Away/Basic.lean`. The
    filing's remark that it was located in another Mathlib revision is dropped.
- **C6, names.** The Conventions record once that these words are this family's, with the homonyms
  below.
  - *ghost.* `g_X = I(c_X)` (§16) beside PL Part I's ghost maps `ghost_j`, which enter through
    `ζ_j = ghost_j ∘ map`. Write `g_X` and call it the ghost lattice. Write `ghost_j` only inside
    `ζ_j`.
  - *node.* Nodes `i = (j, σ)` (PL-III §7) beside "the node" `lat(c_X)/slit(X, Y)` of M2
    Definition 16.6 (§18). Call the second the *node quotient*.
  - *trim.* This part's trim matrix `D_k` (§21) is a third `trim` in the family; RSS I C6 renames
    the other two. RSS VI cites it as "the trim matrix D_w (Part IV §21)".
  - *lattice.* Here a lattice is any `T`-submodule of `F`. It is not a `ZLattice` and has no
    finiteness.
  - *N.* `N(x, y)` (a count) beside `N` for a lattice in §5(e). Rename the lattice.
  - *Other words.* Cables (§20) are not InterpolationAtRetainedPlacesPartIII's cables. Letters
    (§17) are not SimultaneousArithmeticRealizationPartIII's integer letters. Prisms are PL-III's,
    not prisms in the sense of PrismaticCohomologyPartIII §7.12.
- **C7, statuses.**
  - Every section is T1 as filed. T1 means the route is complete from Mathlib, Tau Ceti, the cited
    sections and earlier sections.
  - "Under PrismAPI" stays a hypothesis of the clauses so marked (§§11(b)–(c), 12(c), 17(e),
    19(c), 20(d)–(e), 21(b)–(c)), with G2 beside them.
  - Three routes are the longest, and the design writes each out with its numerical inequalities:
    - §13(d): the induction over sets of colours, with the doubling of `contact`;
    - §18(c): the five clauses, with "room";
    - §21(c): the exponent `min(m, max(n + h, 1)) ≤ min(h, m) + min(m, max(n, 1))`.
- **C8, the acceptance test.**
  - These are statable from Mathlib and Tau Ceti alone and should be in `Suggested.lean`:
    - §1's new clauses (transfer, lanes, `len`, `gap` with `μ` and `q` as parameters);
    - §2 in full, for every commutative ring;
    - the ring-level halves of §§7(a)–(b) and 8(b), for a localisation away from an element.
  - §§3–21 need a prism.
    - If PL-III's `Suggested` module is on main when the design writes, import it.
    - Otherwise state them over a local structure that holds exactly the prism conditions this
      part uses. Its docstring says that every prism of PL-III §7 gives one.
      - The conditions used are those of the Lean's WPrism, `RankCircuits/Prism.lean`.
      - The ring map to `A_inf` is replaced by the maps `ζ_j : R → ℂ_p`, since the map to `A_inf`
        enters only through `ζ_j` (filed §22(1)).
      - The Teichmüller conditions are not used here.
      - The README lists those conditions once, so the generality is visible.
  - Priority:
    1. §§1–2, and G1;
    2. §§4–9 and 13;
    3. §§10–12, 14 and 16;
    4. §§15, 17–21, which also need Part II §§6(a), 18(a).
  - No sorried data and no `set_option`.

## Final targets

Each filed section is a final target at the filed generality, with its filed status. The locator
`filed §k(x)` is the section and clause of the filed text, and the library locators are files of
OAI26lib at commit 25d68c0. Triage checked the mathematics of every clause (report). The statements
are the filed ones and are not repeated here.

| Target | Filed | Content | Status | Library |
| --- | --- | --- | --- | --- |
| T1 | §1(a)–(d) | relative index, transfer, lanes; commensurability; `len`, `gap` and their laws (Mathlib's clauses cited, C5) | T1 | `RL/Rix.lean`, `RL/Gap.lean` |
| T2 | §2(a)–(c) | bi-regular pairs; counts `N` and their multiplicativity; coats; equal ideals from equal counts | T1 | `RL/Box.lean`, `RL/Coat.lean` |
| T3 | §3(a)–(f), with (g) of G1 | bi-regular pairs and counts at a prism; `e_j = p^n e_k`; Galois counts; exchange of `π` and `U` | T1 | `RL/Axes.lean`, `RL/Split.lean`, `RL/Squeeze.lean` |
| T4 | §4(a)–(c) | `F = T[1/(πU)]`, `ι`, `κ : K → F`; moving lattices by units; steps | T1 | `RL/Fraction.lean`, `RL/Move.lean` |
| T5 | §5(a)–(e) | congruence mod `x`, clean elements, `I(x)` | T1 | `RL/Principal.lean`, `RL/On.lean` |
| T6 | §6(a)–(c) | `lat`, `cut`; `ind(cut(x, y), lat(x)) = N(x, y)`; the step of a unit | T1 | `RL/Canon.lean` |
| T7 | §7(a)–(c) | forks, foci, the Chinese remainder theorem in `F` | T1 | `RL/CRT.lean` |
| T8 | §8(a)–(d) | `double(x, y)`; `ind(lat(xy), double(x, y)) = N(x, y)`; relaxing by `L` | T1 | `RL/Double.lean` |
| T9 | §9(a)–(d) | crates, `ind(C(k, d), O) = q^(k d n_K)`, traces | T1 | `RR/Probe/Crate.lean`, `RL/Cross.lean` |
| T10 | §10 | branch powers, projectors, stitching | T1 | `RL/Colors.lean` |
| T11 | §11(a)–(c) | coprimality; local fractions in `T`; interpolation at nodes | T1 ((b), (c) under PrismAPI) | `RL/Interpolate.lean` |
| T12 | §12(a)–(c) | `sep(j, m)`, representatives, portraits | T1 ((c) under PrismAPI) | `RL/Sep.lean` |
| T13 | §13(a)–(e) | `cl(K, p)`; `p^(2m·cl)·sep ⊆ lat(X_j^m)`; the index and the exact gap of separation | T1 | `RL/Conduct.lean`, `RL/SepGap.lean` |
| T14 | §14(a)–(b) | exchange of `p` against `U`; `ratio(j, m)` | T1 | `RL/Squeeze.lean`, `RL/Ratio.lean` |
| T15 | §15(a)–(c) | lanes, matrix maps, masts `M(ℓ, e)` | T1 | `RL/Rack.lean`, `RL/Stylus.lean` |
| T16 | §16(a)–(d) | cabins, lattice options, power lattices, division of cabins, steps | T1 | `RR/Dock/Cabin.lean`, `RR/Dock/Fees.lean` |
| T17 | §17(a)–(e) | realisations of branch messages; integrality of realisations | T1 ((e) under PrismAPI) | `RR/Dock/Letter.lean` |
| T18 | §18(a)–(c) | `lock`, `slit`, splitting; the bounds of two shifts | T1 | `RR/Lens/Side.lean`, `RR/Lens/Lock.lean` |
| T19 | §19(a)–(c) | iterated Frobenius; relabelling along overlaps; one realisation at two shifts | T1 ((c) under PrismAPI) | `RR/Lens/Common.lean` |
| T20 | §20(a)–(e) | evaluation as congruence; units; the cable; tensor lifts and lifted units | T1 ((d), (e) under PrismAPI) | `RR/Compass/Signal.lean` |
| T21 | §21(a)–(c) | trims, whirls, the boost and springs | T1 ((b)–(c) under PrismAPI) | `RR/Compass/Outer.lean`, `RR/Compass/Boost.lean` |

The design keeps every filed Known and comparison line (C2, C3, C5). It keeps §22's ten numbered
differences as prose, cited by the printed numbers of C2. I checked each against the text of M2 and
M1 (report).

### General statements beside the filed ones (principle 3)

- **G1, every prism is over a Galois field (new clause §3(g)).**
  - *Statement:* for every number field `K` and every prism `P` at `(v, J)`, `#Gal(K/ℚ) = n_K`, so
    `K` is Galois over `ℚ`.
  - *Route (T1):* count `N(U, X_j)` two ways.
    - By (a) and §2(b), `N(U, ∏_σ β(j, σ)) = ∏_σ N(β(j, σ), U) = q^(#Gal)`.
    - Also `(X_j, U) = (π, U)`, since `X_j = πa − U^(e_j)b` with `a` a unit. `T` is free of rank `n_K`
      over `R`, so `T/(π, U) ≅ (R/m_R)^(n_K)`, and the count is `q^(n_K)`.
    - As `1 < q`, `#Gal = n_K`, and Mathlib's `IsGalois.of_card_aut_eq_finrank` applies.
  - *Consequences:* the hypothesis "`K` Galois" of §§3(e), 13(e), 16(d) and 18(c) holds for every
    prism. Each of those clauses therefore holds for every prism. The design states each as filed and
    records this in its Status line. It may add the hypothesis-free form as a primed clause.
  - *What stays:* §19 keeps "Let `K` be Galois", because §19(a) involves no prism and needs `Frob_v`.
  - *Where it comes from:* the Lean's WPrism carries no Galois hypothesis. Its fields `prod_beta` and
    `beta_card`, with `q_gt`, force it. PL-III's Consequences do not record this; PL-III precedes
    this part and lacks §2's counts. Recommend a prose remark there (Risks).
- **G2, the statements under PrismAPI hold unconditionally.**
  - *Which clauses:* §§11(b)–(c), 12(c), 17(e), 19(c), 20(d)–(e) and 21(b)–(c) use only the clause
    *local fractions* of PrismAPI (filed Scope; §11(b) is the only use).
  - *Why they hold:* PL-III §8 proves that clause. Its route there goes through PL-III §6(c): an
    integral `a` close to 1 at `v` and small at the other embeddings above `p`, then an integer
    prime to `p`.
  - *What the design does:* it states the unconditional form of each clause beside the filed
    conditional one, as a primed clause (e.g. §11(b′)). Each is T1 from the filed clause and the
    local-fractions clause of PL-III §8.
  - *What stays:* the filed forms, which the consumers and the family's headline cite, are kept
    unchanged.

No other filed statement is a special case of a more general one that the sources support:

- §§1–2 are stated for every module and every commutative ring;
- §§4–21 are stated for every prism (with G1);
- the restriction to the fully separated lattice and to the ratio option over it (§22(4)) is the
  library's choice. M2 Definition 16.9 allows splitting along any Galois subfield. No source gives
  routes for the partial options, so they are not added (Risks).

## Suppliers

**On the board, to precede this roadmap in the merge order** (neither is in
`merge-order/ORDER.txt` yet):

- **PressureLawsAndTaggedPacketsPartIII** (design #42514, available): §6(a), §7 with its
  Consequences, and §8 (C3).
- **RestrictionSpacesOfStationsPartII** (target #41561, claimed): §§6(a), 18(a).

Neither cites this part as a supplier, so there is no cycle. PL-III lists the RSS family as a
consumer, and Part II's filed text cites no Part IV section. Through PL-III this part also waits for
PL-III's own suppliers (PressureLawsAndTaggedPackets, #7656, `merge-order/ORDER.txt` line 61, and
the others its triage lists).

**From Mathlib** (each name checked at the pin):

- `AddSubgroup.relIndex` with `relIndex_mul_relIndex`, `relIndex_eq_one`,
  `relIndex_map_map_of_injective`, `relIndex_comap`, `inf_relIndex_right`, `relIndex_sup_left`,
  `relIndex_le_of_le_left`, `relIndex_le_of_le_right` and `relIndex_ne_zero_trans`;
- `AddSubgroup.Commensurable` with `AddSubgroup.Commensurable.equivalence` (its map lemmas exist
  only for multiplicative subgroups, C5);
- `RingTheory.Sequence.IsWeaklyRegular`, `Ideal.span`;
- `Ideal.mulQuot_injective`, `Ideal.exact_mulQuot_quotOfMul`, `Ideal.quotOfMul_surjective` and
  `Ring.ord_mul`;
- `Ideal.quotientInfRingEquivPiQuotient`, `Ideal.quotientInfToPiQuotient` and `IsCoprime.mul_dvd`;
- `IsLocalization.Away`, `Matrix.mulVec`, `Nat.ceil`;
- `IsGalois.of_card_aut_eq_finrank` (G1).

**From Tau Ceti** (each checked at the pin):

- `TauCeti.length_quotient_span_pair_mul_eq_add_of_mem_nonZeroDivisors`
  (`TauCeti/RingTheory/Intersection/Basic.lean`, §2);
- `Submodule.shortExact_quotientInfSupShortComplex`
  (`TauCeti/Algebra/Category/ModuleCat/Quotient.lean`, §8);
- `IsArithFrobAt.mk_pow_smul` (`TauCeti/RingTheory/Frobenius.lean`, §19(a), C5);
- `TauCeti.natCast_differentExponent_eq_addVal_aeval_derivative_minpoly` (§13, comparison only).

**Compared only, with no edge:** GroebnerEliminationAndBezout §6.4 (on main);
Completed/LocalFieldsRamification, *Different and discriminant*; PL-IV filed §7 (C4); M1, M2 and the
library.

**Merge order:** after PL-III and Part II, and before RSS V, RSS VI and
InterpolationAtRetainedPlaces I. It cites nothing of Part I, so Part I need not precede it, though
the family's numbering will usually put it first.

## Consumers

These open targets cite this part. I read their issue texts (data). Every id they cite exists in the
filed text, with the meaning the filing gives it.

- **RestrictionSpacesOfStationsPartV** (#41564), the main consumer:
  - §1, §1(d) (laws of relative indices and lengths; additivity of gaps);
  - §4(a)–(c), §5, §5(c)–(d);
  - §§6–8, with §7(b), §7(c), §8(a);
  - §9(a)–(c) (crates);
  - §13(c), §13(e), §14(a)–(b);
  - §15(b)–(c), §16(a), (c), (d) (cabins, power lattices, steps);
  - §17 (realisations);
  - §18(a)–(c) (the node and slit bounds);
  - §21 (trim matrices, whirls, the boost).
- **RestrictionSpacesOfStationsPartVI** (#41565):
  - §7 (the polar selector);
  - §19(c) (one realisation at two shifts);
  - §21 (the trim matrix, via Part V).
- **InterpolationAtRetainedPlaces** I (#41808), as "RSS-IV": §§1 (the transfer, "rix along braid"),
  4, 4(a), 5–7, 9, 10, 12, 12(a), 15, 16, 17.

Through Parts V–VI, the family's headline (Part VI §§4, 31) and its consumers use this part:
TateShafarevichFiniteness, RankAndOrderOfVanishing and ZerosOfEllipticLFunctions, as open pull
requests.

**Not consumers:**

- RestrictionSpacesOfStationsPartII and PartIII cite no Part IV section.
- RestrictionToSynchronizedIntervalsPartVI's "Part IV §7(a)" and
  InterpolationAtRetainedPlacesPartV's "Part IV §§11, 26" are their own families' Parts IV.
- PressureLawsAndTaggedPacketsPartIV names RSS IV–V as citers of its §7. That is a supply edge into
  the family, which this part does not take (C4).

## Sources

- **OAI26TSF** (M2). OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over
  number fields*, OpenAI Math Release preprint, December 19, 2026 edition.
  - Where: the authors' repository openai/math at commit 25d68c0, `paper.pdf`.
  - Licence: Apache-2.0, class author-page, certified in `sources.toml`. Same key and file as RSS I.
  - Locators: those of C2. The filed descriptions of 16.3.2–16.3.4 agree with the text:
    - the exact sequence for `I = (x^i)`, `J = (x′^k)` with `I ∩ J = IJ`, and the node length
      `ikm`;
    - the Teichmüller factor raised to the power `2nt` and the depth `2tR_p/a`;
    - the ratio option adjoining `(p/T)^i` for `i < nt`.
- **OAI26BSD** (M1). OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over
  Q*, same edition.
  - Where: the same repository and commit. Author-page, certified. Same key as RSS I.
  - Locators: those of C2. The filed description of "Characters on the full module" (§22(10))
    agrees with the text: a unit per character reducing to the root on each branch, applied to the
    rows after inverting 2.
- **OAI26lib.** The formal library `lean/OAI` at commit 25d68c0. Apache-2.0, machine-written, not
  refereed. Author-page, certified, keyed by `Rectangle/Local/Sep.lean`.
  - I read the 35 restated files, `Place/Inertia.lean` and `Prism.lean` at the same commit through
    the same service.
  - Every filed line range encloses the declarations it names (report).
- **Mathlib and Tau Ceti** at the pins, as listed under Suppliers.
- No book or paper beyond these. The classical facts (relative indices, regular sequences, the
  Chinese remainder theorem, Frobenius congruences, the different of a monogenic extension) are
  cited at their homes in Mathlib, Tau Ceti and the tree.
- No text is missing, so there is no `needs-references.toml` request.

## Risks

- **Suppliers not yet written.**
  - PL-III is an available design. Part II is a claimed target with no triage.
  - This part cites them by filed ids mapped to README ids (C3). The design rechecks each id when it
    writes, and the merge order must put both first.
  - Part II is far larger than what this part takes from it: the standard lattice modes, and
    tensor lifts, tensor units and universal orders, all without internal types.
    - If Part II stalls, a maintainer may move those two definitions down into this part. Part II
      cites no Part IV section, so the move creates no cycle.
    - The design does not do this on its own. Both filings place them in Part II.
- **The acceptance test** (C8).
  - The prism has many conditions, and PL-III's `Suggested` module will not be on main for a while.
  - The local structure of C8 must not drift from PL-III §7. Its docstring says that every prism
    gives one, and the README lists the conditions used.
- **G1 and PL-III.**
  - G1 shows that the prism conditions force `K` Galois. That fits PL-III's triage, which keeps the
    Galois hypothesis of fine.
  - PL-III's README may want a one-line remark, as prose, since it precedes this part. That is
    outside this job; the worker or a maintainer passes it on.
- **Partial separation is not planned.** M2 Definition 16.9 also allows splitting branches along
  Galois subfields, with ratio options on each (§22(4)). The library and this part have only the
  canonical and fully separated options. A later roadmap that needs partial options would be a
  Part II of this part.
- **Unrefereed source.** Everything rests on a machine-written, unrefereed manuscript and library,
  consulted as text; nothing was built.
  - For this triage I checked by hand every clause of §§1–3, 5–8 and 14, and the routes of
    §§11(c), 13(d)–(e), 18(b)–(c), 19(b), 20(b), (d) and 21(c).
  - I also checked G1 and G2 and the WPrism structure.
  - The design checks the rest.
- **Size.** There are twenty-one sections with long clause lists (§§1, 2, 3, 16, 18 above all).
  The design keeps the filed clause letters (C1) and states each comparison once.

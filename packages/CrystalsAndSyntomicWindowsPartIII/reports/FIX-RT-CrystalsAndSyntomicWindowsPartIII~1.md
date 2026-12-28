# FIX-RT-CrystalsAndSyntomicWindowsPartIII~1

Reviews answered: RT-CrystalsAndSyntomicWindowsPartIII~1a (no finding; C01, N01, N02) and
RT-CrystalsAndSyntomicWindowsPartIII~1b (F01; C01–C03, N01). No finding overlaps another. Files changed:
`packages/CrystalsAndSyntomicWindowsPartIII/README.md` and `packages/CrystalsAndSyntomicWindowsPartIII/Suggested.lean`
(one docstring). `design/plan.json`, `additions.json`, the unit under `additions/`, `metadata.toml` and
`sources.toml` are unchanged.

## RT-CrystalsAndSyntomicWindowsPartIII~1b/F01 (P2) — applied

Verified at the AbelianDualityAndLiftingPartII package head (board, 01471a9). Its §1.1(a) defines the notions and states (i)–(v). It does not state the four facts. Clause (a) of its addition *weak completeness relative to a subring* (AdicSpacesPartIV Layer F1) states all four.

Old → new: "(AbelianDualityAndLiftingPartII §1.1(a))" for these facts → "(clause (a) of the section on weak completeness relative to a subring that AbelianDualityAndLiftingPartII adds to AdicSpacesPartIV Layer F1)". This was done in five places:
- the Conventions, which now name all four facts;
- 1.5 step (3);
- the first Check of 1.5;
- 4.4(b)(i);
- 4.4(c).

In 4.7 the Jacobson radical is cited to that clause, and separatedness to ADL II §1.1(a) as part of the definition.

Other changes:
- **Needs lines.** 1.5, 4.4 and 4.7 add "AdicSpacesPartIV Layer F1 (its section on weak completeness relative to a subring, which AbelianDualityAndLiftingPartII adds)".
- **Dependencies.** The Layer 1 and Layer 4 paragraphs name clause (a) of that section.
- **Contract, From TauCetiRoadmap.AbelianDualityAndLiftingPartII.** The first bullet no longer lists those facts. It lists the definitions and clauses (i) and (iii).
- **Contract, From TauCetiRoadmap.AdicSpacesPartIV.** The first paragraph lists the facts of clause (a). Its last clause now reads "clause (a) in the Conventions, 1.1(c), 1.5, 4.4 and 4.7, clauses (b) and (c) in 3.3(c)".

The same pattern also occurred in two places with no citation, both repaired:
- **1.1(c).** The dagger ring of `(T/pᵐ)_𝔪` gives back the ring. This is `A†/pᵐA† = A/pᵐA`, now cited to clause (a), and 1.1's Needs line and the Layer 1 Dependencies name the section.
- **4.4(c).** `(R[X])† = R[X] + pⁿ(R[X])†` is now cited to the same clause.

The other citations of ADL II §1.1(a) were checked and stay as they are:
- the definitions (Conventions);
- `Alg†` dagger-finite (1.1(c), clause (iii));
- `O` a test ring (Comparison of 4.4, clause (i)).

## RT-CrystalsAndSyntomicWindowsPartIII~1a/C01 (small correction) — applied

Scope bullet. Old: "the crystal of a universal vector extension, its data and laws, and the good test rings over which they are stated: CrystalsAndSyntomicWindowsPartIV". New: "the crystal of a universal vector extension, its data and its laws: CrystalsAndSyntomicWindowsPartIV, stated over the good test rings of the Conventions above". This agrees with the filed "Owned elsewhere".

## RT-CrystalsAndSyntomicWindowsPartIII~1b/C01 (small correction) — applied

**First Check of 1.5.** It now adds that over `𝔽_p(t)`, `p = 0` in every ring under `K`. So every such ring is a test ring (ADL II §1.1(a)(i)), and 1.5 is the definition there.

**New Check.** `K = R = ℤ_p[[t]]` is a test ring, and not every ring under it is one (`ℤ_p[[t]][1/p]`). It is not dagger-finite, because modulo `p` a dagger-finite ring is countable while `𝔽_p[[t]]` is not.

**Layer 1 Example.** It now names `ℤ_p[[t]]`, and says that over `𝔽_p(t)` 1.5 is the definition.

## RT-CrystalsAndSyntomicWindowsPartIII~1b/C02 (small correction) — applied differently

The id collision is true. AbelianDualityAndLiftingPartII's package gives its relative-weak-completeness unit the id AdicSpacesPartIV F1.19, and this package gives the same id to its Čech comparison.

No id-based edit here can settle it: one id would name two sections until the second to merge renumbers. So the repair is the one F01 needed. Every fact taken from the other unit is now cited to that unit directly, by its title and clause (a).

As a result, no citation in this README routes a reader through ADL II §1.1(a)'s "§F1.19" for those facts. Which unit keeps F1.19 is decided at the merge.

## RT-CrystalsAndSyntomicWindowsPartIII~1b/C03 (small correction) — applied differently

**4.7(i) generalised.** Old: "if `p` is a prime and `p` lies in the Jacobson radical". New: "if the natural number `p` lies in the Jacobson radical". The route is written out:
- write `l = l₁·l₂`;
- `l₂` is a unit because `1 − a·p` is;
- `l₁ | pᵐ` in `ℤ`, since `ord_q(l₁) ≤ log₂(m + 1) ≤ m`;
- the case `p = 0` is treated separately.

A composite Check (`p = 6`) was added, and "4.7(i)" left the Conventions' list of prime hypotheses.

**Not applied: carrying every `p` into 4.4(b), (c) and existence in 4.4(f).** Those routes rest on T2 steps (the library's growth-preserving extension, `exists_arc`) that the library states for prime `p`. Claiming them for every `p` would be a new, unchecked statement.

## RT-CrystalsAndSyntomicWindowsPartIII~1a/N01 (format note) — applied

`Suggested.lean`, docstring of `Points`: "Mathlib's `Hom.commGroup`" → "Mathlib's `CategoryTheory.Hom.commGroup`". I checked the name at the pin: it is declared at `Mathlib/CategoryTheory/Monoidal/Cartesian/Grp.lean` line 313, outside `namespace Grp`.

## RT-CrystalsAndSyntomicWindowsPartIII~1a/N02 (format note) — applied differently

No edit; the note itself asks for none. No citation in this README depends on which of the two units keeps F1.19, since the other unit is cited by its title throughout (see 1b/C02). The two-adder remark is carried under the maintainer notes below.

## RT-CrystalsAndSyntomicWindowsPartIII~1b/N01 (format note) — applied

- The *Needs:* line of 2.2 adds "ReductiveGroupsPartII §RG2.0.3 (the name *congruence subgroup* in (c), for the name only)".
- The Layer 2 Dependencies add "ReductiveGroupsPartII §RG2.0.3 (for the name *congruence subgroup* in (c))".

The section exists on main ("RG2.0.3 integral points and congruence subgroups"), and the filed §2 Needs lists it.

## Checks

**Elaboration.** `lake env lean packages/CrystalsAndSyntomicWindowsPartIII/Suggested.lean`, run from the content checkout, exits 0. It gives six warnings, all `declaration uses 'sorry'`, at lines 141, 151, 202, 211, 220 and 229; they shifted by one line from the wrapped docstring.

**`#check @name` pass.** All 18 declarations were checked in one scratch copy. The elaborated types are unchanged from the round before, with every binder present. For example:
- `TangentBasis.exists_isWeakLog` takes `Nat.Prime p`, `IsArcLiftable G p`, `IsTestRing p R` and `IsTrivialMod x ↑p`;
- `TangentBasis.IsWeakLog.unique` takes `IsTestRing p R`.

**Dependency check.**

```
depcheck: 164 roadmaps, 1034 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line. The roadmap and edge counts vary between runs with the open-PR index, not with this README. In one series of runs, the pre-edit README gave 1043 at one time and 1031 at another, and this README gave 1043, then 1015, then 1034.

**Section check.**

```
sections: 0 finding(s) against 077d7d351524 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Edge test.** I put the README into a scratch clone of content and read the stated edges with `gen_goals.Closure` (`stated_edges`).
- Pre-edit: 72 edges (6 own).
- Now: 127 edges (6 own).
- Added: 1.5, 4.4 and 4.7 → AdicSpacesPartIV F1.1–F1.18 (the layer form), and 2.2 → ReductiveGroupsPartII RG2.0.3.
- No edge was lost. Each name stays on one line with its id.

**Package checks.** The worker tool returns empty results for all of these:
- `additions.package_problems` → `[]`;
- `readme_identifiers_missing` → `[]`;
- `lean_text_hits` → no hits;
- `scan_process_residue` (README and unit) → `[]`;
- `scan_private_paths` → `[]`.

**Citation leads.** `roadmaps resolve` gives the same five leads as the last round:
- the four family suppliers, which are board packages earlier in the merge order and still have no content PR, so they stay in the bare form;
- `AdicSpacesPartIV §F1.19`, this package's own unit.

No Lean name is unresolved.

**Supplier citations of the changed sections.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | AdicSpacesPartIV Layer F1, section on weak completeness relative to a subring (AbelianDualityAndLiftingPartII's unit), clause (a) | yes, ADL II package head 01471a9 | yes: `W` weakly complete, unique extension, `W/pⁿW ≅ A/pⁿA`, `p` regular on `W`, `1 − pa` a unit | cited by title (two adders of F1.19) |
| 1.1 | same section, clause (a) | yes | yes: `A†/pᵐA† = A/pᵐA` | route step of (c) |
| 1.5 | same section, clause (a) | yes | yes: extension of `s₀` to `K₀†`; `B†/pB† = B/pB` | |
| 1.5 | AbelianDualityAndLiftingPartII 1.1 | yes, same head | yes: (i) rings with `p = 0` are test rings; complete separated rings weakly complete | new Checks |
| 2.2 | ReductiveGroupsPartII §RG2.0.3 | yes, main | yes: the name *congruence subgroup* | name only |
| 4.4 | same section, clause (a) | yes | yes: `1 − pr` a unit; `p` regular on `(R[X])†`; `A†/pⁿA† = A/pⁿA` | |
| 4.7 | same section, clause (a) | yes | yes: `p` in the Jacobson radical of a weakly complete ring | |
| 4.7 | AbelianDualityAndLiftingPartII 1.1 | yes | yes: separatedness, by the definition in §1.1(a) | |

## Adversarial pass (changed statements)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 4.7(i), every `p` in `J(R)` | `p = 0`, `m = 0, 2`; `p = 1`; `p = 2`, `m = 2`, `l = 3`; `p = 4`, `m = 2`, `l = 3`; `p = 6`, `m = 3, 4` | `l = 1 ∣ 0⁰ = 1`; `1, 2, 3 ∣ 0`; `1 ∈ J(R)` forces `R = 0`; `3 = 1 − 2·(−1)` a unit; `4·1 + 3·(−1) = 1`, so `−3 = 1 − 4` is a unit; `4 ∣ 216 = 4·54`; `ord_2(4) = 2 ≤ log₂5 ≈ 2.32 ≤ 4`; `5` a unit of `ℤ` localised away from `2, 3` | holds | stated for every `p` |
| 4.7(i), negative | `R = ℤ`, `p = 6`, `m = 4`, `l = 5`; `R = ℤ`, `p = 3`, `m = 1`, `l = 2` | `J(ℤ) = 0`; `1296 = 5·259 + 1`; `2 ∤ 3` | Jacobson hypothesis needed | Check added (`p = 6`) |
| `log₂(m+1) ≤ m` in the route | `m = 0, 1, 2, 3` | `0 ≤ 0`, `1 ≤ 1`, `1.58 ≤ 2`, `2 ≤ 3` | holds (`2^m ≥ m + 1`) | none |
| 1.5 Check, `𝔽_p(t)` | any ring `T` under `𝔽_p(t)` | `p·1 = 0` in `T`, so `pⁿT = 0` for `n ≥ 1` and `x₀` is a sum | every `T` is a test ring; 1.5 = definition | Check reworded |
| 1.5 Check, `ℤ_p[[t]]` | `T = ℤ_p[[t]]`; `T = ℤ_p[[t]][1/p]`; `T/pT` | `⋂ pⁿℤ_p[[t]] = 0` coefficientwise, `ℤ_p[[t]] = lim (ℤ/pⁿ)[[t]]`, `p` regular; in `T[1/p]`, `⋂ pⁿT = T ≠ 0`; `𝔽_p[[t]]` of cardinality `2^ℵ₀`, a finitely generated `𝔽_p`-algebra countable | test ring, not every ring under it one, not dagger-finite | Check added |
| Conventions: clause (a) facts | `A = ℤ`, `p = 3`; `p = 0`; `p = 1` | `ℤ† = ℤ_3`, `ℤ_3/3ⁿ = ℤ/3ⁿ`, `1 − 3r ∈ ℤ_3^×`; `A† = A`, `1 − 0 = 1`; `A† = 0 = A/A` | hold | citation added |
| 1.1(c): dagger ring of `(T/pᵐ)_𝔪` | `A = (T/pᵐ)_𝔪` | `A†/pᵐA† = A`; `pᵐ` kills every `A/pⁿA`, so `pᵐA† = 0` and `A† = A` | holds | citation added |
| 4.4(c): `(R[X])† = R[X] + pⁿ(R[X])†` | `R = ℤ_p`, `n = 1` | `(ℤ_p[X])†/p = 𝔽_p[X]`, image of `ℤ_p[X]` | holds | citation added |
| Scope bullet (1a/C01) | Conventions; Downstream consumers | good test rings defined in the Conventions, consumed by Parts IV and VI | consistent | reworded |
| `Points` docstring (1a/N01) | pin | `CategoryTheory.Hom.commGroup` at Grp.lean line 313 | exists | renamed in docstring |

## Questions in the reviews

These are not findings, and nothing changed for them.
- The noetherianity of `B†` for composite `p` in the route of §F1.19 is left as the unit states it. Review 1b observes that for prime powers it reduces to the prime.
- Whether weak universality is statable at the pins is left as the docstring says.
- Nothing in either "For the human reviewers" section changed anything here.

## Beyond the filed text

- The citation of clause (a) of AbelianDualityAndLiftingPartII's unit *weak completeness relative to a subring* in 1.1(c) and 4.4(c), for steps the filed route argued without one.
- The Check of 1.5 at `ℤ_p[[t]]`, and the sentence that 1.5 is the definition over `𝔽_p(t)`.
- 4.7(i) for every natural number `p`, with its route and the Check at `p = 6`. 4.7 is an added target; the filed §4(b)(i) stays as 4.4(b)(i).

## Maintainer notes

- **Two adders of AdicSpacesPartIV F1.19.** This package's Čech comparison and AbelianDualityAndLiftingPartII's relative weak completeness both take that id. The second to merge renumbers its addition and its citations. This README cites the other unit by its title only, so it is not affected.
- **At the port.** Once AbelianDualityAndLiftingPartII's unit is on main with its id, the citations "AdicSpacesPartIV Layer F1 (its section on weak completeness relative to a subring …)" can be signed. They stand on the Needs lines of 1.1, 3.3, 1.5, 4.4 and 4.7 and in the Layer 1, 3 and 4 Dependencies.
- No Lean name changed, and no name other roadmaps cite changed. The plan, the addition and the manifest are unchanged.
- Ownership against open pull requests: no new construction was added. The new route of 4.7(i) is elementary arithmetic on this roadmap's own target.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Notation: "two facts … stated for every natural number p in AbelianDualityAndLiftingPartII §1(a)" | Conventions | moved: the citation follows the text to clause (a) of the section AbelianDualityAndLiftingPartII adds to AdicSpacesPartIV Layer F1, where that roadmap now states it; the facts are unchanged |
| Owned elsewhere: "the good test rings over which they are stated are defined in the Notation below" | Scope and ownership | same (the scope bullet now agrees with it) |
| §2 Needs: "ReductiveGroupsPartII §RG2.0.3 (the name in (c))" | *Needs:* of 2.2, Layer 2 Dependencies | same (restored to the Needs line) |
| §4(b)(i): "1 − p·r is a unit in a ring weakly complete at p (AbelianDualityAndLiftingPartII §1(a))" | 4.4(b)(i) | moved: citation follows the text to clause (a) of that section; statement unchanged |
| §4(c): "p is regular on R[X] … hence on its dagger ring … (AbelianDualityAndLiftingPartII §1(a))" | 4.4(c) | moved, as above; statement unchanged |

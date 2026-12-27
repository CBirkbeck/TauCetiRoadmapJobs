# Review of KottwitzGerbsAndGlobalIsocrystals (pull request #7916 at bb8efaa)
**Verdict:** accepted

**Summary.** Accepted: the incremental update repairs the previous citation and bibliography remarks, with no blocking finding. Two small corrections remain: the supplier contract points to too few sections, and the pull request description omits the added supplier; there are no format notes. The previous expert-review and pagination questions remain for human reviewers.

## C01 — The supplier contract attributes the operations and power comparison to the predicate section.

The contract in `TauCetiRoadmap/KottwitzGerbsAndGlobalIsocrystals/README.md`, lines 1156–1157, sends a reader to “DeligneWeightsAndPurity §0.1” for products, inverses and change of base. On main, `TauCetiRoadmap/DeligneWeightsAndPurity/README.md` states the predicate at line 88, the operations in §0.2 at line 128, and the power comparison in §0.3 at line 138. Change the contract's locator to `DeligneWeightsAndPurity §§0.1–0.3`. This is nonblocking: the same contract already names the pinned Tau Ceti declarations that supply all these operations, and §6.6 cites the power comparison directly.

## C02 — The pull request's supplier table omits DeligneWeightsAndPurity.

The description's “Suppliers that the roadmap cites” table has no DeligneWeightsAndPurity row, although the update adds it to §6.6's needs and to the supplier contracts (`TauCetiRoadmap/KottwitzGerbsAndGlobalIsocrystals/README.md`, lines 600–601 and 1156–1157). Add a row naming DeligneWeightsAndPurity §§0.1–0.3 for integer-weight Weil numbers, their operations and the power comparison. The description otherwise continues to describe this head's changes.

## Previous findings

The previous report at `2334ce6` had no blocking findings; its two remarks are accounted for here.

- C01 — repaired: §6.6 now defines membership using `TauCeti.IsWeilNumber`, cites `TauCeti.isWeilNumber_pow_iff`, and names DeligneWeightsAndPurity §0.1; the Tau Ceti contract lists the operations. The new contract's locator slip is C01 above.
- N01 — repaired: the reference at lines 1195–1197 gives Doc. Math. 28 (2023), no. 4, 765–826 and explicitly retains the section and page numbering of arXiv:1812.11373v1.

## Verified sound

| Statement | Instances tried | One side | Other side | Result; change |
|---|---|---|---|---|
| §6.6 Weil-number predicate | `q = 3`, `π = 3`, weight `2` | Squared modulus `9 = 3²`; integral | Library modulus `3^(2/2) = 3`; algebraic over `ℚ` | Same predicate; cite existing owner. |
| §6.6 integrality is separate | `q = 3`, `π = 1/3`, weight `−2` | Squared modulus `1/9 = 3^(−2)`; `3π = 1` integral | Library modulus `1/3`; integrality over `ℤ` is not required | Same `W(3)` membership; negative weights retained. |
| §6.6 identity and non-example | `q = 3`, `π = 1` or `0`, weight `0` | `1² = 3⁰ = 1`; `0² = 0 ≠ 1` | Library norm target `1`; accepts `1`, rejects `0` | Agrees; no zero element admitted to the group. |
| §6.6 transition preserves weight | `p = 5`, `n = 1`, `n′ = 2`, `π = 2+i` | `π² = 3+4i`, squared modulus `25` | `(5²)^1 = 25`; weight remains `1` | Power lemma applies with `r = 2 ≠ 0`. |
| Supplier operations, C01 | `q = 3`, `α = 3`, `β = 1/3` | Product `1`, inverse `1/3`, `α^(−2) = 1/9` | Weights `2−2 = 0`, `−2`, `−4`; squared moduli `1`, `1/9`, `1/81` | Library supplies all three; roadmap locator needs §§0.2–0.3. |
| §6.6 germs and torus | Root of unity `−1`, transition exponent `2` | `−1 ↦ 1`; its germ is the identity | Trivial character in `X*(D_W) = W` | Colimit construction unchanged and consistent. |
| §6.6 definition of `W^K` | `K = ℚ(i)`, `p = 3`, `π = 3 ∈ W(9)` | `s_v = 1/2`, local degree `2`; product `1` | Required integer is `1` | Same subgroup after predicate substitution. |

The untouched adversarial rows stand as in the previous review of `2334ce6`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.6 | ClassFieldTheory §10.1 | Main README, lines 1367, 1414–1426 | yes | Brauer localization, invariants and exactness. |
| 6.6 | DeligneWeightsAndPurity §0.1 | Main README, lines 86–124 | yes | Integer-weight predicate; the expanded supplier contract needs §§0.2–0.3 (C01). |
| 6.6 | CurvesOverFiniteFields §1.1 | Main README, lines 164–190 | yes | Weight-one polynomial comparison uses the same Deligne predicate. |

- Sources: §6.6's changed definition and transition checked against Iakovenko 2022 §14.1, printed p. 41, and (14.3), p. 42; Kaletha–Taïbi's v1 title page and [publisher bibliographic record](https://ems.press/journals/dm/articles/12823503) verify the revised reference. No seeded target changes.
- Library: five declarations read in `TauCeti/NumberTheory/WeilNumber/Basic.lean`: `IsWeilNumber` (line 92), `IsWeilNumber.mul` (209), `.inv` (223), `.zpow` (243), `isWeilNumber_pow_iff` (300); the latter requires positive transition exponent and nonnegative base.
- Suppliers: three citations of the changed section resolved above; the new supplier is on main. No supplier addition or other file changed since `2334ce6`.
- Elaboration: direct `lake env lean` on `Suggested.lean` passes with only its three `sorry` warnings. Its 14 elaborated signatures are unchanged; no changed binder or Lean statement requires a new probe. The previous one-tactic results stand.
- Automatic checks: the worker's targeted build, dependency, section and supplier-gap checks have no reported failure; the only substantive scanner hit is set aside below. Independently rerun dependency and section checks pass, with output below.
- Change audit: no changes outside the two authorized roadmap folders against the PR base; worktree remains unchanged. `core = true` is present; no fingerprint transition needs classification for this folder.
- Filed text: none found.

```text
depcheck: 180 roadmaps, 1082 edges, 0 problem(s)
sections: 0 finding(s) against ef0d3d9e98b3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: reread the scopes of LanglandsParametersAndPacketsDictionary, ArithmeticGaloisDuality and PadicHodgeTheoryPartII from the closest-roadmap lists. Their local rigid gerbs, global cohomology and filtered-isocrystal ownership are unaffected. For the changed object, DeligneWeightsAndPurity §§0.1–0.3 owns the predicate and operations, already implemented in Tau Ceti; CurvesOverFiniteFields §1.1 consumes it. The open/main object search adds no competing owner of the changed construction.

Source independence: changed passages only — five passages compared: two with Iakovenko 2022 §14.1 and (14.3), two supplier passages with the pinned library and main roadmap, and one bibliographic entry with Kaletha–Taïbi's title page and publisher record; two external works. No copied expression or reused material found. Largest share remains Kottwitz 2014, 41 of 123 source mentions as counted previously. No layer was added, removed or reordered; the previous independent-arrangement assessment stands.

Research link: the README's opening and the sources read: Kaletha 2018 uses the global rigid gerb for inner forms and multiplicity formulas; Kaletha–Taïbi 2023 compare it with Kottwitz's gerb `E_F`; Iakovenko 2022 identifies `Isoc_F` over a function field with Drinfeld's isoshtukas; Scholze 2018 §9 proposes `Isoc_ℚ` as target of a Weil cohomology theory.

Scope: mainstream mathematics — Kaletha–Taïbi, Doc. Math. 28 (2023), verified on the publisher's page in this round; Kaletha, Invent. Math. 213 (2018) and J. Eur. Math. Soc. 20 (2018), Taïbi, Algebra & Number Theory 12 (2018), Drinfeld, Funct. Anal. Appl. 22 (1988), as verified in the previous round. Kottwitz 2014 and Iakovenko 2022 are arXiv preprints whose notions these state.

## Not verifiable

- Carried forward: Taïbi 2018's journal pagination was not checked against the publisher's copy; the previous review checked the numbered statements in arXiv:1701.01330.
- Carried forward: Drinfeld 1988, Tate 1966, Langlands–Rapoport 1987, Kottwitz–Shelstad 1999 and Milne 2003 were read through later sources, not in their originals; this update does not change those citations.

Automatic checks set aside as false positives: the `letI` in `even_finrank_of_odd_weight` installs the explicit Galois action argument for the dependent gerb and representation types; it is not an unstated hypothesis or an option override. The elaborated signature retains that action, and the file passes under default options.

## Source issues

- none

## For the human reviewers

- Kottwitz 2014 (Layers 1–5, 8) and Iakovenko 2022 (Layers 6, 8) are arXiv preprints. The README departs from Iakovenko's printed text in four places (§§6.2, 6.4, 6.6, 8.2) and gives its own routes; an expert reading of those routes is advisable.
- The journal pagination of Taïbi 2018 in §§7.3, 7.4 and 7.7 was not checked against the publisher's copy; the statement numbers were.

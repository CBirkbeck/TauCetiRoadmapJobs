# Review of EtaleMassFormula (pull request #7232 at c695657)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 515 changed lines since `328cbd6`. Accepted: no finding. Every Tau Ceti declaration the change names was opened at the pin (`f98bd9c`) and found in the file the README gives, with the statement the README and `Suggested.lean` attribute to it; the library's definitions of the Galois-set carrier, the weights, the splitting symbol and the ramification partition are the ones the README specifies; no layer, heading or README item is removed; `Suggested.lean` elaborates with the seven Layer 4 `sorry` warnings only; the dependency check is clean. There are five small corrections (one of them in untouched text) and three format notes, none blocking. For the humans: Bhargava's published article could not be read.

## C01 — §2.1 has no declaration in the pinned Tau Ceti, so "every target of Layers 0–3" is one target too many

"Every target of Layers 0–3 is proved in Tau Ceti at the pinned commit … *From Tau Ceti* below lists the declarations" (README lines 26–27, and line 609). The Layer 2 entry of that list (line 632) names `tsum_inertiaDegree_eq`, `GaloisSet.splittingSymbol` and `etaleMass_isTransitive_splittingSymbol`, and nothing for §2.1. At the pin the transport of Serre's formula over `K_f` is carried out inside `TauCeti/NumberTheory/LocalField/EtaleMassFormula/SubfieldCount.lean` by a `private` equivalence and a `private theorem` (already read over `K`, with `d` in place of `c`); the statement of §2.1, `∑ (q^f)^{−c(L/K_f)} = e` over the subextensions containing `K_f`, cannot be cited by name. A reader who looks for the §2.1 declaration finds none.

Add a clause to the Layer 2 entry, for example: "2.1 is realised inside the proof of `tsum_inertiaDegree_eq` and has no public declaration", and let the two sentences say "every target of Layers 0–3 except the transport of §2.1, which is a step of 2.2's proof there".

## C02 — Three README statements are now narrower than the Lean statements beside them

The Lean file takes the library's stronger forms, and the README prose still gives the old ones, so the two no longer state the same thing:

- §0.3 (lines 122–127) takes the stabilizer "of `0`", "for `n ≥ 1`"; `tsum_isTransitive` and `discriminantExponent_of_isTransitive` hold at every label `i : Fin n`.
- §0.4 (line 141) says "for a finite product of finite subextensions"; `etaleDiscriminantExponent_pi` has no finiteness hypothesis on the factors (an infinite factor contributes its junk value `0` on both sides: one orbit, fixed field the factor itself).
- §2.2 (line 265) says "for `f, e ≥ 1`"; `tsum_inertiaDegree_eq` assumes only `f ≠ 0` (at `e = 0` both sides are `0`: no subextension has `finrank = 0` and residue degree `f ≠ 0`).

One clause in each place ("at any label", "the factors need not be finite", "also for `e = 0`, where both sides vanish") makes the README's generality the Lean's.

## C03 — The finiteness dichotomy is stated in Lean under "3.3" and in the README only in one direction

`infinite_galoisSet_iff` (`Suggested.lean` line 250) says that `GaloisSet K n` is infinite exactly when `K` has equal characteristic `p` and `p ≤ n`. The README has the "if" direction (Conventions, line 66; the `𝔽_p((t))` Check of §3.3, line 356) and nowhere the converse, that there are finitely many Galois sets of size `n` in mixed characteristic and for `n < p`. The name appears only in the list of declarations (line 639). Add the sentence to §3.3 or to the convention on `ℝ≥0∞`, with the name.

## C04 — The description counts two new targets where the file gains three, and leaves out one removal and one changed hypothesis

"Two targets are new to the file: the §1.1 classification … and `infinite_galoisSet_iff`". `tsum_etaleDiscriminantExponent_eq` (Bhargava's formula over étale algebras, line 234) is new to the file as well: the file at `328cbd6` has no declaration of that statement. The theorem `unramifiedExtension_inertiaDegree_le` is no longer a declaration of the file (the README still cites it, now as `IntermediateField.unramifiedExtension_inertiaDegree_le`), and `tsum_inertiaDegree_eq` changed its hypotheses from `0 < f`, `0 < e` to `f ≠ 0`; the description names the other two strengthened statements and not this one.

Text that would be right: "Three targets are new to the file: …, `tsum_etaleDiscriminantExponent_eq`, and …. `unramifiedExtension_inertiaDegree_le` is used from the library and no longer restated. `tsum_inertiaDegree_eq` now assumes only `f ≠ 0`."

## C05 — Untouched text: README §4.5, last Check (line 502), holds for `n ≥ 1` only

"`K = 𝔽_2((t))`, `m = 2`: infinitely many wreath Galois sets" leaves `n` free; for `n = 0` there is exactly one. Write "for `n ≥ 1`". For a separate pull request; this change does not touch Layer 4's prose.

## N01 — Four statements open an instance inside the statement

`finrank_fixedField_stabilizer`, `discriminantExponent_of_isTransitive`, `tsum_isTransitive` and `WreathGaloisSet.natCard_base_fibre` write `letI := ρ.mulAction` in the statement. For the first three this is the library's own form (the docstring of `TauCeti.GaloisSet.mulAction` asks for it), so nothing is to be changed there.

## N02 — The realising declarations stand in the supplier contracts, not on the items

A reader of §3.3 learns from the Summary that it is proved, and finds the full name `TauCeti.etaleMass_eq` only at line 637. A line `` *In Tau Ceti:* `TauCeti.etaleMass_eq` (`Main.lean`) `` after each item would put the record where the statement is; the list under *From Tau Ceti* may stay.

## N03 — Untouched text: the *Needs* line of §4.3 omits 4.1 and 4.2

The fibre count is stated on the wreath carrier of 4.1 and a Galois set over `L` of 4.2; its *Needs* line lists 0.2 and Mathlib declarations only.

## Questions for the author

- The locator for a general local field is "the Appendix" of Bhargava's article, with "Thm. 1.1, Props. 2.1–2.3, eqs. (2.1)–(2.4)" (README lines 344, 669–672; docstrings of `Suggested.lean` lines 199, 209, 221). The publisher refuses access, and the two texts I could read cite it as "Theorem 1" and "Proposition 1". Was the numbering read from the published text? (Untouched by this change.)

## Previous findings

The previous report on this folder was written for another pull request (the one that added Layer 4, since merged) and had no finding. Its small corrections, against this head:

- The LocalFieldsRamification layer labels (README lines 579, 592, 599): settled without a change here. That roadmap's README on main now has a table "Former layer numbers" which resolves "Layer 0", "Layer 2" and "Layer 3" to the material cited.
- The orbit count of §1.3 closing in one step: absorbed. Every Layer 0–3 statement of the file is now closed by the library's theorem and the module docstring says so, as `TauCetiRoadmap/MassFormula/Suggested.lean` does on main.
- `homMulAction` and `intermediateFieldDiscriminantExponent` duplicating library definitions: repaired. "`AlgEquiv.mulActionAlgHom` is the action of `Gal(K^sep/K)` by composition" (line 139); the file imports `IntermediateField.discriminantExponent`.
- §0.4 not naming `TauCeti.galoisFiber`: moot, since §0.4 is realised at the pin by `TauCeti.tsum_etaleDiscriminantExponent`.
- The Check of §4.5: not repaired, untouched text; C05 above. The *Needs* line of §4.3: N03 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 `discriminantExponent_fixedField_stabilizer_smul` | one-point set; `X = G/H`, `H` fixing `ℚ_2(i)`; a point with infinite fixed field | `0 = 0`; `2 = 2` (conjugate fields); junk `0 = 0` | holds; equals `TauCeti.discriminantExponent_fixedField_stabilizer_smul` | none |
| 0.2 `finrank_fixedField_stabilizer` | trivial `ρ`, `n = 3`; `ρ` onto `S_2` via `ℚ_2(i)` | `[⊥:K] = 1 =` orbit size; `2 = 2` | holds | none |
| 0.3 `discriminantExponent_of_isTransitive`, any `i` | `n = 2` via `ℚ_2(i)`, `i = 0, 1` | both stabilizers are the kernel: `2 = 2` | holds | C02 (README says `0`) |
| 0.3 `tsum_isTransitive`, any `i` | `n = 1`; `n = 2`, `K = ℚ_2`, `g = q^{−d}`; a non-Galois cubic, `i = 1` | `g(⊥) = 0!·g(⊥)`; `1 + 2·2⁻² + 4·2⁻³ = 2 = 1!·2`; each conjugate met by `2 = 2!` labelled sets | holds at every label; `Fin n` forces `n ≥ 1` | C02 |
| 0.4 `etaleDiscriminantExponent_pi`, no finiteness | empty product; `ℚ_2(i) × ℚ_2`; one factor `K^sep` | `0 = 0`; `2 + 0 = 2`; one orbit, fixed field `⊤`, `0 = 0` | holds | C02 |
| 0.4 `tsum_etaleDiscriminantExponent` | `n = 0`; `n = 2`, `ℚ_2` | `1 = M_0`; `1/2 + 1/2 + (2/4 + 4/8)/2 = 3/2` | holds | none |
| 1.1 `nonempty_totallyRamifiedOrbitEquiv` | `F = K = ℚ_2`, `e = 2`; `F = ℚ_4`, `e = 2`; `e = 1`; `e = 0` | `6 = 6`; `6 + 8/2 = 10` orbits `=` `10` quartic classes with `f = 2`; `1 = 1`; both empty | holds; `FiniteExtensionClass` is over `AlgebraicClosure K`, so inseparable classes are included, as §1.1 says | none |
| 1.2 `natCard_algEquiv_eq_mul` | `ℚ_2(ζ_12)`; `ℚ_2(∜−3)`; `⊥` | `4 = 2·2`; `2 = 2·1`; `1 = 1·1` | holds | none |
| 1.3 `inertiaDegree_eq_of_algEquiv`, `inf_maximalUnramifiedExtension`, orbit count | `L` infinite; `L = ⊥`, `ℚ_4`; `ℚ_2(∜−3)` | `0 = 0`; `⊥ = K_1`, `ℚ_4 = K_2`; `2·2 = 4` | holds; finiteness kept where needed | none |
| 2.2 `tsum_inertiaDegree_eq`, `f ≠ 0`, any `e` | `(1,2)` over `ℚ_2`; `(2,1)`; `e = 0` | `2·2⁻² + 4·2⁻³ = 1 = 2/2`; `1 = 1/q⁰`; empty sum `0 = 0/q⁰` | holds | C02 |
| 2.3 `etaleMass_isTransitive_splittingSymbol` | `(2,1)`; `(1,2)` over `ℚ_2` | `(1/2)·1 = 1/(2q⁰)`; `(1/2)(2·2⁻² + 4·2⁻³) = 1/2 = 1/(1·2)` | holds | none |
| 3.1 `etaleMass_splittingSymbol` | `{(1,1),(1,1)}`; `{(1,2),(1,2)}` | `1/2 = 1/(1·2!)`; `3·(2/q)²/4! = 1/(2q²)` | holds; `splittingSymbolAut`, `splittingSymbolExponent` identical to the definitions at `328cbd6` | none |
| 3.2 `etaleMass_ramificationPartition` | `n = 4`, `π = (1,1)`; `n = 3`, `π = (1,1)` | `1/2 + 1/2 = 1`, mass `q⁻²`; `2 > n − k = 1`, excluded by `hπ` | holds | none |
| 3.3 `etaleMass_eq`, `tsum_etaleDiscriminantExponent_eq` | `n = 0, 1, 2, 3`; `ℚ_2`, `n = 2` | `1`; `1`; `1 + q⁻¹`; `1 + q⁻¹ + q⁻²`; `3/2 = 1 + 2⁻¹` | holds; agrees with Theorem 1.1 as kedlaya2007b quotes it (line 44) | C04 (description) |
| 3.3 `infinite_galoisSet_iff` | `n = 0`; `ℚ_p`; `𝔽_p((t))` with `n = p` and `n = p − 1` | one set, `p ≤ 0` false; `ringChar K = 0 ≠ p`, finite; Artin–Schreier, infinite; tame only, finite | holds in both directions | C03 |
| Layer 4 definitions on Tau Ceti's objects | diff of the Layer 4 part | three lines change, `intermediateField…Exponent L` to `L.discriminantExponent`, `L.inertiaDegree`: same bodies | unchanged in content | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | MassFormula contract, Layer 0 (invariance of the discriminant exponent under `K`-isomorphism) | `TauCetiRoadmap/MassFormula/README.md` on main, Layer 0 (line 100, `discriminantExponent_eq_of_algEquiv`, lines 127, 410) | yes | line unchanged in content; the name beside it changed |
| 1.1 | LocalFieldsRamification contract (unramified extensions, the factorization) | `Completed/LocalFieldsRamification/README.md` on main, *From Tau Ceti* (`TauCeti.existsUnique_isUnramified_finrank_eq`, `Unramified/Factorization.lean`, `TauCeti.isTotallyRamified_unramifiedExtension_inertiaDegree`, lines 193–202) | yes | former layer labels resolve through its table of former layer numbers |

Downstream use: Bhargava's formula over étale algebras (the Summary's summit), 5 clauses: local field `K` → pinned `IsNonarchimedeanLocalField`; one étale algebra per class → hypotheses `hdeg`, `hinj`, `hsurj`; `#Aut_K` → `Nat.card (A i ≃ₐ[K] A i)`; `v(Disc A)` → `TauCeti.etaleDiscriminantExponent` (§0.4); right-hand side → `Nat.Partition` filter (§3.3). Stated as `tsum_etaleDiscriminantExponent_eq`, proved at the pin.

- Library declarations opened at the pin `f98bd9c`: every declaration name of the new *From Tau Ceti* list, each in the file given; plus `TauCeti.TotallyRamifiedClass`, `TauCeti.FiniteExtensionClass`, `GaloisSet.orbitSymbol`. No `WreathGaloisSet`, `RelativeGaloisSet` or wreath mass at the pin: Layer 4 is open, as stated.
- Record: README at `328cbd6` against the head: 5 layers, no heading removed, one added (`### From Tau Ceti`); no item removed or reduced to a name; 79 README lines changed.
- Source locators checked against the text: kedlaya2007b Theorem 1.1 (line 44) and its proof by reduction to Serre (lines 205–232), Def. 2.2, Lemma 8.4 (line 465), Thm. 8.5 (line 472), (8.5.2) (line 546), Remark 8.6 (line 549); wood2008 Thm. 1.1 (line 99), Thm. 2.1 (line 174), Lemma 2.2 (line 228), (7) (line 244). The seeded sample's located statements (2.2, 3.2, 3.3, 4.1–4.5) lie in untouched README text; their Bhargava locators are under Not verifiable.
- Cross-roadmap citations resolved: 2 in changed sections (table above); consumers of ids of this roadmap on main (PadicExtensionFamilies cites §§1.1–1.2 and Layer 1): all kept.
- Dependency check: `depcheck: 47 roadmaps, 153 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration of `Suggested.lean`: seven `declaration uses sorry` warnings (lines 285, 351, 377, 385, 397, 405, 416), nothing else. Elaborated signatures compared with the README: the binders reported as dropped are the three `omit` lines and Layer 4's purely Galois-theoretic definitions, which need no local-field structure.
- Automatic checks: all pass except the note on `letI` in four statements (N01). Nothing changed outside the folder.
- Overlaps: no other open pull request changes this roadmap; no cited id dropped; no second copy.

Overlap check: read MassFormula (main), PadicExtensionFamilies (main), LocalFieldsRamification (main), and LocalFieldsRamificationPartII (open); shared objects: the discriminant exponent of a subextension, Serre's formula and the totally ramified orbit count, owner MassFormula (cited); the classification by unramified part, owner this roadmap (PadicExtensionFamilies cites it); unramified extensions, residue degree and the discriminant tower law, owner LocalFieldsRamification (cited).

Source independence: changed passages only; 6 passages compared with 2 sources (kedlaya2007b, wood2008), none shared: the changed prose is the Summary paragraph, the build guide, one convention, the §1.1 sentence, the *From Tau Ceti* list and the module docstring, none of which restates a source; largest share bhargava2007, which could not be read; arrangement not compared (no layer added, removed or reordered).

Research link: The summit of Layer 3 is the mass formula of Bhargava (2007), the local input to his density heuristics for number-field discriminants; Layer 4 states its extensions by Kedlaya (2007) to `W(B_n)` and Wood (2008) to `S_m ≀ S_n`. Rests on the README's Summary and references and on kedlaya2007b and wood2008 as read.

Scope: mainstream mathematics — Bhargava, IMRN 2007 (rnm052); Kedlaya, IMRN 2007; Wood, Algebra & Number Theory 2 (2008). Verified: Bhargava's DOI resolves to the Oxford University Press site (access refused); Kedlaya's and Wood's arXiv texts state his theorem and cite it. Algebraic number theory; no source by the pull request's author; the change adds no section or source.

## Not verifiable

- Bhargava 2007 (IMRN rnm052): the publisher's page refuses access and no open or author copy was found; "Props. 2.1–2.3", "(2.1)–(2.4)" and "the Appendix" are unchecked. Theorem 1.1 is confirmed through kedlaya2007b, which quotes it for a local field with residue field `𝔽_q`.
- Serre 1978: not read; consumed through the mass formula roadmap and Tau Ceti's proved theorem.
- The description's statements about the origin of the pin (which pull requests brought it and the library's proofs) were not checked; the pin itself is `f98bd9c` in `lake-manifest.json`.

## Source issues

- none

## For the human reviewers

- **Not tested.** Bhargava 2007 (IMRN rnm052) carries the located citations of README §§2.3 and 3.1–3.3 and of five docstrings of `TauCetiRoadmap/EtaleMassFormula/Suggested.lean`; neither its text nor its table of contents could be read, so wording and arrangement were not compared with it.

# Review of HopfologicalAlgebra (pull request #6879 at 6ea6287)
**Verdict:** needs changes

**Summary.** An incremental re-review of the 114 lines changed since `414ef6e`. The previous blocking finding is repaired (§7.3b no longer takes HopfBraidingAndDoubles as a supplier) and so are all four small corrections and three format notes. One new finding blocks, and it is one clause: the new docstring of `taftBook_antipode_square` says that `S² ≠ id` exactly when `Q ≠ 1`, which is false in the generality the docstring itself announces (take `d = 0`). There are no small corrections and no format notes, and nothing is left for a human to decide.

## R01 (P2) — The docstring of `taftBook_antipode_square` asserts "`S² ≠ id` exactly when `Q ≠ 1`", which fails for `d = 0` and is not what the theorem gives

The docstring (`Suggested.lean`, lines 363–366) states the theorem "in an arbitrary Hopf algebra over a field" and then concludes "so `S² ≠ id` exactly when `Q ≠ 1`". In that generality the sentence is false in one direction and unsupported in the other. Take `H = ℚ[t, t⁻¹]` with `t` grouplike, `K = t`, `d = 0`, `Q = 2`: the three hypotheses hold (`Δ0 = 0 ⊗ 1 + K ⊗ 0`, `K·0 = 2·(0·K)`), `H` is commutative so `S² = id`, and `Q ≠ 1`. Conversely `Q = 1` gives only `S²x = x`, not `S² = id` on `H`. What the identity `S²x = Q⁻¹x` gives over a field is: `S²x ≠ x` exactly when `Q ≠ 1` and `x ≠ 0`. The README is careful on this very point (§7.3a: `S² ≠ id` for `N ≥ 2` follows "from the independent generator basis, not just from a displayed relation"), so the docstring now contradicts the caution of the section it documents.

The smallest change: replace the clause by "so `S²x ≠ x` exactly when `Q ≠ 1` and `x ≠ 0`" (or "so `S² ≠ id` as soon as `Q ≠ 1` and `d ≠ 0`").

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.3b | QuantumGroups §8.5 | yes, on `main` | yes | §8.5 is Q8 item 5 by QuantumGroups' own numbering note; it states `TauCeti.FiniteHopfModuleCat k H`, right duals through `S` and, given a bijective antipode, left duals through `S⁻¹`; §2.1 here cites the same section |

## Previous findings

- R01 — repaired: the `*Needs:*` line of 7.3b reads "§§2.1–2.2, 3.1, 6.1, 7.3, 7.3a; QuantumGroups §8.5, whose Q8 item 5 supplies the finite rigid duals through `S` and `S⁻¹`; Mathlib …"; HopfBraidingAndDoubles is no longer cited.
- C01 — repaired: the docstring of `taftBook_tensor_operator` opens "A sanity check of the tensor formula of §7.3b, not a target of the roadmap".
- C02 — repaired: 7.3a has a paragraph stating the identities for a grouplike unit `K` and a `(K, 1)`-skew-primitive `d` with `Kd = QdK`, naming the seven declarations; the module docstring has the not-statable bullet. The repair's docstring introduced R01 above.
- C03 — repaired: References has "P. Etingof, S. Gelaki, D. Nikshych and V. Ostrik, *Tensor Categories*, Math. Surveys Monogr. 205, AMS, 2015, cited as EGNO".
- C04 — repaired: Layer 7's Dependencies paragraph opens "Layers 1, 2, 3 and 6".
- N01 — repaired: formulas of 7.3a–7.3b are in code spans; the Check reads "gives `x = dK` in Sweedler's `H₄`".
- N02 — repaired: the four theorems have docstrings; the section comment is "Layer 7: the opposite Taft generator convention, §§7.3a–7.3b".
- N03 — repaired: 7.3b cites "(Qi, §3.4, the Taft example)" for `d(ab) = d(a)b + (K·a)d(b)`.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| docstring of `taftBook_antipode_square`: "`S² ≠ id` exactly when `Q ≠ 1`" | `H = ℚ[t,t⁻¹]`, `K = t`, `d = 0`, `Q = 2` | hypotheses hold; `S² = id`; `Q ≠ 1` | false | R01 |
| same docstring: `S(d) = −K⁻¹d`, `S(x) = −d`, `S²x = Q⁻¹x` | from `Δd = d⊗1 + K⊗d`, `ε(d) = 0` | `S(d) + K⁻¹d = 0`; `S(dK⁻¹) = K(−K⁻¹d) = −d`; `−S(d) = K⁻¹d = Q⁻¹dK⁻¹` | true | none |
| 7.3a new paragraph: `d` is `(K, 1)`-skew-primitive in Mathlib's sense | Mathlib: `(g, h)` means `Δa = g ⊗ a + a ⊗ h` | `Δd = K ⊗ d + d ⊗ 1` is `(K, 1)`; `Δx = 1 ⊗ x + x ⊗ g` is `(1, g)` | true | none |
| 7.3a new paragraph: identities need no Taft relation | `ε(K) = 1` from `ΔK = K⊗K`, `K` a unit; `ε(d) = 0` from counit axiom | coproduct needs `hK, hd`; conjugation needs `Kd = QdK` only; `S²` needs all three | true, matches the three signatures | none |
| 7.3a Check, `N = 2` | `Q = −1` | `K⁻¹ = K`, `x = dK`; EGNO Example 5.5.6 names `n = 2` Sweedler's algebra | true | none |
| 7.3a, EGNO Example 5.5.6 | `EGNO` line 5215–5222 | `gxg⁻¹ = qx`, `Δx = x⊗g + 1⊗x`, `S²(x) = qx`, `n ≥ 2`, dimension `n²` | supports | none |
| 7.3b: rule `d(ab) = d(a)b + (K·a)d(b)` at Qi §3.4 | `Qi12` line 514–521 (arXiv v2) | source: `d(a₁a₂) = d(a₁)a₂ + ζ^|a₁| a₁d(a₂)` with `K·a = ζ^|a|a` | supports | none |
| 7.3b: transported rule `X(ab) = X(a)U(b) + aX(b)` | apply `Δx = x⊗g + 1⊗x` | `x(ab) = (x·a)(g·b) + a(x·b)` | true | none |
| 7.3b needs QuantumGroups §8.5 | read §8.5 and the numbering note on `main` | finite Hopf-module category, right duals via `S`, left via `S⁻¹` under bijective antipode | states what is used | none |
| `taftBook_tensor_operator` as a sanity check | `P∘U = id` | `(D⊗id + P⊗E)(U⊗V) = DU⊗V + PU⊗EV = DU⊗V + id⊗EV` | true; marked as a check | none |

The rows of the previous review, of `414ef6e`, stand for the untouched statements; no statement or signature changed since that head (the Lean diff is docstrings, one module-docstring bullet and one section comment).

- Source locators checked against the text: 2 (EGNO Example 5.5.6; Qi §3.4, arXiv v2).
- Library declarations opened: `Coalgebra.IsSkewPrimitiveElem` (`Mathlib/RingTheory/Coalgebra/Primitive.lean`); no Taft algebra in the pinned Mathlib or Tau Ceti (word search).
- Cross-roadmap citations resolved: 1 (QuantumGroups §8.5, on `main`).
- Record: no layer or section removed or retitled; the head keeps the 8 layers and 20 sections of the merge base and adds 7.3a and 7.3b.
- Dependency check: `depcheck: 53 roadmaps, 179 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 1c16f8e45459 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: `sorry` warnings only (14). Elaborated types of the seven Taft declarations compared with 7.3a–7.3b: no binder lost, unchanged since `414ef6e`.
- Fingerprint record: `check_fingerprint_changes.py --base origin/main` reports 5 sections, 5 editorial, 0 unclassified, 0 problems; the five entries are the Layer 7 Dependencies paragraph and the References list, as the description says.
- Description read against the head: the round-2 paragraph (supplier dropped and added, generality paragraph, Dependencies, EGNO entry, code spans, docstrings, fingerprint record) agrees with the diff; ten internal edges (4 + 6), three definitions and four theorems agree.

Overlap check: read HopfBraidingAndDoubles, NonsymmetricTannakaReconstruction, StablePeriodicCurved, ExteriorBosonizationTensorCategories; nothing shared (as in the previous review; the change adds no object).

Source independence: changed passages only; 3 passages compared with 2 sources (EGNO, Qi), none shared; largest share EGNO, 1 of 2 locators in the change; contents not compared (no layer added, removed or reordered).

Research link: Hopfological algebra after Khovanov (2016) and Qi (2014), used by Khovanov–Qi (2015) and Laugwitz–Qi (2022) for categorification at roots of unity; the change relates Qi's Taft presentation to that of Etingof–Gelaki–Nikshych–Ostrik (2015). Rests on the README's references and the two sources read.

Scope: mainstream mathematics — the change adds the Taft presentation of Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Math. Surveys Monogr. 205 (2015), Example 5.5.6 (title page and example read), compared with that of Qi, Compos. Math. 150 (2014), §2 (arXiv v2 read); no source of the author's own.

## Not verifiable

- The description's finite-field controls over `F_13` and the quoted checksum of Qi's TeX source: they are not in the repository; the identities they are said to test were recomputed symbolically instead.

Automatic checks set aside as false positives: the rule that a pull request changes nothing outside its roadmap folder flagged the one file under `goals/fingerprint-changes/`; that file is the classification record the repository requires in the same pull request when an existing section's fingerprint changes, and the repository's own check accepts it.

## Source issues

- none

## For the human reviewers

- none

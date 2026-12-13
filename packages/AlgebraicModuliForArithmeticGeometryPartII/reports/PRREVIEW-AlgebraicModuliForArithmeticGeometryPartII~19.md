# Review of AlgebraicModuliForArithmeticGeometryPartII (pull request #3027 at 9b33c79)

**Verdict:** accepted

**Summary.** An incremental re-review of the 61 lines changed since `61d121e` (14 in the README; the rest are the generated progress and status files): §§2.1 and 2.5 now cite the new AlgebraicModuliForArithmeticGeometry §7.10.3 for the relative representability of Picard sheaves along a surjective morphism of proper schemes, and the supplier contract that asked for it is gone. §7.10.3 was read against Kleiman's Theorem 4.18.5 and Remark 6.14, its two Checks were computed, and it states what §§2.1 and 2.5 use. Accepted; two small corrections (three supplier contracts still inherited from main; two other open pull requests take the id §7.10.3) and two format notes, none blocking; one question of placement remains for the human reviewers.

## C01 — Three statements are still asked of suppliers instead of being stated in them

`## Exact supplier contracts` keeps three paragraphs of the form "What ⟨Supplier⟩ must provide (gap:…)" (README lines 1615, 1617 and 1625): for SchemeAndStackFoundations the degree witnesses for exceptional divisors and the nef and big criterion on projective schemes; for AlgebraicModuliForArithmeticGeometry the reduction of relative numerical triviality to finitely many fibres. All three are main's text, unchanged by this pull request, so they do not block; §§1.1, 1.6 and 5.9 rest on statements that no roadmap states yet (the route of §1.1, line 240, calls its input "the parent contract", and the `*Needs:*` line of §5.9, line 1137, "the exceptional-degree supplier extension").

The repair, for each, is the one this head applied to the Picard contract: state it in the supplier as a new section at the end of the layer whose subject it is and cite that section from the `*Needs:*` lines, or derive it here.

## C02 — Two other open pull requests give the id §7.10.3 of AlgebraicModuliForArithmeticGeometry to other sections

Pull request #4856 adds "§7.10.3 Smooth charts through rational points" and #5289 "§7.10.3 Flatness of the Picard space when dim Pic = h¹(O) − h²(O)" to the same layer of AlgebraicModuliForArithmeticGeometry, where this pull request adds "§7.10.3 Relative representability of Picard sheaves along surjective proper morphisms". The second to merge renumbers its addition and its citations; if that is this one, the six citations of §7.10.3 here (README lines 421, 423, 487, 489, 643 and 1621) follow the new number.

## N01 — The route of §1.6 cites Serre vanishing for a nonzero section and an ample A for a degree bound

Unchanged since the previous review: in the route of §1.6 (line 319) the nonzero section of `A^{⊗b} ⊗ g*L⁻¹` comes from SchemeAndStackFoundations §2.6 in one step (vanishing of H¹ of the twist by the ideal of a closed point), and the degree of the Hilbert polynomial is stated in AlgebraicModuliForArithmeticGeometry §1.5 for very ample sheaves. Would "A very ample" and "by Serre vanishing for the ideal of a closed point" be worth the few words?

## N02 — Locators that are line numbers of a text extraction

"KLE05 lines 1630, 1578 and 1782" in §2.1 (line 419) and "KLE05 line 2701" in §2.5 (line 485), beside the paragraphs this change touches, and "WIT22 line 319", "KEE99 line 46" (line 308), "Quot and Hilbert Spaces line 1177" (line 928) and some eighty more through the README, name places a reader of the published texts cannot find; the theorem numbers and printed pages beside them suffice.

## Previous findings

- The previous report (of `61d121e`) had no finding (no R-numbered point).
- Its C01 — partly repaired: the nonflat Picard contract is now AlgebraicModuliForArithmeticGeometry §7.10.3, cited from §§2.1 and 2.5; three contracts remain (C01 above).
- Its N01 — not repaired: line 319 is unchanged (N01 above).
- Its N02 — not repaired: lines 308 and 928 are unchanged (N02 above).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| AlgebraicModuliForArithmeticGeometry §7.10.3: pullback `Pic_{X_V/V} → Pic_{X′_V/V}` representable by quasi-affine morphisms of finite type, g surjective, S integral | g a k-point of ℙ¹ (not surjective); normalization of the nodal and of the cuspidal cubic; g the identity; S = Spec k | Point: ℤ → 0, fibre over 0 is constant ℤ, not quasi-compact. Nodal: fibres G_m-torsors; cuspidal: G_a-torsors; both affine of finite type. Identity: isomorphism. Field: only nonempty open is S | holds; agrees with KLE05 Theorem 4.18.5 (KLE05 line 1672) | none |
| §7.10.3, field clause: `Pic_{X′/k}` = P′ locally of finite type ⇒ `Pic_{X/k}` = P a scheme, P → P′ quasi-affine of finite type | T = P′ with the universal point | Fibre product of `Pic_{X/k}` and P′ over `Pic_{X′/k}` is `Pic_{X/k}`; finite type over locally finite type is locally finite type; preimage of a finite-type subscheme is finite type | holds | none |
| §2.1 route: Picard scheme of a proper X over k from a projective Chow cover X′ → X | X the nodal cubic, X′ = ℙ¹ | P′ = ℤ; P → ℤ with fibres G_m: P = G_m × ℤ, separated, locally of finite type, components quasi-projective | holds; this is KLE05 Corollary 4.18.3 (KLE05 line 1630) | none |
| §2.5 route: `Pic^τ_{X/k}` ⊂ `(γ*)⁻¹(Pic^τ_{X′/k})`, the latter of finite type | nodal cubic over ℙ¹; a non-surjective γ (point of ℙ¹) | Cubic: `Pic^τ_{ℙ¹}` = {0}, preimage G_m = `Pic^τ` = Pic⁰, finite type. Point: preimage of 0 is all of ℤ, not finite type, so surjectivity is used | holds; this is KLE05 Remark 6.14 (KLE05 lines 2747–2753) | none |

The rows for the untouched statements stand as in the previous review, of `61d121e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1 | AlgebraicModuliForArithmeticGeometry §7.10.3 | yes, at this head (added by this pull request, at the end of Layer 7 after §7.10.2; not on main) | yes: the field clause gives `Pic_{X/k}` as a scheme locally of finite type from a surjective X′ → X with `Pic_{X′/k}` representable | Kleiman Theorem 4.18.5, p. 35 |
| §2.5 | AlgebraicModuliForArithmeticGeometry §7.10.3 | yes, at this head | yes: P → P′ of finite type, and the inverse image of a finite-type subscheme is of finite type | Kleiman Remark 6.14 |
| §§2.1, 2.5 | AlgebraicModuliForArithmeticGeometry §§7.3, 7.6.1–7.6.1a | yes, on main and at this head | yes: Picard stack carriers, `relativePicardSheaf`, section rigidification | citation unchanged |
| §2.1 | JacobianChallenge Layer D | yes, on main (§§D.1–D.4) | yes: the fppf Picard sheaf and projective Picard representability (§D.4), the "supplied projective Picard functor" | citation unchanged |
| §2.1 | SchemeAndStackFoundations §§4.9–4.12 | yes, on main | yes: §4.12 Chow's lemma for the projective cover | citation unchanged |
| §2.1 | SchemeAndStackFoundations §§1.1–1.11 and 1.14a | yes, on main | yes: descent of modules and fppf descent of algebraic spaces | citation unchanged |
| §§2.1, 2.5 | ComplexComparisonPartII §§C3.2d.2–C3.2e | yes, on main and at this head | yes: representability in the flat case with universal functions, torsion components | citation unchanged |
| Layer 2 Dependencies | AlgebraicModuliForArithmeticGeometry §§7.3, 7.6 and 7.10.3 | yes, at this head | yes, as above | replaces "its proper Picard supplier extension" |
| AlgebraicModuliForArithmeticGeometry §7.10.3 | its own §7.6.1 `relativePicardSheaf`; Mathlib `AlgebraicGeometry.Scheme.IsQuasiAffine` | yes: §7.6.1 defines the sheaf; the class is in `Mathlib/AlgebraicGeometry/QuasiAffine.lean` at the pin | yes | no record line, no gap wording; the supplier's consumer line names §§2.1 and 2.5 here, truly |

- Folder against `61d121e`: `README.md` 7 insertions, 7 deletions and one contract paragraph removed; `PROGRESS.md` and `STATUS.md` are generated; `Suggested.lean` unchanged. No heading, id or Lean declaration is removed.
- Source locators checked against the text: 3 (KLE05 Theorem 4.18.5, p. 35, KLE05 line 1672; Corollary 4.18.3, p. 34, KLE05 line 1630; Remark 6.14, KLE05 lines 2742–2753). No target of the seeded sample lies in a changed passage (§2.3 and §2.9 are untouched).
- Library declarations opened at the pin: 1 (`AlgebraicGeometry.Scheme.IsQuasiAffine`, `Mathlib/AlgebraicGeometry/QuasiAffine.lean`).
- Cross-roadmap citations resolved: 9 (the table above).
- Automatic checks: all passed; the only note is the bare `import Mathlib`; three supplier contracts inherited from main (C01). Dependency check: `depcheck: 35 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 19 `sorry` warnings and nothing else; no `set_option`; the file did not change, so the 33 elaborated signatures stand.
- Outside the folder: every file the pull request changes lies under `TauCetiRoadmap/`, in the folders and family indexes that are its own.
- Title and description, read in full on the pull request at this head: the sentences on this folder agree with it (§7.10.3 "which Part II's" §§2.1 and 2.5 cite; "its three other supplier contracts are those of `main`"; no section removed or renumbered).

Overlap check: read MultiplierIdealsOfPairsAndPointSeparation (this head), DynamicalDegreesOfRationalMaps and LogCalabiYauPairs (main); nothing shared beyond what the previous review records. Relative representability of Picard sheaves is owned by AlgebraicModuliForArithmeticGeometry §7.10.3 and cited here; ComplexComparisonPartII §C3.2d.2 states the flat case with universal functions, a different statement.

Source independence: changed passages only; 3 passages (the routes of §§2.1 and 2.5 and the supplier's §7.10.3) compared with 1 source (KLE05 §4 and §6), none shared beyond the statement's forced terms; largest share KOL97 in Layer 6 (SCH23 over the whole README), as in the previous review; no layer was added, removed or reordered since `61d121e`, so the arrangement was not compared again.

Research link: Layer 6 states Kollár's algebraic form (KOL97, 1997, §§5–7) of the Angehrn–Siu theorem (AS95, 1995) on separation of points by adjoint bundles, an effective result toward Fujita's conjecture; Layers 2–4 give Schröer's descent (SCH23, 2023); Layers 1 and 5 feed the mixed-characteristic MMP (BMP23, HW23). Rests on the README and AS95 line 60.

## Not verifiable

- Raynaud's exposé (Kleiman's reference [Ra71], Theorem 1.1), which holds the proof of the theorem §7.10.3 states: not held; the statement was checked against Kleiman's Theorem 4.18.5, which the section cites.
- Stacks Proposition 99.9.4 (0D01) and Remark 99.7.10 (0CZV), cited in §4.7 (unchanged text): the text held for STACKS is another chapter; not read in this round.
- LAZ04-II 9.4.17, cited beside KOL97 in §6.3: settled as uncertified, not read.

## Source issues

- none

## For the human reviewers

- Layer 6 (pairs, multiplier ideals of pairs, Angehrn–Siu over ℂ; README from line 1154) joins a roadmap titled for numerical Picard groups and contraction descent; the family roadmap that held this material now cites it here. Whether it belongs here or in a further Part is yours to decide.
- The two recorded decisions for this pull request name no section of this folder; nothing here was settled by them.

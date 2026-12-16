# Review of ArithmeticDynamics (pull request #6303 at e8f9cfb)

**Verdict:** accepted

**Summary.** An incremental re-review of the 26 lines changed since `1b63863`. Accepted with no findings: the previous review's one small correction (the Schleicher citation of §2.28b) is repaired, and the rewritten §5.36b, which now takes the tensor product of bisets from Tau Ceti's balanced product, agrees with the pinned declarations in every formula and Check. There are no small corrections and one format note; one placement fact is left for the human reviewers.

## N01 — Three Tau Ceti names in §5.36b have no entry in the supplier contracts

§5.36b names `Subgroup.RightTranslation`, `TauCeti.LeftToRightAction` and `TauCeti.BalancedProduct.smul_mk_toRightTranslation` as analogues (lines 7267 and 7273); all three exist at the pin, but the list under "From Tau Ceti" gives a module only for `TauCeti.BalancedProduct`. A reader looking for them would be helped by their modules (`TauCeti/Topology/Covering/BalancedProduct/RightTranslation.lean`, `TauCeti/Algebra/Group/Action/LeftToRight.lean`) in that entry.

## Previous findings

- C01 (small correction; the previous report had no findings) — repaired: "there U is a neighbourhood of the critical value, so the little Julia set of that definition is K₁ here, and the two choices give the same little Julia sets up to a shift of index". No new problem.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §5.36b: B ⊗_H C is `TauCeti.BalancedProduct H B C` with h ⋆ b = b·h⁻¹ | `MulEquiv.inv'` H sends h to op(h⁻¹); `MulAction.compHom` along it | h ⋆ b = op(h⁻¹) • b = b·h⁻¹; (h₁h₂) ⋆ b = b·h₂⁻¹h₁⁻¹ = h₁ ⋆ (h₂ ⋆ b) | A left action; the pin's diagonal orbit relation is the stated one | none |
| §5.36b: class criterion from `mk_eq_mk_iff` | pin: mk e a = mk e′ a′ ↔ ∃ g, g • e′ = e ∧ g • a′ = a | e = b gives b′·h⁻¹ = b and h·c′ = c | Matches "b = b′·h⁻¹ and c = h·c′" | none |
| §5.36b: [b·h, c] = [b, h·c] from `mk_smul_left` | pin: mk (g • e) a = mk e (g⁻¹ • a); g = h⁻¹ | [b·h, c] = [h⁻¹ ⋆ b, c] = [b, h·c] | True; generated relation equals the orbit relation (substitute b′ = b·h) | none |
| §5.36b: left and right actions | g·(b·h⁻¹) versus (g·b)·h⁻¹; c ↦ c·k against h·c | equal by the biset law; (h·c)·k = h·(c·k), so `mapRight` applies; `mapRight_id`, `mapRight_comp` give k = 1 and products | Well defined, commute | none |
| §5.36b: unit isomorphism via `equivSelf` | pin: `equivSelf (mk e g) = g⁻¹ • e`, inverse e ↦ mk e 1 | [b, h] ↦ h⁻¹ ⋆ b = b·h; b ↦ [b, 1] ↦ b | As stated; biset equivariance left as a target | none |
| §5.36b Check 2 | G ⊗_G G, [a, g] ↦ a·g | one right orbit; G × G has \|G\| orbits {a} × G | True | none |
| §5.36b Check 3 (the inverse is needed) | G ⊗_G G; nonabelian G; G = C₃ = ⟨t⟩ | h = g·g′⁻¹ gives a = a′g′g⁻¹, i.e. ag = a′g′; b·h₁h₂ versus b·h₂h₁; abelian: (bh)⁻¹(hc) = b⁻¹c; [t, 1] = [1, t] with h = t², t·1 = 1·t; t⁻¹·1 = t² ≠ t | True | none |
| §2.28b citation of schleicher-1999, Def. 2.1 | added clause against the previous review's reading of the definition | source: U around the critical value, so its set is K₁; K_p = K₀ | Clause true | none |
| Supplier contract lines added (`IsCancelSMul`, `MulAction`, `MulAction.compHom`, `MulEquiv.inv'`, `MulOpposite`, `SMulCommClass`, `TauCeti.BalancedProduct`) | each opened at the pin | modules as cited; `IsCancelSMul` docstring: for a group action, cancellative iff free; `MulEquiv.inv'` needs only a division monoid | Descriptions true | none |

The rows for the untouched statements stand as in the previous review, of `1b63863`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.36b | Tau Ceti `TauCeti.BalancedProduct`, `.mk`, `.mk_eq_mk_iff`, `.mk_smul_left`, `.mapRight`, `.mapRight_id`, `.mapRight_comp`, `.equivSelf` | yes, at the pin, `TauCeti/Topology/Covering/BalancedProduct/Basic.lean` | yes | no roadmap is cited by the changed sections; library citations only |

Overlap check: read EffectiveDiophantineMethods, ArakelovGeometryAndAbelianHeightsPartII, HeightsRationalPointsAndObstructions; nothing shared with the changed sections. ReductiveGroups Layer 7d, in this pull request, takes the same product from `TauCeti.BalancedProduct` with the same convention x ↦ x·h⁻¹ and no longer depends on §5.36b; the two texts agree. The other open pull request touching this README (#5417) merges cleanly; no id is dropped.

`depcheck: 37 roadmaps, 156 edges, 0 problem(s)` (no UPWARD or CYCLE line).

- Library declarations opened at the pin: 15 (`TauCeti.BalancedProduct`, `mk`, `mk_eq_mk_iff`, `mk_smul_left`, `mapRight`, `mapRight_id`, `mapRight_comp`, `equivSelf`, `smul_mk_toRightTranslation`, `Subgroup.RightTranslation`, `TauCeti.LeftToRightAction`; Mathlib `MulEquiv.inv'`, `MulAction.compHom`, `IsCancelSMul`, `MulAction.orbitRel`).
- Source locators: the diff adds none; the clause added to the Schleicher citation was checked against the previous review's reading of Definition 2.1 (schleicher-1999 line 118), not reopened.
- Cross-roadmap citations in the changed passages: none; ReductiveGroups Layer 7d read for consistency.
- Automatic checks: all pass at this head; the bare `import Mathlib` is form only.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ArithmeticDynamics/Suggested.lean` exits 0 with 11 warnings, all `declaration uses sorry`; the file is unchanged, so no signature or padding probe was needed.
- Record check: 18 insertions and 8 deletions, all in the README; no heading, layer or id removed or retitled; nothing changed outside the pull request's own folders.
- Pull request text: this roadmap's row, the Layer 4 and cycle notes, and the ReductiveGroups note ("ArithmeticDynamics §5.36b defines the tensor product … as the same balanced product") agree with the head.

Source independence: changed passages only; 2 passages (the §5.36b definition and the Schleicher clause) compared with 2 sources (bartholdi-dudko-2015, schleicher-1999) as read in the previous review, none shared beyond the forced formula (b·h, c) ∼ (b, h·c); the diff adds no locator; contents not compared, since the change adds, removes or reorders no layer.

Research link: Layer 4 is the adelic equidistribution of Favre–Rivera-Letelier (2006) used by DeMarco–Krieger–Ye (2020) for uniform torsion bounds; the new sections define the renormalization notions of Douady–Hubbard (1985) and Schleicher (1999) and the bisets of Bartholdi–Dudko (2015). Rests on the README summary and References.

## Not verifiable

- Seeded sample: none of the fifteen targets lies in a passage the change adds or alters (§2.28b's source line, §5.36b, one Scope sentence and eight contract lines), so none was reopened.
- "The rest is not in the library in this generality" (§5.36b): a search of the pinned Tau Ceti for a biset structure on a balanced product found only the subgroup case the sentence names; absence elsewhere cannot be shown exhaustively.

Automatic checks set aside as false positives: the citation resolver's leads (a "Surfaces §§1.9" reading of a book locator, and four `BerkovichAnalyticSpace.…` names) lie in untouched text that the change does not affect.

## Source issues

- none

## For the human reviewers

- §§2.28a–2.28b (Fatou components of entire functions, renormalization of holomorphic maps) and §§5.36a–5.36c (bisets of arbitrary groups, self-similar groups) are placed in ArithmeticDynamics by its Scope; no other roadmap states them. ReductiveGroups Layer 7d now takes its product from Tau Ceti instead.

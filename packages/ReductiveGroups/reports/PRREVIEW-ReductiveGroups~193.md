# Review of ReductiveGroups (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `ff00df2`, so this round read the pull request's title and description against this head and ran the checks again. The description's account of this roadmap (Layer 5 divided into three sections, the new §3.6 and 3A.8 with their consumers, the 3A.8 clash with another open pull request, the shared-folder order) agrees with the head. No finding. Accepted, with one small correction and one format note carried from the previous review, neither blocking. Nothing is left for a human to decide.

## C01 — 3A.8's needs line credits "fppf torsors and their quotients" to SchemeAndStackFoundations §§1.13–1.15, which state no quotient

The last step of 3A.8's route, "so `μ_v` is an fppf `H`-torsor and `O_v` represents `G/H`", passes from a torsor to the quotient sheaf. An implementer who opens the sections the `*Needs:*` line names (line 2399) finds group spaces and actions (§1.13), groupoids and stabilizers (§1.14) and torsors with their classes (§1.15), but not the statement that the base of a torsor is the quotient. That statement is SchemeAndStackFoundations §1.5. This roadmap's own contract for that supplier already lists §1.5 for quotient sheaves, and §1.14 needs §1.5, so no edge of the build order is lost.

The smallest change: "SchemeAndStackFoundations §§1.5 and 1.13–1.15 for quotient sheaves and fppf torsors", here and in the sentence on 3A.8 in Layer 3A's Dependencies (line 2428). Carried from the previous review; the text is unchanged.

## N01 — Layer 3's Dependencies do not list what §3.6 uses

The paragraph (line 1957) lists the layer's pinned inputs but not Cartier's theorem, the pinned centre with its base change, or the pinned irreducibility of a geometrically connected group, all of which §3.6 uses. A sentence at its end naming them would keep the list complete. Carried from the previous review.

## Previous findings

The previous review, of `ff00df2`, had no finding. Its small correction and its format note:

- C01 — not repaired: "SchemeAndStackFoundations §§1.13–1.15 for fppf torsors and their quotients." (line 2399, unchanged). Written again as C01.
- N01 — not repaired: Layer 3's Dependencies are unchanged. Written again as N01.

## Supplier citations of the changed sections

No section changed since `ff00df2`. The one cross-roadmap citation of the pull request's own sections, read again at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3A.8 | SchemeAndStackFoundations §§1.13–1.15 | yes, at this head | partly: §1.15 defines fppf torsors; the passage from a torsor to the quotient sheaf is §1.5 | C01 |

## Filed text

Filed text: none found.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.6 (cited by the description as new, for two consumers): `G` connected, characteristic 0 ⇒ `ker(Ad) = Z(G)` | `SL₂`, `PGL₂` over `ℚ`; `O₂/ℂ`; `𝔾_a ⋊ 𝔾_m` with `tᵖ`-action in char `p` | `SL₂`: `Ad(g) = 1` forces `g` scalar, `g = ±1 = Z`. `PGL₂`: both trivial. `O₂`: kernel `SO₂`, centre `{±1}`. Char `p`: `(a,1)` in kernel, not central | holds; both hypotheses necessary | none |
| 3A.8 (cited by the description; C01 touches its needs line): `G` smooth, `H = Stab(v)` ⇒ `G/H ≅ O_v` quasi-affine | `SL₂` on `k²`, `v = e₁`; `𝔾_m` acting by `tᵖ` in char `p`; `v = 0` | orbit `k² ∖ 0`, quasi-affine, not affine. Stabilizer `μ_p`; with the reduced stabilizer `1` the map `t ↦ tᵖ` has degree `p`. `v = 0`: `H = G`, a point | holds; scheme stabilizer necessary | C01 (needs line only) |

The rows for the untouched statements stand as in the previous review, of `ff00df2`.

- Folder against `ff00df2`: 0 changed lines; `Suggested.lean` unchanged; `metadata.toml` has `core = true`.
- Description against this head: headings `### 3.6`, `### 5.1`, `### 5.2`, `### 5.3` and the label `**3A.8 …**` are present; 91 READMEs, 15 `Suggested.lean` files and the one record file change against `main`, as it says; no layer of the merge base is removed or retitled; no Lean declaration is removed.
- Consumers the description names, resolved at this head: SurfaceGroupCharacterVarieties (§6.3 and Layer 6's Example cite ReductiveGroups §3.6); AdmissiblePairsAndPadicHodgeStructures (§1.1 cites §3.6, §5.2 cites §3A.8); AutomorphicFormsOnReductiveGroups §4.1 (cites §5.1, "Unipotent groups").
- The 3A.8 clash: the other open pull request's head has "3A.8 Homogeneous spaces of affine groups as orbits in projective space", a different statement, as the description says; the merge-order paragraph names all three open pull requests whose heads conflict with this README.
- Dependency check: `depcheck: 170 roadmaps, 1178 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: 15 `sorry` warnings and nothing else; no `set_option`.
- Overlap check: read GroupSchemesOverABase, ReductiveGroupsPartIII, ChevalleyGroups; nothing shared. No cited id is dropped by an open pull request, and this one drops none.
- Filed text: none found.

Source independence: changed passages only; none changed since `ff00df2`, so no passage was compared this round; largest share milne, 110 locators (Conrad next, 36), as in the previous review; contents not compared, since the diff adds, removes and reorders no layer.

Research link: Layers 3, 3A and 5 are the structure theory of affine algebraic groups over a field (Milne 2017, Chapters 7, 10, 14, 16, 19); §3.6 and 3A.8 serve basic classes of `G`-isocrystals and reductions of structure group in AdmissiblePairsAndPadicHodgeStructures and reductive Zariski closures in SurfaceGroupCharacterVarieties; from the README and the Milne text read.

Scope: mainstream mathematics — the change adds two textbook statements two roadmaps on main list as contracts on this one: Milne, Algebraic Groups (Cambridge University Press, 2017, as the README's references give it; text read), Propositions 7.12, 10.33 and 14.23, states the orbit isomorphism and the facts around `ker(Ad)`; Layer 5 is its Chapters 14, 16, 19.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made (the head conflicts with the branch it merges into), so the kinds the pull request's record gives for this folder were not checked.
- A refereed text stating §3.6's equality `ker(Ad) = Z(G)` in characteristic zero as one theorem: Milne's text gives the inclusion (Proposition 10.33) and that the quotient is unipotent (Proposition 14.23); Borel's Linear Algebraic Groups is recorded as uncertified and was not opened. The section cites no source and derives the statement by its route, which the previous review checked.

Automatic checks set aside as false positives: none; every check passed.

## Source issues

- none

## For the human reviewers

- none

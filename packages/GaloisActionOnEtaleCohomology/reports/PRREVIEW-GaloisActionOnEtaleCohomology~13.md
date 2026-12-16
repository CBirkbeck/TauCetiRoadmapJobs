# Review of GaloisActionOnEtaleCohomology (pull request #6716 at 1b9f476)

**Verdict:** accepted

**Summary.** An incremental re-review of the 15 lines changed since `20775ea`, and of the pull request's title and description. The new Route paragraph of the finiteness theorem of §4.4 follows huber2007 (Theorem 5.1, Corollaries 5.5 and 5.6, printed pages 994–997) as stated there, and each of the four supplier sections its new *Needs:* line cites exists on `main` and states what the route uses. The title and description agree with the head. Accepted with no findings and no small corrections; three format notes, none blocking. Nothing is left for a human to decide.

## N01 — §§1.1, 1.2 and the contracts cite AdicSpacesPartIV "R4 (*proetale-site-functoriality*)" by layer

Untouched text, carried from the previous review. Naming the section at lines 126, 144, 512 and 559 would say which one is meant.

## N02 — Thirty-four locators carry line numbers a reader of the published texts cannot resolve

Untouched text, carried. For example "(hansenzavyalov2023, line 1708)" in §4.4 (d), line 447, is the proof of Theorem 3.3.2, printed page 39. The theorem number and printed page already locate each one; the new Route paragraph cites huber2007 in that form.

## N03 — The generated merge-order block of the description lists ten shared folders, while the pull request now changes one

The block between `<!-- merge-order -->` and `<!-- /merge-order -->` says of AdicSpacesPartII, ClassicalAdicEtaleCohomology and eight other folders that "this pull request" changes them. Against `main` the head changes `TauCetiRoadmap/GaloisActionOnEtaleCohomology/README.md` only, as the prose above the block says. Regenerating the block would remove the nine stale lines.

## Deferred findings

- D01 — stands

## Previous findings

The previous report (of `20775ea`) had no findings (no R01). Its remarks, at this head:

- C01 (the theorem belongs in ClassicalAdicEtaleCohomology Layer 11) — not repaired: deferred (D01). §4.4 still reads "the theorem belongs with it in Layer 11 of that roadmap"; the id 11.4 is still free there.
- C02 (no route, no Needs line of its own) — repaired: line 451 "Route (huber2007, proof of Corollary 5.6, pages 996–997): by Raynaud's theorem `Z ≅ d(𝔛)` …", line 453 a *Needs:* line of the theorem's own. No new problem.
- N01, N02, N03 — not repaired: N01 and N02 here (the former N02 and N03 are one note now).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Route of the §4.4 finiteness theorem vs huber2007 | Thm 5.1, Cor. 5.4–5.6 and proof read | Cor. 5.5: `X` formal lft over `Spf k°`, `k` alg. closed, `F ∈ C(d(X))` ⇒ `R^mλ_*F` constructible; proof of 5.6: scheme finiteness + 5.5 for `L = X`. README: same | match; pages 994, 996, 996–997 as printed | none |
| Route, degenerate | `Z = Spa(C, 𝒪_C)`, `F` = f.g. `M` | `𝔛 = Spf 𝒪_C`, `𝔛_red = Spec k`; `λ_*F = M`, `R^{q>0}λ_* = 0`; `H⁰ = M`, rest 0 | f.g.; agrees with theorem | none |
| Route, closed disc, `n` prime to `p` | `𝔛 = Spf 𝒪_C⟨T⟩`, `F = ℤ/n` | `𝔛_red = 𝔸¹_k`; `R^{q>0}λ_*ℤ/n = 0` (smooth model); `H^q = H^q(𝔸¹_k, ℤ/n) = ℤ/n, 0, 0` | agrees with ClassicalAdicEtaleCohomology §10.4 | none |
| Route, negative control | disc, `n = p = char k` | `H¹(disc, ℤ/p)` infinite; §6.4 needs `n` prime to `char(𝔛_red) = p`: fails | excluded by "does not divide `n`" | none |
| "filtered in `m + 1` steps" | `m = 0, 1, 2` | graded pieces `E_∞^{p, m−p}`, `p = 0..m`: 1, 2, 3 pieces | `m + 1`; subquotients of f.g. over noetherian `B` are f.g. | none |
| `𝔛_red` of finite type over the residue field | `𝔛` qc admissible, ideal of definition `(ϖ)` | `𝔛/ϖ` finite type over `𝒪_C/ϖ`; `𝔪/ϖ` nil, so reduction is over `k`; over a field finite type = finite presentation | §6.4 applies (`A = k`, dim 0) | none |
| Admissible formal `𝒪_C`-scheme is of type (S) | `Spf 𝒪_C⟨T⟩` | `𝒪_C⟨T⟩(1/ϖ) = C⟨T⟩` strongly noetherian: clause (b) of §4.1's definition, as its own example `𝒪_C⟨T, T⁻¹⟩` | §4.1 applies | none |

The rows of the previous review for untouched statements stand as in the previous review, of `20775ea`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.4 finiteness theorem (Route, Needs) | ClassicalAdicEtaleCohomology §1.1 | yes, on `main` | yes: module sheaves, `H^q`, `R^q f_*` | — |
| §4.4 finiteness theorem | ClassicalAdicEtaleCohomology §1.4 | yes | yes: constructible sheaves of `Λ`-modules | — |
| §4.4 finiteness theorem | ClassicalAdicEtaleCohomology §4.1 | yes | yes: `X_et` for type (S), the reduced-special-scheme equivalence, `λ_X : d(X)_et → X_et`, `Γ(X_et, λ_*F) = Γ(d(X)_et, F)` | all before the heading of §4.2 |
| §4.4 finiteness theorem | ClassicalAdicEtaleCohomology §6.4 | yes | yes: third statement, `f` of finite type, finitely presented or `dim A < ∞`, `B` noetherian killed by `m` prime to `char(X)`: `Hⁿ(X_ét, F)` finitely generated | a field is the case `dim A = 0` |
| §4.4 finiteness theorem | AdicSpacesPartIII §R2.5 (*raynaud-theorem*) | yes, on `main` | yes: clause (e), every qcqs adic space locally of finite type over `Spa(K, 𝒪_K)` has a quasi-compact admissible formal model; rank-one `K`, not necessarily discrete | new supplier; no edge back |
| §4.4 finiteness theorem | SchemeAndStackFoundations §2.2 | yes, on `main` | yes: Leray for a morphism of sites and an abelian sheaf | first-quadrant, so convergent |
| Layer 4 Dependencies; Scope; contract bullets | the same six | as above | the three added contract bullets (§4.1, §6.4, §R2.5) restate the suppliers correctly | — |

- Source locators checked against the text: 3 (huber2007 Theorem 5.1, line 867, printed page 994; Corollary 5.5, line 959, page 996; Corollary 5.6 and its proof, lines 963–976, pages 996–997), with the standing hypotheses of §5 (lines 864–865, 951). Of the seeded sample no target falls in the changed text; the route belongs to §4.4.
- Library declarations opened at the pin: none (the diff names none; `Suggested.lean` unchanged).
- Cross-roadmap citations resolved: 6 (table above), all on `main`.
- Automatic checks: all passed (the bare `import Mathlib` note gets no remark). Elaboration of `Suggested.lean`: one `sorry` warning at line 120, nothing else.
- Dependency check output: `depcheck: 36 roadmaps, 135 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Record: against the merge base no layer, heading, item or Lean declaration is removed; the pull request changes no file outside the folder.
- Pull request text: title and the three bullets agree with the head (Route and Needs added; Dependencies, Scope and contracts gain ClassicalAdicEtaleCohomology §§4.1, 6.4, SchemeAndStackFoundations §2.2, AdicSpacesPartIII §R2.5, which the README at the merge base does not name; the huber2007 reference names Theorem 5.1 and Corollaries 5.5, 5.6). The first paragraph agrees with `main`, which carries the merged parent change.

Overlap check: read ClassicalAdicEtaleCohomology, EtaleCohomologyFoundations, DiamondEtaleCohomology; shared object: finiteness for qcqs spaces (ClassicalAdicEtaleCohomology §11.1 with an algebraic presentation, §4.4 here without one; D01), no second owner. The other open pull request changing this folder merges cleanly with it.

Source independence: changed passages only; 1 passage (the Route paragraph) compared with 1 source (huber2007, Corollaries 5.4–5.6 and the proof of 5.6), none shared beyond forced terms; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 3–4 give the `ℓ`-adic cohomology of qcqs rigid spaces its continuous Galois action and finiteness; Hansen–Zavyalov (2023), Theorem 3.3.2, study inertia on these groups, and §4.4 (d) rests on Huber (2007), Corollary 5.6. Based on README §§3.1, 4.4 and both sources as read.

## Not verifiable

- The description's sentence on `check_sections.py` and its one note: the script is not in the checkout, so it was not rerun; the sentence on the dependency check agrees with the output above.
- huber1996, huber1994, sga4half, serreGC1997: recorded as uncertified, text not read (the scheme-side finiteness the route uses is cited through ClassicalAdicEtaleCohomology §6.4).

## Source issues

- none

## For the human reviewers

- none

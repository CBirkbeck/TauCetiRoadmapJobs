# Review of LanglandsParameterStacks (pull request #5059 at 55cb48f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `b1afaa5`. I checked the new section 2.16 (its statement, two consequences and four Checks), the three added list lines (the downstream-consumer bullet, the sentence appended to the ReductiveGroups contract, the new reference) against Lawrence–Sawin §5.8, ReductiveGroups layer 6, sections 2.3 and 2.4 of this roadmap and the consumer MordellLawrenceVenkateshPartII §2.3. The statement is true, the source states it with the same hypotheses, and every Check computes as written, so nothing blocks. Accepted with two small corrections and no format note; nothing is left for a human to decide.

## C01 — 2.16 does not point to the connected case of its "only if" direction, which ArithmeticGaloisRepresentations §1.17 already states

A reader of 2.16 (line 714) is not told that half of its connected case is already a target on `main`, so an implementer would prove it twice and the two statements stay unlinked. ArithmeticGaloisRepresentations §1.17, *Reductive identity components*, states: for connected reductive `G` over an algebraically closed field of any characteristic, a `G`-completely reducible closed subgroup has reductive identity component. 2.16 is that implication in characteristic zero, together with its converse, for `G` with reductive identity component over a field that need not be algebraically closed. Layer 2 already consumes ArithmeticGaloisRepresentations (§1.11), which is earlier in the merge order.

The smallest change is one clause inside 2.16, for example "for connected `G` over an algebraically closed field the 'only if' direction is ArithmeticGaloisRepresentations §1.17; the converse and the disconnected case are what this target adds", with §1.17 added to its *Needs:* line. (SurfaceGroupCharacterVarieties §6.4 states the connected equivalence in characteristic zero as well; it is later in the merge order, so any link belongs in that roadmap, pointing here.)

## C02 — The title and opening sentence of the description do not cover the gap that 2.16 closes

The title places the closed gaps in "the Shimura variety, modular curve and function-field roadmaps", and the opening sentence in "the roadmaps on Shimura varieties, modular curves, function-field arithmetic, shtukas and geometric Satake". The gap 2.16 closes is the complete-reducibility criterion of MordellLawrenceVenkateshPartII §2.3, which is none of these; the description names that roadmap only among READMEs shared with earlier batches. A reader asking why LanglandsParameterStacks changes has to open the consumer. A sentence such as "LanglandsParameterStacks 2.16 states the characteristic-zero complete-reducibility criterion that MordellLawrenceVenkateshPartII §2.3 uses" under the table of new units would be right.

## Verified sound

The previous review read this same head and raised no finding, so there was none to check for repair. Its two small corrections are not addressed (the head is unchanged) and I hold both, as C01 and C02 above, after checking them again. Its format note asked for a clause in Layer 2's opening paragraph; I drop it, because that paragraph is old text outside the roadmap's lists and a supplier addition leaves such lines as they are.

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| 2.16 equivalence (line 714) | `SL₂/ℂ`: `H` upper unipotent; `H` diagonal torus; `H = 1`; `H = G` | Unipotent: `H ⊂ B = P_λ`, Levis of `B` are tori, not cr; `H⁰ = 𝔾_a` not reductive. Torus, `1`, `G`: cr; `H⁰` reductive. | Both sides agree in all four |
| 2.16, degenerate `G` | `G` finite; `G = G_m`; `k = ℝ` with `H = SO(2)` | Finite: only `λ = 1`, `P = L = G`, every `H` cr, `H⁰ = 1`. `G_m`: `P_λ = G` always. `SO(2)_ℂ` a torus: cr, reductive. | Holds; test over `k̄` consistent |
| 2.16 against Lawrence–Sawin Lemma 5.37, p. 56 | LS lines 2530–2531, 2539–2549, 2563–2565, 2574–2577 | LS: char 0, `G⁰` reductive, `H` algebraic subgroup; `P_µ` by limits, `L_µ = Z_G(µ)`; cr iff `H⁰` reductive | Same hypotheses, same notion as 2.3's R-parabolics; printed page 56 correct |
| 2.16 hypothesis sentence "component group finite étale, so generalized reductive" | char 0 affine algebraic `G`; this README's definition at 3.1 (line 752) | Char 0: `G` smooth (Cartier), `π₀(G)` finite étale; definition asks smooth affine, `G⁰` reductive, `G/G⁰` finite étale | Matches |
| Bullet 1: cr iff linearly reductive | `O₂/ℂ`; `𝔾_a ⊂ SL₂`; finite `H` | `O₂`: `H⁰ = SO₂`, lin. red., cr. `𝔾_a`: standard module non-split, not lin. red., not cr. Finite: Maschke, `H⁰ = 1`. | Agrees with ReductiveGroups layer 6 |
| Bullet 2: closed `G⁰(k)`-orbit iff closure has reductive `H⁰` | `SL₂(ℂ)`: `(U)`, `(diag(2,1/2))`, `(W)` | `(U)`: `diag(t,t⁻¹)U diag(t,t⁻¹)⁻¹ = [[1,t²],[0,1]] → 1`, not closed; closure `𝔾_a`. `D`: closure `T`, closed. `W`: order 4, closed. | Agrees with 2.4 and 2.16 |
| Check 1: `O₂` | `λ(t) = tⁿ`, reflection `s` | `sλ(t)⁻¹s⁻¹ = λ(t)`, so `λ(t)sλ(t)⁻¹ = λ(t)²s = t^{2n}s`; no limit for `n ≠ 0`; `P_λ = L_λ = SO₂`; `n = 0`: `P = L = O₂` | Every closed `H` cr; `H⁰ ∈ {1, SO₂}`. True |
| Check 2: unipotent and torus in `SL₂` | as in row 1 | not reductive / not cr; reductive / cr | True, consistent with 2.3's Checks |
| Check 3: `((U,D),(1,W))` in `SL₂² ⋊ C₂` | Jordan parts of `(U,D)`; `WDW⁻¹` | `(U,D) = (U,1)(1,D)`; `WDW⁻¹ = D⁻¹`, so second coordinates in `N`; `𝔾_a×1 ⊂ H⁰ ⊂ (𝔾_a×N)⁰ = 𝔾_a×T` | `H⁰` has a nontrivial connected normal unipotent subgroup; not reductive. True, agrees with 2.3 and 2.4 |
| Check 4: characteristic zero needed | char `p` (also `p = 2`), `H = {[[1,a],[0,1]] : a ∈ 𝔽_p}` | `H⁰ = 1` reductive; `H ⊂ B`; Levis of `B` are tori with no unipotent element `≠ 1`; not cr | Converse fails in char `p`, as stated |
| 2.3 (seeded sample; 2.16 uses its R-parabolic notion) | FS printed p. 287 (FS lines 11079–11089) | FS passes to `Ĝ ⋊ Q` and invokes Bate–Martin–Röhrle §6 for the non-connected case | Locator supports 2.3's extension; 2.16 uses the same notion |
| Consumer bullet (line 1271) | MordellLawrenceVenkateshPartII at this head, §2.3 and its contracts | Its README cites LanglandsParameterStacks §2.16 for exactly this criterion, in §2.3 (lines 776–779, 863, 3154–3155, 3416–3420) | True; names only the using roadmap and section |
| Contract sentence (line 1318, appended) | ReductiveGroups layer 6 | States: affine of finite type over char 0 field, linearly reductive iff `G°` reductive (Milne, Cor. 22.43) | True; names only what 2.16 uses; old text of the line unchanged |
| Reference (line 1379) | arXiv record; Annals contents page | arXiv 2004.09046, latest v5, October 2025; Annals of Math. 202 (2025), no. 3, pp. 857–1000 | Correct |

Supplier citations of the changed section:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.16 | ReductiveGroups layer 6 | yes, on `main` (layer 6, the corollary for groups that need not be connected) | yes | Hypotheses there (affine, finite type, characteristic 0) cover every closed `H ⊂ G` of 2.16 |

- Source locators checked against the text: 4 (LS Definition 5.34 and Definition 5.36, p. 55; LS Lemma 5.37, p. 56; FS p. 287). The LS locator is one the consumer's README already gives, as an added section requires.
- Library declarations opened: 0 to cite. A search of the pinned Tau Ceti and Mathlib for G-complete reducibility of subgroups returned nothing, so 2.16 duplicates no library statement. `Suggested.lean` is unchanged and declares no named statement, so the `#check` comparison and the one-tactic probe have no subject; 2.16 is not a headline theorem.
- Cross-roadmap citations resolved: 5 (ReductiveGroups layer 6; MordellLawrenceVenkateshPartII §2.3 at this head; ArithmeticGaloisRepresentations §1.17 and SurfaceGroupCharacterVarieties §6.4 on `main`; internal 2.3 and 2.4).
- Record: the README at the merge base has every layer and unit of this head except 2.16; the id 2.16 was unused and uncited before; the one changed old line grows only at its end.
- Duplication: a search of every roadmap on `main` and at the open heads for the criterion finds it stated nowhere for disconnected `G`; on `main` MordellLawrenceVenkateshPartII asks for it. Connected special cases as in C01.
- Seeded sample: 2.3 falls in affected text and was checked; the other fourteen targets are untouched and unaffected by the change.
- Automatic checks: the worker's run passed every check, the targeted build included. Dependency check, run again: `depcheck: 34 roadmaps, 160 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line. `lake env lean` on `TauCetiRoadmap/LanglandsParameterStacks/Suggested.lean`: exit 0, no output.
- Downstream use (the consumer of the change): MordellLawrenceVenkateshPartII §2.3, semisimplification in `G` with reductive identity component, 4 clauses: char-0 field with `G⁰` reductive → 2.16's hypotheses; cr against all R-parabolics → 2.3; iff `H⁰` reductive → 2.16; `H` linearly reductive → ReductiveGroups layer 6.

Overlap check: read HeckeStacksAndLocalShtukas, IntegralHeckeAndGaloisDeterminants and ModularityAndLanglandsExtensions (closest by vocabulary, all on `main`; the list by results is empty); nothing shared with the change. By object, ArithmeticGaloisRepresentations §1.17 owns the connected "only if" direction (C01); the criterion for groups with reductive identity component is owned here, as an extension of 2.3. The two tree-wide open revisions conflict with this pull request only in other folders.

Source independence: changed passages only; 8 passages compared with 1 source (LS §5.8, pp. 55–56), none shared beyond the forced wording of the equivalence (at most 5 consecutive words, LS line 2574). No layer is added, removed or reordered, so the arrangement was not compared.

Research link: 2.16 is the criterion Lawrence–Sawin (2025, Lemma 5.37) use to semisimplify representations valued in disconnected groups in the Lawrence–Venkatesh method; the roadmap as a whole builds the parameter stack and excursion algebra of Fargues–Scholze (2021), Chapter VIII. Rests on the README's sources and LS §5.8.

## Not verifiable

- Nothing in the changed passages.

## Source issues

- none

## For the human reviewers

- none

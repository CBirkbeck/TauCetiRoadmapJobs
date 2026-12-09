# Review of LanglandsParameterStacks (pull request #5059 at 55cb48f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `b1afaa5`. I checked the new target 2.16, its two consequences, its four Checks, the new downstream-consumer bullet, the supplier-contract sentence and the new reference against Lawrence–Sawin (Lemma 5.37 and Definitions 5.34–5.36), ReductiveGroups layer 6 and the consumer MordellLawrenceVenkateshPartII §2.3. I found nothing that blocks: the statement is true, the source supports it as written, and every Check computes correctly. Accepted with two small corrections and one format note. The first correction asks 2.16 to cite the connected case, which two roadmaps on `main` already state. The second concerns the pull request's description. Nothing is left for a human to decide.

## C01 — 2.16 does not cite the connected case of its own statement, which two roadmaps on `main` already state

As written, 2.16 (line 714) is a target with no route and no pointer to the special cases. An implementer would therefore prove the connected case again, and the two earlier statements are left unconnected to it. On `main`, ArithmeticGaloisRepresentations §1.17, *Reductive identity components*, states the "only if" direction for connected reductive `G` over an algebraically closed field of any characteristic. SurfaceGroupCharacterVarieties §6.4 states the full equivalence for connected reductive `G` over an algebraically closed field of characteristic zero. 2.16 is that equivalence plus two extensions: disconnected `G` with reductive `G⁰`, and a base field that need not be algebraically closed. It cites neither statement, and its *Needs:* line omits §1.17.

The smallest repair would be to add ArithmeticGaloisRepresentations §1.17 to 2.16's text and *Needs:* line, as the connected case of the "only if" direction. Then one clause would say that what 2.16 adds is a disconnected `G`, tested through all R-parabolics, over any field of characteristic zero. Layer 2 already consumes ArithmeticGaloisRepresentations, which comes earlier in the merge order. SurfaceGroupCharacterVarieties comes later, so the citation between it and 2.16 belongs in that roadmap's own revision, pointing to 2.16.

## C02 — The description's opening sentence and title do not cover the gap that 2.16 closes

The title places the closed gaps in "the Shimura variety, modular curve and function-field roadmaps". The opening sentence locates them in "the roadmaps on Shimura varieties, modular curves, function-field arithmetic, shtukas and geometric Satake". The gap that LanglandsParameterStacks 2.16 closes is the complete-reducibility gap of MordellLawrenceVenkateshPartII. That roadmap is none of these, and no other sentence of the description says so. A reader looking for why this roadmap changes has to open the consumer to find out. Adding "LanglandsParameterStacks 2.16 closes MordellLawrenceVenkateshPartII's complete-reducibility criterion" to the description's table row for 2.16, or widening the opening sentence, would fix it.

## N01 — Layer 2's opening paragraph (line 487) does not mention 2.16

That paragraph groups §§2.2–2.5, 2.9–2.11 and 2.12–2.14 and names their consumers. One clause would place 2.16, for example "2.16 adds the characteristic-zero criterion for disconnected groups, consumed outside this roadmap".

## Verified sound

The previous review, of an earlier pull request's head, raised no finding, so there was none to re-check. Rows cover every statement the diff adds and the statements the remarks touch.

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| 2.16, main equivalence (line 714) | `SL₂/ℂ` with `H` = upper unipotent and with `H` = diagonal torus | Unipotent: `P_λ = B ⊇ H`, Levis are tori, so not cr; `H⁰ = 𝔾_a` not reductive. Torus: in the Levi of each parabolic containing it, so cr; `H⁰ = T` reductive. | Both sides agree in both cases |
| 2.16, degenerate `G` | `G` finite; `G = G_m`; `H = G`; `k = ℝ`, `H = SO(2)` | Finite: `G⁰ = 1`, only `λ = 1`, `P = L = G`, all cr, `H⁰ = 1`. `G_m`: no proper `P_λ`. `SO(2)_ℂ` is a torus, so cr and reductive. | Holds; testing over `k̄` is consistent with LS over `k̄` |
| 2.16 against LS Lemma 5.37, p. 56 | LS lines 2530–2531, 2563–2565, 2574–2577 | LS: `G⁰` reductive, char 0, `H` algebraic subgroup, G-cr iff `H⁰` reductive; P, L as in Definition 5.34 (`L_µ = Z_G(µ)`) | Same hypotheses and conclusion; locator and printed page correct |
| Check 4: characteristic zero needed | char `p`, `H = {[[1,a],[0,1]] : a ∈ 𝔽_p}` in `SL₂` | `|H| = p`, `H⁰ = 1` reductive; `H ⊂ B = P_λ`, `λ = diag(t,t⁻¹)`; tori hold no unipotent ≠ 1, so not cr | "If" direction fails in char `p`, as stated |
| Bullet 1: cr iff linearly reductive | `O₂/ℂ`; `𝔾_a ⊂ SL₂` | `O₂`: `G⁰ = SO₂` reductive, linearly reductive, cr. `𝔾_a`: standard 2-dim rep non-split, not lin. red., not cr. | Agrees with ReductiveGroups layer 6 (Milne Cor. 22.43) |
| Bullet 2: closed orbit iff closure has reductive `H⁰` | `SL₂(ℂ)`, tuples `(U)`, `(diag(2,1/2))`, `(W)`, empty tuple | `(U)`: closure `𝔾_a`; `diag(t,t⁻¹)` limit `[[1,t²],[0,1]] → 1`, not closed. `D`: closure `T`, closed. `W`: order 4, closed. Empty: point. | Agrees with 2.4's extension and 2.16 |
| Check 1: `O₂` | `λ(t) = tⁿ` in `SO₂ ≅ G_m`, reflection `s` | `λ(t)sλ(t)⁻¹ = λ(t)²s = t^{2n}s`, no limit in coset `s·SO₂ ≅ G_m` for `n ≠ 0`; `P_λ = L_λ = SO₂` | Every closed `H` cr; `H⁰ ∈ {1, SO₂}`. True |
| Check 3: `SL₂² ⋊ C₂`, tuple `((U,D),(1,W))` | Jordan parts, normaliser, wrong component-surjective variant | `WDW⁻¹ = D⁻¹`, so `⟨D,W⟩ ⊂ N`; `(U,D) = (U,1)(1,D)`, so `𝔾_a×1 ⊂ H⁰ ⊂ 𝔾_a×T`; not reductive | True; the variant would call `H` cr, so it is refuted |
| 2.3 (sampled, cited by 2.16): extension to disconnected `G` | FS printed p. 287 (FS lines 11079–11089); 2.3's swap tuple | FS uses BMR05 §6 for `Ĝ ⋊ Q`; `diag(t,t⁻¹)·U → 1` in first factor | Locator supports the extension; 2.16 uses the same notion |
| Supplier sentence (line 1318) | ReductiveGroups layer 6, linear-reductivity bullet | It states: affine finite type over char 0 field, linearly reductive iff `G°` reductive (Milne Cor. 22.43, p. 478) | Exact match |
| Downstream bullet (line 1271) | MordellLawrenceVenkateshPartII at this head | Its README lines 776–779, 863, 1165 and 3416–3420 cite LanglandsParameterStacks §2.16 for the same criterion, in §2.3 | Agrees |
| Reference (line 1379) | arXiv 2004.09046v5; journal page | v5 numbering: Lemma 5.37 on printed p. 56; Annals of Math. 202 (2025), no. 3, pp. 857–1000 | Correct |
| C01: overlap with the connected case | ArithmeticGaloisRepresentations §1.17; SurfaceGroupCharacterVarieties §6.4 (main) | §1.17: connected `G`, `k = k̄`, any char, cr ⇒ `H⁰` reductive. §6.4: connected, `k = k̄`, char 0, ⇔. 2.16 contains both. | Special cases not cited |

- Source locators checked against the text: 4 (LS Definitions 5.34 and 5.36, p. 55; LS Lemma 5.37, p. 56; FS printed p. 287). The journal record of LS was checked on the Annals site.
- Library declarations opened: 0. A search of pinned Tau Ceti and Mathlib for G-complete reducibility of subgroups found none. `Suggested.lean` is unchanged with 0 declarations, so the `#check` audit and the one-tactic probe have no subject. 2.16 is not a headline theorem.
- Cross-roadmap citations resolved: 5 (ReductiveGroups layer 6; MordellLawrenceVenkateshPartII §2.3 at this head; ArithmeticGaloisRepresentations §1.17 and SurfaceGroupCharacterVarieties §6.4 on `main`; internal 2.3 and 2.4). The id 2.16 is new: the README at the merge base has none, and no roadmap on `main` cited it before.
- Seeded sample: 2.16 and 2.3 fall in changed or affected text and were checked. The other thirteen targets are untouched and unaffected by this change.
- Automatic checks: the worker's run passed every check, including the targeted build. My own run of the gate passed every text, form and Lean check. Dependency check: `depcheck: 34 roadmaps, 160 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line. `lake env lean` on `TauCetiRoadmap/LanglandsParameterStacks/Suggested.lean`: exit 0, no output.
- Other open pull requests changing this README: the two tree-wide revisions change only the *Needs:* lines of 1.12 and 1.14, away from this change, with no conflict in this folder. The two earlier gap batches do not touch this folder. No file outside the pull request's own folders changes.
- Downstream use (the consumer of the changed text): MordellLawrenceVenkateshPartII §2.3, semisimplification in `G` with reductive identity component, 4 clauses: char-0 field and `G⁰` reductive → 2.16 hypotheses; G-cr through all R-parabolics → 2.3; iff `H⁰` reductive → 2.16; linear reductivity of `H` → ReductiveGroups layer 6.

Overlap check: read HeckeStacksAndLocalShtukas, IntegralHeckeAndGaloisDeterminants and ModularityAndLanglandsExtensions (the closest by vocabulary, all on `main`; the list by results is empty), and by object ArithmeticGaloisRepresentations and SurfaceGroupCharacterVarieties. The first three share nothing with 2.16. The connected case of 2.16 is stated by ArithmeticGaloisRepresentations §1.17 (owner of the "only if" direction, earlier in the order) and SurfaceGroupCharacterVarieties §6.4 (later in the order), as in C01. The disconnected criterion is owned here: it extends 2.3's R-parabolic notion, which this roadmap owns, and its only consumer asked it of this roadmap.

Source independence: changed passages only; 9 passages compared with 1 source (LS §5.8, pp. 55–56). None is shared beyond the forced phrase "is G-completely reducible if and only if … identity component … is reductive" (LS line 2574–2575, at most 5 consecutive words). Largest share is FS, 88 mentions. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: 2.16 is the characteristic-zero complete-reducibility criterion for groups with reductive identity component that Lawrence–Sawin (2025, Lemma 5.37) use to semisimplify Galois representations in the Lawrence–Venkatesh method. The roadmap builds the parameter stack of Fargues–Scholze (2021), Chapter VIII. Rests on the README's sources and LS §5.8.

## Not verifiable

- Nothing in the changed passages.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside the roadmap folder under review, which keeps unrelated edits out of a roadmap's pull request, reported the other 22 roadmap folders this pull request adds or revises as outside changes; they are this pull request's own folders, each reviewed separately, so the check should be told which folders a pull request owns.

## Source issues

- none

## For the human reviewers

- none

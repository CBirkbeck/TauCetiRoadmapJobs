# Review of AsymptoticSpectra (pull request #10437 at 7e65a1b)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `2761b16`. Accepted: the five edits were each checked and hold. The corrected citation is right (LovaszThetaFunction 4.1 gives `ϑ(C₅) = √5`, 5.3 gives `Θ(C₅)`); the two reasons that replace the sampled verifications are true and do make the positive pairs and the order on `ℕ[x]` Strassen preorders, every field recomputed by hand; the survey's Remark 3.32 was read and supports the example of 1.3. No finding, no small correction, two format notes on text this pull request does not touch; one page number of the survey is left for the human reviewers.

## N01 — Untouched text: one drafting remark remains in §2.4

Not this pull request's text, and for a separate change: “(Proved here: no source read proves it.)” in `TauCetiRoadmap/AsymptoticSpectra/README.md`, §2.4 (line 530), describes how the text was written, like the remarks this pull request removes. “(Proved here.)” says what a reader needs.

## N02 — Untouched text: the Conventions derive `φ n = n` without naming the unit law

Not this pull request's text, and for a separate change: “From additivity and monotonicity” (Conventions, line 50) also uses `φ 1 = 1`, which the definition of 1.2 supplies; “From the defining laws” would be exact.

## Previous findings

The previous report on this roadmap, of pull request #10399 at `258f334`, had no finding. Of its remarks, the two that concern this pull request's text:

- N02 (drafting commentary in 1.1, 1.3 and the References) — repaired here, except §2.4: “checked on 17³ sampled triples” is now “Archimedean because both coordinates of a nonzero pair are positive”; “all fields checked on the 27 polynomials …” is now “a sum of two nonzero elements of `ℕ[x]` is never a power of `x`, and a product is one only when both factors are”; both “Not consulted” remarks are gone. The §2.4 remark is N01 above.
- N03, second part (`ϑ(C₅) = √5` cited as LovaszThetaFunction 5.3) — repaired: “multiplicativity are LovaszThetaFunction 5.2, 4.1 and 3.2”. Its first part is N02 above.

Its C01 and N01 concern the text of pull request #10399, which this head does not carry.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 Check: positive pairs are a Strassen preorder; Archimedean since nonzero pairs have both coordinates positive | `b` not below `0` ⇔ `b ≠ 0`; `a = (1, 5)`, `b = (1/3, 1/7)`; without the condition, `a = (0, 1)`, `b = (1, 0)` | `r = 35`: `r·b = (35/3, 5) ≥ (1, 5)`; `n ↦ (n, n)` order-embeds `ℕ`; control: `r·(1, 0) = (r, 0)`, second coordinate `0 < 1` for all `r` | True; the reason given is the one that fails in the control | None |
| 1.3 Check: sum of two nonzero elements of `ℕ[x]` is never a power of `x`; a product is one only if both factors are | `xⁿ = q + q'`; `xⁿ = q·q'`; `1 = x⁰` | Coefficient sum of `q + q'` is ≥ 2 if both nonzero, of `xⁿ` is 1; `q(1)q'(1) = 1` forces both monomials with coefficient 1 | True | None |
| 1.3 Check: the order on `ℕ[x]` is a Strassen preorder | Transitivity through `q = 0`; sums and products into a power of `x`; `m ≤ 1` in `ℕ`; Archimedean with `r ≥ max(2, a(2))` | `p ≤ 0` forces `p(2) = 0`, `p = 0`; `q + q' = xⁿ` forces `q' = 0 = p'`; `m ∈ {0, 1}`; `r·b` has a coefficient ≥ 2, `a(2) ≤ r ≤ r·b(2)` | Every field holds | None |
| 1.3 Check: `x` is not gapped, `φ x = 2`, `asympSubrank x = 1` | `4 ≤ 2x ≤ 4`; `2 ≤ xᵏ`; `s ≤ xⁿ` | `4 = 2x` at `2`, neither a power of `x`: `4 = 2 φ x`; `2` is no power of `x`; `s ∈ {0, 1}`, so `Q(xⁿ) = 1 < 2 = min φ x` | True; evaluation at `2` is a spectral point | None |
| Scope paragraph: `ϑ(C₅) = √5` is LovaszThetaFunction 4.1 | `n = 5` in `n cos(π/n)/(1 + cos(π/n))` | `5 · 0.809017 / 1.809017 = 2.236068 = √5`; 5.3 states `Θ(C₅) = √5` and cites 4.1 for the theta value | 4.1 is the right section | None |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership | LovaszThetaFunction 5.2 | Yes, on main | Yes | `α(G) ≤ Θ(G) ≤ ϑ(G)`. Not a `*Needs:*` line; the changed sections 1.1 and 1.3 cite no other roadmap. |
| Scope and ownership | LovaszThetaFunction 4.1 | Yes, on main | Yes | `ϑ(Cₙ) = n cos(π/n)/(1 + cos(π/n))` for odd `n ≥ 3`; `√5` at `n = 5`. |
| Scope and ownership | LovaszThetaFunction 3.2 | Yes, on main | Yes | `ϑ(G ⊠ H) = ϑ(G) ϑ(H)`. |

- Source locators checked against the text: 1 (survey, Remark 3.32, read in the copy of August 5, 2025 on J. Zuiddam's page, survey line 1792: the order on the nonzero polynomials of `ℕ[x]`, `4 ≤ 2x ≤ 4`, `x` not gapped; the README's version adds `0`, as it says). Of the seeded sample, the change falls in 1.1 and 1.3 only and alters no locator.
- Cross-roadmap citations resolved: 3 (LovaszThetaFunction 3.2, 4.1, 5.2 on main), and 5.3 read to confirm what it states.
- Library declarations opened: none; the change names no declaration and `Suggested.lean` is unchanged.
- Elaboration: `Suggested.lean` elaborates with 21 `sorry` warnings and no other message. Automatic checks: every check passed at this head, including the targeted build and the supplier-gap check; none set aside.
- Record: no heading, layer, item or Lean declaration removed or added; no file changed outside the folder other than the pull request's own fingerprint record; `core = true` present.
- Fingerprints: `AsymptoticSpectra.1.1`, `AsymptoticSpectra.1.3` and the labelled paragraph on the gap hypothesis inside 1.3, all recorded and read as editorial. Correct: only the parenthetical reasons inside two Checks changed; no definition, hypothesis or conclusion did.
- Pull request's text: the title and the five bullets of the description agree with the head (one citation, two Checks, two references; no statement changed).
- Filed text: none found.

```text
depcheck: 165 roadmaps, 1145 edges, 0 problem(s)
sections: 0 finding(s) against 2761b16e4db6 (CYCLE, UNRESOLVED and HELD block)
```

Overlap check: read LovaszThetaFunction (3.2, 4.1, 5.2, 5.3 and its layer list), and the places where BilinearComplexityAndBorderRank and GroupTheoreticMatrixMultiplication on main name this roadmap; the change adds no object, the theta value of odd cycles stays owned by LovaszThetaFunction and is cited, not restated; nothing shared. The two other open pull requests that change this roadmap merge cleanly with this head.

Source independence: changed passages only — 5 passages (the two Check parentheticals, the scope sentence, the two reference remarks) compared with 2 texts (the survey at Remark 3.32, LovaszThetaFunction 4.1 and 5.3), none shared; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 1 is Strassen's duality theorem (Strassen 1988) as presented by Zuiddam 2018 and Wigderson–Zuiddam 2025; Layer 2 is Zuiddam 2019's dual description of the Shannon capacity; Layer 3 is the setting of the exponent of matrix multiplication. Rests on the README's references and the survey as read.

Scope: mainstream mathematics — the change adds no target, section or source. Headline sources: Zuiddam, Combinatorica 39 (2019), venue verified on the publisher's page by the earlier reviews of this roadmap; Wigderson–Zuiddam survey, read in the authors' copy (the README gives Bull. Amer. Math. Soc.; not verified this round). No cited author matches the pull request's author.

## Not verifiable

- The page of the survey's Remark 3.32 in the copy the README cites (A. Wigderson's page): not read. In the copy on J. Zuiddam's page, dated August 5, 2025, the remark is on printed p. 41, where the README has p. 42; the remark's number and content agree. The locator is untouched text.
- Strassen 1969 and 1988, McEliece–Posner 1971: not read; the change only rewords the remarks on them, and the README cites them for attribution.

## Source issues

- none

## For the human reviewers

- Not tested: the survey's page numbers against the copy the README names. Remark 3.32 is on printed p. 41 of the August 5, 2025 copy on J. Zuiddam's page; README §1.3 (line 302) says p. 42. The first review of this roadmap asked the same.

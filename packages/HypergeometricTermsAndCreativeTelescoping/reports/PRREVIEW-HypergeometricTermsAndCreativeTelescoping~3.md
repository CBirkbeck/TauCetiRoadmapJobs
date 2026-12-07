# Review of HypergeometricTermsAndCreativeTelescoping (pull request #4337 at dbb285a)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 108 lines changed since `008fa3a`, and the head repairs all four small corrections and both format notes of the previous review without introducing a new problem. The two new Checks of 4.3 and the new sentence of 5.5 were recomputed and are true; the four statements now proved in `Suggested.lean` elaborate at the pins. There are no findings, no small corrections and no format notes. As before, neither cited book could be read legally, so the locators, the wording and the arrangement were not compared with the sources: that is left to the human reviewers.

## Previous findings

- C01 — repaired: 4.3 now has the negative control ("The function equal to `(n + k)!` for `n + k ≥ 0` and to `0` elsewhere does not realize the data") and a positive Check for `C(n + k, k)`; 5.5 says such terms are verified directly.
- C02 — repaired: the four statements are kept, proved in place and marked "(proved API)"; the module docstring and the scope section name them as holding "by unfolding a definition".
- C03 — repaired: 6.1 reads "*Needs:* none for the definition; 5.3, 5.4 for the remark on telescopers only"; 6.2, the layer's Dependencies and the guide to the layers agree.
- C04 — repaired: "the other targets are of the same standing, stated in prose"; the module docstring now lists the headline theorems by name.
- N01 — repaired: the file opens with the single line `import Mathlib`; no `module`, no `public import`, no `@[expose] public section`.
- N02 — repaired: the scope section names HadamardProductsAndDFiniteSeries 5.1 as the place where P-recursive sequences are defined; that roadmap's 5.1 and scope section, read at its open head, say the same and hand hypergeometric terms back.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 4.3 new Check: `C(n + k, k)`, zero for `k < 0`, realizes the data of `(n + k)!/(n! k!)` | `0 ≤ n < 10`, `−14 ≤ k < 12`; `k = −1`; `k < −1` | `ρ(1,0) = (n+k+1)/(n+1)`, `ρ(0,1) = (n+k+1)/(k+1)`, both reduced; `(k+1)F(n,k+1) = (n+k+1)F(n,k)` and `(n+1)F(n+1,k) = (n+k+1)F(n,k)` on all 260 points; `k = −1`: `0·1 = n·0` | true | none |
| 4.3 new negative control: `(n + k)!` extended by zero does not realize its data | `k = −n − 1`; `k ≥ −n` | `F(n,−n) = 0·F(n,−n−1) = 0`, then `F(n,k) = 0` for `k ≥ −n`; classical term: left side `0! = 1`, right side `0·0 = 0` | true | none |
| 5.5 new sentence: that term "is outside 5.4" | any reduced `P/Q` for the `k`-shift | at `k = −n−1`: `Q(n,−n−1)·1 = 0`, so `(n+k+1) ∣ Q`; on `n+k ≥ 0`: `P = (n+k+1)Q`; so `(n+k+1) ∣ P` too, never reduced: no shift quotients at all | true | none |
| 1.3 `isHypergeometricTerm_pow`, `_factorial`, `_ascPochhammer_eval` (now proved) | pairs `(1, z)`, `(1, X+1)`, `(1, X+a)` | `z^{k+1} = z·z^k`; `(k+1)! = (k+1)k!`; `(a)_{k+1} = (a+k)(a)_k`; proofs elaborate | true | none |
| 3.3 `gosperOp_apply` (now proved) | definition unfolded | `a·(taylor 1 x) − b(X−1)·x` with `taylor 1 x = x.comp (X + 1)`; `simp` closes it | true | none |
| 6.1, 6.2 `*Needs:*` lines | routes re-read | definition uses only the group structure; the three forms telescope and use uniqueness of limits; Layer 5 appears in remarks only | consistent | none |

The rows for the untouched statements stand as in the previous review, of `008fa3a`.

- Elaboration: `Suggested.lean` at the pins, no error, `sorry` the only warning; 50 theorems (45 admitted, 5 proved), no `set_option`, no admitted data, single `import Mathlib`.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 50 roadmaps, 246 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Cross-roadmap citations resolved for the changed passages: HadamardProductsAndDFiniteSeries 5.1 at its open head (P-recursive sequences, closure properties, D-finite iff P-recursive): 1 of 1. It is named in the scope section only, not as a supplier.
- Source locators checked against the text: 0; the change adds no locator.
- Pull request text against this head: the counts (45 admitted targets, 5 proved API lemmas, 21 definitions), the single `import Mathlib`, the sentence on Layer 6 and the paragraph on HadamardProductsAndDFiniteSeries all agree with the head.

Overlap check: read HadamardProductsAndDFiniteSeries, StirlingLahAndBellNumbers, SpecialFunctionsGeneralizedHypergeometric; nothing shared (HadamardProductsAndDFiniteSeries owns P-recursive sequences and names this roadmap as the owner of hypergeometric terms and the Gosper, Zeilberger and WZ theory; SpecialFunctionsGeneralizedHypergeometric owns the named sums).

Source independence: changed passages only; 0 passages compared with 0 sources, because neither text could be read; the changed passages are the roadmap's own computations and carry no locator; largest share Petkovšek–Wilf–Zeilberger, 31 of 52 named citations; contents not compared with the text; the change adds, removes and reorders no layer.

Research link: the headline targets are Gosper's decision theorem, Zeilberger's existence of telescopers for proper hypergeometric terms and the Wilf–Zeilberger certification theorem, as given by Petkovšek–Wilf–Zeilberger 1996 and Kauers–Paule 2011; SpecialFunctionsGeneralizedHypergeometric proves named sums by these methods. Rests on the README; the sources were not read.

## Not verifiable

- Petkovšek–Wilf–Zeilberger, *A = B* (31 citations): no legal copy could be read at the previous review, and the change adds no citation of it; cited by locator only.
- Kauers–Paule, *The Concrete Tetrahedron* (21 citations): the publisher's page is paywalled; cited by locator only.

## Source issues

- none

## For the human reviewers

- **Not tested.** Neither cited book could be read, so no page or theorem number was checked against the text, and wording and arrangement were not compared with Petkovšek–Wilf–Zeilberger (31 of 52 citations).
- **Licence.** Several `Suggested.lean` names coincide with the author's own Apache-2.0 project lean-COMB (`COMB/Hypergeometric/`), which the README's "Prior formalization" section lists, for example `exists_telescoper_of_annihilator`, `shiftRatio_add`, `IsWZPair.hasSum_symmetricIcc_eq`.
- **Scope.** The README cites two books and no primary papers (Gosper, Zeilberger, Wilf–Zeilberger); whether textbook locators suffice for these headline theorems is for you to decide.

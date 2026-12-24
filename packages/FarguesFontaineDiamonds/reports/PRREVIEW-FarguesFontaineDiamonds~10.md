# Review of FarguesFontaineDiamonds (pull request #4629 at ff00df2)
**Verdict:** accepted

**Summary.** An incremental re-review of 63 changed lines since `1fc077c`. In the README the change rewrites eight *Needs:* lines so that eleven supplier items name one section (DiamondsAndVStacks §§D6.1–D6.5, AdicCoefficientsAndComparisons §L0.3) where they named a whole layer; each new id is the section that states the named target, so the previous small correction is repaired and nothing else in the statements moved. The rest of the change is what `main` brought in (the progress and status files, the `core = true` key). Accepted with no finding, no small correction and one format note carried from the previous review; nothing is left for a human to decide.

## N01 — F4.8's Mathlib item names two of the four declarations its route uses

The route takes injectivity from `AntilipschitzWith.injective` and uniform continuity from `norm_mul_le`; only "Algebraic suppliers" names them. The *Needs:* line of F4.8 (line 689) could list them beside `AddMonoidHomClass.antilipschitz_of_bound` and `AntilipschitzWith.isClosed_range`.

## Previous findings

The previous report had no finding (R); its small correction and its format note are accounted for here.

- C01 — repaired: lines 254, 284, 296, 377, 389, 437, 467 now read "DiamondsAndVStacks, §D6.1 … §D6.5" and line 879 "AdicCoefficientsAndComparisons, §L0.3 (completed tensor)"; no layer citation of D6 remains on a *Needs:* line.
- N01 — not repaired: line 689 still lists only `AddMonoidHomClass.antilipschitz_of_bound` and `AntilipschitzWith.isClosed_range`; carried as N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| F1.2, affinoid bijection, now citing §D6.1 for `Spd` of a Tate pair | `S=T=Spa(C♭)`, `f=id`, untilt `C`, `x=p♭` | forward: `θ(W(f)[x])=f(x)^♯=(p♭)^♯=p`, a unit of `C`; so `[p♭]` invertible on the image, map lands in `Y`; §D6.1 defines `Spd(A,A⁺)` by marked untilts, the `(T^♯,ι)` factor | Agrees | None |
| F1.3 naturality, now citing §D6.2 | `g:T′→T` a rational inclusion, `α_T(z)=(f,u)` | `W(f∘g)=W(g)∘W(f)` and `θ` natural, so `α_T′(g^*z)=(f∘g,g^*u)`; equality of maps is checked on a v-cover, which §D6.2 (descent of marked untilts) supplies | Agrees | None |
| F1.4 gluing, now citing §§D6.5, D6.3 | `Spd(ℚ_p)` factor; `Y^◇` | §D6.3: `Spd(A,A⁺)` spatial for a Tate `ℤ_p`-algebra, applies to `ℚ_p`; §D6.5: `Y^◇` locally spatial with `|Y^◇|=|Y|`; product of representable and spatial is locally spatial | Agrees | None |
| F2.3 graph relation, now citing §D6.4 | labels `n=0`, `n` then `m`, `−n` | `n=0`: `(y,0)↦(y,y)`, the diagonal; composition `φ^m∘φ^n=φ^{n+m}`; inverse `−n`; §D6.4's diamond functor carries the open fibre products chartwise | Agrees | None |
| F2.4 cover, now citing §§D6.5, D6.4 | fibre of `q^◇` over a geometric point | fibre is the `φ^ℤ`-orbit, a discrete countable set, so `q^◇` is a local isomorphism but not finite; `|X^◇|=|X|` by §D6.5 gives the cover by `q(U₀)^◇,q(V₀)^◇` | Agrees | None |
| F2.7 qcqs, now citing §D6.5 | two windows with radii in `[a,b]`, `0<a≤b<1` | `φ` scales radius by `r↦r^p` (or its inverse), so `φ^n` of a window meets another only for `|n|≤log_p(log a/log b)+1`: finitely many | Agrees | None |
| F3 chart restriction, now citing §D6.4 | nested charts `W′⊂W` | restriction along `W′^◇⊂W^◇` is fibre product with an open subdiamond, which §D6.4's open-restriction comparison identifies with `(W′)^◇`; the square composes for `W″⊂W′⊂W` | Agrees | None |
| F5.4 tensor, now citing §L0.3 | `Λ=ℤ_ℓ`, `I=(ℓ)`, `A=Λ`, `B=ℤ/ℓ` | `A⊗ᴸB=ℤ/ℓ`, already derived `ℓ`-complete, so completed tensor `=ℤ/ℓ=B`: unit law holds; `ℚ_ℓ⊗̂ℤ/ℓ=0` on both sides | Agrees | None |
| The roadmap as a record | README at the merge base against this head | 6 layers, same ids and titles; 31 headings gain an id prefix, none removed; 61 lines changed each way, all headings and *Needs:* lines | Nothing removed or renumbered | None |

The rows of the previous review for untouched statements stand as in the previous review, of `1fc077c`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| F1.2 | DiamondsAndVStacks §D6.1 | yes, *spd-of-a-tate-pair* | yes | changed item |
| F1.2 | DiamondsAndVStacks §D6.4 | yes, *gluing-and-the-diamond-functor* | yes | changed item |
| F1.2 | PerfectoidSpaces §P1.22 | yes, "marked untilts" | yes | unchanged item |
| F1.3 | PerfectoidSpaces §P2.12 | yes, tilting equivalence of perfectoid spaces | yes | unchanged item |
| F1.3 | PerfectoidSpaces §P2.11 | yes, the glued tilt | yes | unchanged item |
| F1.3 | DiamondsAndVStacks §D6.2 | yes, *untilt-descent-along-v-covers* | yes | changed item |
| F1.4 | DiamondsAndVStacks §D6.5 | yes, *etale-site-comparison* | yes | changed item |
| F1.4 | DiamondsAndVStacks §D6.3 | yes, *spd-is-a-spatial-diamond* | yes | changed item |
| F2.3 | DiamondsAndVStacks §D6.4 | yes | yes | changed item |
| F2.4 | AdicSpaces Layer 6 | yes | yes | unchanged item |
| F2.4 | DiamondsAndVStacks §D6.5 | yes | yes | changed item |
| F2.4 | DiamondsAndVStacks §D6.4 | yes | yes | changed item |
| F2.7 | AdicSpaces §6.4 | yes, "The quotient sheaf and affinoid charts" | yes | unchanged item |
| F2.7 | DiamondsAndVStacks §D6.5 | yes | yes | changed item |
| F2.7 | AdicSpaces Layer 6 | yes | yes | unchanged item |
| F3, restriction to quotient charts | DiamondsAndVStacks §D6.5 | yes | yes | unchanged item |
| F3, restriction to quotient charts | DiamondsAndVStacks §D6.4 | yes | yes | changed item |
| F5.4 | DiamondEtaleCohomology §C3.8 | yes, derived tensor product on `D_ét` | yes | unchanged item |
| F5.4 | DiamondEtaleCohomology §C3.11 | yes, change of coefficient ring | yes | unchanged item |
| F5.4 | EnhancedDerivedSheaves §E3.4 | yes, ringed diagrams and coefficient towers | yes | unchanged item |
| F5.4 | AdicCoefficientsAndComparisons §L0.3 | yes, at this head: "Completed tensor product and completed colimits" | yes | changed item; the id is one this pull request gives that roadmap |

- Changed passages: 8 *Needs:* lines, 11 supplier items; 11 of 11 new ids carry the target the item names in parentheses (DiamondsAndVStacks on main, five slugs found in §§D6.1–D6.5 in order; §L0.3 at this head).
- Automatic checks: every check passed at this head; the one note, a bare `import Mathlib`, is form only and raises no remark.
- Dependency check, run again: `depcheck: 113 roadmaps, 509 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check, run again: `sections: 0 finding(s)` against the merge base; no CYCLE, UNRESOLVED or HELD line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/FarguesFontaineDiamonds/Suggested.lean` exits 0 with no output; the file is unchanged since the previous review and declares nothing, so there is no binder comparison and no one-tactic probe.
- Source locators: none added or changed; the ten seeded targets are the bold label "API", which carries no locator and lies in no changed passage.
- The pull request's text: "FarguesFontaineDiamonds: F1 → 5, F2 → 7, F4 → 13, F5 → 6" agrees with the head; the sentence on citations ("Citations elsewhere of a single section's title or object name that section; the rest stay layer citations") now agrees with the eight rewritten lines. `metadata.toml` has `core = true`, as on `main`.
- Filed text: none found.

Overlap check: read RelativeFarguesFontaine, DiamondEtaleCohomology, AInfCohomology; nothing shared. The change adds no object; the fixed-field diamond comparison and untilt Cartier divisors stay with FarguesFontaineDiamonds F1–F4 (RelativeFarguesFontaine cites F4), discrete coefficients with DiamondEtaleCohomology. No other open pull request changes this folder, and it drops no id.

Source independence: changed passages only. The 8 rewritten *Needs:* lines carry no source wording and no locator, so 0 passages were compared with 0 sources; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: F1–F4 state Fargues–Scholze (2021), Propositions II.1.17–II.1.18: the curve's diamond is `(S×Spd ℚ_p)/φ^ℤ` and untilts are closed Cartier divisors, which that paper uses for `Div¹` and `Bun_G`. F5 specializes Scholze (2017), Propositions 14.15 and 26.2. Rests on the README's statements and its sources FS and ECD.

Scope: mainstream mathematics — arithmetic geometry. The product formula and untilts as Cartier divisors are in Scholze–Weinstein, Berkeley Lectures on p-adic Geometry, Annals of Mathematics Studies 207, Princeton University Press 2020 (Propositions 11.2.1, 11.3.1; title page read), beside the Fargues–Scholze preprint; no cited author matches the pull request's author; the change adds no target.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the report on them could not be made for this head, so the kinds the pull request's record under `goals/fingerprint-changes/` gives this folder's sections were not compared; the eight rewritten *Needs:* lines change what those sections cite, not what they prove.

## Source issues

- none

## For the human reviewers

- none

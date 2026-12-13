# Review of FarguesFontaineDiamonds (pull request #4629 at 1fc077c)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 120 changed lines since `66d1f26`. The folder is the same as at the head read last time; the 31 numbered headings, the 27 rewritten *Needs:* lines and the two rewritten supplier citations were checked again against this head, including AdicCoefficientsAndComparisons, which has changed since. Every new section id names the section whose title the old text named, none points forward, no supplier input was lost, and the four added inputs exist and state what is used. Accepted with no finding, one small correction and one format note, neither blocking; nothing is left for a human to decide.

## C01 — Nine supplier items of the rewritten *Needs:* lines still cite a whole layer where one section is meant, which the description says they do not

The description says the *Needs:* paragraphs "cite a single section, of the roadmap itself or of a supplier, by its id where one is meant". In F1.2, F1.3, F1.4, F2.3, F2.7 and F3's chart restriction (lines 254, 284, 296, 377, 437, 467), eight items read "DiamondsAndVStacks, Layer D6 (…)" and each names one target: *spd-of-a-tate-pair* is §D6.1, *untilt-descent-along-v-covers* §D6.2, *spd-is-a-spatial-diamond* §D6.3, *gluing-and-the-diamond-functor* §D6.4, *etale-site-comparison* §D6.5. F5.4's new item "AdicCoefficientsAndComparisons, Layer L0 (completed tensor)" (line 879) is §L0.3. The layer citations resolve, so no statement is affected, but a worker reading them takes all of D6 or L0 where one section would do, and the same README already writes §D6.5 in F3 and §§L0.1–L0.3 in contract item 6.

The smallest change is to write those nine ids. Alternatively the description's entry for this roadmap could say that its citations of DiamondsAndVStacks Layer D6 and of Layer L0 in F5.4 stay layer citations.

## N01 — F4.8's new Mathlib item names two of the four declarations its route uses

The route takes injectivity from `AntilipschitzWith.injective` and uniform continuity from `norm_mul_le`; only "Algebraic suppliers" (lines 1086–1089) names them. The *Needs:* line (line 689) could list them beside `AddMonoidHomClass.antilipschitz_of_bound` and `AntilipschitzWith.isClosed_range`.

## Verified sound

The previous review of this folder raised no finding, so there was nothing to repair; its two format notes are carried above (the first now as C01, since it is the description that the head contradicts).

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| F4.8, normed-ring step via the two new Mathlib lemmas | `B=ℤ_p`, `ξ=p` | `‖pb‖=p⁻¹‖b‖`, so `c=p⁻¹`; lemma wants `‖b‖≤K‖ξb‖`, `K=c⁻¹=p`: `p·p⁻¹‖b‖=‖b‖`, equality; range `pℤ_p` is the closed ball of radius `p⁻¹` | Agrees | None |
| F4.8, degenerate and junk cases | `ξ=0` in `ℚ_p`; `c=0`; `ξ=1`; zero ring | `ξ=0`: `c‖1‖≤0` fails for `c>0`. `c=0`: `K=0⁻¹=0` in `ℝ≥0`, bound `‖1‖≤0` false. `ξ=1,c=1`: range all of `B`. Zero ring: range `{0}`, closed | `c>0` needed and stated | None |
| F4.8, lemma hypotheses at the pin | `AntilipschitzWith.isClosed_range` | needs `CompleteSpace` on the source and `UniformContinuous f`; README gives `B` complete and multiplication Lipschitz with constant `‖ξ‖` | Covered | None |
| F4.3 primitive equation (new AdicSpaces §6.4 item) | `ϖ^♯=p`, `a=1`; general `a` | `ξ=p−[ϖ]`, `θ(ξ)=p−p=0`; in general `θ(ξ)=p−(p/ϖ^♯)·ϖ^♯=0` | Agrees | None |
| AdicSpaces §6.4 supplies the change of `ϖ` | `ϖ′=ϖ^p` | `[ϖ′]=[ϖ]^p`, so `D([ϖ′])=D([ϖ])` and `(p,[ϖ′])`, `(p,[ϖ])` define one topology; §6.4's closing paragraph proves independence of the pseudouniformiser | States what is used | None |
| F4.9, new F0 item | route sentence "F0 transports choices" | F0 holds the fixed-field interface and `ℚ_p` factorization through which a change of `ϖ` is transported; unit multiples: `(uξ)=(ξ)` | Agrees | None |
| F5.4, new L0 item (completed tensor) | `Λ=ℤ_ℓ`, `I=(ℓ)`, unit ⊗̂ unit | `Comp_I(ℤ_ℓ⊗ᴸℤ_ℓ)=Rlim ℤ/ℓⁿ=ℤ_ℓ` (surjective transitions, no `lim¹`), the unit `Λ̂` of §L0.3 | Agrees | None |
| Scope: "Vector-bundle classification is VectorBundlesAndIsocrystals §4.2" | that README at this head | §4.2 "Classification and Hom/Ext calculations" stands in Layer 4 "Geometric classification and its consequences" | 1 of 1 | None |
| Contract item 6: §§L0.1–L0.3 | AdicCoefficientsAndComparisons at this head | L0.1 `derived-I-complete-etale-category`, L0.2 `adic-coefficient-limit`, L0.3 `completed-tensor-and-colimits`: 3 of 3 slugs, in order; L0.4–L0.6 outside the item | Agrees | None |
| 27 rewritten *Needs:* lines | old "F<k>, the <title>" items against new ids | 49 internal ids, each the section carrying the old title; 0 missing, 0 forward (largest: F4.13 cites F4.12); external items lost 0, added 4 | Agrees | None |
| The roadmap as a record | README at `66d1f26` against this head | 6 layers, same ids and titles; headings identical once the 31 new id prefixes are removed (F1: 5, F2: 7, F4: 13, F5: 6); section tags 0 and 0 | Nothing removed or renumbered | None |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| F1.1 | PerfectoidSpaces §P1.16 (Witt vectors of perfect plus ring) | yes, *witt-vectors-of-perfect-plus-ring* in P1.16 | yes | unchanged item |
| F1.1 | PerfectoidSpaces §P1.17 | yes, *fontaine-theta-comparison-with-mathlib* | yes | unchanged item |
| F1.1 | PerfectoidSpaces §P1.18 (integral elements under tilting) | yes, *rings-of-integral-elements-under-tilting* in P1.18 | yes | unchanged item |
| F1.2 | DiamondsAndVStacks Layer D6 (spd of a Tate pair) | yes, §D6.1 | yes | C01 |
| F1.2 | DiamondsAndVStacks Layer D6 (gluing, diamond functor) | yes, §D6.4 | yes | C01 |
| F1.2 | PerfectoidSpaces §P1.22 | yes, *marked-untilt* | yes | |
| F1.3 | PerfectoidSpaces §P2.12 | yes, *tilting-slice-equivalence* | yes | |
| F1.3 | PerfectoidSpaces §P2.11 | yes, *perfectoid-spaces-and-glued-tilting* | yes | |
| F1.3 | DiamondsAndVStacks Layer D6 (untilt descent) | yes, §D6.2 | yes | C01 |
| F1.4 | DiamondsAndVStacks Layer D6 (étale-site comparison) | yes, §D6.5 | yes | C01 |
| F1.4 | DiamondsAndVStacks Layer D6 (spd is spatial) | yes, §D6.3 | yes | C01 |
| F1.5 | AdicSpaces §6.4 | yes | yes, independence of `ϖ` | |
| F2.1 | AdicSpaces Layer 6 | yes | yes, Witt Frobenius and radius | |
| F2.2 | AdicSpaces Layer 6 | yes | yes, wandering charts | unchanged line |
| F2.2 | AdicEtaleGeometry §A1.16 | yes, *yoneda-adic-fibre-products* in A1.16 | yes | unchanged line |
| F2.3 | DiamondsAndVStacks Layer D6 (gluing) | yes, §D6.4 | yes | C01 |
| F2.4 | AdicSpaces Layer 6 | yes | yes | unchanged line |
| F2.4 | DiamondsAndVStacks Layer D6 (étale-site comparison) | yes, §D6.5 | yes | unchanged line |
| F2.4 | DiamondsAndVStacks Layer D6 (gluing) | yes, §D6.4 | yes | unchanged line |
| F2.5 | DiamondsAndVStacks §D0.26 | yes, *groupoid-quotients-and-two-fibre-products* | yes | |
| F2.5 | DiamondsAndVStacks §D4.3 | yes, *atlas-characterisation-of-diamonds* | yes | |
| F2.6 | DiamondsAndVStacks §D0.26 | yes | yes | |
| F2.7 | AdicSpaces §6.4 | yes | yes | |
| F2.7 | DiamondsAndVStacks Layer D6 (étale-site comparison) | yes, §D6.5 | yes | C01 |
| F2.7 | AdicSpaces Layer 6 | yes | yes | |
| F3, chart restriction | DiamondsAndVStacks §D6.5 | yes | yes | |
| F3, chart restriction | DiamondsAndVStacks Layer D6 (gluing) | yes, §D6.4 | yes | C01 |
| F3, Frobenius descent | DiamondsAndVStacks §D0.26 | yes | yes | |
| F4.1 | AdicSpacesPartII §R0.8 | yes | yes | unchanged line |
| F4.2 | PerfectoidSpaces §P1.22 | yes | yes | |
| F4.2 | PerfectoidSpaces §P1.21 | yes, *untilts-classified-by-primitive-ideals* | yes | |
| F4.2 | PerfectoidSpaces §P1.16 (primitive degree-one ideals) | yes, *primitive-degree-one-ideals* | yes | |
| F4.3 | PerfectoidSpaces §P1.18 | yes, *fontaine-theta-and-primitive-kernel* | yes, `ξ=p+[ϖ♭]α` | |
| F4.3 | AdicSpaces §6.4 | yes | yes, change of `ϖ` | new item |
| F4.4 | AdicSpacesPartII §R0.3 | yes | yes | unchanged line |
| F4.4 | AdicSpacesPartIII §R3.5 | yes, *split-injection-completed-base-change* | yes | unchanged line |
| F4.5 | PerfectoidSpaces §P1.20 | yes | yes | |
| F4.5 | PerfectoidSpaces §P2.3 | yes | yes | |
| F4.5 | PerfectoidSpaces §P2.2 | yes | yes | |
| F4.5 | PerfectoidSpaces §P1.24 | yes, Frobenius `R/π→R/π^p` criterion | yes | |
| F4.6 | PerfectoidSpaces §P1.7 | yes, *spectral-norm-under-sharp* in P1.7 | yes | |
| F4.6 | PerfectoidSpaces §P1.3 | yes, spectral gauge | yes | |
| F4.6 | PerfectoidSpaces §P2.2 | yes | yes | |
| F4.7 | AdicSpaces Layer 6 | yes | yes | |
| F4.8 | PerfectoidSpaces §P2.3 | yes | yes | |
| F4.8 | AdicSpacesPartII §R0.8 | yes, *closed-adic-subspaces-and-embeddings* | yes | |
| F4.9 | AdicSpacesPartII §R0.8 | yes | yes | |
| F4.12 | DiamondsAndVStacks §D0.26 | yes | yes | |
| F5.1 | DiamondsAndVStacks §D6.5 | yes | yes | unchanged line |
| F5.1 | DiamondEtaleCohomology Layer C2 | yes | yes | unchanged line |
| F5.2 | DiamondEtaleCohomology Layer C2 | yes | yes | |
| F5.3 | DiamondEtaleCohomology §C3.2 | yes | yes: `Rf∗` exact and limit-preserving, `RΓ=RHom(Λ_Y,−)` | |
| F5.3 | EnhancedDerivedSheaves §E3.4 | yes | yes | |
| F5.4 | DiamondEtaleCohomology §§C3.8, C3.11 | yes | yes, symmetric monoidal with unit `Λ_Y` | |
| F5.4 | EnhancedDerivedSheaves §E3.4 | yes | yes | |
| F5.4 | AdicCoefficientsAndComparisons Layer L0 (completed tensor) | yes, §L0.3 | yes | new item; C01 |
| F5.5 | AdicCoefficientsAndComparisons Layer L0 | yes, §§L0.1–L0.2 | yes | |
| F5.5 | EnhancedDerivedSheaves §E3.4, Layer E4 | yes | yes | |
| F5.6 | AdicCoefficientsAndComparisons Layer L0 | yes | yes | |
| Scope and ownership | VectorBundlesAndIsocrystals §4.2 | yes, "Classification and Hom/Ext calculations" | yes, the vector-bundle classification | changed line |
| Exact supplier contracts, item 6 | AdicCoefficientsAndComparisons §§L0.1–L0.3 | yes, all three | yes: the adic étale category, reconstruction, completed tensor | changed line |

- Automatic checks: every check passed at this head; the one note, a bare `import Mathlib` in an unchanged file, is form only and raises no remark.
- Elaboration: `lake env lean` on `TauCetiRoadmap/FarguesFontaineDiamonds/Suggested.lean` exits 0 with no output. The file is unchanged and declares nothing, so there is no binder comparison and no one-tactic probe; its docstring names every headline as not statable, with the missing carrier.
- Dependency check: `depcheck: 29 roadmaps, 124 edges, 0 problem(s)`; no UPWARD or CYCLE line. Every supplier is on main.
- Library declarations opened at the pin: `MonoidHomClass.antilipschitz_of_bound` with `@[to_additive]` (`Mathlib/Analysis/Normed/Group/Uniform.lean`), `AntilipschitzWith.isClosed_range` and `AntilipschitzWith.injective` (`Mathlib/Topology/MetricSpace/Antilipschitz.lean`).
- Cross-roadmap citations resolved: the 61 rows above, each heading opened at this head (AdicSpaces under `Completed/`). Incoming citations of this roadmap from eight other READMEs are layer citations and no link uses a heading anchor of a renamed section.
- Source locators: none is added or changed. The ten seeded targets are the bold label "API", which carries no locator.
- The pull request's text: its entry "F1 → 5, F2 → 7, F4 → 13, F5 → 6" agrees with the head's counts; the one sentence the head contradicts is C01.
- Other open pull requests: #5417 adds one line to this README and merges cleanly with this head.

Overlap check: read RelativeFarguesFontaine, DiamondEtaleCohomology, AInfCohomology, AdicCoefficientsAndComparisons, DiamondSixOperations. The change adds no object. Owners are unchanged: the fixed-field diamond comparison and untilt Cartier divisors are FarguesFontaineDiamonds F1–F4 (RelativeFarguesFontaine cites F4 as its supplier); adic coefficients are AdicCoefficientsAndComparisons L0; discrete coefficients are DiamondEtaleCohomology. Nothing has two owners.

Source independence: changed passages only. The 31 headings, 27 *Needs:* lines and 2 supplier citations carry no source wording and no locator, so 0 passages were compared with 0 sources; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: F1–F4 state Fargues–Scholze (2021), Propositions II.1.17–II.1.18: the curve's diamond is `(S×Spd ℚ_p)/φ^ℤ` and untilts are closed Cartier divisors, which that paper uses for `Div¹` and `Bun_G`. F5 specializes Scholze (2017), Propositions 14.15 and 26.2. Rests on the README's statements and its sources FS and ECD.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none

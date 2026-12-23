# Review of DivisorClassesOnSurfacesOverFiniteFields (pull request #8015 at c50e9ee)
**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 150 lines changed since b25a4d0 finds both previous findings repaired and no new one. §10.6 now takes (R) and (R₀), with the implication between them, from ResolutionInPositiveCharacteristic §§2.3 and 8.1, and §8.1 now defines pointed gerbes and their classes in the groups of a pair of TwistedBundlesAndHermitianPencils §4.3, which is what J7 needed. There are two small corrections and one format note, none blocking, and the two licence questions of the previous review remain for the human reviewers.

## C01 — §8.1 states the classification of pointed `μ_n`-gerbes as its own target without saying where it belongs, and TwistedBundlesAndHermitianPencils plans the same classification elsewhere

A reader of the two roadmaps finds two homes for one statement. §8.1 (lines 1379–1384) asks to prove that pointed `μ_n`-gerbes over `(Y, Z)` up to equivalence correspond to the classes of `H²(Y, Z; μ_n)`, and Scope and ownership (line 1983) lists it as owned here. The scope section of TwistedBundlesAndHermitianPencils at its open head (`TauCetiRoadmap/TwistedBundlesAndHermitianPencils/README.md`, lines 1033–1037) puts "the classification of gerbes banded by A and neutralised along a closed subscheme Z by H²(X, j_!j^*A)" outside that roadmap, says it belongs to AlgebraicModuliForArithmeticGeometry next to its gerbes, and plans it for a Part IV that is neither on main nor an open pull request. No roadmap states it today, so §8.1 is its only owner and nothing is duplicated; and since the statement rests on TwistedBundlesAndHermitianPencils §4.3, which is not on main, it cannot be added to AlgebraicModuliForArithmeticGeometry in this pull request. One sentence in Scope and ownership would settle it: that the classification is general, belongs with the gerbes of AlgebraicModuliForArithmeticGeometry Layer 4, and is stated in §8.1 because the groups of a pair it uses are those of TwistedBundlesAndHermitianPencils §4.3.

## C02 — The description's prose names four pull requests that merge first; its `depends-on` and `merge-order` blocks do not list #7690

The prose says that SpectralPointsOfPlacedTensors (#6836), ArithmeticTensorPricesPartII (#6991), ResolutionInPositiveCharacteristic (#7690) and TwistedBundlesAndHermitianPencils (#7673) merge first, and that "The open pull requests that must merge first are in the merge order below". The generated `depends-on` block lists #6991 and #6836 only, and the chain of the generated `merge-order` block contains #7673 but not #7690. At this head §10.6 cites ResolutionInPositiveCharacteristic §§2.3 and 8.1 and §8.1 cites TwistedBundlesAndHermitianPencils §4.3, so both blocks should name all four; they are written by the tools and want regenerating at this head. The prose itself is right.

## N01 — The Check of §10.6 uses SchemeAndStackFoundations §4.13, which the *Needs:* line of §10.6 no longer lists

The Check on curves (lines 1848–1850) cites SchemeAndStackFoundations §4.13 for the smoothness of a regular curve over a perfect field; the *Needs:* line (line 1845) now reads "ResolutionInPositiveCharacteristic §§2.3 and 8.1" only. Either add "SchemeAndStackFoundations §4.13 (used by the Check only)" after the Check, in prose, or leave it: the statement of §10.6 does not use it.

## Deferred findings

- D01 — stands
- D02 — stands

## Previous findings

- R01 — repaired: "(R) is the statement that (R)_k of ResolutionInPositiveCharacteristic §2.3 holds for every perfect field `k` of positive characteristic, and (R₀) the statement that (R₀)_k of ResolutionInPositiveCharacteristic §8.1 holds"; Needs, Dependencies, Scope and contract follow.
- R02 — repaired: §8.1 defines `Hⁱ(Y, Z; A) = Hⁱ(Y, j_!j^*A)` by TwistedBundlesAndHermitianPencils §4.3, the limit, the Galois action, and "Prove: … pointed `μ_n`-gerbes over `(Y, Z)` up to equivalence correspond bijectively to the classes of `H²(Y, Z; μ_n)`".
- C01 — not repaired: deferred (D01)
- C02 — repaired: "Locators: OAI26TCD, §1.2, p. 2; GS20, §§2 and 4."
- C03 — repaired: "MIL86, Remark 8.7, p. 348, over finite fields; GEI21, Corollary 5.4, (1) ⇔ (3), over finite fields; OAI26TCD, Corollary 14.1, p. 74".
- C04 — repaired: the description now says "`Suggested.lean` declares nothing, and its module docstring names each headline and what the pins lack for it".
- C05 — repaired: the description now says "outside the roadmap folder the diff changes only `TauCetiRoadmap/JacobianChallenge/README.md` and `TauCetiRoadmap/SchemeAndStackFoundations/README.md`".
- N01 — repaired: "on `ℙ¹_k̄`, for `ℓ ≠ char k`, the inclusion of `μ_(ℓ^(n+1))` into `𝔾_m`, multiplied by `ℓ`, is nonzero for `n + 1 ≥ 2`".
- N02 — not repaired: deferred (D02)

## Verified sound

| statement | instances tried | values computed (this README / supplier, source or check) | result | change |
| --- | --- | --- | --- | --- |
| 10.6 (R) as (R)_k of ResolutionInPositiveCharacteristic §2.3 | clause by clause; smooth `X`, `a = O_X` | `X` integral, separated, finite type; `a ≠ 0`, regular off `V(a)`; finite `B`; `V(I) = V(a)`; LR with SNC; `Iⁿ` integrally closed. `a = O_X`: `I = O_X`, `f = id` | the paraphrase omits no clause; filed "quasi-compact and locally of finite type" = finite type | none |
| 10.6 (R₀) as (R₀)_k of §8.1, and projectivity | `k` a field, finite module `M = kⁿ`, `n = 0` | supplier: closed immersion over `k` into `Proj Sym_k M` = `ℙ^(n−1)_k`, empty for `n = 0`; §10.1: closed in `Proj k[x_i : i ∈ I]`, empty for `I = ∅`; H-projective = closed in `ℙⁿ_X` = §10.1's morphisms | same notions; "in `Type`" is the supplier's arbitrary universe at 0 | none |
| 10.6 (R) ⇒ (R₀) | route of supplier §8.1 | `a = I(X ∖ U) ≠ 0`, `B = ∅`, blow-up projective over `k` by the pinned Tau Ceti; supplier proves it for every perfect `k` | conjunction over `k` gives (R) ⇒ (R₀) | none |
| 10.6 Check, curves | integral projective curve, smooth open `U` | normalisation finite, iso over `U` (regular there), `Y` regular hence smooth over perfect `k` | holds; §4.13 not on Needs | N01 |
| 8.1 groups of a pair | `Z = ∅`; `Z = Y` | `j_!j^*A = A`, `π` iso; `j_!j^*A = 0`, group 0, and a pointing over `Z = Y` neutralises the gerbe: one class | matches TwistedBundlesAndHermitianPencils §4.3 (degenerate pairs) | none |
| 8.1 classification of pointed gerbes | `Y = 𝔸²_κ`, `Z : xy = 1`, `n` prime to `p` | `H¹(Y) = H²(Y) = 0`, `H¹(Z, μ_n) = ℤ/n`; sequence `0 → ℤ/n → H²(Y, Z; μ_n) → 0`; pointings of the trivial gerbe = `H¹(Z, μ_n)` modulo `H¹(Y, μ_n) = 0`: `n` classes | Check true; wrong model `ker(H²(Y) → H²(Z)) = 0` excluded; OAI26TCD Def. 3.3 and next paragraph, p. 19 | C01 (ownership sentence) |
| 8.1 Galois action | `σ ∈ Gal(κ/𝔽_q)` | `id × Spec σ` maps `(Y, Z)` to itself and pulls `μ_n` to `μ_n`; pullback of pairs of §4.3 applies | defined | none |
| 8.4 J7 (cites 8.1) | `α ∈ H²(X, H; ℤ_ℓ(1))`, `n = ℓ^t` | `α mod n ∈ H²(X, H; μ_n)`; absolute class `π(α mod n)`; pointed gerbe unique up to equivalence by 8.1 | every term now has a provider | none |
| 10.2 Check | `ℓ = char k`; `ℓ ≠ char k`, `n + 1 = 2` | `μ_(ℓ²) = 0` étale-locally on reduced `ℙ¹_k̄` when `ℓ = char k`; otherwise `ℓ·incl` restricted to `μ_(ℓ²)` has image `μ_ℓ ≠ 0` | true as now stated | none |
| 3.4, 4.3 locators | MIL86 Remark 8.7; GEI21 Cor. 5.4; GS20 §§2, 4 | first two over finite fields, now said; GS20 §4 has the function with all factors | match the previous review's readings | none |

The rows of the previous review, of b25a4d0, stand for the statements this change does not touch.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §3.4 | DeligneWeightsAndPurity §9.6 | yes (main) | yes | The hard Lefschetz theorem |
| §3.4 | EtaleCohomologyFoundations §F.0.4 | yes (main) | yes | Étale topological invariance |
| §3.4 | MotivesAndAlgebraicCycles §2.7 | yes (main) | yes | Étale realization and all-degree comparison |
| §4.3 | ArithmeticGaloisRepresentations §6.3 | yes (main) | yes | The Tate curve and local Euler factors |
| §4.3 | NeronModelsAndSemistableAbelianVarieties §5.6 | yes (main) | yes | The local Euler polynomial at bad places |
| §4.3 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 | yes (main) | yes | Rational constructible trace formula for all powers |
| §4.3 | DeligneWeightsAndPurity §0.10 | yes (main) | yes | The characteristic power series and traces of powers |
| §4.3 | EtaleCohomologyFoundations §F.4.5 | yes (main) | yes | Rational realization and finite-dimensional cohomology |
| §8.1 | AlgebraicModuliForArithmeticGeometry §4.1 | yes (main) | yes | Gerbes and relative locality |
| §8.1 | AlgebraicModuliForArithmeticGeometry §4.2 | yes (main) | yes | Bandings and band-preserving equivalences |
| §8.1 | AlgebraicModuliForArithmeticGeometry §4.3 | yes (main) | yes | Neutralizations and derived classification |
| §8.1 | HeightsRationalPointsAndObstructions §2.6a | yes (main) | yes | Twisted modules |
| §8.1 | SchemeAndStackFoundations §2.10 | yes (main) | yes | Comparison morphisms between the topologies of a scheme |
| §8.1 | TwistedBundlesAndHermitianPencils §4.3 | yes (open head, earlier in the merge order) | yes | Pairs and relative classes: `j_!j^*A`, `π`, long exact sequence, maps of pairs, `ℤ_ℓ(1)` limit |
| §10.2 | EtaleCohomologyFoundations §0.9 | yes (main) | yes | Algebraic cycle classes and the projective bundle formula |
| §10.2 | EtaleCohomologyFoundations §F.1 | yes (main) | yes | finite-coefficient cohomology |
| §10.2 | SchemeAndStackFoundations §2.1 | yes (main) | yes | Pullback and higher direct images on sites |
| §10.2 | SchemeAndStackFoundations §2.26 | yes (added by this pull request) | yes | still states the isomorphisms, naturality, connecting maps and pullback after its own repairs |
| §10.6 | ResolutionInPositiveCharacteristic §2.3 | yes (open head, earlier in the merge order) | yes | Log resolutions and the statement (R)_k |
| §10.6 | ResolutionInPositiveCharacteristic §8.1 | yes (open head, earlier in the merge order) | yes | (R₀)_k and (R)_k ⇒ (R₀)_k for every perfect `k` |

- Source locators checked this round: 1 new (OAI26TCD, Definition 3.3 and the paragraph after it, p. 19; OAI26TCD lines 978–987); the changed locators of §§3.4 and 4.3 are those the previous review read.
- Library declarations opened at the pin: Tau Ceti `AlgebraicGeometry.Scheme.IsProjectiveOver` (AlgebraicGeometry/ProjectiveSpectrum/ProjectiveOver/Basic.lean), for the sentence of §10.6 on projectivity.
- Cross-roadmap citations resolved: 20 (table above); ResolutionInPositiveCharacteristic read at its open head 02752b8, TwistedBundlesAndHermitianPencils at 2c3f882; both are earlier in the merge order. No citation of StableReduction, of the Stacks project or of the Tau Ceti blow-up remains in the README.
- Automatic checks at this head: the full run with the supplier-gap check reported every count 0. The dependency check printed `depcheck: 83 roadmaps, 330 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line. The section check printed `sections: 0 finding(s)`. `lake env lean` on `Suggested.lean`: exit 0, no message; the file declares nothing, so there is no signature to compare and no one-tactic probe.
- Changes outside the folder since b25a4d0: `TauCetiRoadmap/SchemeAndStackFoundations/README.md` only, inside its new §2.26 (reviewed with that folder); the old text of both suppliers stands.
- Filed text: 2 sections compared (board issue 40539, §§5 and 7, the ones the change touches); departures: none. Filed §5 is carried as `cited: ResolutionInPositiveCharacteristic §§2.3 and 8.1`, which states it clause by clause (the supplier's SNC condition is the filed normal-crossings clause; "separated and of finite type" is the filed "separated, quasi-compact and locally of finite type"); filed §7 is carried with its relative class now defined.

Overlap check: read TwistedBundlesAndHermitianPencils, PlanarPricesInPositiveCharacteristic, RankTestsAndBlockApproximation (open), with ResolutionInPositiveCharacteristic; shared objects and owners: (R)_k, (R₀)_k and the implication, ResolutionInPositiveCharacteristic §§2.3 and 8.1, cited here; cohomology of a pair, TwistedBundlesAndHermitianPencils §4.3, cited here; the classification of pointed gerbes, this roadmap §8.1, which TwistedBundlesAndHermitianPencils places outside itself (C01). The other entries stand as in the previous review.

Source independence: changed passages only; 3 passages compared with 1 source (§8.1's definitions, classification and Check against OAI26TCD, Definitions 3.2–3.4, p. 19), none shared beyond the nine-word definition of a pointing, which can be written in one way; the paraphrase of (R)_k in §10.6 was compared with ResolutionInPositiveCharacteristic §2.3, a roadmap and not a source. No layer was added, removed or reordered, so the arrangement was not compared again; largest share OAI26TCD, as before.
Research link: Layers 1–5 state, given the surface case, the reductions and consequences of Tate (1966), Milne (1975, 1986, 1988), Morrow (2019), Ambrosi (2018), Kahn (2023), Kato–Trihan (2003) and Geisser–Suzuki (2020); Layers 6–10 state OpenAI's 2026 deduction of the surface case and its statement files. Rests on the README's references and the texts opened.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"). It meets the published, personal and fit tests for §§6.1–10.8, which are carried only by OAI26TCD, OAI26CC and OAI26lib (openai/math). Field: arithmetic geometry. The other headlines are refereed: Amer. J. Math. 108 (1986), Ann. of Math. 102 (1975), Compositio Math. 68 (1988) and Sém. Bourbaki exp. 306, all verified on the texts. No author matches CBirkbeck.

## Not verifiable

- KT03, the main theorem of Chapter I, p. 541: paywalled and recorded as uncertified; not touched by this change.
- GAB83: the citation is waived; not touched by this change.
- OAI26lib, FunctionFieldBSD/Resolution/Instance.lean, named in the locator line of §10.6: not opened beyond its statement, as in the previous review.

## Source issues

- none

## For the human reviewers

- Licence: README §§10.1 and 10.4 restate in prose, field by field and in the files' order, the definitions of OpenAI's `TateDivisorsSurface.lean` and `FunctionFieldBSD.lean` (Apache 2.0, OpenAI copyright line), credited as OAI26CC. No Lean text is copied.
- Licence: README §§7.3, 8.4 and 8.5 state OAI26TCD's Theorems 2.7, 3.11 and 5.1 as named inputs, clause for clause in the README's words; the manuscript is in the same Apache 2.0 repository and is not peer reviewed.

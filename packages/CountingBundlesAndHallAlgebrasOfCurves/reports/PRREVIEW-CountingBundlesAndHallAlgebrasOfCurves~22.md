# Review of CountingBundlesAndHallAlgebrasOfCurves (pull request #4856 at 6844336)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 102 changed lines since `90aa369`. The change closes the last two supplier contracts by stating them in the roadmap: the new §7.4 (character quotients for products of general linear groups) and the new §10.6 (the generic HLV integrality theorem and Mellit's deformation lemma). Both sections are correct as stated, their Checks compute, their source locators agree with the texts that could be read, and every supplier section they cite exists and states what is used. The title and description agree with this head. No finding and no small correction; four format notes, none blocking. Nothing is left for a human to decide.

## N01 — Untouched text: locators by line numbers of a private text extraction

96 README lines still carry a locator of the form "S16 line 2408" (the new sections carry none, and the two "M18 line N" locators left with the removed contract). The section, equation and printed page stand beside each one, so the "line N" parts can be dropped.

## N02 — The Layer 0 dependency list does not name the degree that §0.2 needs

As in the two previous reviews: the *Needs:* line of §0.2 names `FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree`, the Dependencies list that closes Layer 0 names only `FixedRank` and `FixedRank.pullback`.

## N03 — "The general coherent Ext–Hom contract" (line 1557) follows a derivation, not a contract

Unchanged since the previous review. "The coherent Ext–Hom duality above" would match what precedes it, now that the roadmap declares no contract at all.

## N04 — The kernel of §10.6 is written so that the denominator can be read once or g times

In the definition of §10.6 (line 1299), `Ω^g=∑_λ T^{|λ|}∏_{i=1}^g N_λ(u_i)/N_λ(1)` can be read with `N_λ(1)` inside the product. M18, equation (1), and §10.1 have it once, and the second Check of §10.6 (T-coefficient `∏(1−u_i t)(q−u_i⁻¹)`, equal to 1 for g=0) holds only for that reading: with the denominator inside the product the g=0 coefficient would be `(q−1)(1−t)`. Writing `(∏_{i=1}^g N_λ(u_i))/N_λ(1)` removes the doubt.

## Previous findings

The review of `90aa369` had no finding (no R-numbered point). Its small corrections and format notes:

- C01 of that review — repaired: no `gap:` token and no "must provide" paragraph remains; the two contracts are stated as §7.4 and §10.6, cited from §§7.3, 10.1–10.3, the Layer 7 and 10 dependencies, Scope and ownership and the supplier contracts.
- C02 of that review — repaired: "the value `RΓ_c(𝔸¹, Λ) = Λ(−1)[−2]` that the curve duality of EtaleCohomologyFoundations §0.11 gives" (lines 1629 and 1635).
- N01 of that review — not repaired (untouched text): restated as N01.
- N02 of that review — not repaired: restated as N02.
- N03 of that review — not repaired: restated as N03.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| §7.4 semi-invariants and `R_θ` as invariants of X×𝔸¹ | `G=GL_1×GL_1` on 𝔸¹, `a↦g_1ag_0⁻¹`; θ=(−1,1), (1,−1), 0 | `a^m` has weight `(g_1/g_0)^m`; `R_θ=k[a]`, empty in positive degree, `k[s]`; `(fz^m)(g·(x,z))=f(gx)χ(g)^(−m)z^m` | holds; sign convention pinned by Check 1; none |
| §7.4 `X^ss_θ≠∅ ⇒ ∑θ_i n_i=0` | scalar t∈Δ on a nonzero semi-invariant; the example | `f=t^(m∑θ_i n_i)f`; (−1)(1)+(1)(1)=0 | holds; none |
| §7.4 Hilbert–Mumford criterion | same example, `λ(t)=(t^p,t^r)`; a≠0, a=0; central λ when `∑θ_i n_i≠0` | `λ(t)·a=t^(r−p)a`, pairing r−p; a≠0: limit forces r≥p; a=0: λ=(t,1) gives −1; central `λ^(±1)` gives `±∑θ_i n_i`, one negative | agrees with the invariant-theoretic definition and with the emptiness clause; none |
| §7.4 free stable locus, principal `G/Δ`-bundle, gerbe | θ=(−1,1): {a≠0}; θ=0: {a≠0} and {0} | orbit closed in `X^ss`, stabiliser Δ, quotient a point, bundle under `G_m`; θ=0: orbit not closed, {0} has stabiliser G, so `X^fs_0=∅` | holds; Check 3 shows why the closed-orbit condition is needed; none |
| §7.4 localisation step of the route | f semi-invariant of degree m>0 | degree-zero part of `R_θ[1/f]` is `{h/f^j : h of weight χ^(mj)} = O(D_X(f))^G` | correct; none |
| §10.6 `(H̃_λ,H̃_λ)_S=N_λ(1)` | λ=(1); p₂ | `(p₁,p₁)_S=−(q−1)(t−1)=(1−t)(q−1)=N_(1)(1)`; `(p₂,p₂)_S=2·S(q²,t²)` | agrees with M18 p.2 (M18 line 58); none |
| §10.6 HLV kernel and its T-coefficient | g=0, g general; passage to §10.1 | `S·N_(1)(u)^g/N_(1)(1)`, with one denominator: `∏(1−u_i t)(q−u_i⁻¹)`, 1 at g=0; `q_M=z, t_M=q, u_i=α_i⁻¹`: `∏(1−q/α_i)(z−α_i)` = `H_{g,1}` of §10.1 | holds; N04 on the notation |
| §10.6 integrality of `H^g` | n=0 case of M18 Theorem 7.1 and Corollary 7.2 | source: admissible over `ℚ[q,t,u_i^(±1)][[T]]`, coefficients in `ℤ[q,t,u_i^(±1)]`; factors `q^a−t^(l+1)`, `q^(a+1)−t^l` are units of ℤ((q))[[t]] | agrees (M18 lines 1358–1453); none |
| §10.6 regular sequences and `f_λ` | `f₁=x`, `f₂=t(x+y−1)`; λ=(1), n=1, 2; exponent `t^(n−i)` as wrong variant | `f₂(1,x)=tx=f₁(tx)`; at (2,3,5): 15 against 10; `f₁(q)=q`, `f₂(qt⁻¹,1)=q`; wrong variant `qt²` | agrees with M20 (arXiv v1) Definition 5.1, `z_i(μ)=q^(μ_i)t^(i−l(μ))`; none |
| §10.6 deformation theorem | hypotheses against M20 (arXiv v1) Lemma 5.1 | R a λ-ring containing `ℚ(t)[q^(±1)]`, `R⊂R*`, `c_∅=1`, `(q−1)Log Ω` in R; conclusion: higher u-coefficients in (q−1)R | agrees; none |
| MacdonaldParkingFunctions contract (`H̃_(1)=p₁`, ∇ signed) | μ=(1) | `J_(1)=(1−t)p₁`; `t⁰·(1−t⁻¹)p₁/(1−t⁻¹)=p₁`; `∇_0` eigenvalue 1, M18 (15) gives −1 | agrees with that roadmap's Conventions and M18 (15); none |
| §10.4 (seeded target; untouched, now resting on §10.6 through §10.3) | M20 (arXiv v1) Theorems 1.1 and 5.2 | Theorem 5.2 stated for g≥0 and derived from Lemma 5.1; Theorem 1.1 a corollary of it and of S16 | chain §10.6 → §10.3 → §10.4 consistent; none |
| Description: "113", "README files (51) and seven Lean files" | recount against `main` | 95 citations + 18 consumer statements = 113 (16 listed + the two of this roadmap "counted below"); 51 `README.md`, 7 `Suggested.lean` | agree; none |

The rows for untouched statements stand as in the previous review, of `90aa369`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.4 | LanglandsParameterStacks §2.2 | yes, on `main` | yes | connected reductive G over a field on any affine scheme of finite type: finite generation, closed images, separation, unique closed orbit per geometric fibre, `D_X(f)//G ≅ D_{X//G}(f)` |
| §7.4 | ArithmeticGaloisRepresentations §1.11 | yes | yes | its unit *Reductive quotients over fields and DVRs*: `X//G=Spec O(X)^G`, invariants commute with flat base change (stated for integral X; the contract paragraph derives the general case from the equaliser description) |
| §7.4 | SchemeAndStackFoundations §§0.3, 1.15, 1.17, 1.21 | yes | yes | Proj and relative Proj; torsors; categorical and geometric quotients; quotient stacks |
| §7.3 | AlgebraicModuliForArithmeticGeometry §§1.3, 4.19; §7.4 | yes | yes | §4.19 affine stabilizer quotients; the contract clause is replaced by §7.4 |
| §10.6 | RepresentationTheory/SchurWeyl §7.5 | yes | yes | stable ring `Λ_R`, Hall form, rational power-sum presentation |
| §10.6 | MacdonaldParkingFunctions, Conventions | yes, on `main` | yes | `Htilde_μ=t^n(μ) J_μ[X/(1−t⁻¹);q,t⁻¹]` over ℚ(q,t) on the SchurWeyl §7.5 ring; unsigned `nabla_0` |
| §10.6 | SchemeKTheoryOperations §§6.2.1–6.2.2 | yes | yes | pre-λ and special λ-rings, line elements, Adams operations with `ψⁿ(l)=lⁿ` |
| §§10.1–10.3, 10.6 | HabiroNahmSeries §§5.1, 5.8; QSeriesPartitionsAndMockModularForms §3.5 | yes | yes | unchanged citations, as in the previous review |
| supplier contracts (§9.1) | EtaleCohomologyFoundations §0.11 | yes | yes | reworded to "the curve duality … gives"; the section states the duality |

- Changed passages: 102 lines since `90aa369`, all in `README.md`: the Summary and reading guide, the new §§7.4 and 10.6, the *Needs:* lines of §§7.3 and 10.1–10.3, the route of §10.3, the Layer 7 and 10 dependencies, two Scope and ownership items, the supplier contracts (three new subsections, two contracts removed) and three references. `Suggested.lean` is unchanged.
- Source locators checked in the text: 9 (M18 equations (1)–(3) pp.1–2, the norm formula p.2, (15) p.23, (21) p.29, Theorem 7.1 p.30, Corollary 7.2 p.31; ACK07 §4.3 p.16, Theorem 4.8 pp.20–21, proof of Proposition 6.7 p.37) and, in the arXiv version, M20 Definition 5.1, Lemma 5.1 and Theorem 5.2. Of the seeded sample only §10.4 depends on a changed passage; the other 14 targets lie in none.
- Supplier sections opened at this head: 11 (the rows above); none of those folders is changed by this pull request, and all are on `main`.
- Duplication by object: no other roadmap on `main` states a character quotient `Proj` of semi-invariants, the S-twisted pairing, the HLV kernel or Mellit's deformation lemma; AlgebraicModuliForArithmeticGeometry states no quotient by a reductive group, and it precedes ArithmeticGaloisRepresentations and LanglandsParameterStacks in the merge order, as §7.4 and Scope and ownership say. Record: no layer or item removed or retitled against the merge base; 5 headings added.
- Title and description: read at this head. The paragraph on this roadmap names §§7.4 and 10.6, the two contracts they close and the three new suppliers; each agrees with the head.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 36 roadmaps, 167 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. None of the three new suppliers cites this roadmap.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the two `sorry` warnings (lines 83, 93); the file is unchanged since `90aa369`, so the elaborated types stand as compared before.
- Changes outside the folder: all 58 files the pull request changes against `main` are a `README.md` or `Suggested.lean` of one of its own 51 roadmap folders.

Overlap check: read TopologicalMirrorSymmetryForHitchinSystems, SymmetricFunctions and GlobalShtukasAndFunctionFieldLanglands as in the previous reviews, and MacdonaldParkingFunctions for the new §10.6: it owns the modified Macdonald basis and `nabla_0`, which §10.6 cites and does not restate; nothing shared. One other open pull request changes this folder (a marking of core roadmaps) and merges cleanly with this one. Two-adder note: the ids that this pull request and other open pull requests both add (AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, SmoothRepresentationsOfLocalGroups §SR.5.4) are not cited by this roadmap; the second to merge renumbers its addition and its citations.

Source independence: changed passages only; 5 passages compared with 3 sources (the definitions and the route of §10.6 with M18 pp.1–2 and 30–31, its deformation statement with M20 Definition 5.1 and Lemma 5.1 in the arXiv version, the definitions and the principal-bundle clause of §7.4 with ACK07 §4.3 and p.37), none shared beyond the formulas; largest share S16, as in the previous reviews; the diff adds, removes or reorders no layer, so the contents were not compared again.

Research link: Layers 4–6 prove Schiffmann's theorem (S16, 2016) that counts of absolutely indecomposable bundles on curves over finite fields are specializations of universal elements; Layers 7–8 give the Mozgovoy–Schiffmann Higgs count (MS14, 2014), Layer 10 Mellit's integrality and degree independence (M18, 2018; M20, 2020). Rests on the README summary and S16 §§1, 6.

## Not verifiable

- KING94, Proposition 2.5, and MFK94, Proposition 0.9 (both cited in §7.4): settled as cited by locator only; the texts were not read. The Hilbert–Mumford clause was checked on the example of the Checks and against the orbit-closure argument of the route, not against King's wording.
- M20: the published page numbers (pp.315–319) were not read; Definition 5.1, Lemma 5.1 and Theorem 5.2 were read in arXiv:1707.04214v1, whose numbering the README's locators match.
- FH58, SPR66, HES81: cited by locator only; no changed passage depends on their text.
- The description's counts for the other folders ("85 new units in 26 supplier roadmaps", "27 consumer roadmaps", "84 … and 11") were not recounted; the part of the description after its paragraph opening "In CountingBundlesAndHallAlgebrasOfCurves, the pinned Tau Ceti defines the degree" was not available to this review.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- none

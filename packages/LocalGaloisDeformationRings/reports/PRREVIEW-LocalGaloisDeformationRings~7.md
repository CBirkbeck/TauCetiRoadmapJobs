# Review of LocalGaloisDeformationRings (pull request #4867 at ad68709)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 148 changed lines since `a0d9a08`. The folder's text is the same as at the head the previous review read, so its three small corrections and one format note stand unrepaired; none of them blocks. I recomputed the six new units (F.0.3, 1.25, 2.31, 2.33, 2.34, 4.16) statement by statement, resolved their supplier citations on `main` and their consumers at this head, and reread Calegari–Geraghty and Caraiani–Newton at the cited places. There are no findings: accepted, with four small corrections (one on the description, one on untouched text) and one format note. Kisin's flat-deformation paper, which 4.16 cites, could not be read; that is noted for the human reviewers.

## C01 — The Sources line of 2.33 says Calegari–Geraghty treat only a semisimple Frobenius; they do not

In 2.33, line 2302, the qualifier "for semisimple `ρ̄(φ)`" tells a reader that the case the unit is written for has no source. CG18 §8.5.1 (arXiv v2 p. 82; CG18 lines 3749–3757) assumes only `r̄|G_v ≅ s̄_v ⊕ ψ̄_v` with `ψ̄_v` a one-dimensional generalized eigenspace of Frobenius, puts no condition on `s̄_v`, and states `dim L_v − h⁰ = 1` at that generality. Dropping the qualifier makes the line accurate; the unit's own proof stays as it is.

## C02 — In 1.25, "No residual oddness hypothesis enters" contradicts the unit's hypothesis in the supplier's vocabulary

1.25 takes `𝒢_n` from ArithmeticGaloisRepresentations §7.4, which on `main` calls a `𝒢_n`-valued `r` odd exactly when `ν(r(c_v)) = −1`. 1.25 assumes this of `r̄` (line 1666) and of every lift, and its third Check shows that the value `−1` cannot be replaced by `+1` at `p=2`. The sentence on line 1668 therefore reads as the opposite of what the unit assumes. Would "Beyond `ν(r̄(c_v))=−1`, which is oddness in the sense of ArithmeticGaloisRepresentations §7.4, no hypothesis on `S̄` enters" say what is meant?

## C03 — The description says the contract `defect-one-presentations` was moved to this roadmap; at this head it is still declared on GlobalGaloisDeformations

The description, under "Gaps that stay declared", says of GL2ModularityLiftingPartII's second contract: "the contract is moved from GlobalGaloisDeformations to LocalGaloisDeformationRings, beside the contracts for those local conditions". At this head `TauCetiRoadmap/GL2ModularityLiftingPartII/README.md` states it under "From TauCetiRoadmap.GlobalGaloisDeformations" as "What GlobalGaloisDeformations must provide (gap:defect-one-presentations)" (line 1330), and the three contracts under "From TauCetiRoadmap.LocalGaloisDeformationRings" are `scalar-variable-determinant`, `rational-minimal-conditions` and `bianchi-local-types`. A reader of the description would believe this roadmap owes the defect values `Σ δ_v`. The sentence would be right as: "what remains, the defect values of the local problems used, stays declared on GlobalGaloisDeformations, whose §5.14 says that they are properties of the chosen local problems". The description's other statements about this folder (the six units, the skipped number 2.32, 148 added lines and no Lean change, §2.34 and §F.0.3 as partial closures, the remark on §4.15) agree with the head; I did not recount its totals over the other thirty folders.

## C04 — Untouched text: 4.15 (README line 2791) claims a nonordinary component that does not exist when `e(K/ℚ_p)=p−1`

"For trivial residual data and local residue field `≠𝔽_p`, the nonzero ring has exactly ordinary and nonordinary components" fails for `K` the unramified quadratic extension of `ℚ_p(ζ_p)`: there `e=p−1`, the ring is nonzero (`1⊕ε⁻¹` is a point), and every lift is ordinary. An order-`p` finite flat group scheme `G_{a,b}` over `𝒪_K` with trivial generic character has `a` a `(p−1)`-st power, so `v(a)∈{0,p−1}` and it is étale or multiplicative; a connected `p`-divisible group of height two and dimension one with connected dual has no such subgroup in its `p`-torsion, while the closure of a rational line in a trivial `G[p]` is one. 4.14 already says that `e=p−1` gives one ordinary component. The new 4.16 uses only "at most one nonordinary component", which this does not contradict, and the description flags the point itself. A separate pull request could write "one ordinary component and at most one nonordinary component". The cited source has the same overstatement (Source issues).

## N01 — F.0.3 carries no locator

Calegari–Geraghty, Lemma 8.2(4) and its proof (arXiv v2 p. 82), take the statement for completed products from Barnet-Lamb–Geraghty–Harris–Taylor, Lemma 3.3; a Sources line could name it.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| F.0.3, unique generalisation (line 184) | `B_1=B_2=𝒪[[x,y]]/(xy)`; `m=1` | four minimal primes; `(ϖ,x,x′)⊉(x,y′)`; proof: `T/Q` is a quotient of `⊗̂(B_i/𝔮_i)`, so `Σd_i≤Σdim B_i/𝔮_i≤Σd_i` | Pass |
| F.0.3, Checks 2 and 3 | `𝒪[α]`, `α²=p`, `p` odd; `𝒪[[x,y]]/(x(x−ϖ))` with `𝒪[[z]]` | `(y−α)≠(y+α)`, special fibre `k[x,y]/(x²,y²)` has one prime; `(ϖ,x)⊇(x),(x−ϖ)` | Pass: each drops one hypothesis |
| F.0.3, remark on 2.15 | 2.15 as on `main` | distinct characters: a domain of dimension `d²+1`; trivial: all components that dimension, unique generalisation; passes to flat closures | Pass |
| 1.25, representing ring | `n=1,2`; `p=2` | `((S,m)j)²=(mSS^{−T},m²)`, `ν=−m`; so `m=1`, `S=Sᵀ`; dimension `n(n+1)/2` = 1, 3 | Pass |
| 1.25, Checks 2–4 | odd `p`, `p=2`; multiplier `+1`, `S̄=1_n` | `X=−S̄XᵀS̄⁻¹` iff `XS̄` antisymmetric: `n(n−1)/2`; `S=−Sᵀ` gives `2s_ii=0`; gradient of `a²+bc−1` at `(1,0,0)` is `(2,0,0)` | Pass |
| 1.25, oddness sentence | ArithmeticGaloisRepresentations §7.4 on `main` | supplier: odd iff `ν(r(c_v))=−1`; unit assumes `ν(r̄(c_v))=−1` | Wording, C02 |
| 2.31, every lift unramified | `p=3,q=2`: `diag(2,1)`; `X²+X+2` over `𝔽₃` | `Σ=1+εE₁₂`: `ΦΣΦ⁻¹=1+2εE₁₂=Σ²`; no root in `𝔽₃`, `α⁴=−1`, ratios of order 1, 4; `q` of order 2 | Pass |
| 2.31, `H⁰(ad ρ̄(1))=0`; `d=1` | Frobenius on `ad ρ̄(1)` | eigenvalues `qα_iα_j⁻¹`; equal to 1 iff `α_j=qα_i`; `ℤ_p/(q−1)=0` iff `q≢1 mod p` | Pass |
| 2.33, projector and condition | `d=3,p=5,q=11`, `diag(2)⊕J₂(1)` | `e(1−e)=0` from Cayley–Hamilton; `ζ₅^{−22}=ζ₅^{−2}`, `det ρ(σ)=ζ⁻²ζζ=1`, `θη²=1` | Pass |
| 2.33, items 3–5 | same `ρ̄`; first-order lifts; `q≢1` | `c(g)=aē+b(1−ē)`, `a+(d−1)b=0`; centraliser dimension 3, `h⁰(ad⁰)=2`, `dim L=3`, `X₀=diag(2,−1,−1)` | Pass |
| 2.33, Sources qualifier | CG18 lines 3749–3757 | source: `s̄_v` arbitrary, `ψ̄_v` a one-dimensional generalized eigenspace | Wording, C01 |
| 2.34, invariant summand, `χ̄≠1` | `ρ̄|I≅1⊕χ̄` | `k(χ̄)^P=0` and `H¹(P,−)=0`; invariants `ann(s₁−1)v₁`, free iff `s₁=1`; `s₁s₂=1` gives `ρ(σ)=1` | Pass |
| 2.34, unipotent case, Check 1 | `q≡1`, `ρ(σ)=[[1,1],[0,ζ_p]]` | `(ρ(σ)−1)²=[[0,ζ−1],[0,(ζ−1)²]]≠0`; kernel `𝒪e₁`; `det=ζ_p`; with `det=1`, `(ρ(σ)−1)²=0` | Pass |
| 2.34 against CG18 Definition 3.1 | CG18 lines 476–483 | (1) Teichmüller determinant, (3) `ρ(I_x)≅ρ̄(I_x)` at vexing primes, (4) rank-one summand of invariants | Pass |
| 4.16 (1)–(2) | `K=ℚ_p(ζ_p)`; its unramified quadratic extension | layer assumes `p>2`; ordinary fibre `ℙ¹` connected; `e=p−1`: `v(a)∈{0,p−1}`, no nonordinary lift, "at most one" holds; `R^∨≅R^{ε⁻¹}[[T]]` | Pass; 4.15 wording, C04 |
| Consumer paragraph; contract for DeformationAndDerivedPatchingAlgebra §6.8 | consumer sections at this head; §6.8 on `main` | each named section cites the unit; §6.8: nonzero support dimensions add over `k` | Pass |
| Headlines (unchanged) | elaboration of the unchanged file | three `sorry` warnings (lines 64, 103, 124), nothing else | Pass |

- **Previous review.** It accepted the same folder text with no finding. Its remarks: 2.33 Sources qualifier, not repaired (C01); 1.25 oddness sentence, not repaired (C02); untouched 4.15, not repaired and not asked of this pull request (C04); F.0.3 locator, not added (N01).
- **The record.** 148 insertions, 0 deletions; no layer, item or id removed or retitled; `Suggested.lean` unchanged since the merge base.
- **Source locators read (3 places, 2 sources).** CG18 §8.5.1 and Lemma 8.2 (CG18 lines 3720–3757, arXiv v2 pp. 81–82); CG18 Definition 3.1 (lines 476–483); CN23 Lemmas 5.3.3–5.3.4 (CN23 lines 3991–4018, arXiv v3 pp. 76–77).
- **Library declarations opened at the pins (2).** `TauCeti.IsAdicComplete.henselianLocalRing` (TauCeti/RingTheory/Henselian/Basic.lean); `HenselianLocalRing` (Mathlib/RingTheory/Henselian.lean).
- **Cross-roadmap citations resolved.** On `main`: ArithmeticGaloisRepresentations §7.4 (`CHTGroup`, `j(g,μ)j⁻¹=(μg^{−T},μ)`, `ν(j)=−1`, the Checks for `n=1` and `Γ=ℤ/2`); DeformationAndDerivedPatchingAlgebra §6.8; SchemeAndStackFoundations §§0.16, 0.21; ClassFieldTheory Layer 7. At this head: AbelianSurfacesModularity §§4.5, 6.6; AutomorphyLiftingBeyondTaylorWiles §§1.4, 1.6, 2.2; GL2ModularityLiftingPartII supplier contract; PotentialAutomorphyInfrastructurePartII §§1.4, 4.4, 5.3 and its contract.
- **Automatic checks.** All passed. Dependency check output: `depcheck: 36 roadmaps, 167 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file outside the pull request's own roadmap folders is changed.
- **Seeded sample.** Of the fifteen sampled targets only 2.31 lies in changed text (no locator; proof recomputed above); 2.6, which three new units cite, was read and its abelianisation `ℤ_p/(q−1)×ℤ̂` recomputed. The others are untouched and unaffected.
- **Headline theorems.** `oddRealRing_geometry`, `completedNode_isDomain_flat`, `det_ordinary_iff_ordered_triangularization`, unchanged; no new unit is a headline and no declaration was added, so the one-tactic probe and the signature comparison were not repeated.

Overlap check: read PotentialAutomorphyInfrastructurePartII, GlobalGaloisDeformations, CompletedCohomologyAndLocalGlobalCompatibility, GL2ModularityLifting, PotentialModularityAndCompatibleSystems; nothing shared. None states any of the six new units; DeformationAndDerivedPatchingAlgebra §§4.6 and 6.8 give dimensions and components of products, not the unique-generalisation statement of F.0.3. No open pull request drops an id cited here, and none of the open roadmap pull requests whose files were available covers this subject. The nine other open pull requests that change this README merge cleanly with it or conflict only in other roadmaps' READMEs.

Source independence: changed passages only; 7 passages compared with 2 sources (CG18 Definition 3.1 (1), (3), (4), the local problem and tangent sentence of §8.5.1 and Lemma 8.2(4); CN23 Lemma 5.3.4), none shared beyond forced phrases; the proofs of 1.25, 2.31 and F.0.3 have no source text to compare. KisinFlat could not be read. Largest share KW209, 33 of 371 locators; no layer added, removed or reordered, so contents were not compared.

Research link: 2.33 and 2.34 are the Taylor–Wiles and minimal local conditions of Calegari–Geraghty 2018 (§8.5.1, Definition 3.1), used for modularity lifting beyond Taylor–Wiles; 4.16 is the component statement of Kisin 2009 and Caraiani–Newton 2023 (Lemma 5.3.4). Rests on the README's Sources lines and on CG18 and CN23 as read.

## Not verifiable

- KisinFlat, Proposition (2.5.15) and Corollary (2.5.16), cited by 4.16: the linked author copy is a DVI file, and the publisher's page is not an open copy; the locators repeat those of 4.13 and 4.14.
- CG18, "published pp. 310–311" for Definition 3.1 (2.34): only arXiv v2 (p. 11) was read.

## Source issues

- **Error** in CN23 at Lemma 5.3.4, arXiv v3 p. 77: the source says that for trivial residual restriction, residue field other than `𝔽_p` and a nonzero ring, there are exactly two components, one ordinary and one non-ordinary; it should be one ordinary and at most one non-ordinary, since every lift is ordinary when the ramification index is `p−1`; affects a stated result.

## For the human reviewers

- **Not tested.** KisinFlat (two locators in the new 4.16) could not be read: the README links the author's DVI file. The wording of 4.16 was compared with CN23 Lemma 5.3.4 alone.

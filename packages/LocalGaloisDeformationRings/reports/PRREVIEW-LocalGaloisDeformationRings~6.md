# Review of LocalGaloisDeformationRings (pull request #4867 at bc16063)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 148 changed lines since `a0d9a08`. I checked the six new units (F.0.3, 1.25, 2.31, 2.33, 2.34, 4.16), the new consumer paragraph and the DeformationAndDerivedPatchingAlgebra §6.8 contract one statement at a time, with computed instances. I checked them against their suppliers on `main` and their consumers at this head, and read the cited passages of Calegari–Geraghty and Caraiani–Newton. There are no findings. The verdict is accepted, with three small corrections (one on untouched text, 4.15, which the description itself flags) and one format note. Kisin's flat-deformation paper, which 4.16 cites, could not be read; this is noted for the human reviewers.

## C01 — The Sources line of 2.33 says Calegari–Geraghty require a semisimple Frobenius, and they do not

In 2.33, line 2302, the qualifier "for semisimple `ρ̄(φ)`" in the Sources line tells a reader that the case this unit exists for (a complement that is not semisimple) has no source. CG18 §8.5.1 (arXiv v2 p. 82) assumes only `r̄|G_v ≅ s̄_v ⊕ ψ̄_v` with `ψ̄_v` a one-dimensional generalized eigenspace of Frobenius. It puts no condition on `s̄_v`, and it states `dim L_v − h⁰ = 1` in that generality. Dropping the qualifier would make the line accurate; the unit's own proof stays as it is.

## C02 — In 1.25, "No residual oddness hypothesis enters" contradicts the unit's own hypothesis in the cited supplier's vocabulary

1.25 cites ArithmeticGaloisRepresentations §7.4 on `main` for `𝒢_n`. That section calls a `𝒢_n`-valued `r` odd exactly when `ν(r(c_v))=−1`. 1.25 assumes this of `r̄` (line 1666) and imposes it on every lift, and its third Check shows it cannot be dropped at `p=2`. So the sentence on line 1668 tells the reader the opposite of what the unit assumes. Would the following say what is meant: "Beyond `ν(r̄(c_v))=−1`, which is oddness in the sense of ArithmeticGaloisRepresentations §7.4, no hypothesis on `S̄` enters"?

## C03 — Untouched text: 4.15 (line 2791) claims a nonordinary component that does not exist when `e(K/ℚ_p)=p−1`

The claim that for trivial residual data and residue field `≠𝔽_p` "the nonzero ring has exactly ordinary and nonordinary components" fails for `K` the unramified quadratic extension of `ℚ_p(ζ_p)`.

- With `v(p)=e=p−1`, an order-`p` group scheme `G_{a,b}` over `𝒪_K` has trivial generic character exactly when `a` is a `(p−1)`-st power. Then `v(a)∈{0,p−1}`, so the group scheme is étale or multiplicative.
- Take a `p`-divisible group of height two and dimension one with trivial `G[p]`. If `G[p]` were connected, it would be multiplicative, which forces `dim G=2`.
- So `G⁰` has height one and every lift is ordinary. 4.14 already says this at `e=p−1`.

The pull request's description makes the same point, and the new 4.16 relies only on "at most one nonordinary component". A separate pull request could replace the clause by "has one ordinary component and at most one nonordinary component". The cited CN23 Lemma 5.3.4 makes the same overstatement (see Source issues).

## N01 — F.0.3 carries no locator

Calegari–Geraghty, Lemma 8.2(4) and its proof (arXiv v2 p. 82), take the same statement about completed products from Barnet-Lamb–Geraghty–Harris–Taylor, Lemma 3.3. A Sources line could cite that lemma.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| F.0.3, unique generalisation in completed products (line 184) | `B_1=B_2=𝒪[[x,y]]/(xy)`; `m=1` | four minimal primes; `(ϖ,x,x′)` omits `(x,y′)` since `y′∉`; proof gives `Σd_i ≤ Σdim B_i/𝔮_i ≤ Σd_i` | Pass |
| F.0.3, Checks 2–3 | `𝒪[α]`, `α²=p`; `𝒪[[x,y]]/(x(x−ϖ))` with `𝒪[[z]]` | `(y∓α)` both lie in the single special prime; `ϖ∤x, x−ϖ`, so flat; `(ϖ,x)` contains `(x)` and `(x−ϖ)` | Pass: each drops exactly one hypothesis |
| 1.25, representing ring | `n=1,2`; `p=2` | `((S,m)j)²=(mSS^{−T},m²)` and `ν=−m` give `m=1`, `S=Sᵀ`; dimensions `1` and `3 = n(n+1)/2` | Pass |
| 1.25, Checks 2–3 | odd `p` and `p=2`; multiplier `+1` with `S̄=1_n` | invariants have dimension `n(n−1)/2` and `n(n+1)/2`; `S=−Sᵀ` gives `2s_ii=0`, so `2=0` in the ring | Pass |
| 2.31, every lift unramified | `p=3`, `q=2`, `diag(2,1)`; `X²+X+2` over `𝔽₃` | ramified lift `Σ=1+εE₁₂` with `Σ²=ΦΣΦ⁻¹`; `α⁴=−1`; ratios have orders 1 and 4, `q` has order 2 | Pass |
| 2.31, equivalence with `H⁰(ad ρ̄(1))=0`; case `d=1` | Frobenius acts by `q·Ad ρ̄(φ)` | invariants exist iff `q⁻¹` is an eigenvalue; ratios are closed under inversion; `ℤ_p/(q−1)=0` iff `q≢1` | Pass |
| 2.33, projector and two-scalar condition | `d=3`, `p=5`, `q=11`, `diag(2)⊕J₂(1)` | `e=(ρ(φ)−1)²=diag(1,0,0)`; `ζ^{−22}=ζ^{−2}`, `det ρ(σ)=1`, `θη²=1` | Pass |
| 2.33, items 3–5 | same `ρ̄`; `q≢1` | `h⁰(ad⁰)=2`, `dim L=3`, `X₀=diag(2,−1,−1)`; `η=θ^{−1/(d−1)}` gives the same augmentation; `θ^{q−1}=1` in a pro-`p` group forces `θ=1` | Pass |
| 2.34, invariant summand when `χ̄≠1` | `ρ̄|I = 1⊕χ̄` | `H¹(P,k(χ̄))=0` and `k(χ̄)^P=0`; invariants are `ann(s₁−1)v`, free iff `s₁=1`, which forces `s₂=1` | Pass |
| 2.34, unipotent case and first Check | `q≡1`, `ρ(σ)=[[1,1],[0,ζ_p]]` | `(ρ(σ)−1)²=[[0,ζ−1],[0,(ζ−1)²]]≠0`; invariants `𝒪e₁`; `det=ζ_p≠1`; with `det 1`, `(ρ(σ)−1)²=0` | Pass |
| 4.16 (1)–(2) | `K=ℚ_p(ζ_p)`; `K=ℚ_{p²}(ζ_p)` | at `e=p−1`, `v(a)∈{0,p−1}`, so all lifts are ordinary and "at most one" holds; `R≅R^{ε⁻¹}[[T]]` with minimal primes `𝔭[[T]]` | Pass; 4.15 wording, see C03 |
| Consumer paragraph; DeformationAndDerivedPatchingAlgebra §6.8 bullet | 13 consumer places at this head; §6.8 on `main` | each consumer section cites the unit named; §6.8 states that nonzero support dimensions add | Pass |
| 1.25, oddness sentence | ArithmeticGaloisRepresentations §7.4 on `main` | odd iff `ν(r(c_v))=−1`; 1.25 assumes `ν(r̄(c_v))=−1` | Wording, see C02 |
| 2.33, Sources qualifier | CG18 arXiv v2 p. 82 | `s̄_v` arbitrary; only `ψ̄_v` is a one-dimensional generalized eigenspace | Wording, see C01 |
| Headlines (unchanged) | elaboration; `#check @name` for all nine declarations | three `sorry` warnings, nothing else; elaborated types match the README | Pass |

- **Previous review and the record.** The previous review (of `e41a82c`, a different pull request) accepted this folder and left no finding open. The change has 148 insertions and 0 deletions; no layer, item or id is removed or retitled. All in-README links of the new passages resolve to headings.
- **Source locators read.** CG18 §8.5.1 (CG18 lines 3698–3757, arXiv v2 pp. 81–82); CG18 Definition 3.1 (lines 476–483, arXiv v2 p. 11); CN23 Lemma 5.3.4 (lines 4011–4018, arXiv v3 p. 77). The KisinFlat locators could not be read.
- **Library declarations opened at the pins.** `TauCeti.IsAdicComplete.henselianLocalRing` (TauCeti/RingTheory/Henselian/Basic.lean); `HenselianLocalRing` (Mathlib/RingTheory/Henselian.lean).
- **Cross-roadmap citations resolved.**
  - On `main`: ArithmeticGaloisRepresentations §7.4 (`CHTGroup`, `ν(j)=−1`, the Checks for `n=1` and `Γ=ℤ/2`); DeformationAndDerivedPatchingAlgebra §6.8; SchemeAndStackFoundations §§0.16 and 0.21; ClassFieldTheory Layer 7.
  - At this head, the 13 consumer places: AbelianSurfacesModularity §§4.5, 6.6; AutomorphyLiftingBeyondTaylorWiles §§1.4, 1.6, 2.2; GL2ModularityLiftingPartII Conventions and §§3.5, 3.6, 7.1; PotentialAutomorphyInfrastructurePartII §§1.4, 4.4, 4.6, 5.3, 7.18.
- **Automatic checks.**
  - The worker's gate passed.
  - Dependency check output: `depcheck: 47 roadmaps, 187 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
  - Elaborating the unchanged `Suggested.lean` gives three `sorry` warnings (lines 64, 103, 124) and nothing else.
- **Headline theorems.** `oddRealRing_geometry` (1.14, 8.7), `completedNode_isDomain_flat` (8.4) and `det_ordinary_iff_ordered_triangularization` (7.4) are stated. No new unit is a headline, and no declaration was added or changed.
- **Seeded sample.** Of the fifteen sampled targets, only 2.31 lies in changed text; it carries no locator, and its proof was checked (rows above). The others lie in untouched text that the change does not affect.

Overlap check: read PotentialAutomorphyInfrastructurePartII, GlobalGaloisDeformations, CompletedCohomologyAndLocalGlobalCompatibility, GL2ModularityLifting and PotentialModularityAndCompatibleSystems; nothing shared. Each cites this roadmap for its local rings, and none states any of the six new units. DeformationAndDerivedPatchingAlgebra §§4.6 and 6.7 treat single rings and pairs, not the product statement of F.0.3. None of the 40 open roadmap pull requests with readable files covers this subject. No open pull request drops an id cited here. The eight other open pull requests that change this README do not conflict with it; two of them conflict with this pull request only in other roadmaps' READMEs.

Source independence: changed passages only. I compared 6 passages with 2 sources: CG18 Definition 3.1 (1), (3) and (4), the local problem and tangent sentence of CG18 §8.5.1, and CN23 Lemma 5.3.4. None is shared beyond forced phrases ("rank-one direct summand", "Teichmüller lift"). KisinFlat could not be read. By my count the largest share of locators is KW209, 33 of 341. The change adds, removes and reorders no layer, so the arrangement was not compared.

Research link: 2.33 and 2.34 are the Taylor–Wiles and minimal local conditions of Calegari–Geraghty 2018 (§8.5.1, Definition 3.1) for modularity lifting beyond Taylor–Wiles. 4.16 is the component count of Kisin 2009 and Caraiani–Newton 2023 (Lemma 5.3.4) used for potential diagonalizability. This rests on the README's Sources lines and on CG18 and CN23 as read.

## Not verifiable

- KisinFlat, (2.5.15) and (2.5.16), cited by 4.16: the author's page serves only a DVI file, which the sources service cannot read. The locators repeat those already given in 4.13 and 4.14.
- CG18, "published pp. 310–311" for Definition 3.1 (cited by 2.34): only arXiv v2 (p. 11) was read; the Inventiones page numbers were not checked.

Automatic checks set aside as false positives: one check makes sure a pull request changes nothing outside its own roadmap folder, so that no other roadmap is edited without review. Run by hand without the list of this pull request's folders, it counts the thirty other roadmap READMEs this pull request edits as outside changes. They are folders of this pull request, each with its own review, and the run that was given that list reported nothing.

## Source issues

- **Error** in CN23 at Lemma 5.3.4, arXiv v3 p. 77: the source says that for trivial `ρ̄|G_{F_v}`, residue field `≠𝔽_p` and a nonzero ring, `Spec R^{ε⁻¹,BT}` has exactly two components, one ordinary and one non-ordinary; it should allow the non-ordinary one to be absent, since every such lift is ordinary when `e(F_v/ℚ_p)=p−1`; affects a stated result.

## For the human reviewers

- **Not tested.** KisinFlat (15 locators in the README, two of them in the new 4.16) could not be read: the author's page serves only DVI. The wording of 4.16 was compared with CN23 Lemma 5.3.4 alone.

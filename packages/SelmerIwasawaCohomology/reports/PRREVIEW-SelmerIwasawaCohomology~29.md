# Review of SelmerIwasawaCohomology (pull request #7290 at 56452b5)

**Verdict:** needs changes

**Summary.** The previous dependency finding and all three small corrections are repaired. One new finding remains: the rewrite of §4.9 replaces its recorded exact sequence and differential with a supplier reference, losing the readable statement already on main. There are no small corrections or format notes; the automatic checks and Lean elaboration pass. Original-source verification remains incomplete for Bloch–Kato and Rubin.

## R01 (P1) — §4.9 must retain its recorded exact sequence and differential

The supplier correction leaves §4.9 without the explicit comparison that its existing record specifies. At the merge base `ead5979`, `TauCetiRoadmap/SelmerIwasawaCohomology/README.md`, §4.9 states, for crystalline `V` over finite `K/ℚ_p`,

```text
0 → H⁰(K,V) → D_cris(V) → D_cris(V) ⊕ D_dR(V)/Fil⁰ → H¹_f(K,V) → 0,
x ↦ ((1−φ)x, x mod Fil⁰).
```

It also specifies that `1−φ` is `ℚ_p`-linear and generally not `K₀`-linear. At this head, line 2453 replaces that statement with “For de Rham `V` use the finite-complex comparison of NoncommutativeAndEquivariantIwasawa §F.6.” The displayed sequence, its differential and its scalar convention no longer appear in this section. This is a loss of an existing statement, despite keeping the section heading.

Restore them under §4.9, with their hypotheses, and retain the citation of §F.6 as the supplied comparison. That keeps the corrected direction of supply without removing the roadmap's mathematical record; no new construction or reorganisation is needed.

## Previous findings

- R01 — repaired: §4.9, lines 2484 and 2504, now takes the dimension formula from NoncommutativeAndEquivariantIwasawa §F.6. PadicHodgeRegulators is no longer an input. The surrounding rewrite introduces this report's R01.
- C01 — repaired: Layer 4 Dependencies and the §F.6 supplier contract name the rational finite condition and dimension formula; the description names §F.6 and ClassFieldTheory §5.1.
- C02 — repaired: §3.5's Needs line now includes `TauCeti.inertiaTameCharacter` and `TauCeti.isProP_wildInertiaSubgroup`.
- C03 — repaired: Layer 2 drops the stale LocalFieldsRamification citation; Layer 3 and the Tau Ceti supplier summary name the inertia declarations actually used.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §4.9 rational kernel | `V=0`, including `K=W(𝔽̄_p)[1/p]` | `H¹(K,0)=0`; kernel of `0→0` is `0` | agrees with §F.6 | none |
| §4.9 lattice/discrete propagation | `K=ℚ₂`, `T=ℤ₂(1)` | Unit preimage: `ℤ/2 ⊕ ℤ₂`; rational unit line: `ℚ₂`; discrete image: `ℚ₂/ℤ₂` | torsion retained on lattice, killed rationally | none |
| §4.9 coefficient and restriction compatibility | Scalar `2`; unramified quadratic extension; rational unit class `x=1` | Scalar sends `1→2`; `cor(res(1))=2=[K′:K]·1` | preserves the finite subspaces | none |
| §4.9 exact sequence replaced by reference | `K=ℚ_p`, `V=ℚ_p` and `ℚ_p(1)` | Trivial: differential `0`, `(dim H⁰,dim H¹)=(1,1)`; twist: `x↦((1−p⁻¹)x,x)`, dimensions `(0,1)` | supplier retains both comparisons | R01 |
| §4.9 scalar convention removed | Unramified quadratic `K/ℚ_p`, trivial `V`, `σ(α)≠α` | `(1−σ)(α)=α−σ(α)≠0`; `α(1−σ)(1)=0` | `1−φ` is not `K₀`-linear | R01 |
| §4.9 finite-base dimension | Unramified quadratic `K/ℚ₂`, `V=ℚ₂(1)` | `dim D_cris=2`, `dim t_V=2`, differential rank `2`; cokernel dimension `4−2=2=2+0` | degree factor retained | none |
| §4.9 exact annihilators | `K=ℚ_p`, pair `ℚ_p`, `ℚ_p(1)` | Unramified character pairs `1` with uniformizer, `0` with units; its annihilator is the one-dimensional unit line | matches rational duality | none |
| §4.9 rank/count route through §F.6 | `K=ℚ₂`, `T=ℤ₂(1)`, `m=1,0` | Rank `1=1+0`; at `m=1`, order `4=2·2`; at `m=0`, order `1=1·1` | original count remains unchanged | none |
| §3.5 added tame/wild inputs | `K=ℚ₃`, `T=ℤ₂(1)`, unramified quadratic tower | `H¹(I,T)=ℤ₂`; singular corestriction is `×2`; `⋂ₙ2ⁿℤ₂=0`; uniformizer valuation `1` is excluded | supports universal unramifiedness | none |
| Supplier summary for §§2.14, 3.5, 3.15 | `K=ℚ₃`, tame element with quadratic character `−1`; wild element | Tame projection `−1`; wild projection `1`; arithmetic Frobenius maps to `1∈Ẑ` | pinned quotient and kernel conventions agree | none |

Rows for untouched statements stand as in the previous review of `adf6ae5`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.5 | ArithmeticGaloisDuality §R02.3.1 | yes | yes: maximal extension unramified outside `S` and quotient Galois group | main, lines 1411–1424 |
| §4.9 | NoncommutativeAndEquivariantIwasawa §F.6 | yes | yes: general-base kernel and de Rham comparison; finite-base dimension and exact annihilators | same pull request, lines 4054–4106; comparison already on main |
| §4.9 | ArithmeticGaloisDuality §R02.1.2 | yes | yes: inverse-limit comparison and continuous-cohomology long exact sequence | main, lines 164–206 and 243–260 |
| §4.9 | ArithmeticGaloisDuality §R02.1.3 | yes | yes: rationalisation and multiplication-by-`p^m` reduction sequence | main, lines 269–305 |
| §4.9 | ClassFieldTheory §5.1 | yes | yes: finite local cohomology for finite smooth coefficients, including residue-characteristic powers | main, lines 702–710 |

- Source locators: 1 read, Rodrigues Jacinto–Williams v2, Definition 13.19(2), printed p. 70; it supports the rational kernel and image on `W`, not the general-base comparison.
- Pinned library: 7 declarations opened in `TauCeti/NumberTheory/LocalField/`: `Unramified/Inertia/Basic.lean:122`; `Tame/Character.lean:415`, `:516`, `:552`, `:570`; `WildInertia/Basic.lean:501`; `Unramified/ZHat.lean:145`.
- Citations: 5 external section citations resolved above; internal propagation, saturation and unramified-condition inputs checked in §§2.5–2.7. No new supplier cycle found.
- Automatic checks: every worker check, including the targeted build, passed. Rerun dependency output: `depcheck: 55 roadmaps, 195 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Rerun section output: `sections: 0 finding(s) against ead597911165 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` succeeded with six `declaration uses sorry` warnings only. Suggested.lean is unchanged since `adf6ae5`; prior signature and one-tactic checks stand. The flagged finite-dimensional binder remains unnecessary for `complexHodgeGammaFactors` itself and present on its headline theorem.
- Record/fingerprints: only §§3.5 and 4.9 change numbered-unit bodies against main; 87 editorial classifications concern dependency summaries or citation-only changes, and §4.9 is strengthened. No id, layer or Lean declaration changes; the missing readable comparison is R01.
- Description: its third through fifth bullets accurately describe the new supplier, rank/count and inertia repairs. No changes outside the pull request's named folders and record; `core = true` is present.

Overlap check: read ArithmeticGaloisDuality, EulerSystemsAndKolyvaginSystems, IntegralIwasawaTheory, ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII (#4629), and NoncommutativeAndEquivariantIwasawa. For the changed objects, rational period comparisons belong to NoncommutativeAndEquivariantIwasawa §F.6; generic cohomological comparisons to ArithmeticGaloisDuality; lattice propagation and its rank/count remain here. The other scopes consume Selmer theory or own arithmetic systems and main-conjecture applications. No new competing owner arises from this diff; the previous assessment of #3403's pre-existing conflict stands.

Source independence: changed passages only; 2 propagation passages compared with 1 source, Rodrigues Jacinto–Williams Definition 13.19(2), with no copied prose found. Bloch–Kato carries the largest locator group in the changed sections (four named locators in §4.9), but its text was not retrieved. No layer was added, removed or reordered, so arrangement was not compared again.

Research link: §4.9 carries the finite local condition of Bloch–Kato (1990), whose Corollary 3.8.4 gives the dimension behind the new rank; the Selmer complexes and Iwasawa cohomology around it are those of Nekovář (2006), Rubin (*Euler Systems*) and Mazur–Rubin (2013). Rests on the README's references.

Scope: mainstream mathematics — the added rank and count are corollaries of Bloch–Kato, *L-functions and Tamagawa numbers of motives*, The Grothendieck Festschrift I, Progress in Mathematics, Birkhäuser (pp. 333–400; venue verified through Crossref). Number theory; no statement rests on the pull request author's own work; the lowest rung is continuous cohomology the suppliers already plan.

## Not verifiable

- Bloch–Kato, Proposition 3.8 and Corollary 3.8.4, printed pp. 354–356: no readable original obtained; the source service's arXiv search returned HTTP 429. Supplier statements and the finite-complex calculation were checked.
- Rubin's 1999 draft, Appendix B, Proposition 2.7(iii), Lemma 3.2 and Proposition 3.3: source retrieval failed (arXiv HTTP 429; publisher landing page yielded no classified readable text). The added pinned inertia inputs were checked directly.

## Source issues

- none

## For the human reviewers

- Bloch–Kato's original text was unavailable for the changed §4.9 passages. Their comparison with its prose and the general-base source hypotheses was not repeated; the supplier statements were read.

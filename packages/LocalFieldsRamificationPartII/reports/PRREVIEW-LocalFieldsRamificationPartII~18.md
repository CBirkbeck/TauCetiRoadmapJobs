# Review of LocalFieldsRamificationPartII (pull request #9181 at dbf164f)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 123 changed lines since `2f47a83`. It covers the supplier addition §5.7 *Graded rings of valuations*, with clauses (a)–(c), its route and four Checks, and the new `Suggested.lean` declaration. They were checked against this roadmap's §5.3 and against the section of this layer that #9170 adds, which §5.7 cites. They were also checked against ClassicalAdicEtaleCohomology §5.3, Teissier 2003 at both of its locators, the pinned Mathlib and Tau Ceti, and the three roadmaps that cite §5.7. Every statement of §5.7 and every Check held on the instances computed below, the citations of #9170's section are accurate, and the declaration elaborates and matches (b). The review is accepted with four small corrections and two format notes, none blocking. Two corrections matter most: Tau Ceti's `AddMonoidAlgebra.gaussNorm_mul` is the rank-one, weight-zero case of (b) and goes uncited, and the README's lists do not yet record §5.7. One question for the author asks which roadmap uses clause (c). Nothing is left for a human to decide.

## C01 — §5.7(b) does not cite Tau Ceti's `AddMonoidAlgebra.gaussNorm_mul`, which already proves its rank-one, weight-zero case

An implementer of (b) would not learn that the pinned Tau Ceti already has the unique-sums argument for monoid algebras. At the pin, `TauCeti/Algebra/MonoidAlgebra/GaussNorm.lean` defines `AddMonoidAlgebra.gaussNorm`, the largest value of `v` on the coefficients. It proves `AddMonoidAlgebra.gaussNorm_mul` for a nonarchimedean `AbsoluteValue R ℝ` with `[UniqueSums M]`, and `AddMonoidAlgebra.gaussNorm_isAbsoluteValue`. Its module text gives the route of (b) and the counterexample over `ℤ/2` of the third Check. That is (b) for a real-valued `v` of rank one on a domain and `γ = 0`.

The Krull-valued, weighted statement and the minimality are in neither library, so (b) stays a target. A sentence in (b), after the one on `Valuation.gauss` (line 1422), would say this, for instance: "for `γ = 0` and `v = −log|·|` with `|·|` a nonarchimedean absolute value, the multiplicativity is Tau Ceti's `AddMonoidAlgebra.gaussNorm_mul`". The name would also go on the Needs line (line 1472).

## C02 — The README's lists do not record §5.7: its consumers, its source and its library inputs

A reader of the bookkeeping cannot tell who uses §5.7 or where its citation of Teissier comes from.
- `## Downstream consumers` (line 1629) has no entry for ResolutionInPositiveCharacteristicPartII or DefectOfValuedFields. Both cite §5.7: ResolutionInPositiveCharacteristicPartII uses the graded-domain clause of (b) in its 2.2, and its 7.4 compares with that clause's minimality; DefectOfValuedFields §2.7 uses (a).
- `## References` (line 2014) has no entry for Teissier 2003, which §5.7 cites at lines 1397 and 1461.
- `### From Mathlib` does not list `AddMonoidAlgebra` or `UniqueSums`, and `### From Tau Ceti` does not list `Valuation.gauss` or `Valuation.le_gauss_iff`, all of which are on §5.7's Needs line. #9170 adds `Valuation.gauss` to the second list.
- The Layer 5 Dependencies (line 1500) name none of them.

A supplier addition may add each line: an entry for each consumer naming the clauses it uses, and the Teissier reference with §2.3 and Proposition 3.5, as ResolutionInPositiveCharacteristicPartII's reference list gives it.

## C03 — Two other open pull requests also add a §5.7 at the end of Layer 5

#8690 adds §5.7 *Overrings and convex subgroups* and #9170 adds §5.7 *The graded ring of a valuation and Gauss valuations*. The second to merge renumbers its addition and its citations. For this pull request those are the citations of §5.7 in DefectOfValuedFields and ResolutionInPositiveCharacteristicPartII. The description already says so.

## C04 — Untouched text: README, §2.1, §§3.4–3.5 and the supplier contracts (lines 593, 1035, 1039, 1067, 1939, 1943, 2008) keep three supplier gaps inherited from main

These are `gap:source-side-fpqc-descent` and `gap:source-side-etale-descent`, under "What SchemeAndStackFoundations must provide" (EGA IV 17.7.5(iv) and 17.7.7), and `gap:char-p-galois-h2-vanishing`, under "What ProfiniteCohomology must provide". Both suppliers are on main. In a separate pull request, the repair would state each as a new section at the end of SchemeAndStackFoundations Layer 1 and of ProfiniteCohomology Layer 9 and cite it, or state it in this roadmap. This does not block.

## N01 — In (b), `χ` and `γ` each name two objects

`χ` is both the basis `χ^m` of `A[M]` (line 1415) and the injective map `χ : M → Γ` of the graded-domain sentence (line 1428), in the same clause. `γ` is both a degree (`in_γ`, in the preamble and (a)) and the additive weight `γ : M → Γ` of (b). Renaming the map and the weight (for example `ψ` and `ω`) would avoid the clash.

## N02 — The declaration this change adds to `Suggested.lean`, `exists_gaussValuation_addMonoidAlgebra`, is not named in the README

(b) could name it, as clause (e) of #9170's section names its declaration.

## Questions for the author

- Which statement uses clause (c)? I found no section that cites it.
  - ResolutionInPositiveCharacteristicPartII uses the graded-domain clause of (b) (2.2, 7.4) and uses (a) through DefectOfValuedFields §2.7.
  - ResolutionInPositiveCharacteristicPartVII, at #9143's head, uses (a) and (b).
  - DefectOfValuedFields §2.7 uses (a).
  - ResolutionInPositiveCharacteristicPartII's line 31 says it uses "(a)–(c)", but its supplier-contract entry (line 814) names uses of (a) and (b) only.

  If a roadmap needs (c), would you name it among the downstream consumers? What stopped me: I can read only the roadmaps on main and the open heads, and searched both.

## Earlier findings

The earlier review read #9170's change to this folder, its §5.7 *The graded ring of a valuation and Gauss valuations*, not this pull request's change. This head does not contain that text.
- R01 (clause (e) restates `Valuation.gauss`): about #9170's text. At #9170's head (e) now reads "is Tau Ceti's `Valuation.gauss u r`", so it is repaired there. This head's (b) cites `Valuation.gauss` for `M = ℕ`.
- C01 (lists): about #9170's lists. The same kind of omission here is C02.
- C02 (two adders of §5.7): still holds; it is C03 here.
- C03 (account of #9181 in #9170's description): does not apply to this pull request.
- C04 (inherited gaps): not repaired, in untouched text; it is C04 here.
- N01, N02: about #9170's text. N02 is repaired there: (e) cites KKV16, definition (8) and Corollary 2.2.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| preamble: `gr_v A`, `in_γ`, `sym` | `ℤ`, 7-adic | `gr = 𝔽₇[τ]`; `in_1(7) = τ`, `in_2(7) = 0`, `in_0(7) = 0`; `in_2(1) = 0` here, undefined in #9170 | agrees where both define it | none |
| (a) `gr` via `A/supp v`; `in_γ(a) = in_γ(b)` ⟺ `v(a−b) > γ` | `k[x]`, trivial on `k[x]/(x)`; `k[t]` `t`-adic | `gr = k` both ways; `in_0(1) = in_0(1+t)` as `v(t) = 1 > 0`; `in_0(1) ≠ in_0(2)`, char ≠ 2 | holds | none |
| (a) linear independence of symbols ⟺ valuation independence | `k[s,t]`, weights `(1,1)`; `(s, t)`; `(s, s+t²)` | `v(s−t) = 1 = min`, symbols independent; `v(t²) = 2 > 1`, `sym(s+t²) = sym(s)` | holds both ways | none |
| (a) polynomial takes least monomial value | `k(s,t)` lex | `v(s+t) = min((1,0),(0,1)) = (0,1)` | holds | none |
| (a) field: degree 0 is `κ_v`, pieces are lines, independence ⟺ ℤ-independence | `k(t)` `t`-adic: `(t)`, `(t, t²)`, `(t, 1+t)` | independent; `sym(t)² = sym(t²)`; values `1, 0`, `sym(1+t) = 1 ∈ κ_v` | holds both ways | none |
| (b) `v_γ` multiplicative | `ℤ`, `v_2`, `M = ℕ`, `γ(1) = 1`, `f = g = 2 + X`; `M = ℤ/2` | `v_γ(f) = 1`; `f² = 4+4X+X²`: `min(2,3,2) = 2`; `ℤ/2`: `0 + 0 ≠ ∞` | holds; unique sums needed | none |
| (b) support | `ℤ`, `v` from trivial `𝔽_p`, `γ(1) = 1` | `v_γ` = `X`-order mod `p`; support `pℤ[X] = (supp v)[M]`; zero when `supp v = 0` | holds | none |
| (b) minimality | `k[X]`, `w` = `X`-order, `γ(1) = 1/2`; `w` trivial | `ord ≥ ord/2`; trivial `w(X) = 0 < 1/2` fails the hypothesis | holds | none |
| (b) bound `w(P(x)) ≥ v_γ(P)` | `ℚ_p`, `x = p`, `γ_1 = 1`, `P = X² + 1` | `w(p²+1) = 0 ≥ min(0, 2) = 0` | holds | none |
| (b) comparisons | `Valuation.gauss v r` at `r = γ(1)`; ClassicalAdicEtaleCohomology §5.3; #9170 (e) | same formula `sup v(a_i)·r^i`; radius 1 is `γ = 0`; weight `r = γ(1)` | hold | none |
| (b) rank-one case in Tau Ceti | `AddMonoidAlgebra.gaussNorm_mul`, `[UniqueSums M]`, `γ = 0` | (b) at `v = −log|·|`, `γ = 0` is that norm | special case | C01 |
| (b) graded domains | `k[s,t]` bigraded, `χ(a,b) = a + b√2`; `χ(a,b) = a + b` | `v(s+t) = 1`; `(s+t)²`: min `2`, least part `s²`; non-injective: `s + t` has two least parts | holds; injectivity needed | none |
| (c) ring maps | `k[t] → k(t)` `t`-adic; `k → k(s,t)` lex; #9170's second Check | `0 ≤ 0`, `trdeg_k` `1 = 1`; `2 ≤ 2`; `1 ≤ 2` | holds | none |
| (c) coarsenings | `k(s,t)` lex → `s`-adic; #9170's second Check → trivial; `k[s,t]` lex → `s`-order | `2 ≤ 2`; `1 ≤ 2`; `k[σ,τ]` vs `k[t][σ]`: `2 ≤ 2` | holds | none |
| (c) equality case | `k(t)` `t`-adic; `k(s,t)`, `v(s) = 1`, `v(t) = √2`; `k(t)` trivial; `Γ = ℚ` on `k(s,t)` | `Γ = ℤ`, `gr = k[τ^±1]`; `Γ = ℤ + ℤ√2`; `Γ = 0`, `κ = k(t)`; `1 < 2`, hypothesis fails | holds | none |
| Checks 1–4 | as stated | `k[τ]`, `k[τ^±1]`, `trdeg 1`; lex `ℤ`-independent, `sym(s)² = sym(s²)`; `(1+χ)(1−χ) = 0`; `v(t) = 1 > 0` | all true; Check 3 a negative control | none |
| `exists_gaussValuation_addMonoidAlgebra` | elaborated type; `simp`, `aesop`; `M = PUnit`; `A = 0` | type matches (b); both fail; `w = v`; no valuation of the zero ring (vacuous) | true, not padding | N02 |

- Source locators checked against the text: 2 (Teissier 2003, §2.3, pp. 11–12, and Proposition 3.5 with Lemmas 3.3–3.4, pp. 18–19, on the arXiv text). They support the definition of `gr` and initial forms, and the transcendence degree for a valuation ring of finite rational rank. ResolutionInPositiveCharacteristicPartII's references give both locators. No target of the seeded sample lies in the changed or affected passages, and no locator is flagged unverified.
- Library declarations opened at the pins: Tau Ceti `Polynomial.gaussValuation`, `Valuation.gauss`, `Valuation.le_gauss_iff` (`TauCeti/RingTheory/Polynomial/Gauss/Valuation/Basic.lean`) and `AddMonoidAlgebra.gaussNorm`, `AddMonoidAlgebra.gaussNorm_mul` (`TauCeti/Algebra/MonoidAlgebra/GaussNorm.lean`); Mathlib `AddMonoidAlgebra.coeff`, `UniqueSums` and `IsMulTorsionFree` (`Mathlib/Algebra/Group/Monoid.lean`, injectivity of powers). Neither library has a valuation on `AddMonoidAlgebra` with values in a general ordered group.
- Cross-roadmap citations resolved: #9170's section at its head (README line 1385) and ClassicalAdicEtaleCohomology §5.3 on main (its Gauss extension, line 3055). Consumer citations of §5.7: ResolutionInPositiveCharacteristicPartII lines 169, 197, 583 and 814; DefectOfValuedFields lines 629 and 644; ResolutionInPositiveCharacteristicPartVII at #9143's head, lines 1350 and 2062.
- Automatic checks: all passed at this head. My dependency check reported 157 roadmaps, 824 edges, 0 problems; my section check reported 0 findings against `2f47a83`.
- Elaboration: `Suggested.lean` elaborates with ten `sorry` warnings and nothing else.
- The diff adds 123 lines and changes no old line. It has no hidden characters, no HTML and no links, and nothing changes outside the folders the pull request names.
- Filed text: none found.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.7 | this layer, section *The graded ring of a valuation and Gauss valuations* | yes, at #9170's head (line 1385) | yes: (a) graded domain, symbols, `sym` multiplicative; (b) transfer, `trdeg` inequality; (c) `trdeg` formula; (d) field coarsenings; (e) weighted Gauss valuation | cited by title; #9170 precedes in the merge order, named in the description |
| 5.7 | ClassicalAdicEtaleCohomology §5.3 (comparison in (b)) | yes, on main | yes: radius-1 Gauss valuation on `K[T]` for a valuation ring of `K` | reached through (e) of the cited section |

Downstream use: ResolutionInPositiveCharacteristicPartII 2.2(a), a weight from an `M`-grading with injective `χ : M → ℝ`, 4 clauses:
- `A ⊆ K` graded, hence a domain → §5.7(b), graded domains;
- valuation by least `χ`-degree, extended to `K` → (b), "hence of `Frac A`";
- leading part multiplicative → (b);
- `W = −v` with `−χ` injective → that roadmap's log convention; minimality compared in its 7.4 → (b), last sentence.

Downstream use: DefectOfValuedFields §2.7(a), p-independence of symbols, 3 clauses:
- `gr_v K` and `sym` → #9170's section (a), restated additively in the preamble of §5.7;
- pieces are `κ`-lines → §5.7(a), third bullet;
- homogeneous elements lift to symbols → #9170's section (a).

Downstream use: ResolutionInPositiveCharacteristicPartVII 6.2(a) (#9143), the Gauss valuation on `K[ℝ × ℕ]` with weights `(r, m) ↦ −r`, 2 clauses:
- monoid with unique sums → `ℝ × ℕ` inside the ordered group `ℝ × ℤ`, (b);
- additive weight and `v = −log|·|` on an ultrametric `K` → (b).

Overlap check: read DefectOfValuedFields (main, the heads of #9143, #9165 and #9170, and this head), RamificationOfCompleteDiscretelyValuedFields, AdicCoefficientsAndComparisonsPartII, ValuationsOfOrderedFields (#8690, its §5.7 here) and AnalyticToricGeometryPartII (#6810, §1.1).
- The graded ring of a valuation and its symbols are owned by #9170's section of this layer, which §5.7 cites.
- The rank-one Gauss norm on monoid algebras is Tau Ceti's `AddMonoidAlgebra.gaussNorm` (C01). AnalyticToricGeometryPartII mentions it only in a route.
- Nothing else is shared.

Source independence: changed passages only. I compared 7 passages with 3 texts: Teissier 2003 §2.3, Remarks 2.1, Lemmas 3.3–3.4 and Proposition 3.5; KKV16 Lemma 2.1 and (9)–(10); and the module text of Tau Ceti's `AddMonoidAlgebra.gaussNorm`. They share nothing beyond the standard counterexample over `ℤ/2`. The largest share is temkin17, 53 of 126 source mentions. Contents were not compared: no layer was added, removed or reordered.

Research link: §5.7 is the graded algebra of a valuation and its transcendence degree (Teissier 2003, §2.3 and Proposition 3.5, after Spivakovsky and Piltant), the tool of Teissier's approach to local uniformization. The roadmap's tameness theorem is the input of Temkin's tame distillation (Temkin 2017, Theorem 2.6.6 and §3). This rests on the README and on Teissier 2003 and temkin17 as read.

Scope: mainstream mathematics — valuation theory. The headline tameness theorem is Temkin, Annals of Mathematics 186 (2017), 97–126, verified from the print's own header. §5.7 rests on Teissier, Fields Institute Communications (AMS, 2003), with the series named on the arXiv text's header. No cited author matches the pull request's author.

## Not verifiable

- A refereed locator for (b) and for the first two bullets of (c): the section derives them in its route and cites no source for them, and I opened none.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none

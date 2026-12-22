# Review of GaloisParametersForLAlgebraicRepresentations (pull request #7670 at c25122e)
**Verdict:** accepted

**Summary.** Accepted: the rewritten §5.2 (a Hodge–Tate cocharacter defined on the Galois side, the class equality `[μ_j] = [λ_σ]`, and the graded-space test as an equivalent criterion) and the retitled §7.4 are consistent with each other and with Buzzard–Gee §2.4 and Remark 3.2.3, and every computation of the four new worked examples was recomputed and agrees with its source. There is no finding, one small correction (the last example counts the unramified match as supplied by its source, without the Frobenius semisimplicity the first example asks for) and three format notes, none blocking. One fact about an unpublished source is left for the human reviewers.

## C01 — The last worked example omits the Frobenius semisimplicity that the first one requires

The first bullet of "Mixed parity and the rational determinant group" (README line 313) says that [DLP, Theorem 3.5 and Proposition 3.6] give "the unramified match", and the closing sentence (line 317) names only the p-adic and real checks as "the additional input to §6.1". A reader concludes that the condition of §3.2 is settled for this example. It is settled only up to semisimplification: §3.2 asks that `ρ_v(Φ)` itself be conjugate to `(ι(t), Φ)` and says not to pass to a semisimplification, and the first example (line 267) says rightly that this needs semisimplicity of Frobenius at all but finitely many good primes. The proof of [DLP, Theorem 3.5] builds the section from a two-dimensional representation over a CM field and identifies it by traces of Frobenius at split primes (DLP, proof of Theorem 3.5, arXiv v3 pp. 11–12), so it fixes the semisimple part of each Frobenius class and no more.

The smallest change: add to that bullet the sentence the first example already has, for instance "As in the first example, §3.2 also needs semisimplicity of Frobenius at all but finitely many good primes", and let the closing sentence count it among the additional inputs. The second and third examples need nothing: an induced Frobenius `[[0,θ(ϖ_w)],[1,0]]` and a power of a Frobenius with distinct roots are semisimple.

## N01 — The display in §5.2 uses TeX delimiters

README lines 160–162 write the class equality between `$$` lines. The house style is Unicode in a code span or an indented code block, for example `[μ_j] = [λ_σ]  up to Ĝ(C_k)-conjugacy`, as the Conventions paragraph already writes it.

## N02 — The link to AlgebraicModularFormsAndSerreWeights is pinned to a commit

The first worked example (README line 261) links the Lean statement of AlgebraicModularFormsAndSerreWeights §6.2 at a fixed commit with a line range. The statement there is the one described (arithmetic Frobenius, `X² − a_q X + χ(q) q^(k−1)`), but the line range will drift; naming the roadmap and section, or linking the file on main, says the same.

## N03 — The module docstring still names §7.4 by its former subject

`Suggested.lean` calls the last item "§7.4, labelled Hodge–Tate comparison"; §7.4 is now "Construction of the Hodge–Tate cocharacter by Sen theory". The bullet's content is still right; only its label is the earlier one.

## Previous findings

- none: the previous review, of `9a25a96`, had no finding and no small correction. Its format note N01 is repaired: the first Check of §5.2 now reads "On `ℂ_p(r)` the weight-`m` eigencondition has a nonzero solution exactly when `m = r`", with no reference to the Lean file.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 5.2 definition of `μ_j`; equivalence with the single-`h` test | `ℚ_p(1)`; split two-torus with `(t,1)` against `(1,t)` | `D_1 ≠ 0` only, `μ_j(t) = t`. If `h` exists, `hλh⁻¹` is `μ_j`; conversely `μ_j = hλh⁻¹`. `(t,1)`, `(1,t)` give different lines | equivalent; uniqueness by injectivity of `s` | none |
| 7.4: Sen projection is the cocharacter of 5.2 | `ℚ_p ⊕ ℚ_p(1)`; PadicHodgeTheory §4.6 | §4.6: `t^i` on the `i`-eigenspace, weight-`i` space is `C(i)`-isotypic; `diag(1,t)` on both sides | agrees; needs only Hodge–Tate, implied by de Rham | none |
| Real preamble: `A(i,i)J = i^(a+b)J` is a trace-zero involution | `(a,b) = (1,0)`, `(k−1,0)` | `J² = A(−1,−1) = (−1)^(a+b)`; `(i^(a+b)J)² = (−1)^(a+b)(−1)^(a+b) = 1`; `J` antidiagonal, trace 0 | agrees with the dictionary's §3.4 | none |
| Newform: `π = u^∨ ⊗ |det|^((k−1)/2)`, `ρ = r` | general `k`; level 11, `q = 2` | Satake roots `α⁻¹q^((k−1)/2)·q^(−(k−1)/2) = α⁻¹`; exponents `(k−1,0)`; `det r(c) = (−1)^k(−1)^(k−1) = −1`; `X²+2X+2` inverts to `X²+X+1/2` | agrees; BG §3.3 at `s = 1/2`: `X² − a_p p⁻¹X + p⁻¹` | none |
| Hilbert example: `θ = ψ₀³(ψ₀∘τ)|·|^(3/2)` | both complex places of `ℚ(ζ₈)` | `τ` swaps the places; `(z/|z|)³|z|³ = z³`; `(z/|z|)|z|³ = z²z̄`; exponents `(3,0)`, `(2,1)`; weights 4, 2; 3 inert in `ℚ(√2)` | agrees | none |
| Shimura curve example | prime above 11; Carayol's normalization | 11 ≡ 3 mod 8, inert, one prime; two ramified places. Carayol: geometric Frobenius ↦ `μ(ϖ)⁻¹q^(1/2) = α⁻¹q = β`, so `ρ^∨` | agrees | none |
| Mixed parity, CM case | `ψ₂`, twist `|det|^(−1/4)` | `(1,0;1/2,1/2)`: `s ∈ ℤ` and `s+1/2 ∈ ℤ` impossible; `(3/4,−1/4;1/4,1/4) + (1/4)(1,1;−1,−1) = (1,0;0,0)`; untwisted class not integral | agrees | none |
| Mixed parity, DLP form | `k = (4,3)`, `t = (−7/4,−5/4)` | `k+2t = (1/2,1/2)`; sum `−5/2`, differences 3, 2: `(1/4,−11/4;−1/4,−9/4)`; minus `(1/4)(1,1;−1,−1)` gives `(0,−3;0,−2)`; `Σ(t_σ−1) = −5 ∈ ℤ` | agrees with DLP Prop. 2.8 and `det s_p = Nm(p)^(5/2)ε(p)` | none |
| Non-CM argument | conductor `𝔭₇` or 1 | `25 − 18 = 7`; `(−1/7) = −1` against `η_∞(−1) = +1`; unramified case: `sgn(1+√2)·sgn(1−√2) = −1` | both cases contradict triviality on units | none |
| Asai test and real class | swap; involution lifts | `g⊗h = 1` iff `(g,h) = (z,z⁻¹)`; swap is not a pure tensor; `((s,1)σ)² = (s,s)`; weights `0,−2,−3,−5`; `A(i,i) = (i,−1)`, class `(diag(1,−1),diag(1,−1))` | agrees | C01 for the unramified bullet |

The rows of the previous review for every other statement stand as in that review, of `9a25a96`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.2 | PadicPeriodRings §2.1 | yes, on main | yes | completed field with its Galois action |
| 5.2 | ArithmeticGaloisRepresentations §1.2 | yes, on main | yes | Tate twists and coefficient extension |
| 7.4 | PadicPeriodRings §7.3 | yes, on main | yes | comparison-isomorphism predicates |
| 7.4 | PadicHodgeTheory §3.3 | yes, on main | yes | Fontaine's functors, Hodge–Tate descent |
| 7.4 | PadicHodgeTheory §4.6 | yes, on main | yes | `μ(t) = t^Θ` for a Hodge–Tate representation, weight-`i` space the `C(i)`-isotypic part |

- Source locators checked against the text: 12 (BG §2.4, Remark 3.2.3, §3.3; B §2; CE Theorem 2.1; Car §§0.4–0.5, 0.10 and 2.2; DLP Propositions 2.6 and 2.8, Theorem 3.5, Proposition 3.6, §7.1 and §7.4).
- Cross-roadmap references of the changed passages resolved on main: 5 on `*Needs:*` lines (table above) and 3 in the worked examples (AlgebraicModularFormsAndSerreWeights §6.2 with its Lean statement; AutomorphicGaloisRepresentations §§3.10–3.12 and 4.3–4.4; HilbertModularVarietiesAndShimuraCurves §§R18.4.24–R18.4.27).
- Automatic checks at this head: two form checks report (the TeX display, N01; the commit-pinned link, N02). Dependency check: `depcheck: 80 roadmaps, 299 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. Elaboration of `Suggested.lean`: no message (two proved examples, no `sorry`, no `set_option`); the Lean file is unchanged since `9a25a96`.
- Title and description against this head: the paragraph on §5.2 and the worked examples describes what the files say; no sentence contradicted, no change left unstated.
- No file changed outside the two roadmap folders and the fingerprint record; `metadata.toml` has `core = true`; no unit of this folder changes a fingerprint.
- Overlap check: read AutomorphicFormsOnReductiveGroups, LanglandsParametersAndPacketsDictionary, AutomorphicGaloisRepresentationsPartII; nothing shared (the change adds worked examples and no object). No open pull request changes this roadmap or drops an id it cites.
- Filed text: none found.

Source independence: changed passages only; 9 passages compared with 5 sources (BG, B, CE, Car, DLP), none shared; largest share BG, 15 of 35 locators; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The three conditions are those of Buzzard–Gee, Conjecture 3.2.1 (2014); Shin (2024) restates it as Conjecture 3.1.2 and proves cases for classical groups; the real packets are those of Adams–Vogan (arXiv 2015). Rests on the README's sources, each read.

Scope: mainstream mathematics — number theory; headline notions from Buzzard–Gee, LMS Lecture Note Ser. 414, Cambridge Univ. Press 2014, pp. 135–187 (venue read in Shin's bibliography; arXiv v3 read). The pull request's author is a coauthor of it; the statements rest on that refereed text. Shin's paper uses the conjecture. The diff adds no target; its examples rest on Dembélé–Loeffler–Pacetti (Math. Z. 2019, as the README gives it; arXiv v3 read) and Carayol (Ann. Sci. ENS 1986, read).

## Filed text

Filed text: none found.

## Not verifiable

- The printed texts of Buzzard–Gee (Cambridge), Dembélé–Loeffler–Pacetti (Math. Z.) and Coleman–Edixhoven were not read; each was checked in the arXiv version whose numbering the README says it follows.
- Carayol's text was read from a scan whose formulas are partly illegible; the normalization of §0.5 was reconstructed from its prose and its principal-series formula.

## Source issues

- **Gap** in DLP at Theorem 3.5 (proof, arXiv v3 pp. 11–12): the source says the constructed section has the prescribed unramified local factors, comparing traces of Frobenius at split primes; it should say this up to Frobenius semisimplification, or prove semisimplicity; affects the proof.

## For the human reviewers

- Licence: the reference [B] (README line 374) is an unpublished 2012 note on the pull request author's own web page; the second and fourth worked examples take the Hecke character `ψ₀` from its §2. No target rests on it.

# Review of OperatorAlgebraDynamics (pull request #6798 at f0abf12)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 298 changed lines since `be860fc`. The rewritten parts of D9.LiebRobinson, D9.SecondOrder and D9.SpectralFlow were recomputed statement by statement and read against Bravyi–Hastings–Michalakis at every locator; the finding of the previous review (the false interval comparison `M_λ≤N_μ`) is repaired, as are its small correction and its format note, and no new finding arises. Accepted; one small correction (the description's file count) and one format note, neither blocking. Nothing is left for a human to decide.

## C01 — The description says "five-file scope"; the pull request changes six files, and it does not mention the paragraph added to this roadmap's `Suggested.lean`

"The original branch history and five-file scope are preserved" no longer describes the head: the change touches the README and `Suggested.lean` of this folder, the README, `Suggested.lean` and `metadata.toml` of TopologicalQuantumOrderAndSpectralStability, and the fingerprint record, six files. The follow-up paragraph says "Mathematical Lean tokens and pins are unchanged", which is true, but a reader is not told that the module docstring of `TauCetiRoadmap/OperatorAlgebraDynamics/Suggested.lean` gained three lines on D9.SecondOrder. "six-file scope (two roadmap folders and the fingerprint record); the module docstring of OperatorAlgebraDynamics' `Suggested.lean` gains a paragraph on D9.SecondOrder, no declaration changes" would be right.

## N01 — The new docstring paragraph of `Suggested.lean` stands between the list of stated headlines and the list of unstatable ones and belongs to neither

The paragraph on D9.SecondOrder (lines 56–58) says what the README specifies but not whether the D9 locality targets have signatures in the file. One clause ("these D9 targets have no signature here") would place it. In the first **Check** of D9.LiebRobinson (line 3840) the Pauli Z realisation presupposes d≥2; for d=1 the same norms are realised by scalars.

## Previous findings

- R01 (`M_λ(Φ)≤N_μ(Φ)` for interval-supported interactions without translation invariance) — repaired: "For a translation-invariant infinite-volume interaction a_n is constant in u. Hence M_λ(Φ)≤N_μ(Φ) for 0<λ≤μ", and for the general case "M_λ(Φ) ≤ C(μ−λ) N_μ(Φ), 0<λ<μ, C(δ) = Σ_(n≥0) exp(−δn)/(n+1)", with the finite-range endpoint `Σ_(n=0)^R 1/(n+1)` at λ=μ; the two counterexamples of that finding are now the section's **Check**. All recomputed (table, rows 1–3).
- C01 (quasi-locality target without its inequality) — repaired: "max(‖[U_s O_A U_s†,O_B]‖, ‖[U_s† O_A U_s,O_B]‖) ≤ h(dist(A,B)) |A| ‖O_A‖ ‖O_B‖", with interactions `Φ_s`, `Ψ_s` representing `H_s`, `H′_s`, `N_μ(Φ_s)≤a`, `N_μ(Ψ_s)≤J`, and h depending only on μ, a, J, γ and the ball-growth constants.
- N01 (Dependencies paragraph, abbreviation) — repaired: "Within D9, D9.LiebRobinson uses D9.Core, and D9.SecondOrder and D9.SpectralFlow both use D9.LiebRobinson"; the References entry now reads "Bravyi–Hastings–Michalakis (BHM)".

## Verified sound

### Adversarial table

| # | Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|---|
| 1 | Interval formulas for `M_λ`, `N_μ`; translation-invariant `M_λ≤N_μ`, `0<λ≤μ` | intervals on ℤ, `|Z|=n+1`, `diam Z=n`; `a_n` constant | `M_λ=Σe^(λn)a_n ≤ Σ(n+1)e^(μn)a_n=N_μ`, termwise since `e^(λn)≤(n+1)e^(μn)` | holds | none |
| 2 | General `M_λ≤C(μ−λ)N_μ`, `0<λ<μ`; finite range at λ=μ | `sup_u a_n(u)≤N_μe^(−μn)/(n+1)` | `M_λ≤N_μΣe^(−(μ−λ)n)/(n+1)`; `C(δ)≤Σe^(−δn)=1/(1−e^(−δ))`; range R, λ=μ: `Σ_(n≤R)1/(n+1)` | holds | none |
| 3 | **Check** of D9.LiebRobinson (sampled) | `{0}` norm 1, `{10,11}` norm `e^(−μ)/2`; disjoint intervals, norm `e^(−μn)/(n+1)` | site 0: 1; sites 10, 11: `(e^(−μ)/2)·2·e^μ=1`; `M_λ=1+e^(λ−μ)/2`; second: each site `1`, `M_μ=Σ1/(n+1)` | holds | none |
| 4 | Squares on ℤ² (ℓ¹), pairs `{0,n}` on ℤ | r×r squares `e^(−3μr)`; pairs `n⁻²` | squares: `r²` through a site, `|Z|=r²`, diam `2(r−1)`: `r⁴e^(2μ(r−1)−3μr)` summable; `M_λ` term `e^(λ(r²−1))r²e^(−3μr)→∞`; pairs: `M_λ=e^λπ²/6`, `N_μ≥Σ2n⁻²e^(μn)=∞` | holds | none |
| 5 | `N_μ≤KΣp^(2D−α)` for a (K,μ,α)-decaying generator | p-cube: `p^D` labels through a site (also p=L), `|Z|=p^D`, periodic diam ≤ p−1 | `Σ_p p^D·Kp^(−α)e^(−μp)·p^D·e^(μ(p−1)) = Ke^(−μ)Σp^(2D−α)` | holds | none |
| 6 | Boundary-crossing count `2D s^(D−1)p^D`; Duhamel error `c t(q+j)^(D−1)q^D K‖O_B‖e^(−μj)` | crossing box contains a boundary edge; s=q+2j; C full | edges `2Ds^(D−1)`, `≤p^D` labels per edge; `t·Σ_p 2D(q+2j)^(D−1)p^D·Kp^(−α)e^(−μp)·2q^D‖O‖e^(−μ(j−p))e^(2a)`; C full: 0 | holds | none |
| 7 | Commutator decomposition, `c=2^(2D+2)ζ(2)/(1−e^(−μ))`, α,β≥2D | r<L: `(q+1)^D(p+1)^D≤2^(2D)p^Dq^D` pairs; r=L: `≤min(L,p+q)^D≤2^(2D)p^Dq^D`; D=1; L=1 | r<L: `2^(2D+1)KJe^(−μr)Σ_(p+q=r)(pq)^(−D)`, `Σ(pq)^(−1)=2H_(r−1)/r≤1`; r=L: extra `Σ_(m≥L)e^(−μ(m−L))=1/(1−e^(−μ))`; both ≤ c | holds | none |
| 8 | Asymmetric D=2 bound, α≥2, β≥4; collared output cube for p≥2 | `16p²q²` pairs; one coordinate, B=[0,q−1], A=[a,a+p−1] meeting B | `32KJe^(−μr)Σp^(2−α)q^(2−β)≤32ζ(2)KJe^(−μr)`; union of A with [−1,q] has length ≤ max(q+2, p+q)=p+q | holds | none |
| 9 | **Check** `[iX⊗I,Z⊗Z]=2Y⊗Z` (sampled) | Pauli matrices | `[X,Z]=−2iY`, so `i·(−2iY)⊗Z=2Y⊗Z`, Hermitian, norm 2=2‖S‖‖V‖; second commutator 0 | holds | none |
| 10 | Remainder formula, `f`, `E_j`, shells and regrouping | `g(t)=τ^t(O)`, `g″=τ^t([S,[S,O]])`; `f′(0)`; q=L; q+2j∈{L,L+1}; D=2 | `f′(0)=[S_C,O]−[S,O]−[S_C−S,O]=0`; D=2: `(q+j)q⁴` as source (6.6); shell ≤ `(E_j+E_(j−1))/2≤e^μE_j`; `q+j=r−j∈[r/2,r]`; `Σq^(2D−β)` needs β≥2D+2 | consistent; fixed D is a target, as the text says | none |
| 11 | **Check** `R_S(X)` for `S=iθZ` (sampled) | Pauli matrices | `e^(iθZ)Xe^(−iθZ)=cos2θ·X−sin2θ·Y`, `[S,X]=−2θY`; `R=(cos2θ−1)X+(2θ−sin2θ)Y=−2θ²X+O(θ³)` | holds | none |
| 12 | `g(r)=2‖F‖₁e^(−μr/2)+2∫_(|t|>r/(2ν))|F|`, `ν=max(1,2a/μ)` | `O−E(O)=∫[O,U]U†dU`; `|t|≤r/(2ν)` | `v_LR|t|≤(2a/μ)r/(2ν)≤r/2`, so commutator `≤2|Z|‖Ψ‖e^(−μr/2)`; large `|t|`: `≤2‖Ψ‖≤2|Z|‖Ψ‖`; `Z^r` full: 0 | holds | none |
| 13 | Quasi-locality of `U_s`, `U_s†`; affine path | source (7.14)–(7.15); `H₀+sV`, s≤1 | same inequality and prefactor `|A|` as Lemma 7.2; `N_μ(Φ₀+sΦ_V)≤N_μ(Φ₀)+N_μ(Φ_V)`, `H′=V` gives J | agrees with source; target | none |
| 14 | **Check** of D9.SpectralFlow (sampled) | `H_s=[[0,s],[s,1]]`, `P=diag(1,0)` | `ψ′=−e₁`, `P′=[[0,−1],[−1,0]]`; `A₀₁=1`, `A₁₀=−1`; `AP−PA=[[0,−1],[−1,0]]` | holds | none |

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| D9 (parent), D9.Core | CStarAlgebras §2.1 | yes, main | yes: state extension | resolved by the citation tool and the section check |
| D9 (parent), D9.Core | CStarAlgebras §2.2 | yes, main | yes: irreducible representations | as above |
| D9 (parent), D9.Core | CStarAlgebras §5.1 | yes, main | yes: C*-norms on tensor products | as above |
| D9 (parent), D9.Core | CStarAlgebras §5.2 | yes, main | yes: tensoring maps and functionals | as above |
| D9 (parent), D9.Core | CStarAlgebras §5.4 | yes, main | yes: inductive limits | as above |

D9.LiebRobinson, D9.SecondOrder and D9.SpectralFlow cite no other roadmap.

- Source locators checked against the text: 14, all in Bravyi–Hastings–Michalakis arXiv:1001.0344v1 (bhm lines 723–743 Definitions 4.1–4.2, p. 18; 748–797 Lemma 4.1, (4.9)–(4.13), pp. 18–19; 864–869 (4.23), p. 21; 971 Lemma 5.1, p. 23; 1061–1095 Proposition 5.2, (5.20)–(5.21), p. 26; 1182–1241 Corollary 5.1, (5.41)–(5.44), pp. 28–29; 1244–1289 (6.1)–(6.6), pp. 29–30; 1302 (6.12), 1328–1360 (6.15)–(6.16), pp. 31–32; 1363–1387 velocity estimate, p. 32; 1390–1418 (6.20)–(6.26), p. 33; 1420–1457 (6.27)–(6.29), pp. 33–34; 1588–1613 (7.12)–(7.17), Lemma 7.2, p. 37; 1635–1642 (7.21), p. 38).
- Record: no layer or item of the README at the merge base is removed; the former D9 text stands whole under D9.Core. Fingerprint record: D9 `strengthened`, which is right.
- Ownership: no other roadmap on main or open states a Lieb–Robinson bound; the consuming roadmap of the same pull request cites D9.Core, D9.LiebRobinson, D9.SecondOrder and D9.SpectralFlow and defines none of them.
- Dependency check: `depcheck: 147 roadmaps, 747 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against be860fc9a9fe (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed. `lake env lean` on `TauCetiRoadmap/OperatorAlgebraDynamics/Suggested.lean`: 18 `declaration uses sorry` warnings, nothing else; the pull request changes only its module docstring, so no signature changed and no one-tactic probe was owed.
- Seeded sample: the four Checks are rows 3, 9, 11 and 14; the saddle flow, D5.Fields and the concrete Cuntz families lie in text the change neither touches nor affects.
- Outside the folder: the consuming roadmap's folder and the fingerprint record only.
- Filed text: none found.

Overlap check: read OperatorKTheory, VonNeumannAlgebras, AmenableTracesOnCStarAlgebras; nothing shared.

Source independence: changed passages only; 7 passages compared with 1 source (bhm Lemma 4.1 and its proof, Proposition 5.2, the proof of Lemma 6.2, (6.20)–(6.26), (6.27)–(6.29), (7.12), Lemma 7.2 and its proof), none shared beyond forced formulas; largest share williams-cpcsa-draft31, about 34 of about 95 locators; contents not compared, no layer being added, removed or reordered.

Research link: the new D9 sections state the locality estimates and exact quasi-adiabatic band transport that Bravyi–Hastings–Michalakis (2010) use for stability of topological order, resting on the Lieb–Robinson bounds of Hastings–Koma (2006) and Nachtergaele–Sims; D9.Core is Bratteli–Robinson's thermodynamic limit. Rests on the README and the text read.

Scope: mainstream mathematics — the three sections the pull request adds are stated in Bravyi–Hastings–Michalakis, J. Math. Phys. 51, 093512 (2010), venue read from the arXiv record's journal reference; mathematical physics with theorems; no cited author matches the pull request's author; lowest rung is Tau Ceti's QuantumSpin API at the pin.

## Filed text

Filed text: none found.

## Not verifiable

- The fixed-dimension estimates (the commutator constant for general D, `E_j`, `r^(D−1)exp(−μr/2)`, the Duhamel collar error) are stated by no source; each count and exponent was recomputed and is consistent, and the text marks them as extensions of the two-dimensional calculation, but no complete proof was read.
- The superpolynomial Lieb–Robinson bound behind the quasi-locality of `U_s` (Hastings–Koma, Nachtergaele–Sims, which the source cites) was not opened; the generator's decomposition and `g(r)` were rederived.

## Source issues

- **Misprint** in bhm at Lemma 4.1, proof, text before (4.11), p. 19: the source says a pair of non-overlapping squares with nonempty intersection; it should be a pair of overlapping squares; affects nothing.
- **Misprint** in bhm at Lemma 4.1, proof, counts before (4.13), p. 19: the source says a square of side r contains (r−p)² squares of side p; it should be (r−p+1)², at most 4q²; affects nothing.
- **Gap** in bhm at Corollary 5.1, proof, after (5.43), p. 29: the source applies Lemma 4.1 to a generator of degree β≥2, though that lemma assumes both degrees at least 4; it should use the asymmetric count with degrees 2 and at least 4; affects the proof.
- **Misprint** in bhm at Lemma 7.2, proof, after (7.21), p. 38: the source says equation (7.13) follows from (7.21); it should be (7.14); affects nothing.

## For the human reviewers

- none

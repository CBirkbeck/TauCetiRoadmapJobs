# Review of AutomorphicLFunctionsAndLocalFactors (pull request #6318 at cf3b7d7)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 22 changed lines since `7466abf`. The one added section, §AL.4.1.3, now states only the unramified Asai factors and the factorization `L^S(s,μ×μ^c)=L^S(s,μ,As⁺)·L^S(s,μ,As⁻)`; both were recomputed at split and inert places from the L-group representation, the three Checks were evaluated, the source was read at Mok (2.5.9), and the added reference entry is accurate. Accepted with no finding, two small corrections and one format note, none blocking: the *Needs:* line omits two sections of this roadmap that the statement uses, and the open #4856 adds a second, unlinked definition of the same factors to this README. Nothing is left for the human reviewers.

## C01 — The *Needs:* line of §AL.4.1.3 omits the Rankin–Selberg factor and the Satake bound that its statement uses

The section writes `L^S(s,μ,As^±)` "for the partial Euler products (AL.4.1.2)" and identifies `∏_(i,j)(1−α_iα_jX²)^(−1)` as "the Rankin–Selberg factor at w" (README line 2122), but its *Needs:* line (line 2134) lists only AL.4.1.1, AL.4.1.2 and ReductiveGroupsPartII RG2.5.2. An implementer is left to find two inputs alone:

- AL.4.1.2 is stated under "a uniform Satake eigenvalue bound `|eigenvalue r(t_v)|≤q_v^a`" (line 2112). For unitary cuspidal μ that bound is AL.3.3.8: `|α_i|<q_w^(1/2)`, so the Asai eigenvalues have absolute value below `q_v` at inert and at split places, `a=1`, and the products converge on `Re(s)>2`. Without it the three sides are formal products only; the consumer, LanglandsParametersAndPacketsDictionary §7.2, supplies the bound itself by citing AL.3.3.8.
- The unramified formula `L(s,π×π′)=∏_(i,j)(1−α_iβ_jq^(−s))^(−1)` is an API bullet of AL.3.2.3 (line 1340).

The place-by-place identity itself is true as stated and does not depend on either. Adding "The Rankin–Selberg local L-factor (AL.3.2.3); The Jacquet–Shalika Satake bound (AL.3.3.8), for the bound AL.4.1.2 requires" to the *Needs:* line is enough; both are earlier sections of this roadmap, so no new edge arises.

## C02 — #4856 adds its own signed Asai factors to this README, and nothing links them to §AL.4.1.3

This was C01 of the previous review and still holds at this head. #4856, also open, adds §AL.4.2.5 (*Conjugate-dual parameters and signed Asai factors*) to this README: `As⁺(M)` as the tensor induction of a Weil–Deligne representation, `As⁻(M)=As⁺(M)⊗η`. The two heads merge without conflict, so the merged README would define the unramified Asai factor twice with no sentence relating the definitions.

The conventions agree: for `m=1` and an unramified μ at an inert place, tensor induction at geometric Frobenius gives `μ(ϖ_v)=α` and the twist by η gives `−α`, the eigenvalues `(1∓αX)` that §AL.4.1.3 assigns to `As^±`. Whichever pull request merges second can add one sentence (in §AL.4.1.3 or §AL.4.2.5) saying that at an unramified place the factor of §AL.4.2.5 is that of §AL.4.1.3, and note the order in its description.

## N01 — Downstream consumers does not name the new section's user

The Downstream consumers paragraph (line 2326) does not say that LanglandsParametersAndPacketsDictionary §7.2 uses §AL.4.1.3. One sentence at its end would record it.

## Previous findings

- The previous report (at 1664d81) had no finding. Its C02 (sources absent from References; Mok's pages are the arXiv ones) is repaired: the Source line now reads "arXiv 1206.0882v5, §2.5, (2.5.9), p. 35", and References gains the Mok entry "arXiv:1206.0882v5, whose pagination is cited"; Flicker is no longer cited in this folder. Its C01 is not repaired and is C02 above. Its N01 is partly open (N01 above). Its N02 and its question on the continuation of the Asai functions concern text this head removed: parts (ii) and (iii) are now in LanglandsParametersAndPacketsDictionary §7.2.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| AL.4.1.3, inert Asai factor | `m=2`, `α=(2,3)`, `t=(diag α,1)⋊Frob_v` | `e_i⊗e_j ↦ ±α_j e_j⊗e_i`; `e_i⊗e_i`: `±α_i`; block `[[0,±α₁],[±α₂,0]]`: `1−6T²`; `P^±=(1∓2X)(1∓3X)(1−6X²)` | matches the formula | none |
| AL.4.1.3, Satake class at an inert place | `t=(A,1)⋊Frob_v` | `t²=(A,A)⋊Frob_w`: the parameter of `μ_w` over `E_w` in both factors | correct class | none |
| AL.4.1.3, split factor and factorization at a split place | `m=1`, `χ_w(ϖ)=a`, `χ_w̄(ϖ)=b` | `As^±`: `(1−abX)^(−1)` each, product `(1−abX)^(−2)`; Rankin–Selberg at w and at w̄: `(1−abX)^(−1)` each | equal | none |
| AL.4.1.3, factorization at an inert place (Check 3) | `m=2`, `α=(2,3)`, `q_w=q_v²` | denominators `(1−4X²)(1−9X²)(1−6X²)²` on both sides; `α_iα_j∈{4,6,6,9}` | equal | none |
| `As^±` is a representation | `σ,σ′∈W_F∖W_E` | `(±swap)²=id`, as `σ²∈W_E` acts trivially; `swap∘(g⊗h)∘swap=h⊗g`, the action of `σ(g,h)σ^(−1)` | well defined, both signs | none |
| Check 1 (`m=1`) | inert: `χ_w(ϖ_v)=α`, `ω(ϖ_v)=−1`; split: `ab`, `ω=1`; `χχ^c=1` | `As⁺`: `(1−αX)^(−1)=L_v(χ|_F)`; `As⁻`: `(1+αX)^(−1)=L_v(χ|_Fω)`; `χ(Nx)=1`, index of `F^×N𝔸_E^×` is 2 | true | none |
| Check 2 | `m=1`, `α=1`, inert | `(1−X)^(−1)(1+X)^(−1)=(1−X²)^(−1)`; wrong model: `(1−X)^(−2)≠(1−X²)^(−1)` | true; separates the signs | none |
| Convergence used through AL.4.1.2 (C01) | μ unitary cuspidal, AL.3.3.8 | inert `|α_i|<q_w^(1/2)=q_v`, `|α_iα_j|^(1/2)<q_v`; split `|a_ib_j|<q_v`; `a=1`, `Re(s)>2` | bound holds; uncited | C01 |
| Agreement with #4856 §AL.4.2.5 (C02) | `m=1`, unramified μ, inert, geometric Frobenius | tensor induction `μ(ϖ_v)=α`; `⊗η`: `−α`; §AL.4.1.3: `α`, `−α` | conventions agree | C02 |
| Source: Mok (2.5.9) | unitary cuspidal on `GL_N(𝔸_E)` | factorization of `L(s,φ×φ^c)` into `Asai^+` and `Asai^−` functions, printed p. 35 (mok-unitary lines 1469–1474) | supports the statement | none |
| AL.3.5.1, Check for the theta-Mellin formula (seeded sample) | `n=2`, `|det g|=3`, `θ₀=5`, `|a|=2`, `η=1`, `s=1` | `3·5·2²=60`; without n: `3·5·2=30`; source has `|a|^(ns)`, `Re(s)>1` (CogdellColumbia lines 264–267) | true; §1.1.3, printed pp. 4–5 | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| AL.4.1.3 | ReductiveGroupsPartII §RG2.5.2 | yes, on main | yes: `^LG=Ĝ⋊Γ` in its Weil form; the instance `(GL_m×GL_m)⋊W_F` with the swap is written out in AL.4.1.3 | cited the same way by AL.4.1.1 |
| AL.4.1.3 | this roadmap, AL.4.1.1 | yes | yes: `L(s,t,r)=det(1−r(t)q^(−s))^(−1)` on the Frobenius coset of an unramified group | `Res_(E/F)GL_m` is unramified at `v∉S` |
| AL.4.1.3 | this roadmap, AL.4.1.2 | yes | yes, under its eigenvalue bound | the bound is AL.3.3.8, not cited (C01) |

Downstream use: the sign of a conjugate self-dual cuspidal representation in LanglandsParametersAndPacketsDictionary §7.2, 3 clauses: partial Asai functions `L^S(s,μ,As^±)` → §AL.4.1.3; the factorization of `L^S(s,μ×μ^c)` → §AL.4.1.3; convergence on `Re(s)>2` → §AL.4.1.2 with §AL.3.3.8, cited by the consumer itself.

- Source locators read against the text: 2 (mok-unitary §2.5, (2.5.9), printed p. 35; CogdellColumbia §1.1.3, pp. 4–5).
- Citations resolved: the 3 rows above; the consumer's six citations of §AL.4.1.3 describe it as it now stands (factors and factorization only).
- Duplication by object (unramified Asai Euler factors, the factorization): not stated on main in this roadmap, AutomorphicSpectralTheory (§2.8 uses Asai factors of a parameter through ArithmeticGaloisRepresentations), AutomorphicLFunctionsAndLocalFactorsPartII (excludes Asai continuations), ModularityAndLanglandsExtensions, EndoscopicTransferAndUnitaryTraceComparison §11.0h (a weak transfer) or ArithmeticGaloisRepresentations §7.1 (Galois-side tensor induction); among open heads only #4856 (C02) and the consumer have Asai text for this roadmap; #3027, #2772 and #5417 have none.
- Placement and lists: §AL.4.1.3 follows §AL.4.1.2, the last unit of group AL.4.1; 22 insertions, 0 deletions; no record line, gap, link title, comment or hidden character. The one added list line, the Mok entry at the end of References, is true (Mem. Amer. Math. Soc. 235 (2015), no. 1108; arXiv 1206.0882v5) and names only the source the new section cites.
- Record: no layer or item removed or retitled against the README at `7466abf`.
- Dependency check: `depcheck: 27 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line. Outside the folder only LanglandsParametersAndPacketsDictionary and ReductiveGroups change.
- Automatic checks: all passed; the only note is the bare `import Mathlib`, about form. Elaboration of `TauCetiRoadmap/AutomorphicLFunctionsAndLocalFactors/Suggested.lean`, which the change does not touch: 14 `sorry` warnings, no error, no other warning.
- Pull request text: "each is a new section at the end of a layer … nothing else in those folders changes except a reference entry for Mok" agrees with the head for this folder, and the description's account of what §AL.4.1.3 states (unramified factors and the factorization, the continuation and dichotomy in the consumer's §7.2) matches the section.

Overlap check: read AutomorphicSpectralTheory, GL2AutomorphicRepresentationsAndTransfer, AutomorphicLFunctionsAndLocalFactorsPartII; the unramified Asai Euler factors and their factorization are owned by this roadmap (§AL.4.1.3); the first uses Asai factors of a supplied parameter only, the second has no Asai text, the third excludes Asai continuations. The Asai sections #4856 adds to this same README are C02.

Source independence: changed passages only; 5 passages compared with 2 sources (the definition of the factors, the factorization statement, its route and Check 1 with Mok arXiv v5, p. 35; the sampled Check with CogdellColumbia §1.1.3), none shared beyond the displayed formula; largest share of the changed passages' locators mok-unitary, 1 of 1; the arrangement was not compared, no layer being added, removed or reordered.

Research link: the roadmap builds the local factors and completed standard and Rankin–Selberg L-functions of `GLₙ` (Godement–Jacquet; Jacquet–Piatetski-Shapiro–Shalika 1983; Cogdell's lectures, per the README's sources). The new factorization is (2.5.9) of Mok (2015), which the endoscopic classification of quasi-split unitary groups uses to define the sign of a conjugate self-dual cuspidal representation (Mok §2.5, as read).

## Not verifiable

- Mok, *Mem. Amer. Math. Soc.* 235 (2015): the published pagination was not read (paywalled); the page checked is that of arXiv 1206.0882v5, which is the version the README cites.

## Source issues

- none

## For the human reviewers

- none

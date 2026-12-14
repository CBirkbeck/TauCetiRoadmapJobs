# Review of AutomorphicLFunctionsAndLocalFactors (pull request #6318 at 1664d81)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `7466abf`. The one addition, §AL.4.1.3, was read against Flicker (1988, p. 297) and Mok (§2.5, pp. 35–36) and recomputed in full: the inert and split Asai factors, the factorization (i), the twist that gives (ii) for the second sign, the dichotomy (iii) with its independence of S, and the three Checks all hold, and the six sections it cites state what it uses. Accepted with no finding, two small corrections and two format notes, none blocking: the open #4856 adds a second, unlinked set of Asai sections to this README, and the two new sources are missing from References. One question for the author asks how part (ii) is meant to be proved; nothing is left for the human reviewers.

## C01 — #4856 adds its own signed Asai factors to this README, and nothing links them to §AL.4.1.3

Both pull requests are open and both revise this README. Merged as they stand, the README would define the unramified Asai factor twice:

- §AL.4.1.3 defines it through the L-group representation (this pull request).
- #4856's §AL.4.2.5 defines it as the tensor induction of a Weil–Deligne representation.

There would be no sentence relating the two. Also, #4856's §§AL.5.1.3 and AL.5.3.3 take as a hypothesis the "Asai pole sign" of a conjugate self-dual cuspidal constituent. That this sign exists is exactly §AL.4.1.3(iii), but those sections cannot cite it.

The two texts merge without conflict, and their conventions agree. For `m=1` and an unramified μ at an inert place, tensor induction at geometric Frobenius gives `μ(ϖ_v)=α`, and `As⁻=As⁺⊗η` gives `−α`. These are the eigenvalues §AL.4.1.3 assigns to `As⁺` and `As⁻`.

The description's merge-order paragraph names only #3027. Whichever of the two merges second can make three additions:

- one sentence in §AL.4.1.3 or §AL.4.2.5 saying that at an unramified place the factor of §AL.4.2.5 is that of §AL.4.1.3;
- in §§AL.5.1.3 and AL.5.3.3, a citation of §AL.4.1.3(iii) for the sign;
- a note in the description of the order between the two pull requests.

## C02 — The new sources are not in References, and Mok's page numbers come from the arXiv version, which the citation does not name

The Source line of §AL.4.1.3 cites Mok as *Mem. Amer. Math. Soc.* 235 (2015), "pp. 35–36" and "p. 36". Those are the printed page numbers of arXiv 1206.0882v5 (mok-unitary lines 1443 and 1486), the version that was read.

The README's References section closes by saying that locators refer to the editions listed and that preprint page numbers are kept distinct from published ones. Neither Flicker nor Mok is listed there. A reader holding the Memoir has no way to tell that the page numbers belong to the preprint.

The fix is to add the two entries to References: Flicker, *Bull. Soc. Math. France* 116 (1988), 295–313, and Mok, *Mem. AMS* 235 (2015), arXiv 1206.0882v5, noting that the pages follow v5. LanglandsParametersAndPacketsDictionary already lists both this way. Alternatively, write "arXiv v5" after the pages in the Source line.

## N01 — The roadmap's own lists do not record the new section

The Downstream consumers paragraph does not name LanglandsParametersAndPacketsDictionary §7.2 as the user of §AL.4.1.3. Layer AL.4's Dependencies line ("AL.2–AL.3 local factors; …") does not mention the global statements AL.3.6.1 and AL.3.6.3 that the section rests on. One sentence in each would fix this.

## N02 — "used below" points the wrong way

In the hypotheses paragraph of §AL.4.1.3, "by the bound of AL.3.3.8 used below" refers to the S-independence argument. That argument is in the paragraph above. Write "used above" or "as in (iii)".

## Questions for the author

- Part (ii) belongs to this roadmap, and its only route is Shahidi's Eisenstein-series theory for the Siegel parabolic of quasi-split `U(2m)`. Flicker's paragraph cites Shahidi's Theorems 4.1 and 5.1 for it. No roadmap upstream of this one plans that theory. AutomorphicSpectralTheory §2.8 uses only local Asai factors and is a consumer of this roadmap. Is (ii) meant to stay a source-cited target, as AL.3.6.3 is for Shahidi's boundary nonvanishing? If not, which roadmap should own the theory? I could not settle this from the texts: Shahidi's 1981 paper was not read.

## Previous findings

- None. The previous report (pull request #4856 at 94f6fb5) had no finding and no small correction. Its format note N01 (two open pull requests each adding an §AL.3.9.7) and deferred D02 concern text that this change does not touch.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| AL.4.1.3, inert Asai factor | `m=2`, `α=(2,3)`, `t=(diag α,1)⋊Frob_v` | `e_i⊗e_i ↦ ±α_i`; block `[[0,α₁],[α₂,0]]`: `det(1−TM)=1−6T²`; `P^± = (1∓2X)(1∓3X)(1−6X²)` | matches the stated formula | none |
| AL.4.1.3, split factor and (i) at a split place | `m=1`, `χ_w(ϖ)=a`, `χ_w̄(ϖ)=b` | `As^±`: `(1−abX)^(−1)` each, product `(1−abX)^(−2)`; Rankin–Selberg at w and w̄: `(1−abX)^(−1)` each | equal | none |
| AL.4.1.3 (i) at an inert place (and Check 3) | `m=2`, `α=(2,3)`, `q_w=q_v²` | `As⁺·As⁻` denominators `(1−4X²)(1−9X²)(1−6X²)²` = `∏_(i,j)(1−α_iα_jX²)` | equal | none |
| `As^±` is a representation | `w,w′ ∈ W_F∖W_E` | `(±swap)²=id`; `swap∘(g⊗h)∘swap = h⊗g`, the action of the conjugated element | well defined for both signs | none |
| AL.4.1.3 (ii), second sign by twist | inert: `χ_w(ϖ_v)=ω(ϖ_v)=−1`; split: `χ_wχ_w̄(ϖ_v)=+1` | `α_i↦−α_i`, `α_iα_j` fixed, `A_w⊗A_w̄` fixed ⇒ `L_v(μ⊗χ,As^±)=L_v(μ,As^∓)` | holds | none |
| AL.4.1.3 (iii), dichotomy | orders `o^±≤0` at `s=1` by (ii), `o⁺+o⁻=−1`; `E=ℚ(i)`, `χ=1` | only `(−1,0)` or `(0,−1)`; `ζ^S(s)` has the pole, `L^S(s,ω₋₄)` finite nonzero; product `ζ_E^S` | exactly one simple pole | none |
| AL.4.1.3, independence of S | inert `|α_i|<q_w^(1/2)=q_v`; split `|a_ib_j|<q_v` | `|λ/q_v|<1` ⇒ `(1−λq_v^(−1))^(−1)` finite, nonzero at `s=1`, holomorphic on `Re s≥1` | orders unchanged | none |
| Check 1 (`m=1`) | `χχ^c=1` | `χ(Nx)=1`; `[𝔸_F^×:F^×N𝔸_E^×]=2` ⇒ `χ|∈{1,ω}`; `|χ|=|·|^t`, `2t=0` ⇒ unitary | true | none |
| Check 2 | `m=1`, `α=1`, inert | `As⁺`: `(1−X)^(−1)`; `As⁻`: `(1+X)^(−1)` | true; pins `As⁺` to `+α` | none |
| Source line: the sign of Flicker's L-action | `J=(0,I;−I,0)` against `(0,I;I,0)` | `σ` sends block m to `ᵗm`, resp. `−ᵗm` ⇒ `As⁺`, resp. `As⁻` | "one of the two" accurate; Flicker's is `As⁺` (flicker-twisted-tensors lines 89–90, 120–128) | none |
| Agreement with #4856 §AL.4.2.5 (C01) | `m=1`, unramified μ, inert, geometric Frobenius | tensor induction `μ(ϖ_v)=α`; `⊗η`: `−α`; §AL.4.1.3: `α`, `−α` | conventions agree | none |
| AL.3.5.1, Check for the theta-Mellin formula (seeded sample) | `n=2`, `|det g|=3`, `θ₀=5`, `|a|=2`, `η=1`, `s=1` | `3·5·2²=60`; without n: `3·5·2=30`; source has `|a|^(ns)`, `Re s>1` (CogdellColumbia lines 264–267) | true; §1.1.3, printed pp. 4–5 | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| AL.4.1.3 | ReductiveGroupsPartII §RG2.5.2 | yes, on main | yes: `^LG = Ĝ ⋊ W`; the instance `(GL_m×GL_m)⋊W_F` with the swap is written out in AL.4.1.3 | cited the same way by AL.4.1.1 |
| AL.4.1.3 | this roadmap, AL.4.1.1 | yes | yes: `L(s,t,r)=det(1−r(t)q^(−s))^(−1)` for unramified G | `Res_(E/F)GL_m` is unramified at `v∉S` |
| AL.4.1.3 | this roadmap, AL.4.1.2 | yes | yes: partial product converges under `|eig|≤q_v^a` | `a=1` from AL.3.3.8 |
| AL.4.1.3 | this roadmap, AL.3.3.8 | yes | yes: `q^(−1/2)<|α_i|<q^(1/2)`, unitary generic unramified | |
| AL.4.1.3 | this roadmap, AL.3.6.1 | yes | yes: `Λ(s,π×π∨)` has a simple pole at 1 | |
| AL.4.1.3 | this roadmap, AL.3.6.3 | yes | yes: `L^S(s,π₁×π₂)` has no zero on `Re s≥1`; the pole at 1 is simple, and occurs iff `π₂≅π₁∨` | gives the pole of `L^S(s,μ×μ∨)` |

Downstream use: the unitary-group parity of LanglandsParametersAndPacketsDictionary §7.2, 3 clauses: conjugate self-dual unitary cuspidal μ of `GL_m(𝔸_E)` → §AL.4.1.3 hypotheses; exactly one partial Asai function has a pole at `s=1`, independent of S → §AL.4.1.3(iii); conjugate orthogonal as `+1`, conjugate symplectic as `−1` → §AL.4.1.3 names (Mok, Theorem 2.5.4(a)).

- Source locators read against the text, 4 in all:
  - flicker-twisted-tensors, p. 297: the Theorem and the paragraph after it (lines 101–134);
  - mok-unitary, (2.5.9) and the paragraph before Theorem 2.5.4, printed pp. 35–36 (lines 1469–1490);
  - mok-unitary, Theorem 2.5.4(a), p. 36 (lines 1493–1500);
  - CogdellColumbia, §1.1.3, pp. 4–5 (lines 256–289).

  The consumer's three citations of §AL.4.1.3 (§7.2, its *Needs:* line, and its supplier contract) give the same locators for Flicker and Mok.
- Citations resolved: the 6 rows above.
- Duplication by object (Asai L-functions; the sign of a conjugate self-dual cuspidal representation):
  - HodgeClassesForJacquetLanglands §8.1 and GanGrossPrasadUnitaryGroups §7.2, and its contracts, use the sign without stating the dichotomy.
  - AutomorphicSpectralTheory §2.8 uses local Asai factors.
  - AutomorphicLFunctionsAndLocalFactorsPartII excludes Asai continuations.
  - ArithmeticGaloisRepresentations §7.1 owns the Galois-side tensor induction, a different object.
  - Among the open new-roadmap heads, only the consumer has Asai text.
  - Among the open revisions of this README, only #4856 has Asai text (C01). #3027, #2772 and #5417 have no Asai text and no §AL.4.1.3.
- Placement:
  - §AL.4.1.3 follows §AL.4.1.2, the last unit of group AL.4.1, and comes before §AL.4.2.
  - No line of the README at `7466abf` names that id; its only "4.1.3" is Cogdell's "Corollaries 4.1.1–4.1.3".
  - The change is 20 insertions and 0 deletions, and adds no list line.
  - The addition has no link, comment, hidden character, gap or record line.
  - Outside the folder, only LanglandsParametersAndPacketsDictionary and ReductiveGroups change.
- Dependency check: `depcheck: 26 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. The only note is the bare `import Mathlib`, which is about form.
- Elaboration of `TauCetiRoadmap/AutomorphicLFunctionsAndLocalFactors/Suggested.lean`, which the change does not touch: 14 `sorry` warnings, no error and no other warning. The two Bessel theorems flagged for a dropped binder keep `hbesselK` as an unnamed premise (an included variable), so nothing is lost.
- Pull request text: "new sections at the end of a layer …; nothing else in those folders changes" agrees with the head for this folder. The single section closes group AL.4.1, and nothing else changes.

Overlap check: I read the scope of three roadmaps for the object of the change:

- AutomorphicSpectralTheory (main, and the heads of #3027, #4856 and #5417) uses local Asai factors only, in §2.8.
- GL2AutomorphicRepresentationsAndTransfer (main, #4856, #5417) has no Asai text.
- AutomorphicLFunctionsAndLocalFactorsPartII (main, #4856) excludes Asai continuations.

The owner of the sign is this roadmap, §AL.4.1.3. The Asai sections that #4856 adds to this README are C01.

Source independence: changed passages only. I compared 6 passages of §AL.4.1.3 with 2 sources (Flicker 1988, p. 297; Mok arXiv v5, pp. 35–36). The passages were the factor definitions, statements (i)–(iii), the routes for (i) and (iii), the route for (ii), the Checks and the Source line. The only shared wording is the phrase "exactly one of … has a pole at s = 1", which the mathematics forces. Mok has the largest share of the section's locators, 3 of 4. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: the new §AL.4.1.3 derives the conjugate-orthogonal/symplectic sign from this roadmap's Rankin–Selberg pole and boundary nonvanishing (AL.3.6.1, AL.3.6.3; Jacquet–Shalika 1981). Mok (2015, Theorem 2.5.4) states the endoscopic classification of quasi-split unitary groups in terms of this sign. This line rests on the README and on Mok §2.5 as read.

## Not verifiable

- Mok, *Mem. AMS* 235 (2015): the published pagination was not read (paywalled). The pages checked are those of arXiv 1206.0882v5.
- Shahidi, *On certain L-functions* (1981), Theorems 4.1 and 5.1: Flicker's paragraph invokes them, but the README does not cite them, and I did not read them.

## Source issues

- **Misprint** in mok-unitary at Theorem 2.5.4(b), p. 36 (arXiv v5): the source says the two parameters are "conjuagte" self-dual; it should be "conjugate" self-dual; affects nothing.

## For the human reviewers

- none

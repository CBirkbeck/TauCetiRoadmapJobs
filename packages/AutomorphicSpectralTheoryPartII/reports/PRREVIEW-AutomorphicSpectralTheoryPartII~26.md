# Review of AutomorphicSpectralTheoryPartII (pull request #8208 at 60b98fd)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `1203429`. The change is to §0.10. The additive strip estimates for S∈S_pol are now taken with a fixed W-invariant Euclidean norm, the width becomes cM+M_S for any other norm, and a counterexample is added as a Check. The new locator (BPLZZ §2.4, p.13), the counterexample and the cM+M_S form were all checked by computation, and they hold. §1.4, the one section that uses §0.10, is unaffected. There is no finding. There are three small corrections and three format notes, none blocking. One small correction is about the description. Two small corrections and two format notes are in untouched text, for a separate pull request. Nothing is left for the human reviewers.

## C01 — The description says the additive form "needs" a Weyl-invariant norm, but invariance on the real Cartan dual is enough

A reader of the description would take W-invariance of the norm on h*ℂ to be necessary. It is not. The strips of §0.5 depend only on ‖Re α‖, and Re α lies in the real space h*. The weights (1+‖α‖)^r change only by constants under any equivalent norm. So the additive estimate holds whenever the norm's restriction to h* is W-invariant.

Here is an example. Take the Hermitian norm on ℂ² with ‖z‖² = |z₁|²+|z₂|²−2ε·Im(z̄₁z₂), for 0<ε<1. It is the standard norm on ℝ², which is swap-invariant. It is not swap-invariant on ℂ²: at z=(1,i) it gives 2−2ε, and at the swapped point it gives 2+2ε. Even so, for S=w the additive estimate holds with M_S arbitrary, r_S=0 and C=((1+ε)/(1−ε))^{|r|/2}, by the same argument.

The README is right: it says only that the additive form "can fail". Something like "The additive form holds for a norm the Weyl group preserves, and can fail for another" would make the description agree with it.

## C02 — Untouched text: seven supplier contracts in `## Exact supplier contracts` are still gaps

These are the "What <Supplier> must provide" paragraphs at lines 1627, 1637, 1659, 1667, 1675, 1683 and 1699 (real-plancherel-decomposition, minimal-type-detection, satake-exponential-family, real-point-root-data, real-descent-cartan, local-sobolev-evaluation, hilbert-schmidt-nuclear-composition). Each one leaves a statement that §§0.4, 1.2, 1.2a, 1.6, 1.8, 1.9, 2.6, 2.7, 4.1 and 5.1 use without an owner. Each can be repaired in a separate pull request. Either state it in its supplier as a new section at the end of the named layer and cite it: AutomorphicFormsOnReductiveGroups Layer 2 for the first two, SmoothRepresentationsOfLocalGroups at SR.4, ReductiveGroups Layer 7, LieGroups Layer 7, PDE, and VonNeumannAlgebras V4. Or state it here, where it is special to this roadmap. Earlier reviews of this folder deferred them in the same way.

## C03 — Untouched text: three supplier lists start with a singular or bare opener, so the content tools may drop an id

The places are the *Needs:* line of §1.2 (line 369) and the Dependencies paragraphs of Layers 3 and 5 (lines 1158 and 1579). They read "AutomorphicFormsOnReductiveGroups §0.3 (…), §§2.1–2.4, 2.7", "AutomorphicLFunctionsAndLocalFactors AL.R.2 and AL.3.6.1–AL.3.6.2" and "AutomorphicLFunctionsAndLocalFactors AL.R.4 and AL.3.7.2". The content repository's tools read an id with no sign of its own after such an opener as possibly this roadmap's own. They drop it when this roadmap has a section with that number. This roadmap has a §2.7, so the edge from §1.2 to AutomorphicFormsOnReductiveGroups §2.7 is lost today.

The fix would be to write "AutomorphicFormsOnReductiveGroups §§0.3 (…), 2.1–2.4, 2.7", "AutomorphicLFunctionsAndLocalFactors §§AL.R.2 and AL.3.6.1–AL.3.6.2" and "AutomorphicLFunctionsAndLocalFactors §§AL.R.4 and AL.3.7.2".

## N01 — The new Check of §0.10 writes an exponent in TeX brace syntax

At line 316, `exp(NM)(1+M)^{−r_S}` stands outside a code span. A code span, or `(1+M)^(−r_S)`, would match the rest of the README.

## N02 — Untouched text: the second Check of §5.8 compares the data at one place, where a twist already relates them

This is carried from the previous review of this folder. The Check (line 1569) is true. But occurrence (§5.1) allows a twist by s, which for the diagonal torus of GL₂ multiplies the two values by `q^{−s}` and `q^{s}`. With `q^{−s}=−i`, the values (i, −i) become (1, 1). Two places v, w outside T with the same residue cardinality would separate the data: values (i, −i) at v and (1, 1) at w.

## N03 — Untouched text: four passages still call a supplier layer "SpectralManifolds SM3"

This is carried from the previous review. The *Needs:* lines of §§2.5 and 2.18 say "SpectralManifolds Layer 3", which is that roadmap's heading on `main`. Lines 615, 948, 1595 and 1721 say "SM3". Writing "Layer 3" in those four places would give the layer one name.

## Previous findings

The previous review of this folder was of another pull request.
- N01 (second Check of §5.8): not repaired. It is in untouched text that the change does not affect; carried as N02.
- N02 ("SM3"): not repaired. Same; carried as N03.
- D01 (the seven contracts inherited from `main`): not repaired. Same; carried as C02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.10 additive estimate, W-invariant norm | GL₂: ℂ², S=w (swap), ‖z‖²=\|z₁\|²+\|z₂\|², μ_N=exp(Nz₂), r=0 | p_{1,M,0}(wμ_N)=exp(NM)=p_{1,M,0}(μ_N)≤p_{1,M+M_S,0}(μ_N)=exp(N(M+M_S)) | holds with C=1, r_S=0 | none |
| §0.10 θ-form, W-invariant norm | GL₂(ℝ), θ={1,s}, S=t_s | p_{ϑ,M,r}(t_sμ)=p_{sϑs,M,r}(μ); s1s=1, sss=s, so the max over θ is unchanged | holds with C=1 | none |
| §0.10 new Check (norm \|x\|²+4\|y\|²) | M=2, M_S=1, r_S=0; N=10, 20 | LHS ≥ e^{NM}: e²⁰≈4.85·10⁸, e⁴⁰; RHS C·e^{N(M+M_S)/2}: C·e¹⁵≈C·3.27·10⁶, C·e³⁰; ratio e⁵≈148, e¹⁰≈2.2·10⁴ | C unbounded in N: Check true | none |
| §0.10 cM+M_S for other norms | the norm above against the invariant one: ‖z‖₀≤‖z‖≤2‖z‖₀, so c=2 | p_{1,M,0}(wμ_N)=exp(NM) ≤ p_{1,2M+M_S,0}(μ_N)=exp(NM+NM_S/2) | holds with C=1; c=2 is sharp here | none |
| §0.10 cM+M_S, general argument | a‖·‖₀≤‖·‖≤b‖·‖₀ | strip ‖Re α‖≤M lies in ‖Re α‖₀≤M/a; the widened ‖·‖₀-strip lies in a ‖·‖-strip of width bM/a+bM_S⁰; weights change by factors max(b,1/a)^{\|r\|} | c=b/a≥1, M_S=bM_S⁰ | none |
| §0.10, degenerate cases | G_m (W trivial); rank 0 | trivial W: every norm invariant, and t_λ has width M+\|Re λ\| and weight factor (1+\|λ\|)^{\|r\|}; rank 0: every seminorm is \|μ(0)\| | consistent; c=1 is allowed | none |
| Description: "needs" a W-invariant norm (C01) | Hermitian ‖z‖²=\|z\|²−2ε·Im(z̄₁z₂), ε=½, at z=(1,i) | ‖z‖²=1 and ‖wz‖²=3: not invariant; on ℝ² the norm is standard; additive estimate for w holds with C=3^{\|r\|/2} | invariance on h* suffices | C01 |
| §1.4, the one consumer of §0.10 | Kostant differences S_i∈S_pol | needs only the widened-strip estimates and preservation of N_{θ∪{1}}; both hold with the invariant norm, and N, M do not depend on the norm | unaffected | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.10 | (no other roadmap: *Needs:* §0.9; §0.5) | — | — | the changed section cites no supplier roadmap |

Downstream use (the one consumer of the changed section): §1.4's estimates for its Kostant differences, 3 clauses: S_i∈S_pol → §0.9 with BPLZZ Lemmas 2.22–2.23; the p_{1,·,·} and θ-max estimates → §0.10 (W-invariant norm, or width cM+M_S); preservation of N_{θ∪{1}} used by §1.6 → §0.10 with §0.6, independent of the norm.

- Source locators checked against the text: 4. BPLZZ (arXiv v3) §2.4 opening, p.13 (bplzz line 601: a W-invariant Euclidean norm is fixed); §0.5's seminorm locator, same page (lines 601–608; the source's strip is open, the README's closed, which does not change MΘ or NΘ); Lemma 2.20, p.14 (line 656); Lemma 2.21, pp.15–16 (line 684). Lemma 2.23, p.17 (line 778) is unchanged. The printed page numbers agree with the running heads.
- The seeded sample (§§0.4, 0.5, 0.7, 0.11, 1.1, 2.1, 2.2, 2.12, 3.2, 3.3, 3.5, 3.8, 4.2a, 4.5, 5.1) lies in untouched text that the change does not affect. Of it, only §0.5's p.13 locator, which §0.10 now relies on, was checked.
- Against the merge base: no heading or layer removed, retitled or added; no Lean declaration changed; `Suggested.lean` unchanged. No other roadmap on `main` or in an open pull request cites §0.10. In this README only §1.4 lists §0.10 on its *Needs:* line.
- Fingerprints: §0.10 is recorded as `strengthened`, and the check reads it so. The section changes a hypothesis (the norm) and adds a conclusion (the cM+M_S form), so `strengthened` is right.
- Dependency check: `depcheck: 91 roadmaps, 394 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against 1203429d1c28`. Supplier-gap check: no new gap; the seven inherited ones are C02.
- Other automatic checks: one form hit, the brace exponent at line 316 (N01). The citation-sign check reports three untouched lines (C03); a probe showed that the leading singular "§0.3" is what triggers line 369.
- Elaboration of `TauCetiRoadmap/AutomorphicSpectralTheoryPartII/Suggested.lean` with `lake env lean`: no error, no warning; the file declares nothing. Pinned Tau Ceti `f98bd9c`: nothing on these strip estimates.
- Files changed outside the folder: none besides the pull request's own fingerprint record.
- Filed text: none found.

Overlap check: read AutomorphicSpectralTheory, GanGrossPrasadUnitaryGroups, AutomorphicFormsOnReductiveGroups (on `main`; the first two also at their open heads); none states difference-operator strip estimates; nothing shared.

Source independence: changed passages only; 4 passages compared with 1 source (BPLZZ §2.4, pp.13–16). The longest shared run is 5 words ("W-invariant Euclidean norm on h*ℂ"), which the mathematics forces. The cM+M_S clause, the route sentence and the Check have no counterpart in the source. The largest share is bplzz, as in the previous review (49 of 93 there; the change adds one bplzz locator). Contents were not compared, since no layer was added, removed or reordered.

Research link: The multiplier and isolation theorems are those of Beuzart-Plessis–Liu–Zhang–Zhu (2019), used for the global Gan–Gross–Prasad conjecture, with the quotient analysis of Beuzart-Plessis–Chaudouard–Zydor (2022) and Lapid (2013). This rests on the README's Summary and on bplzz §§2–3 and bpcz §2.8 as read.

Scope: mainstream mathematics — headline targets are in Beuzart-Plessis–Liu–Zhang–Zhu, Annals of Mathematics 194 (2021), with Beuzart-Plessis–Chaudouard–Zydor, Publ. math. IHÉS 135 (2022), and Bernstein, J. Geom. Phys. 5 (1988); venues verified from Crossref records. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The library commit and the jobs-board triage that the description names as the origin of the report were not opened. They bear on no statement of the README.

## Source issues

- none

## For the human reviewers

- none

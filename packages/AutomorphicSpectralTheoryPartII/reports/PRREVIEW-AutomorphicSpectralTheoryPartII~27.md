# Review of AutomorphicSpectralTheoryPartII (pull request #8208 at 60b98fd)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `1203429`. The change is to §0.10: the additive strip estimates for S∈S_pol are now stated for a fixed W-invariant Euclidean norm, a form with width cM+M_S is stated for any other norm, and a counterexample is added as a Check. The new locator (BPLZZ §2.4, p.13), the counterexample and the cM+M_S form were each recomputed and hold; §1.4, the one section that uses §0.10, is unaffected. There is no finding. There are three small corrections and three format notes, none blocking: one correction is about the description, and two corrections and two format notes are in untouched text, for a separate pull request. Nothing is left for the human reviewers.

## C01 — The description says the additive form "needs" a Weyl-invariant norm, but invariance on the real Cartan dual is enough

A reader of the description would take W-invariance of the norm on h*ℂ to be necessary for the additive estimate. It is not: the strips of §0.5 depend only on ‖Re α‖, and Re α lies in the real space h*, while the weights (1+‖α‖)^r change only by constants under an equivalent norm. So the additive estimate holds whenever the restriction of the norm to h* is W-invariant.

An example: on ℂ² take the Hermitian norm ‖z‖² = |z₁|²+|z₂|²−2ε·Im(z̄₁z₂) with 0<ε<1. On ℝ² it is the standard norm, which the swap preserves. On ℂ² the swap does not preserve it: at z=(1,i) it gives 2−2ε and at the swapped point 2+2ε. For S=w the additive estimate still holds, with r_S=0 and C=((1+ε)/(1−ε))^(|r|/2). The README itself is right: it says only that the additive form "can fail". The description would agree with it as "The additive form holds for a norm the Weyl group preserves, and can fail for another".

## C02 — Untouched text: seven supplier contracts in `## Exact supplier contracts` are still gaps

The "What <Supplier> must provide" paragraphs at lines 1627, 1637, 1659, 1667, 1675, 1683 and 1699 (real-plancherel-decomposition, minimal-type-detection, satake-exponential-family, real-point-root-data, real-descent-cartan, local-sobolev-evaluation, hilbert-schmidt-nuclear-composition) each leave a statement the layers use without an owner. A separate pull request can state each in its supplier as a new section at the end of the named layer (AutomorphicFormsOnReductiveGroups Layer 2 for the first two, SmoothRepresentationsOfLocalGroups at SR.4, ReductiveGroups Layer 7, LieGroups Layer 7, PDE, VonNeumannAlgebras V4) and cite it, or state it here where it is special to this roadmap.

## C03 — Untouched text: three supplier lists start with a singular or bare opener, so the content tools may drop an id

The *Needs:* line of §1.2 (line 369) and the Dependencies paragraphs of Layers 3 and 5 (lines 1158 and 1579) read "AutomorphicFormsOnReductiveGroups §0.3 (…), §§2.1–2.4, 2.7", "AutomorphicLFunctionsAndLocalFactors AL.R.2 and AL.3.6.1–AL.3.6.2" and "AutomorphicLFunctionsAndLocalFactors AL.R.4 and AL.3.7.2". The content repository's reader takes an id with no sign of its own after such an opener as possibly this roadmap's own and drops it when this roadmap has a section of that number. This roadmap has a §2.7, so the edge from §1.2 to AutomorphicFormsOnReductiveGroups §2.7 is lost today.

The repair is "AutomorphicFormsOnReductiveGroups §§0.3 (…), 2.1–2.4, 2.7", "AutomorphicLFunctionsAndLocalFactors §§AL.R.2 and AL.3.6.1–AL.3.6.2" and "AutomorphicLFunctionsAndLocalFactors §§AL.R.4 and AL.3.7.2".

## N01 — The new Check of §0.10 writes an exponent in TeX brace syntax

At line 316, `exp(NM)(1+M)^{−r_S}` stands outside a code span. A code span, or `(1+M)^(−r_S)`, would match the rest of the README.

## N02 — Untouched text: the second Check of §5.8 compares the data at one place, where a twist already relates them

The Check (line 1569) is true, but a twist by s on the diagonal torus of GL₂, which keeps the central character, multiplies the two values by `q^{−s}` and `q^{s}`; with `q^{−s}=−i` the values (i, −i) become (1, 1). Two places outside T of the same residue cardinality, with values (i, −i) at one and (1, 1) at the other, would separate the data up to twist.

## N03 — Untouched text: four passages still call a supplier layer "SpectralManifolds SM3"

The *Needs:* lines of §§2.5 and 2.18 say "SpectralManifolds Layer 3"; lines 615, 948, 1595 and 1721 say "SM3". "Layer 3" in those four places would give the layer one name.

## Previous findings

The previous review of this folder read this same head and had no finding. Its remarks stand as they were, since the head has not moved:
- C01 (the description's "needs"): not repaired; carried as C01.
- C02 (seven inherited contracts), C03 (three supplier lists): untouched text, not repaired; carried as C02 and C03.
- N01 (brace exponent, line 316): not repaired; carried as N01.
- N02 (§5.8 Check), N03 ("SM3"): untouched text, not repaired; carried as N02 and N03.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.10 additive estimate, W-invariant norm | ℂ², S=w (swap), standard norm, μ_N=exp(Nz₂), r=0 | p_{1,M,0}(wμ_N)=exp(NM)=p_{1,M,0}(μ_N) ≤ exp(N(M+M_S)) | holds, C=1, r_S=0 | none |
| §0.10 θ-form, W-invariant norm | θ={1,s}, S=t_s | p_{ϑ,M,r}(t_sμ)=p_{sϑs,M,r}(μ); s1s=1, sss=s: max over θ unchanged | holds, C=1 | none |
| §0.10 new Check, norm \|x\|²+4\|y\|² | point (M,0): norm M; strip sup of Re z₂ under \|x\|²+4\|y\|²≤M′² is M′/2 | left ≥ exp(NM)(1+M)^r; right = C·exp(N(M+M_S)/2); M>M_S gives M>(M+M_S)/2; M=2, M_S=1, N=10: e²⁰ against C·e¹⁵ | ratio exp(N(M−M_S)/2) unbounded: Check true | none |
| §0.10 width cM+M_S, the norm of the Check | ‖z‖₀≤‖z‖≤2‖z‖₀, c=2 | p_{1,M,0}(wμ_N)=exp(NM) ≤ p_{1,2M+M_S,0}(μ_N)=exp(NM+NM_S/2) | holds, C=1; c=2 sharp here | none |
| §0.10 width cM+M_S, general | a‖·‖₀≤‖·‖≤b‖·‖₀ | ‖·‖-strip M inside ‖·‖₀-strip M/a; widened ‖·‖₀-strip M/a+M_S⁰ inside ‖·‖-strip bM/a+bM_S⁰; weights change by max(b,1/a)^\|r\| | c=b/a≥1, new M_S=bM_S⁰ | none |
| §0.10, degenerate cases | W trivial (G_m); rank 0 | trivial W: every norm invariant, t_λ widens by \|Re λ\|, weight factor (1+\|λ\|)^\|r\|; rank 0: every seminorm is \|μ(0)\| | consistent, c=1 allowed | none |
| Description: "needs" a W-invariant norm (C01) | Hermitian norm with ε=½ at z=(1,i) | ‖z‖²=1, ‖wz‖²=3: not invariant; standard on ℝ²; estimate for w holds with C=3^(\|r\|/2) | invariance on h* suffices | C01 |
| §1.4, the consumer of §0.10 | Kostant differences S_i∈S_pol | asks for widened-strip estimates only; both forms give them; MΘ, NΘ do not depend on the norm | unaffected | none |
| §5.8 second Check (N02) | twist with q^{−s}=−i | (i·(−i), (−i)·i)=(1,1); product of values 1 before and after | one place does not separate up to twist | N02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.10 | no other roadmap (*Needs:* §0.9; §0.5) | — | — | the changed section cites no supplier roadmap |

Downstream use (the consumer of the changed section): §1.4's estimates for its Kostant differences, 3 clauses: S_i∈S_pol → §0.9 with BPLZZ Lemmas 2.22–2.23; the p_{1,·,·} and θ-max estimates → §0.10 (invariant norm, or width cM+M_S); preservation of the rapid symbols used later → §0.10 with §0.5, independent of the norm.

- Source locators checked against the text: 5. BPLZZ §2.4 opening, p.13 (bplzz line 601: a W-invariant Euclidean norm is fixed, then the seminorms, lines 602–606; the source's strip is open and the README's closed, which changes no symbol algebra); notation before Lemma 2.20, p.14 (line 650); Lemma 2.20, p.14 (line 656); Lemma 2.21, p.15 (line 684); Lemma 2.23, p.17 (line 778). Printed pages read from the running heads (lines 683, 777).
- The seeded sample (§§0.9, 1.3, 1.6, 2.5, 2.6, 2.9, 2.12, 3.2, 3.3, 4.2b, 5.1, 5.4, 5.5, 5.7, 5.8) lies in untouched text the change does not affect; of it, §0.9, which §0.10 rests on, was read against p.14 and p.17.
- Against the merge base: no heading or layer removed, retitled or added; `Suggested.lean` unchanged. No roadmap on `main` cites §0.10 of this roadmap; here only §1.4 lists it on a *Needs:* line.
- Fingerprints: §0.10 recorded `strengthened`, and read so. The section changes a hypothesis and adds a conclusion, so the kind is right.
- Dependency check: `depcheck: 93 roadmaps, 403 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against 1203429d1c28`. Supplier gaps: none new; seven inherited (C02).
- Other automatic checks: one form hit, the brace exponent at line 316 (N01); the citation-sign check reports three untouched lines (C03).
- Elaboration of `TauCetiRoadmap/AutomorphicSpectralTheoryPartII/Suggested.lean` with `lake env lean`: no error and no warning; the file declares nothing. Files changed outside the folder: none besides the pull request's own fingerprint record.
- Filed text: none found.

Overlap check: read AutomorphicSpectralTheory, GanGrossPrasadUnitaryGroups, AutomorphicFormsOnReductiveGroups; nothing shared (none states strip estimates for difference operators).

Source independence: changed passages only; 4 passages compared with 1 source (BPLZZ §2.4, pp.13–15); longest shared run 5 words ("W-invariant Euclidean norm on h*ℂ"), forced by the mathematics; the cM+M_S clause, the route sentence and the Check have no counterpart in the source; largest share bplzz (54 mentions in the README); contents not compared, no layer added, removed or reordered.

Research link: The multiplier and isolation theorems are those of Beuzart-Plessis–Liu–Zhang–Zhu (2019), used for the global Gan–Gross–Prasad conjecture, with the quotient analysis of Beuzart-Plessis–Chaudouard–Zydor (2022) and Lapid (2013); rests on the README's Summary and on bplzz §2 as read.

Scope: mainstream mathematics — headline targets are in Beuzart-Plessis–Liu–Zhang–Zhu, Annals of Mathematics 194 (2021), with Beuzart-Plessis–Chaudouard–Zydor, Publ. math. IHÉS 135 (2022), and Bernstein, J. Geom. Phys. 5 (1988); venues verified from Crossref records. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The library commit and the jobs-board triage the description names as the origin of the report were not opened; they bear on no statement of the README.

## Source issues

- none

## For the human reviewers

- none

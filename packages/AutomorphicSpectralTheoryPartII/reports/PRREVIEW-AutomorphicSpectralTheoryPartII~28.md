# Review of AutomorphicSpectralTheoryPartII (pull request #8208 at 719f6eb)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 2 lines changed since `60b98fd`, together with the title and description as they stand now. The change puts the two bounds of the §0.10 counterexample in code spans and alters no mathematics; the Check was recomputed and holds, and the description now agrees with the README on the norm. There is no finding. There are three small corrections and two format notes, none blocking: the fingerprint record no longer matches §0.10 at this head, and the other four remarks are in untouched text, for a separate pull request. Nothing is left for the human reviewers.

## C01 — The fingerprint record classifies the §0.10 of the previous head, so at this head the section is unclassified

The record `goals/fingerprint-changes/AutomorphicSpectralTheoryPartII-6cfbedbf.toml` has one entry, for `AutomorphicSpectralTheoryPartII.0.10`, from `d86ecf87eac2` to `7d11f07450da`, kind `strengthened`. The code spans added to the last Check of §0.10 (line 316) moved the section's fingerprint again: against `main` it now goes from `d86ecf87eac2` to `11c1bdb36733`. The entry therefore matches no transition, the fingerprint check reads §0.10 as unclassified, and it reports the entry as one that classifies nothing. The description's sentence "§0.10 is recorded as strengthened, in `goals/fingerprint-changes/AutomorphicSpectralTheoryPartII-6cfbedbf.toml`" is for the same reason not what the check reads at this head.

The kind itself is right: against `main` the section changes a hypothesis (a fixed W-invariant norm) and adds a conclusion (the width cM+M_S for any other norm), so `strengthened` stands. The record is this pull request's own and has not landed, so the repair is to bring its `to_fp` to `11c1bdb36733`, which `tauceti-roadmap fingerprints --pr 8208 --kinds FILE` does; the description's sentence is then true again as written.

## C02 — Untouched text: seven supplier contracts in `## Exact supplier contracts` are still gaps

The "What <Supplier> must provide" paragraphs at lines 1627, 1637, 1659, 1667, 1675, 1683 and 1699 (real-plancherel-decomposition, minimal-type-detection, satake-exponential-family, real-point-root-data, real-descent-cartan, local-sobolev-evaluation, hilbert-schmidt-nuclear-composition) each leave a statement the layers use without an owner. A separate pull request can state each in its supplier as a new section at the end of the named layer (AutomorphicFormsOnReductiveGroups Layer 2 for the first two, SmoothRepresentationsOfLocalGroups at SR.4, ReductiveGroups Layer 7, LieGroups Layer 7, PDE, VonNeumannAlgebras V4) and cite it, or state it here where it is special to this roadmap.

## C03 — Untouched text: three supplier lists start with a singular or bare opener, so the content tools may drop an id

The *Needs:* line of §1.2 (line 369) and the Dependencies paragraphs of Layers 3 and 5 (lines 1158 and 1579) read "AutomorphicFormsOnReductiveGroups §0.3 (…), §§2.1–2.4, 2.7", "AutomorphicLFunctionsAndLocalFactors AL.R.2 and AL.3.6.1–AL.3.6.2" and "AutomorphicLFunctionsAndLocalFactors AL.R.4 and AL.3.7.2". The content repository's reader takes an id with no sign of its own after such an opener as possibly this roadmap's own and drops it when this roadmap has a section of that number. This roadmap has a §2.7, so the edge from §1.2 to AutomorphicFormsOnReductiveGroups §2.7 is lost today.

The repair is "AutomorphicFormsOnReductiveGroups §§0.3 (…), 2.1–2.4, 2.7", "AutomorphicLFunctionsAndLocalFactors §§AL.R.2 and AL.3.6.1–AL.3.6.2" and "AutomorphicLFunctionsAndLocalFactors §§AL.R.4 and AL.3.7.2".

## N01 — Untouched text: the second Check of §5.8 compares the data at one place, where a twist already relates them

The Check (line 1569) is true, but a twist by s on the diagonal torus of GL₂, which keeps the central character, multiplies the two values by `q^{−s}` and `q^{s}`; with `q^{−s}=−i` the values (i, −i) become (1, 1). Two places outside T of the same residue cardinality, with values (i, −i) at one and (1, 1) at the other, would separate the data up to twist.

## N02 — Untouched text: four passages still call a supplier layer "SpectralManifolds SM3"

The *Needs:* lines of §§2.5 and 2.18 say "SpectralManifolds Layer 3"; lines 615, 948, 1595 and 1721 say "SM3". "Layer 3" in those four places would give the layer one name.

## Previous findings

The previous review, of `60b98fd`, had no finding (no R item). Its remarks at this head:

- C01 (the description said the additive form "needs" a W-invariant norm) — repaired: the description now reads "The additive form holds for a norm that the Weyl group preserves, … and can fail for another", as the README does.
- C02 (seven inherited supplier contracts) — not repaired: untouched text, lines 1627–1699; carried as C02.
- C03 (three supplier lists) — not repaired: untouched text, lines 369, 1158, 1579; carried as C03.
- N01 (brace exponent outside a code span, line 316) — repaired: `exp(NM)(1+M)^{−r_S}` and `exp(N(M+M_S)/2)` are code spans. The repair moved the fingerprint of §0.10 and left the record behind: C01 of this report.
- N02 (§5.8 Check) — not repaired: untouched text; carried as N01.
- N03 ("SM3") — not repaired: untouched text; carried as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.10 last Check (the changed line), norm \|x\|²+4\|y\|² | S=w, μ_N=exp(Nz₂); point (M,0), norm M; sup of Re z₂ on 4y²≤M′² is M′/2 | left ≥ exp(NM)(1+M)^(−r_S); right = C·exp(N(M+M_S)/2); M=2, M_S=1, N=10: e²⁰·3^(−r_S) against C·e¹⁵ | ratio exp(N(M−M_S)/2) unbounded for M>M_S: Check true | none |
| §0.10 additive estimate, W-invariant norm (cited by the Check) | ℂ², standard norm, S=w, μ_N, r=0 | p_{1,M,0}(wμ_N)=exp(NM)=p_{1,M,0}(μ_N) ≤ exp(N(M+M_S)) | holds, C=1, r_S=0 | none |
| §0.10 width cM+M_S, the norm of the Check | ‖z‖₀≤‖z‖≤2‖z‖₀, c=2 | p_{1,M,0}(wμ_N)=exp(NM) ≤ p_{1,2M+M_S,0}(μ_N)=exp(NM+NM_S/2) | holds; agrees with the Check (M ≤ (2M+M_S)/2) | none |
| Description, "holds for a norm the Weyl group preserves, and can fail for another" | Hermitian norm standard on ℝ², not invariant on ℂ² (ε=½, z=(1,i): 1 against 3) | additive estimate for w still holds there, C=3^(\|r\|/2); "can fail" is not "fails" | sentence true | none |
| Fingerprint of §0.10 (C01) | record entry against the transition on the merge with `main` | record: d86ecf87eac2 → 7d11f07450da; head: d86ecf87eac2 → 11c1bdb36733 | entry matches nothing; unit unclassified | C01 |

The rows of the previous review for the untouched statements (the θ-form, the general cM+M_S argument, the degenerate cases, §1.4, §5.8) stand as in the previous review, of `60b98fd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.10 | no other roadmap (*Needs:* §0.9; §0.5) | — | — | the changed section cites no supplier roadmap |

- Source locators checked against the text: 2, for the changed section. BPLZZ §2.4 opening, p.13 (bplzz line 601: a W-invariant Euclidean norm is fixed before the seminorms, lines 602–606); Lemma 2.20, p.14 (bplzz line 656). The changed line itself carries no locator.
- The seeded sample: of its fifteen targets only §0.10 lies in the change; it was read as above. The other fourteen (§§0.1, 0.4, 0.11, 1.1, 1.2, 1.2a, 1.5, 2.5, 2.15a, 3.3, 4.1, 4.2, 4.3, 4.8) are untouched text and were not read again.
- Title and description against the head and against the change from `main` (6 lines of the README, 4 added and 2 removed; no heading, layer or Lean declaration added or removed; no supplier added or dropped): every sentence holds except the one on the record (C01). "A roadmap already on main" is right; §1.4 is the only section listing §0.10 on a *Needs:* line.
- Fingerprints: one unit changes, §0.10; the record's kind `strengthened` is right for the change, and its `to_fp` is stale (C01).
- Dependency check: `depcheck: 96 roadmaps, 428 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against 1203429d1c28 (CYCLE, UNRESOLVED and HELD block)`. Supplier gaps: none new; seven inherited (C02).
- Other automatic checks: all passed at this head.
- Elaboration of `TauCetiRoadmap/AutomorphicSpectralTheoryPartII/Suggested.lean` with `lake env lean`: no error and no warning; the file declares nothing and is unchanged. `metadata.toml` has `core = true`. Files changed outside the folder: none besides the pull request's own fingerprint record.
- Filed text: none found.

Overlap check: read AutomorphicSpectralTheory, GanGrossPrasadUnitaryGroups, AutomorphicFormsOnReductiveGroups; nothing shared (none states strip estimates for difference operators; no open pull request changes this roadmap or drops an id it cites).

Source independence: changed passages only; 1 passage compared with 1 source (the Check of §0.10 against BPLZZ §2.4, pp.13–15); none shared, the Check has no counterpart in the source; largest share bplzz (54 mentions in the README); contents not compared, no layer added, removed or reordered.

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

# Review of MaassForms (pull request #7284 at 7ae4c71)
**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `5d4d636`. The one changed line, the Dependencies paragraph of Layer 6, now names the two supplier sections the earlier small correction asked for and carries the section sign the earlier format note asked for; both sections exist in AutomorphicLFunctionsAndLocalFactors at this head and on `main` and state what §6.1 takes from them. Accepted; no finding, no small correction and one format note, not blocking; nothing new for a human to decide.

## N01 — The `*Needs:*` line of §6.1 lists several supplier sections after a singular section sign

Line 1144 reads "AutomorphicLFunctionsAndLocalFactors §AL.3.3.5, AL.2.2.4, AL.3.5.3, AL.3.6.1 and AL.R.1–AL.R.3", and line 939 lists "AL.2.1.4, AL.2.2.4–AL.2.2.5 and AL.3.7.1" with no sign. Both lines are untouched by this pull request, and no section of this roadmap can carry an `AL.`-prefixed id, so no edge is lost (the section check reports nothing). The form the repaired line 1268 now has would be `§§AL.3.3.5, AL.2.2.4, AL.3.5.3, AL.3.6.1 and AL.R.1–AL.R.3`.

## Previous findings

The previous report had no finding (R); its two non-blocking remarks are accounted for here.

- C01 — repaired: line 1268 now lists "AL.2.1.4, AL.2.2.4, AL.2.6.1, AL.2.6.2, AL.3.3.5, AL.3.16.1, AL.3.16.2", covering both sections §6.1 needs.
- N01 — repaired: line 1268 now reads "AutomorphicLFunctionsAndLocalFactors §§AL.R.1–AL.R.3, …".

## Verified sound

### Supplier citations of the changed line

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 6 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.2.2.4 | yes, `#### AL.2.2.4 Casselman’s newvector theorem` (head and `main`) | yes | `dim π^{K₁(pⁿ)} = max(0, n−c(π)+1)`, the minimal line and its central-character action; the newvector input of §6.1's classical-to-adelic comparison. New on this line. |
| Layer 6 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.3.3.5 | yes, `#### AL.3.3.5 Generic finite-place newforms` (head and `main`) | yes | Conductor `c` and the `K₁(P^c)` line for generic irreducible `π` of `GLₙ(F)`; rank two is referred to AL.2.2. Named on §6.1's `*Needs:*` line. New on this line. |
| Layer 6 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.R.1–AL.R.3 | yes | yes | Unchanged but for the sign; as in the previous review. |
| Layer 6 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.2.1.4, AL.2.6.1, AL.2.6.2, AL.3.16.1, AL.3.16.2 | yes, all five headings | yes | Unchanged but for the sign; as in the previous review. |
| Layer 6 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.3.5–AL.3.6 | yes, `### AL.3.5`, `### AL.3.6` | yes | AL.3.5.3 and AL.3.6.1 are what §6.1 uses. Unchanged. |
| Layer 6 Dependencies | LFunctions Layer 0 | yes | yes | Unchanged. |

### Adversarial table

| Statement | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| AL.2.2.4 dimension formula, as cited by line 1268, against §6.1's bad-prime factors | `c=0`; `c=1` (unramified Steinberg twist); `n=c−1`, `n=c` | `max(0,n−c+1)`: `n+1` at `c=0`; `n` at `c=1`; `0` and `1`. §6.1 at `p‖N`, trivial `χ`: `c=1`, factor `(1−μ(ϖ)p^{−1/2−s})⁻¹` with `η_p=−μ(ϖ)`, i.e. `(1+η_p p^{−1/2−s})⁻¹`; `c≥2` with trivial central character: factor 1. | Agree; no change. |
| AL.3.3.5 conductor, as cited by line 1268 | `n=1`; `c=0`; ramified `χ∘det`, `n≥2` | `n=1`: `c` is the character conductor; `K₁(P⁰)=GLₙ(O)` gives the spherical line; `diag(u,1,…,1)∈K₁(P^m)` acts by `χ(u)≠1`, so no fixed vector: nongeneric, excluded. | Agree with the supplier's Checks; no change. |

The rows for the untouched statements stand as in the previous review, of `5d4d636`.

- Record against the merge base: 9 layers at the base, 9 at the head; no heading, item or Lean declaration removed, renamed or added; the only changed line of the folder is line 1268.
- Supplier sections opened at this head: AL.2.2.4 and AL.3.3.5 read in full (both also on `main`); the headings of the other nine cited ids confirmed.
- Dependency check, rerun: `depcheck: 66 roadmaps, 237 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check, rerun: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks at this head: all passed, the targeted build included. `Suggested.lean` is unchanged against `main`; elaborated again: exit 0, 32 messages, each the `sorry` warning, no error.
- Outside the folder: the pull request's other changes lie in the roadmap folders that are its own and in its fingerprint-change record; nothing else. `metadata.toml` has `core = true`.
- The pull request's text: title and description read against this folder's change at this head; "Replace whole-layer and multi-layer citations … with the specific results each roadmap uses" holds for Layer 6; no sentence is contradicted and nothing this folder changes is left unstated.
- Source locators: none opened; the change alters no statement and no locator, and no sampled target lies in a changed passage.
- Filed text: none found.

Overlap check: read BianchiModularForms, ModularForms, CongruenceSpectralGap; nothing shared. Casselman's newvector theorem and generic newforms stay owned by AutomorphicLFunctionsAndLocalFactors, whose needs for them do not name this roadmap, so the two added citations close no loop.

Source independence: changed passages only; 1 passage compared (a list of section ids, no prose), with 0 sources, none shared; the arrangement was not compared (no layer added, removed or reordered).

Research link: Layers 3–6 state the spectral theory of Hecke–Maass newforms (Selberg 1965, the `3/16` bound; Atkin–Lehner 1970 and Atkin–Li 1978, newforms; Duke–İmamoğlu–Tóth 2016, the level-one completed L-function), feeding the completed-L-function data of LFunctions; from the README's summary and references.

Scope: mainstream mathematics — the change adds no section, target or source, so step 0 passes without more. Headline sources as the README's reference list gives them: Atkin–Lehner, Math. Ann. 185 (1970); Selberg, Proc. Sympos. Pure Math. 8 (AMS, 1965); Iwaniec, Graduate Studies in Mathematics 53 (AMS). Venues not re-verified this round.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: no fingerprint report could be made at this head, because the head conflicts with the branch it merges into; the kinds given in the pull request's fingerprint-change record were not checked.
- Inherited unchanged: the textbook and journal sources recorded as unreadable in the earlier reports (Iwaniec's two books, Bump, Iwaniec–Kowalski, Atkin–Lehner, Atkin–Li, Huxley, Elstrodt–Grunewald–Mennicke, Hejhal, Maass, Roelcke, Selberg) were not read; no changed passage cites them.

## Source issues

- none

## For the human reviewers

- none

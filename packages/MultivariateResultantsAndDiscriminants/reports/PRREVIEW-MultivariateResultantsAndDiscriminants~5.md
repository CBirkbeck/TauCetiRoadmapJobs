# Review of MultivariateResultantsAndDiscriminants (pull request #7190 at ad9329d)
**Verdict:** accepted

**Summary.** Accepted: the one line changed since the previous review adds `core = true` to the folder's `metadata.toml`, which repairs the previous review's only small correction and introduces no new problem; no mathematics changed. The title and description still agree with this head. One format note is carried from the previous review and does not block. Nothing is left for a human to decide beyond the final approval.

## N01 — Step 3 of the route of §2.1 uses the primality of §1.2, which needs `n ≥ 1`, while the target is stated for every `n`

Unchanged at this head (line 264: "`𝔄` is prime (§1.2)"). For `n = 0` there is no coefficient to choose and the ideal is the unit ideal, so `r = 1` directly; one clause in the route would say so.

## Deferred findings

- D01 — resolved: `metadata.toml` at this head reads `topic = "math.AC"` then `core = true`, as asked.

## Previous findings

The previous review, of `cb68d9f`, had no finding (R); its small correction and its format note are accounted for here.

- C01 (`metadata.toml` lacks `core = true`) — repaired: the file is now the two lines `topic = "math.AC"` and `core = true`, the form the repository's README gives under "Say whether it is core" and the form of both suppliers on main.
- N01 (step 3 of §2.1 and `n = 0`) — not repaired: the route still invokes the primality of §1.2 with no clause for `n = 0`. Written again above as N01.

## Verified sound

| statement | instances tried | values computed (README / other side) | result | change |
| --- | --- | --- | --- | --- |
| `metadata.toml`: the roadmap is core | subject against the README's list of core areas; suppliers' files on main | commutative algebra (`math.AC`), listed under algebra; GroebnerEliminationAndBezout and ZeroDimensionalIdeals on main: `topic = "math.AC"`, `core = true`; no `core = false`, key after the topic | holds | none |
| §5.1 one variable (`resultant_unique`), spot check, the diff changes no statement | `F = 5X³`, `d = 3`; `d = 0`, `F = c`; `F = 0` | README Check: `5` / coefficient of `X³`: `5`; generic `U·1`: inertia ideal `(U)`, generator `U`, value `c` / coefficient of `X⁰`: `c`; `0` / `0` | holds | none |

The rows for all other statements stand as in the previous review, of `cb68d9f`: the diff changes no statement, no README line and no Lean line.

No changed passage cites another roadmap, so there is no row of supplier citations to add; the supplier headings GroebnerEliminationAndBezout §6.3 and ZeroDimensionalIdeals §§2.1 and 2.3 are still on main under those ids.

- Changed passage read in full: one line of `metadata.toml`; `README.md` and `Suggested.lean` are byte-identical to `cb68d9f` (the diff between the two heads lists only `metadata.toml`).
- Title and description read against this head: the roadmap is new (not on main); the suppliers and sections named agree with `## Exact supplier contracts`; the sources read and not read agree with `## References`; the added metadata line is nothing a reader of the description must be told. Nothing contradicted, nothing left unstated.
- Automatic checks at this head: all pass (one note about form, the bare `import Mathlib`, never a finding). Dependency check, run again: `depcheck: 52 roadmaps, 178 edges, 0 problem(s)`. Section check, run again: `sections: 0 finding(s)`. No file changed outside the folder.
- Elaboration, run again: `Suggested.lean` elaborates with 47 `sorry` warnings and no error or other message.
- Overlaps: no other open pull request changes this roadmap, drops an id it cites, or adds an id it adds.
- The seeded sample's targets all lie in untouched text; none falls in the changed passage.

Overlap check: read GroebnerEliminationAndBezout, ZeroDimensionalIdeals, PolynomialRemainderSequencesAndResultants; the multiplicity of a point and Stickelberger's formula are owned by ZeroDimensionalIdeals §§2.1, 2.3, the Bézout count by GroebnerEliminationAndBezout §6.3, and this roadmap cites both; nothing else shared.

Source independence: changed passages only: the change is one line of `metadata.toml` and holds no prose, so 0 passages compared with 0 sources; it adds, removes or reorders no layer, so the arrangement was not compared again (earlier result: largest share Busé–Jouanolou, about 47 of 130 locators; independent).

Research link: the universal resultant and discriminant over `ℤ` are the objects of Jouanolou (1991) and Busé–Jouanolou (2014); Busé–Mourrain (2009) use them for iterated resultants and discriminants, Busé–Dedieu for weight properties in projective enumerative geometry. Rests on the README's References and the texts read.

Scope: mainstream mathematics — headline targets stated in Jouanolou, Adv. Math. 90 (1991), per the bibliographies of three sources read; Busé–Jouanolou, Math. Comput. Sci. 8 (2014), arXiv v1 read; Busé–Mourrain, Math. Comp. 78 (2009), arXiv v2 read. Commutative algebra; no source author matches `kim-em`; lowest rung sits on Tau Ceti's binary resultants.

## Not verifiable

- Jouanolou, *Le formalisme du résultant*, Adv. Math. 90 (1991): paywalled. Step 6 of §2.1 for a general coefficient ring rests on it, as cited through Busé–Jouanolou, Proposition 2.3. Unchanged since the previous review.
- No source was opened this round: the change touches no cited statement.

## Source issues

- none

## For the human reviewers

- none

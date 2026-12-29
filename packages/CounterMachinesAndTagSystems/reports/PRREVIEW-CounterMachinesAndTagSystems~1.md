# Review of CounterMachinesAndTagSystems (pull request #10160 at 05724df)
**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons, neither of which is a false theorem. The undecidability statements that the Summary gives as headline results are absent from `Suggested.lean` although two of them elaborate at the pins as they stand, and the shared step-execution semantics (`evalN`, `HaltsIn`, `Halts`, `Diverges` and their API) is owned word for word by the open TuringMachines roadmap as well. Every stated theorem I could test held: the one-counter horizon on all machines with up to 3 states, the `PRIMEGAME` values and macro-step invariant up to `2^75`, and the tag and cyclic-tag routes by hand. There are four small corrections and two format notes, none blocking, and three questions about sources I could not read; one item is left for a human, the unread Minsky 1967 text.

## R01 (P2) — The undecidability results named among the headline theorems are not stated in `Suggested.lean`, and its docstring does not say why

The Summary's three headline bullets each end in an undecidability claim (two-counter halting, `2`-tag and cyclic-tag halting, FRACTRAN halting), and §§0.2, 1.1, 1.2 and 2.1 name them as targets, together with the computable decider for one-counter machines in §0.3. `Suggested.lean` states only the seven simulation theorems, and its module docstring says every other target is in the README only; it names no headline as not statable. An implementer who proves all seven has not been asked for a single undecidability statement, and for three of the four the README gives no exact predicate either ("halting of encoded cyclic tag systems is undecidable", line 255; "undecidability of FRACTRAN halting … via §0.2", line 296), so it is not fixed whether the program, the input, or both vary.

Two of them are statable at the pins with no new definition. On a copy of the file, both of these elaborated with `sorry` as the only warning:

    theorem probe_fractran :
        ¬ ComputablePred fun x : FractranProg × ℕ => Halts (fractranStep x.1) x.2 := sorry
    theorem probe_m2 : ∃ (S : ℕ) (M : Minsky2Prog S) (q0 : Fin S),
        ¬ ComputablePred fun n : ℕ => Halts M.step (q0, 2 ^ n, 0) := sorry

(`FractranProg = List (ℕ × ℕ)` is already `Primcodable`; the second is the fixed-universal-machine form of §0.2.) A cyclic-tag analogue over `{l : List (List Bool) // l ≠ []} × List Bool` failed for want of a `Primcodable` instance, so that one, the `2`-tag one and the uniform form over `Minsky2ProgCode` need a coding that is defined nowhere yet.

The smallest change: add the FRACTRAN statement and a two-counter statement to `Suggested.lean`; in §§1.1, 1.2 and 2.1 write the predicate each undecidability target negates (over which coded type, from which start configuration); and for those that still cannot be stated, name them in the module docstring with the carrier each lacks (the `Primcodable` coding of programs).

## R02 (P2) — The fuel-indexed execution semantics has two owners: this roadmap and the open TuringMachines roadmap

The Conventions and §0.1 define `evalN`, `HaltsIn`, `Halts` and `Diverges` for an arbitrary `step : α → Option α` and ask for their API (the addition law for `evalN`, monotonicity of `HaltsIn`, divergence as the negation of halting), and the Scope section's ownership list rests on them. The open roadmap TuringMachines (pull request 10158) defines the same four combinators with the same bodies, asks for the same API under the same proposed names in its §0.1 ("Define the generic fuel-indexed step combinators `evalN`, `HaltsIn`, `Halts`, and `Diverges`", with `evalN_add` among the identities), and lists "fuel-indexed execution" among what it owns (its Scope, Layer 0 bullet). Its `Suggested.lean` declares the four definitions verbatim in its own namespace. Each README calls the other roadmap independent and neither cites the other, so the library would receive the generic layer twice, under `TauCeti/Computability/CounterMachine/` and under `TauCeti/Computability/TuringMachine/`, and a later roadmap comparing a Turing machine with a counter machine would have two unrelated `Halts`.

The smallest change: give the generic combinators and their API one owner. Either this roadmap keeps them and TuringMachines cites §0.1 here, or the reverse, with the README of the citing roadmap naming the other and its section on the `*Needs:*` line of §0.1 and the description stating the merge order between the two. The four definitions may stay in `Suggested.lean` as the simple definitions the headlines need; what changes is that the README of the non-owner says where they are owned and drops the API targets.

## C01 — Cocke and Minsky did not compile two-counter machines into `2`-tag systems; their proof emulates Turing machines

The Summary says "Cocke and Minsky (1964) compiled two-counter machines into Post `2`-tag systems" (line 8), §1.1 is titled and attributed as the Cocke–Minsky theorem with "Route (Cocke–Minsky 1964)" for the doubled-block encoding (line 201), and the description repeats "Cocke–Minsky `2`-tag universality (1964) via uniform 3-pass parity-shift simulation". Cook 2004, which the README cites, describes that proof in §2.1 (pp. 4–7) and its note [12] (p. 39): the tag system emulates a two-symbol Turing machine whose tape is read as two binary numbers, and Minsky 1967 §14.6 gives the same proof. The statement of §1.1 (a two-counter machine, total productions, a halting equivalence, erasing singletons) and its three-pass route are therefore this roadmap's own variant. The route is sound: I followed it for `inc1`, `decJump1` and `decJump2` in both parity cases and for the halting drain (values below). A reader who opens the 1964 paper for the proof will not find it. Say that the universality of `2`-tag systems is Cocke–Minsky's and that the compilation from two-counter machines stated here is a variant with the route given, in the Summary, in §1.1 and in the description.

## C02 — Mathlib's `StateTransition.eval` is the same halting notion and is not cited

For `f : σ → Option σ`, `Mathlib/Computability/StateTransition.lean` defines `StateTransition.eval f : σ → Part σ` and `StateTransition.Reaches f`, with `StateTransition.mem_eval : b ∈ eval f a ↔ Reaches f a b ∧ f b = none`. So `Halts step x` here is `(StateTransition.eval step x).Dom`, and `evalN step k x = some y` implies `Reaches step x y`. The supplier contracts do not mention the file, and an implementer would build a parallel API. Add the file to `### From Mathlib` and state the comparison `Halts step x ↔ (StateTransition.eval step x).Dom` in §0.1 (as a target or a Check), keeping `evalN` and `HaltsIn` for the step counts that §0.3 needs.

## C03 — GeneralizedCollatzMaps, named as the consumer and as an owner, does not exist

The Summary says the roadmap "supplies the Minsky-machine and FRACTRAN compilers consumed by GeneralizedCollatzMaps" (line 38) and the Scope section hands seven topics to it, "which consumes Layer 2 here" (line 343). No roadmap of that name is on main or in an open pull request; the only other mention is in TuringMachines, which also only names it. Say that those topics are outside this roadmap and that a roadmap on generalized Collatz maps is planned, without asserting that it consumes Layer 2.

## C04 — The divergence clause of `primegame_generates_primes` holds for every start value

The last fraction of `primegame` is `(55, 1)`, and `n % 1 = 0` for every `n`, so `fractranStep primegame n` is never `none` and `Diverges (fractranStep primegame) n` holds for all `n` by induction on the fuel. As a clause of the headline it asks an implementer for nothing about `PRIMEGAME`. Mark it in the README as a sanity check, or keep only the second conjunct in the theorem.

## N01 — About a dozen names in code font are declared nowhere

`not_computable_minsky2_halts`, `Minsky2ProgCode`, `computable_minsky1_halts`, `Minsky1ProgCode`, `not_computable_twoTag_halts`, `exists_cyclicTag_simulating_twoTag`, `not_computable_cyclicTag_halts`, `minsky2ToFractran`, `minsky2ToFractran_step`, `not_computable_fractran_halts`, `haltsStepBool`, `evalN_add`, `haltsIn_le_mono`, `halts_iff_exists_bool` and `diverges_iff_not_halts` are not in `Suggested.lean`, so a reader cannot tell a proposed name from a declaration. State each fact in prose, or call them proposed names (those R01 adds excepted).

## N02 — The decidability of `1`-tag halting in §1.1 has no locator

The parenthesis at lines 196–199 gives a criterion and no source. The criterion is right when "letter" is read as a letter of the starting word (one full pass over the word applies the production morphism to it), and the sentence would be clearer saying so.

## Questions for the author

- §0.3 attaches "(Minsky 1967, Ch. 14)" to the claim that two counters are minimal. Where in that chapter is halting of one-counter increment/decrement machines shown decidable? I could not read the book. The horizon `c₀ S + S³ + 3 S² + 2 S + 1` is, as far as I can tell, this roadmap's own bound (the segment count in §0.3 gives `c₀ S + S³ + 2 S² + S + 1`); if so, the README should not let the locator read as covering it.
- The Conventions say that by Barzdin, Yao and Schroeppel no unencoded two-counter machine can "recognize `{n ^ 2}`" (line 64). Which of the three states the recognition result, as opposed to the non-computability of `2^n` and of functions with `f(n)/n → ∞`? I could not open Schroeppel's memo or Barzdin's paper.
- The Summary credits Conway 1972 as well as Conway 1987 with compiling two-counter machines into FRACTRAN. Does the 1972 note (on piecewise-linear iterations) contain FRACTRAN or the encoding `p_q · 2^{c₁} · 3^{c₂}`? I could read neither.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: `evalN`, `HaltsIn`, `Diverges ↔ ¬Halts` | `halt` program; `inc1 0` loop; `k = 0` | `evalN 1 = none` for `halt`; `HaltsIn 0` false always; `isSome` for all `k` on the loop | true for any `step` | R02, C02 |
| 0.1 Checks | 1-state `halt`, 1-state `inc1 0` | `HaltsIn 1`; never `none` | true | none |
| 0.2 `exists_minsky2_simulating_minskyK` | `k = 0` (product `1`, every state halts), `S = 0` (vacuous), `t = 0` (take `t' = 0`) | encoded value `∏ p_i^{c_i}`, counter 2 `0` at both ends | consistent; README = Lean | none |
| 0.2 `exists_minsky2_simulating_partrec` | identity code; divergent code; README vs Lean clause by clause | `2^n ↦ 2^n`; no halt; output `(2^y, 0)` | consistent; `Nat.Partrec.Code.id` exists at the pin | R01 |
| 0.2 Barzdin–Yao–Schroeppel remark | `f(n) = n·(3/2)^{v₂(n)}` (halve, triple while even) | computable unencoded, `f(2^a) = 3^a`, `f(n) = n` for odd `n` | limit condition, not limsup, is the right one; not refuted | question |
| 0.3 `minsky1_halting_decidable` | all machines `S ≤ 3`, 40000 random `S = 4`, every start state, `c ≤ 6`, run to 12× horizon | violations 0; worst halting fuel vs horizon: `S=2,c=6`: 8 vs 37; `S=3,c=6`: 10 vs 79; `S=4,c=6`: 23 vs 145 | true on all tested | none |
| 0.3 drift bound and segment count | `μ + (c+μ)L` with `μ+L ≤ S`; sum of segments | `≤ cS + S² `; total `cS + S³ + 2S² + S + 1 ≤` horizon | holds | question |
| 0.3 Checks | `S=1` `decJump 0 0`; `S=2` `decJump 1 0`, `halt` | horizon `c+7`, loops at `(0,0)`; halts at fuel `c+2`, horizon `2c+25` | true | none |
| 1.1 `exists_twoTag_simulating_minsky2` route | `inc1`; `decJump1` with `c₁>0` and `c₁=0`; `decJump2` with `c₂=0`; halt drain | pass-1 length `2+2^{c₁}+2·2^{c₂}`; odd case consumes `P⁰`, reads `P¹,X¹,Y¹`, `Z` eaten; result `HH(AA)^{2^{c₁'}}(BB)^{2^{c₂}}`; drain lengths even | sound; no length-1 word arises | C01 |
| 1.1 Checks | `prod 0 = [1]`, `prod 1 = [0]`, `L = 0, 1, 2, 3` | `HaltsIn 1, 1, 2, 3` | true | none |
| 1.2 cyclic tag definition and simulation | `A = 1` non-erasing singleton; word of length ≥ 2; erasing singleton | `(0,[true]) → (1,[true,true]) → (0,[true])` cycle; `2A` steps land at phase 0; `[]` at step `A`, `none` at `A+1` | true; hypothesis needed | none |
| 1.2 `exists_cyclicTag_simulating_minsky2` | composition of 1.1 clause 2 with the simulation | clause 2 supplies exactly the erasing-singleton hypothesis | consistent | R01 |
| 2.1 `fractranStep`, `minskyEnc`, compiler | `q = 0` denominator; self-loop `q' = q`; `c₁ = 0` at `decJump1`; `halt` | `n % 0 = n`; `p_q·2^a3^b ↦ 2p_{q'}·2^a3^b`; second fraction fires; no denominator divides | lockstep holds | none |
| 2.1 `primegame_generates_primes` | 600000 steps from 2 | powers of 2 at steps 19, 69, 280, 707, 2363, 3876, 8068, 11319, …: exponents 2, 3, 5, …, 73, exactly the primes ≤ 75; 74 outer states all `2^m·7^{g_m−1}` | true as far as computed | C04 |
| 2.1 Checks | `[(3,2)]`; swapped `decJump1` pair; steps 19 and 69 | halts at fuel `a+1`; `p_q` branch always fires; `decide` proves `evalN … 19 2 = some 4`, `… 69 2 = some 8` | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (none) | no `*Needs:*` line cites another roadmap | | | Mathlib and own sections only |

- Downstream use: undecidability of FRACTRAN halting, 3 clauses: programs and step → §2.1 `FractranProg`, `fractranStep`; halting → Conventions `Halts`; non-computability over coded pairs → Mathlib `ComputablePred`, `Primcodable (List (ℕ × ℕ) × ℕ)`; statement absent from the Lean file (R01).
- Downstream use: two-counter universality and undecidability, 4 clauses: machine → §0.1; `2^n` encoding → Conventions; code semantics → Mathlib `Nat.Partrec.Code.eval`; reduction → `ComputablePred.halting_problem` (`Mathlib/Computability/Halting.lean`); undecidability clause absent from the Lean file (R01).
- Source locators checked against the text: 1 (Cook 2004 §2.2, pp. 7–8: cyclic tag systems, one-hot encoding, `2k` appendants); venues of 4 sources verified.
- Library declarations opened at the pin: `StateTransition.eval`, `Reaches`, `mem_eval` (`Mathlib/Computability/StateTransition.lean`); `Nat.Partrec.Code.id`, `eval` (`PartrecCode.lean`); `ComputablePred.halting_problem` (`Halting.lean`); all 11 Mathlib files of the supplier contracts exist. No counter machine, tag system or FRACTRAN in Mathlib or Tau Ceti.
- Cross-roadmap names resolved: TuringMachines (open, pull request 10158; defers counter machines, tag systems and FRACTRAN to this roadmap), ComputabilityTheory (main), LogicAndDefinabilityInNumberTheory Layer 4 (main, Diophantine normal forms); GeneralizedCollatzMaps found nowhere (C03).
- Automatic checks: dependency check `depcheck: 166 roadmaps, 1151 edges, 0 problem(s)`; section check `sections: 0 finding(s)`; the targeted build passed; the supplier-gap check reported nothing; the one failed scanner is N01.
- Elaboration: a copy of `Suggested.lean` with the probes above elaborated with `sorry` as the only warning on the 7 theorems and 2 added statements; `simp` closed neither the horizon theorem nor the divergence clause; the 35 elaborated signatures agree with the README statements, no binder lost.
- Overlap check: read TuringMachines, ComputabilityTheory, HigherRecursionTheory, DegreeTheory; shared object: generic fuel-indexed execution (`evalN`, `HaltsIn`, `Halts`, `Diverges`), owned by both this roadmap and TuringMachines (R02); nothing shared with the others.
- Filed text: none found.
- `metadata.toml`: `math.LO`, `core = true`, as ComputabilityTheory on main.

Source independence: 6 passages compared with 1 source (Cook 2004: the definition, the simulation statement and both Checks of §1.2, the Summary sentence, the Lean docstring), none shared; largest share Cocke–Minsky 1964, 6 of 25 lines that cite a source (Minsky 1961/1967: 5), text and contents of neither readable; the layers (counter machines, tag systems, FRACTRAN) follow no single cited source.

Research link: Layer 0 is Minsky's two-counter universality (Minsky 1961); Layer 1 is the tag-system universality of Cocke–Minsky 1964 and the cyclic tag systems Cook 2004 uses for Rule 110; Layer 2 is Conway 1987. Rests on the README's references and on Cook 2004 §2 as read.

Scope: mainstream mathematics — computability theory (logic). Minsky, Ann. of Math. 74 (1961), and Cocke–Minsky, J. ACM 11 (1964), and Conway, Springer (1987), venues verified in Crossref; Cook, Complex Systems 15 (2004) 1–40, read from the publisher's copy. No cited author matches the pull request's author. Lowest rung sits directly on Mathlib's `Nat.Partrec.Code`.

## Filed text

Filed text: none found.

## Not verifiable

- Minsky 1961 (JSTOR only) and Minsky 1967 (Prentice-Hall, no legal copy found): the locators of §§0.2 and 0.3 were not checked.
- Cocke–Minsky 1964: the ACM page refused the request; its content is known here only through Cook 2004 §2.1 and note [12].
- Conway 1987 (Springer, paywalled) and Conway 1972: "§2" for `PRIMEGAME` and the compilation of §2.1 were not checked against the text; the statements were checked by computation.
- Barzdin 1963 and Schroeppel 1972: the repository page refused the request.

## Source issues

- none

## For the human reviewers

- Not tested: the sources cited most, Cocke–Minsky 1964 (6 of 25 citing lines) and Minsky 1961/1967 (5), could not be read, so wording and arrangement were compared only with Cook 2004.

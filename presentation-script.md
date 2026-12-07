# Presentation script — *What Decides a UFC Fight?*

36-315 final project · 4 speakers · one slide and one minute each, plus one
shared minute for the dataset.

**How this is scored.** Two of the spoken items are worth 10 points each and are
graded individually: *did you explain what each aesthetic in the graph refers
to*, and *did you explain the main takeaway with regard to your research
question*. Every script below does the aesthetics first and the takeaway second,
on purpose. Say the aesthetics out loud even if they feel obvious — that is a
scored line item, not a courtesy.

**Timing.** Each block is 130–150 words, which runs about 55–60 seconds at a
normal pace. Do not speed up to fit more in; cut a sentence instead. The
**(pause)** marks are real — they are where the audience looks at the graph.

---

## Slide 1 — Title · *Sam* · ~10 seconds

> Hi, we're group — Sam, Jacob, Harrison and Meera. Our project asks one
> question: given only what you know before the opening bell, how much of a UFC
> fight can you actually predict? We each took one pre-fight factor.

Then move straight on. Do not read the names off the slide; they are already
there.

---

## Slide 2 — The data · *Sam* · ~50 seconds

> One row in our dataset is **one fight** — a single bout between a red-corner
> and a blue-corner fighter. The `r_` and `b_` columns you'll see are those two
> corners. We have 7,177 fights, every UFC bout from March 2010 to March 2026,
> with 118 variables recorded on each. We work with the eleven weight divisions
> that have enough fights to analyse, which is 7,068 of them.
>
> The table on the left is the handful we actually use. For each fight we know
> the division, how long it lasted, how it ended — knockout, submission or
> decision — the date, who won, both fighters' ages, both fighters' records
> going in, and the pre-fight betting odds.
>
> The chart on the right is just how the fights are distributed across
> divisions: lightweight and welterweight are the busiest, and the three
> women's divisions on top are among the smallest. That imbalance matters later, so
> keep it in mind. **(pause)**
>
> Four factors, four questions, one each.

**Why this slide earns its minute:** the rubric asks the audience to come away
knowing *what an individual observation is* and *what variables you considered*.
The first sentence and the table are exactly those two things. Do not skip them.

---

## Slide 3 — Question 1, fight length · *Sam* · ~60 seconds

> My question: do the eleven weight divisions sort into distinct fight-length
> profiles, and does that ordering track weight all the way up?
>
> **Aesthetics.** The x-axis is minutes elapsed in a fight. The y-axis is the
> share of bouts still going at that minute — so every curve starts at 100% and
> falls as fights end. Colour is weight division, running light to dark from
> women's strawweight up to heavyweight, and the key inside the panel lists each
> division with its sample size. The dashed line at fifteen minutes is the final
> bell.
>
> **Takeaway.** The curves stack in weight order from the first minute onward.
> At the final bell, 67% of women's strawweight fights are still going against
> 38% of heavyweight ones — a 29-point spread on the same fifteen minutes.
> **(pause)**
>
> But at the very top it breaks down. Pooled over sixteen years, light
> heavyweight and heavyweight sit on top of each other — 38.9 versus 38.4
> percent — and a test can't tell them apart. **(pause)** Except that average is
> hiding a reversal. Split the window and heavyweight goes the distance 31.5
> percent of the time in the 2010s and 50 percent since 2022, on about 125 fights
> each — p equals 0.027 — alongside the collapse in its knockout rate that Jacob
> will show. Weight orders fight length
> across the card, and at the top the ordering moves around over time.

---

## Slide 4 — Question 2, finish mix · *Jacob* · ~60 seconds

> My question: has the mix of how fights end — knockout, submission, decision —
> changed across eras, and does it differ by division?
>
> **Aesthetics.** This is a mosaic. Each panel is one era. Within a panel,
> column **width** is that division's share of the era's fights, so wide columns
> are busy divisions. Tile **height** is the share of that division's fights
> ending each way, and **colour** is the finish type — red knockout, blue
> submission, grey decision. The number in each tile is that share.
>
> **Takeaway.** Across eras, almost nothing moves: 32 to 33 percent knockouts,
> 17 to 20 percent submissions, 48 to 50 percent decisions, in all three.
> A chi-square test can't detect era at all, p equals 0.51. **(pause)**
>
> Division splits it hard. Heavyweight and light heavyweight run 42 to 63
> percent knockouts; the women's divisions reach a decision two-thirds of the
> time. Where a fight happens tells you how it ends. When it happens barely moves
> the overall mix — though it does shift things inside particular divisions.

---

## Slide 5 — Question 3, the betting market · *Harrison* · ~60 seconds

> My question: where is the betting market's implied probability actually wrong,
> and does that depend on the matchup or on the fighters' experience?
>
> **Aesthetics.** I converted the odds to a probability and stripped out the
> bookmaker's margin. The x-axis is how much more experienced the favourite is
> than the underdog, in prior UFC fights, binned in fives. The y-axis is actual
> minus predicted win rate, so the dashed line at zero is a perfectly calibrated
> market. Point **size** is how many fights are in that bin — that matters.
> Colour and panel are matchup type: blue is competitive, priced under 65
> percent; orange is a clear favourite.
>
> **Takeaway.** On competitive fights the market is essentially perfect —
> favourites won 57.2 percent against a 58.0 percent price. **(pause)** On
> lopsided fights it misses in one direction, by about two points. The size of
> that miss depends on how you strip out the bookmaker's margin, so what I'd
> stand behind is the *trend*: the more lopsided the fight, the bigger the
> miss — one point, two points, nearly five as you go up. And experience
> explains none of it; the big swings are the thirty-fight bins.

---

## Slide 6 — Question 4, the age gap · *Meera* · ~60 seconds

> My question: does the younger fighter win more often as the age gap grows, and
> does that depend on weight division?
>
> **Aesthetics.** The x-axis is the age gap between the two fighters, binned in
> years, from one-to-two up to ten-plus. The y-axis is the share of those fights
> won by the younger fighter. Colour is weight band — orange lighter, green
> middle, blue heavier — and the thicker dark-grey line is all divisions combined.
> The two text callouts mark the level-off in the middle and the result at the
> widest gaps.
>
> **Takeaway.** Overall, youth wins more as the gap grows: 52% when the two are
> a year or two apart, 71% at ten years or more. **(pause)**
>
> But the climb depends on division. Follow the orange line — the lightest
> divisions run all the way to 80 percent at a ten-year gap, while the middle
> band flattens out around 57 through the middle bins before jumping to 71% at
> ten-plus. That difference between the lines is significant, p equals 0.003.
> Youth is worth most in the lightest divisions and least in the middle.

---

## Slide 7 — Closing · *Jacob or Sam* · ~15 seconds

> **Timing note.** Title (10s) + data (50s) + four minutes + this closing is
> 5:15 against a 5:00 cap. Either drop this slide and end on Meera, or trim the
> data slide to 35 seconds by cutting the division-chart sentence. Decide in
> rehearsal, not on the day.

> So: every factor we looked at predicts something, and then stops. Weight stops
> at light heavyweight. Era never worked in aggregate. Age works only through
> the gap. And the market is sharp on close fights and biased on lopsided ones.
>
> Knowing where a predictor runs out turned out to be more useful than knowing
> that it works. Thank you — the full report is at that link.

---

## Rehearsal notes

- **Run it with a timer, out loud, twice.** Reading silently takes about 60% of
  the time speaking does, so a script that "feels fine" in your head will run
  long on the day.
- **Hand-off line.** End your block by naming the next person: "…over to
  Jacob." Dead air between speakers is the most common way groups lose time.
- **The pauses are for the audience, not for you.** After a **(pause)**, stop
  talking and let them read the graph for two seconds.
- **If you are asked a question**, the speaker notes in `slides.qmd` under each
  slide have the backup numbers, including the results that *didn't* hold.
- **Do not apologise for your graph.** No "sorry, this is a bit busy" — it
  reads as a concession and the rubric is scoring graph quality separately.

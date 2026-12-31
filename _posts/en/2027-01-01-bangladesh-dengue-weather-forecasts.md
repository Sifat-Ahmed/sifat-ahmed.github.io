---
title: "Does Weather Actually Help Predict Dengue Outbreaks in Bangladesh?"
description: "A plain-English look at our study of 5 years of dengue hospitalizations across Bangladesh's 8 divisions—why weather data didn't consistently beat simple recent history, and how hidden forecasting choices can flip the winner."
translation_key: bangladesh-dengue-weather
topic: research
image: /img/blog/dengue-bangladesh-timeline.png
image_alt: Bar chart of monthly dengue hospital admissions across Bangladesh from 2022 through November 2026, highlighting the historic 2023 surge and the sharp September to November 2026 resurgence
---

Every monsoon and post-monsoon season in Bangladesh, hospitals brace for the same urgent question: **how many dengue patients are going to walk through the doors over the next one to three months?**

When a surge hits, hospital directors do not have the luxury of guessing. They need to order IV saline bags, diagnostic kits, mosquito nets, and overflow ward beds weeks in advance. And because *Aedes* mosquitoes breed in rainwater and thrive in warm, humid air, it feels completely natural to assume that adding weather data—temperature, rainfall, humidity, and wind—should make dengue forecasts noticeably more accurate.

In our [new research study](https://github.com/Sifat-Ahmed/bangladesh-dengue-forecasting) (with Sakiba Sabrina and Prof. Faisal Muhammad Shah at AUST), we put that intuition to a strict, real-world test across all eight administrative divisions of Bangladesh.

**The short answer surprised us:** once a forecast already knows *recent hospital admissions* and *the time of year*, adding the weather data we tested gave **no consistent multi-season improvement**. Even more importantly, we uncovered a hidden methodological trap: **changing how past errors are turned into safety-margin bands can completely flip whether weather looks helpful or harmful—even when the underlying forecast model stays identical.**

---

## 1. The Situation in Bangladesh: Why Outbreaks Are So Hard to Predict

Between January 2022 and November 2026, Bangladesh experienced dramatic swings in dengue hospitalizations across all eight divisions (Barishal, Chattogram, Dhaka, Khulna, Mymensingh, Rajshahi, Rangpur, and Sylhet).

![Monthly dengue hospital admissions across Bangladesh from 2022 to November 2026](/img/blog/dengue-bangladesh-timeline.png)

Look closely at the shape of those five years:

| Year | National Hospitalizations | What Happened on the Ground |
| --- | ---: | --- |
| **2022** | 62,382 | A severe seasonal wave, centered heavily around Dhaka |
| **2023** | 321,179 | Historic, nationwide outbreak across all 64 districts (a major shift toward dengue serotype DENV-2) |
| **2024** | 101,214 | Markedly lower than 2023, though still a heavy burden for hospitals |
| **2025** | 102,861 | Almost identical national total to 2024—two steadier post-2023 seasons |
| **2026 (Jan–Nov)** | 181,620 | A sudden, fierce autumn resurgence: **145,774 admissions (80%) hit in just September–November** |

That sudden 2026 resurgence is the nightmare scenario for hospital planners. A forecasting tool is only truly useful if it survives when an outbreak suddenly accelerates—not just during calmer, predictable years.

---

## 2. How We Tested Weather Honestly

Many forecasting papers show impressive accuracy on a single calm year or evaluate models in ways that accidentally peek at future data. To avoid fooling ourselves, we enforced four strict rules:

1. **No peeking into the future.** Every forecast for 1, 2, or 3 months ahead was refitted using *only* hospital counts and weather available up to the moment the forecast was made.
2. **Test across all eight divisions, not just national totals.** National numbers are dominated by Dhaka, which can hide huge errors in Chattogram, Khulna, Barishal, or smaller divisions.
3. **Freeze the rules before testing on 2026.** We built and finalized our models on 2022–October 2025 (`171,076` evaluated admissions in 2024–2025), then ran those exact frozen procedures across the major **2026 resurgence** (`181,620` admissions).
4. **Cross-check against prior work.** We also rescored **12,672 archived forecasts** from an independent public study covering Ridge regression, Random Forest, and XGBoost across three different weather datasets (NASA POWER, ERA5, and MERRA-2).

Our baseline was intentionally simple: **recent hospital admissions + the calendar month** (annual seasonality). Against that baseline, we tested adding temperature, rainfall, humidity, wind, and a biological **mosquito-suitability index** combining mosquito-survival temperature curves with a rainfall breeding-habitat curve.

---

## 3. Finding #1: Adding Weather Gave No Consistent Gain

If you only looked at **1-month-ahead forecasts during 2024–2025**, you might think weather helped slightly. Adding the mosquito-suitability group nudged average 1-month error down a bit—winning 13 out of 22 months.

But when we zoomed out across horizons, delays, and the 2026 resurgence, that small edge fell apart:

![Comparison of weather-assisted vs history-only forecast error across 1, 2, and 3 months in 2024-2025 and 2026](/img/blog/dengue-weather-vs-history.png)

- **At 2 and 3 months ahead**, the simple history-only model beat our main weather model in **both** 2024–2025 and 2026.
- **In 2026**, even the small 1-month weather advantage reversed—simple history beat weather at all three horizons (`1`, `2`, and `3` months).
- **Even in 2024–2025**, most of the small 1-month gain came from humidity and wind rather than the mosquito-trait formula, and it vanished if weather data arrived one month late.
- **Across the 12,672 archived forecasts** from earlier work (including Random Forest and XGBoost), adding weather actually *increased* 1-month patient-count error for tree models across all three weather products.

Where patients actually went in 2026 makes the practical stakes clear. In **5 of 8 divisions**—including **all four highest-burden divisions (Dhaka, Chattogram, Khulna, and Barishal)**—the simple history-only model was more accurate than adding weather:

![2026 dengue hospitalizations across all 8 divisions of Bangladesh colored by whether history-only or weather-assisted forecasts were more accurate](/img/blog/dengue-bangladesh-divisions-2026.png)

**Why does weather add so little once recent cases are known?**
Because *today's hospital admissions already contain last month's weather story*. If warm, wet conditions boosted mosquito populations six weeks ago, that effect is already showing up in this month's patient counts and normal seasonal rhythm. Meanwhile, huge year-to-year jumps (like 2023 and 2026) are heavily shaped by forces weather alone cannot see—such as shifting dengue virus serotypes, changing population immunity, urban construction, and human movement.

*(Important note: this does **not** mean weather doesn't affect mosquitoes—biologically, of course it does! It means that with monthly division data, the weather features we tested did not consistently improve hospital forecasts beyond recent admissions and seasonality.)*

---

## 4. Finding #2: The Hidden Trap That Can Flip Which Model "Wins"

Real hospital planners don't just want a single guess like *"5,000 patients next month."* They need a **range**—for example, an 80% prediction band saying *"expect between 3,500 and 7,200 patients"*—so they can prepare for worst-case demand.

To build those ranges from a regression model, forecasters take past forecast errors from recent months and wrap them around the new prediction. There is a seemingly tiny design choice here:

- **Uncentered error bands:** Keep past errors as they are. If your model has been underpredicting the last few months of a rising wave, those positive past errors automatically nudge your new forecast's center *upward*.
- **Median-centered error bands:** Shift past errors so their middle value is zero, forcing the forecast band's center to stay locked onto the regression's original number.

Here is what happened in **1-month 2026 forecasts** when we changed *nothing* about the regression models—only that one error-band rule:

![Two-panel comparison showing how uncentered vs centered error bands flip the 2026 winner and how auto-tuning collapsed during the autumn surge](/img/blog/dengue-calibration-and-tuning.png)

- **Under uncentered bands (Panel A, left):** The weather model appeared to **win** clearly (`281.5` vs. `315.1` interval error; median error `396.5` vs. `457.6` admissions).
- **Under centered bands (Panel A, right):** The exact same underlying models **flipped**, and simple history **won** (`297.8` vs. `312.4`; median error `454.0` vs. `551.2` admissions).
- **It wasn't a fluke of window length:** Whether we looked back 6 months, 12 months, or 24 months of past errors (10 different window sizes tested), the winner flipped every single time on patient counts—while on a percentage (log) scale, history won under *both* rules.

Why? Because during the rapid September–November 2026 surge, both models underpredicted rising admissions—and the weather model underpredicted more severely. Leaving past errors uncentered accidentally gave the weather model a helpful upward boost during October and November; removing that shift exposed its larger underlying miss.

---

## 5. Finding #3: Why "Auto-Tuning" Backfired During the 2026 Surge

Another tempting idea in machine learning is **automatic rolling tuning**: let the computer constantly re-pick its own strictness settings based on recent months.

During the calmer 2024–2025 seasons, the auto-tuner learned to play it very safe—shrinking predictions heavily toward average levels. That looked fine until September–November 2026 arrived:

| Forecasting Approach (2026 Evaluation) | 1-Month Accuracy | 3-Month Surge Behavior (Sep–Nov 2026) | Bottom Line |
| --- | --- | --- | --- |
| **Simple fixed history + calendar** | Best primary point accuracy (`0.653`) | Underpredicted surge by `−35%`; 80% band caught **67%** of surge outcomes | Strong, transparent, hard to beat |
| **Fixed history + weather suitability** | Slightly worse than history (`0.673`) | Worse in 5 of 8 divisions, including top 4 highest-burden divisions | No consistent multi-season gain |
| **Auto-tuned history (Ridge)** | Worse than fixed (`0.719`) | Severe surge underprediction (**`−67%`**) | Learned over-caution during calm years |
| **Auto-tuned count model (NB2)** | Good in calm months (`81%` coverage) | **Collapsed to `38%` coverage** (missed 15 of 24 surge outcomes) | Dangerous false confidence in a surge |

Worse still, auto-tuning made weather look artificially helpful at 2 months simply because tuning *damaged* the history baseline (`0.974` error vs. `0.882` for tuned weather), even though **simple fixed history (`0.834`) beat both tuned models**.

---

## 6. Why This Matters for Real People — And What Comes Next

A forecasting paper doesn't cure dengue. Its real-world impact comes from **helping hospitals and health ministries avoid bad decisions during an emergency**:

- **Avoiding supply shortages:** Relying on an over-tuned model that underpredicts a 145,000-patient autumn surge by two-thirds can leave wards short of IV fluids, test kits, and beds right at peak demand.
- **Spending scarce public-health resources wisely:** Before health agencies spend limited engineering budgets building complex satellite-weather pipelines, they get far more reliable value from **faster, cleaner daily hospital reporting** paired with a transparent, well-tested admissions baseline.
- **A practical checklist for anyone evaluating an "AI disease forecast":**

| Question to Ask Before Deploying a Forecast | Why It Matters |
| --- | --- |
| **1. Did it beat a simple admissions + calendar baseline?** | Complex models often look impressive only when compared against a weak benchmark. |
| **2. Was it tested across both calm AND surge years?** | A model tuned on calm years can silently collapse when an outbreak doubles. |
| **3. How were the prediction bands built?** | Error-band rules alone can flip which model looks best on patient counts. |
| **4. Did it work outside the capital city?** | National totals hide regional surges in Chattogram, Khulna, Barishal, and Rajshahi. |
| **5. Does it survive real-world reporting delays?** | Clean retrospective datasets are easier than live hospital bulletins arriving days or weeks late. |

Looking ahead, the highest-impact next step is moving from retrospective monthly benchmarks to **live, prospective weekly district forecasts**—and eventually combining real-time hospital reporting with the biological signals that actually drive sudden regime shifts, such as **dengue serotype surveillance**.

---

### Explore the Open Data & Code

Every number, table, and verification check in this study is openly reproducible on GitHub:

- **Code, 35 verified result tables, and reproducibility pipeline (v1.2.0):** [github.com/Sifat-Ahmed/bangladesh-dengue-forecasting](https://github.com/Sifat-Ahmed/bangladesh-dengue-forecasting/releases/tag/v1.2.0)
- **Prepared CC BY 4.0 datasets & checksums:** Linked in the repository README, reconstructed directly from DGHS daily bulletins via [Saha & Sahajee Prachi (2026)](https://doi.org/10.17632/xmkrm5mpjt.1) and NASA POWER / ERA5 weather records.

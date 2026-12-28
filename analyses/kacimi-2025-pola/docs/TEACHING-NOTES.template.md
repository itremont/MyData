# Teaching notes in plain language

Each idea has an everyday comparison, what it means in this study, and one question to check yourself. Answers are at the end. Methods and references are in the [README](README.md).

## 1. The prior: what you believed before looking

Think of tasting soup. Before the first spoonful you already expect something, because you have eaten this cook's soup before. The spoonful changes your opinion; it does not erase it.

Here, the earlier expectation is the **prior**, the spoonful is the new data, and the updated opinion is the **posterior**. We used one cook who trusts earlier studies (primary prior) and one who doubts every new recipe (skeptical prior). If both end up liking the soup, you can trust the verdict more.

- **Tumor growth:** both cooks agree. The chance that PCV is better is {{prob(B["pfs"]["primary"]["p"])}} for the first and {{prob(B["pfs"]["skeptical"]["p"])}} for the skeptic.
- **Survival:** both lean the same way, the skeptic less firmly: {{prob(B["os"]["primary"]["p"])}} and {{prob(B["os"]["skeptical"]["p"])}}.

**A caution.** We chose these cooks after reading the published paper. That is like guessing the soup's flavor after hearing the reviews.

*Question 1: Why show the skeptic's answer at all?*

## 2. The range: how sure are we?

A weather app may say "between 60 and 70 degrees tomorrow." A narrow range is more useful than a wide one. The **95% credible interval** is that kind of range: given the data, the model, and the prior, there is a 95% chance that the true value is inside it.

For deaths within 5 years, PCV has about {{n(B["os"]["primary"]["y5"]["rd"][0],100)}} fewer per 100 people, and the range runs from {{n(B["os"]["primary"]["y5"]["rd"][1],100)}} to {{n(B["os"]["primary"]["y5"]["rd"][2],100)}} fewer.

*Question 2: Does a range of {{n(B["os"]["primary"]["y5"]["rd"][1],100)}} to {{n(B["os"]["primary"]["y5"]["rd"][2],100)}} fewer deaths prove that PCV saves lives?*

## 3. Counting people instead of percentages

Picture two buses, each with 100 similar passengers. Everyone on the first bus gets temozolomide and radiation. Everyone on the second gets PCV and radiation.

| Within 5 years | Temozolomide bus | PCV bus |
|---|---|---|
| Die | {{n(B["os"]["primary"]["y5"]["tmz"][0],100)}} | {{n(B["os"]["primary"]["y5"]["pcv"][0],100)}} |
| Have tumor growth | {{n(B["pfs"]["primary"]["y5"]["tmz"][0],100)}} | {{n(B["pfs"]["primary"]["y5"]["pcv"][0],100)}} |
| Have a severe side effect (grade 3 or higher) during treatment | {{n(T["primary"]["tmz"][0],100)}} | {{n(T["primary"]["pcv"][0],100)}} |

The last row comes from **different passengers**, mostly people with another brain tumor (astrocytoma), because this study did not report side effects. Most of these side effects were low blood counts or liver problems.

*Question 3: Why is it wrong to subtract the side-effect row from the deaths row?*

## 4. Who chose the bus?

Nobody flipped a coin. Doctors and patients picked the treatment. If healthier people tended to board the PCV bus, it would look better even if the drugs were equal. This is **confounding**.

We rebalanced the buses on 7 things we could see, such as age and year of enrollment. The benefit stayed. We could not rebalance what nobody wrote down, such as frailty.

*Question 4: What kind of study would settle this?*

## 5. The head start problem

To win a prize for finishing a marathon in costume, you must first survive to the costume tent at mile 10. Compare the costumed runners with everyone who started, and costumes seem to prevent dropping out. Many PCV patients had radiation first, so they had to stay well long enough to begin PCV. This is **immortal time**.

One check is to compare only people who were still in the race at mile 10. Among people alive at 12 months, PCV still looked better. Among people alive at 24 months, the survival advantage was smaller and uncertain.

*Question 5: Why would exact treatment start dates help?*

## Answers

1. If a doubter is persuaded, the data did the persuading. If only the believer is persuaded, the belief did much of the work.
2. No. The range covers chance, and it depends on the model. It does not cover hidden differences between the two groups.
3. A low blood count that recovers is not equal to a death. The rows also come from different patients. Each person has to weigh them.
4. A randomized trial, in which chance assigns the treatment.
5. They would show how long each person had to stay well before starting PCV, so that waiting time could be counted fairly.

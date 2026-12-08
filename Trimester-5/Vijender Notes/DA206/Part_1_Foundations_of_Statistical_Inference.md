# **DA-206 – Statistical Inferencing**

## **Comprehensive detailed study notes | IIT Guwahati – B.Sc. Data Science & AI**



IIT lecture material as primary reference

Beginner to advanced



We will study this subject from absolute zero. Imagine I am explaining it to a five-year-old who has never studied statistics. I will introduce simple examples first, then gradually develop the mathematical concepts, derivations and IIT-level problem-solving techniques.

I will use your uploaded IIT lecture slides (Modules 3–12) as the primary reference and supplement them with reliable statistical textbooks and online educational references.

**Important:** These notes will follow your prescribed syllabus, not just the order of the uploaded slides. I will also point out mathematical details that need clarification or correction where necessary.

# **PART 1 – UNDERSTANDING STATISTICAL INFERENCE**

## **Chapter 1. Introduction to Statistical Inference**

### **1.1 Let's understand with a simple example**

Imagine that your school has 1,000 students.

Your teacher wants to know:

**What is the average height of all 1,000 students?**

There is one problem: measuring all 1,000 students will take a lot of time.

So, you randomly select 10 students and measure their heights.

[【完全保存版】思春期は「骨のゴールデンタイム」！一生を支える骨を育てる親の役割｜家族を守るママの知恵袋](https://images.openai.com/static-rsc-4/ZBG2qEaM8GvERd0bQz2FbCNgUkiKDqIr-7oyX3KWct0APrUFXxzN6ainW0pcjQQ-_2DzZZjTJDz9wIrkWlJoWow5vQQFD7PioLIe_ro7wHeU1Gfvbb9HygiogK3jIbHIZXM-DwpxOHqTzR_KfSpSgDfQg3AS-3R-Rzl04gzdmao?purpose=inline)

[note.com](https://note.com/blisswave/n/n9150d20bfa64?utm_source=chatgpt.com)

Suppose their heights are:

\\[ 150,\ 145,\ 155,\ 160,\ 148,\ 152,\ 158,\ 147,\ 155,\ 150 \\]

You calculate their average:

\\[ \bar X=\frac{150+145+155+160+148+152+158+147+155+150}{10} \\]

\\[ \boxed{\bar X=152\text{ cm}} \\]

You now estimate that the average height of all 1,000 students is approximately 152 cm.

But remember:

- You measured only 10 students.
- You want to know about 1,000 students.
- Your answer might not be exactly correct.
- Another sample of 10 students might produce a different average.

This process of using a sample to understand an entire population is called **Statistical Inference**.

### **1.2 What is Statistical Inference?**

**Definition:** Statistical inference is the process of using information from a sample to draw conclusions about an unknown population or its parameters.

In simple words:

> We study a small group to understand a much bigger group.

There are two major branches of statistical inference:

**STATISTICAL INFERENCE**

Drawing conclusions about a population using sample data

**Estimation**

What is the unknown parameter?

**Hypothesis Testing**

Is a particular claim supported by evidence?

**Point Estimation**

One estimated value

**Interval Estimation**

A range of plausible values

**Example:**

- Estimation: The average height of students is estimated to be 152 cm.
- Hypothesis testing: Is the average height of students greater than 150 cm?

These are two different statistical problems.

## **1.3 Population and Sample**

These are two of the most important terms in statistics.

**Population**

A population is the complete collection of individuals, objects or observations that we want to study.

Examples:

- All students in IIT Guwahati.
- All customers of a bank.
- All transactions processed by a payment system.
- All products manufactured by a factory.

**Sample**

A sample is a smaller subset selected from the population for analysis.

[Statistics Concepts Everyone Must Know | Geek Culture](https://images.openai.com/static-rsc-4/sYptKjrADCKF1oVGcsDyyWKv5tvh_hgiRAW--IrRyTsNroAk3ikRHI1lk1O_uZ_RXKsgovLSYQVW-t4B5NBNRnQ4EPkUBhu_ieTAlhFFvZDMn5oYf-09LgljfVvRdFKSB90CE1tSmdijCyhzCbw9A7hNxZAq7CdUZdez2mkosoA?purpose=inline)

[medium.com](https://medium.com/geekculture/2-most-popular-statistics-concepts-in-data-science-b2b166b779da?utm_source=chatgpt.com)

| Population                | Sample                  |
| ------------------------- | ----------------------- |
| Entire group              | Part of the group       |
| Usually large             | Usually smaller         |
| Described by parameters   | Described by statistics |
| Example: 10,000 customers | Example: 500 customers  |

### **1.4 Parameter and Statistic**

This distinction is extremely important for examinations.

**Parameter:** A numerical characteristic of a population.

Examples:

- Population mean: \\(\mu\\)
- Population variance: \\(\sigma^2\\)
- Population standard deviation: \\(\sigma\\)
- Population proportion: \\(p\\)

**Statistic:** A numerical quantity calculated using sample observations.

Examples:

- Sample mean: \\(\bar X\\)
- Sample variance: \\(S^2\\)
- Sample standard deviation: \\(S\\)
- Sample proportion: \\(\hat p\\)

| Parameter                          | Corresponding statistic        |
| ---------------------------------- | ------------------------------ |
| Population mean \\(\mu\\)          | Sample mean \\(\bar X\\)       |
| Population variance \\(\sigma^2\\) | Sample variance \\(S^2\\)      |
| Population proportion \\(p\\)      | Sample proportion \\(\hat p\\) |

For example, suppose the average income of all customers is unknown.

We calculate the average income of 100 randomly selected customers.

\\[ \text{Population mean}=\mu \\]

\\[ \text{Sample mean}=\bar X \\]

Our objective is to use \\(\bar X\\) to estimate \\(\mu\\).

**Remember:**

- Parameters generally describe populations.
- Statistics describe samples.
- Parameters are fixed but unknown in classical statistics.
- Statistics are random before the sample is observed.

## **1.5 Random Variables and Random Samples**

Before studying estimation, we need to understand random variables.

Imagine tossing a coin.

The outcome can be:

\\[ X= \begin{cases} 1 & \text{if Heads}\\\ 0 & \text{if Tails} \end{cases} \\]

Here, \\(X\\) is a random variable because its value depends on a random experiment.

If we toss the coin five times, we obtain:

\\[ X_1,X_2,X_3,X_4,X_5 \\]

Each \\(X_i\\) represents the outcome of one toss.

### **What is an IID random sample?**

IID means:

- **Independent:** One observation does not influence another.
- **Identically Distributed:** All observations follow the same probability distribution.

Mathematically:

\\[ X_1,X_2,\ldots,X_n \overset{iid}{\sim} F\_\theta \\]

This notation is used extensively in your IIT lecture slides.

For example, if we toss the same fair coin independently five times:

\\[ X_i\sim Bernoulli(0.5) \\]

All five observations are independent and follow the same distribution.

**Why is IID important?**

Many estimation formulas, including the likelihood function for independent observations, rely on this assumption.

## **1.6 What are Point Estimation and Interval Estimation?**

Suppose we want to estimate the average marks of 1,000 students.

We collect a sample and calculate:

\\[ \bar X=75 \\]

There are two ways to report our result.

**Approach 1: Point Estimation**

We give one specific value:

\\[ \boxed{\hat\mu=75} \\]

This is called a point estimate.

**Approach 2: Interval Estimation**

We provide a range:

\\[ \boxed{72<\mu<78} \\]

This is an interval estimate. A confidence interval procedure is designed to provide a specified long-run coverage probability.

We will study confidence intervals in detail later.

## **1.7 What is a Sampling Distribution?**

This is one of the most important concepts in Statistical Inferencing.

Let's understand it with an example.

Suppose we have 100 students and want to calculate their average marks.

Instead of selecting one sample of 10 students, imagine selecting 10 different samples, each containing 10 students.

| Sample    | Sample mean |
| --------- | ----------- |
| Sample 1  | 72          |
| Sample 2  | 75          |
| Sample 3  | 74          |
| Sample 4  | 78          |
| Sample 5  | 71          |
| Sample 6  | 76          |
| Sample 7  | 73          |
| Sample 8  | 77          |
| Sample 9  | 74          |
| Sample 10 | 75          |

Notice something interesting:

Every sample gives a different average!

Why?

Because each sample contains different students.

Now imagine that we take thousands of samples and calculate the mean of every sample.

The probability distribution of these sample means is called the **Sampling Distribution of the Sample Mean**.

[Notes for AHL 4.15—Central limit theorem - IB | RevisionDojo](https://images.openai.com/static-rsc-4/mbKb2CPBJBiMZXcWxkhAZ9HmXPNFLhwXgphzEXJfr3AwDhanIQi_2IsFgaOeV_PT4tjv1yMS59qlZi_GonbLRXnqS1QHTsfhEFdouYkQoJUamuJc5OViCj1Vi_tVnwwEqlbqs_PHAnr47xKFQidYMgPLlcmKe01B0Z9M4GVZ6Wk?purpose=inline)

[revisiondojo.com](https://www.revisiondojo.com/ib/ib-math-ai/ai-ahl-4-15-central-limit-theorem/notes?utm_source=chatgpt.com)

Mathematically, if:

\\[ X_1,X_2,\ldots,X_n \\]

are IID random variables with:

\\[ E(X_i)=\mu \\]

and

\\[ Var(X_i)=\sigma^2 \\]

then the sample mean is:

\\[ \bar X=\frac{1}{n}\sum\_{i=1}^{n}X_i \\]

Its expected value is:

\\[ E(\bar X)= E\left(\frac{1}{n}\sum\_{i=1}^{n}X_i\right) \\]

Using the linearity of expectation:

\\[ =\frac{1}{n}\sum\_{i=1}^{n}E(X_i) \\]

\\[ =\frac{1}{n}(n\mu) \\]

Therefore:

\\[ \boxed{E(\bar X)=\mu} \\]

Its variance is:

\\[ Var(\bar X)=Var\left(\frac{1}{n}\sum\_{i=1}^{n}X_i\right) \\]

Because observations are independent:

\\[ =\frac{1}{n^2}\sum\_{i=1}^{n}Var(X_i) \\]

\\[ =\frac{1}{n^2}(n\sigma^2) \\]

Therefore:

\\[ \boxed{Var(\bar X)=\frac{\sigma^2}{n}} \\]

And its standard deviation is:

\\[ \boxed{SE(\bar X)=\frac{\sigma}{\sqrt n}} \\]

This is called the **Standard Error of the Sample Mean**.

### **Why does sample size matter?**

Suppose population standard deviation is 10.

| Sample size | Standard error          |
| ----------- | ----------------------- |
| 4           | \\(10/\sqrt4=5\\)       |
| 25          | \\(10/\sqrt{25}=2\\)    |
| 100         | \\(10/\sqrt{100}=1\\)   |
| 400         | \\(10/\sqrt{400}=0.5\\) |

Effect of sample size on standard error

Assuming population standard deviation is 10.

0246425100400

**Conclusion:** As sample size increases, the standard error decreases. Our sample mean generally becomes more stable.

### **Central Limit Theorem (CLT)**

The Central Limit Theorem tells us that, under suitable conditions, the standardized sample mean approaches a standard normal distribution as sample size increases.

\\[ Z=\frac{\bar X-\mu}{\sigma/\sqrt n} \\]

For sufficiently large \\(n\\):

\\[ \boxed{Z\overset{approx}{\sim}N(0,1)} \\]

Important points:

- The original population need not be normally distributed.
- The observations should satisfy appropriate independence and finite-variance conditions.
- The required sample size depends on the population distribution.

We will use the CLT later for confidence intervals and hypothesis testing.

# **Chapter 2. Principles of Point Estimation**

## **2.1 What is Estimation?**

Imagine you have a jar containing 1,000 chocolates.

You want to know how many are red.

You randomly pick 100 chocolates and find that 30 are red.

Your estimated proportion of red chocolates is:

\\[ \hat p=\frac{30}{100}=0.30 \\]

You estimate that 30% of all chocolates are red.

This is called **Estimation**.

In statistics, estimation means using sample observations to estimate unknown population parameters.

## **2.2 What is Point Estimation?**

Point estimation is a method of estimating an unknown population parameter using one numerical value calculated from sample observations.

For example:

\\[ \text{Unknown population mean}=\mu \\]

We use:

\\[ \boxed{\hat\mu=\bar X} \\]

Here:

- \\(\mu\\) is the unknown population mean.
- \\(\bar X\\) is the sample mean.
- \\(\hat\mu\\) is the estimator of \\(\mu\\).

The symbol (hat) indicates an estimated parameter.

### **Estimator vs Estimate**

This distinction is frequently tested.

Suppose:

\\[ X_1,X_2,X_3,X_4,X_5 \\]

are random observations.

The estimator is:

\\[ \bar X=\frac{X_1+X_2+X_3+X_4+X_5}{5} \\]

Notice that it is a random variable because the observations have not yet been observed.

Now suppose the actual observations are:

\\[ 10,20,30,40,50 \\]

Then:

\\[ \bar x=\frac{10+20+30+40+50}{5}=30 \\]

| Estimator             | Estimate                 |
| --------------------- | ------------------------ |
| Random variable       | Observed numerical value |
| Before observing data | After observing data     |
| \\(\bar X\\)          | \\(\bar x=30\\)          |

**Remember:** An estimator is a rule or formula; an estimate is the value obtained by applying that rule to observed data.

## **2.3 Common Point Estimators**

| Population parameter            | Point estimator |
| ------------------------------- | --------------- |
| Mean \\(\mu\\)                  | \\(\bar X\\)    |
| Variance \\(\sigma^2\\)         | \\(S^2\\)       |
| Standard deviation \\(\sigma\\) | \\(S\\)         |
| Proportion \\(p\\)              | \\(\hat p\\)    |

The sample mean is:

\\[ \boxed{\bar X=\frac{1}{n}\sum\_{i=1}^{n}X_i} \\]

The unbiased sample variance is:

\\[ \boxed{S^2=\frac{1}{n-1}\sum\_{i=1}^{n}(X_i-\bar X)^2} \\]

The sample proportion is:

\\[ \boxed{\hat p=\frac{\text{Number of successes}}{n}} \\]

Notice the \\(n-1\\) in the sample variance formula. This is Bessel's correction, which makes the sample variance an unbiased estimator of population variance under IID sampling with finite variance.

## **2.4 Principles of a Good Point Estimator**

Suppose three students estimate the average marks of a class.

- Student A estimates 70.
- Student B estimates 75.
- Student C estimates 85.

Which student has the best estimator?

We cannot decide just by looking at one estimate.

We need to understand the statistical properties of the estimators.

The principal properties in your syllabus are:

1. Unbiasedness
2. Consistency
3. Sufficiency
4. Mean Squared Error

We will study each in depth.

# **Chapter 3. Properties of Estimators**

## **3.1 Unbiasedness**

### **Simple explanation**

Imagine a weighing machine.

The actual weight of an object is 50 kg.

You weigh the object 100 times.

Sometimes it shows 49 kg, sometimes 51 kg, sometimes 50 kg.

If the average of all these measurements is exactly 50 kg, the machine is unbiased.

It does not systematically overestimate or underestimate the actual weight.

### **Mathematical definition**

An estimator \\(\hat\theta\\) is unbiased for parameter \\(\theta\\) if:

\\[ \boxed{E(\hat\theta)=\theta} \\]

In other words, the expected value of the estimator equals the true population parameter.

Bias is defined as:

\\[ \boxed{Bias(\hat\theta)=E(\hat\theta)-\theta} \\]

Therefore:

- If bias = 0, estimator is unbiased.
- If bias is positive, estimator tends to overestimate.
- If bias is negative, estimator tends to underestimate.

### **Example 1: Sample mean is an unbiased estimator**

Suppose:

\\[ X_1,X_2,\ldots,X_n \\]

are IID random variables with population mean \\(\mu\\).

We know:

\\[ \bar X=\frac{1}{n}\sum\_{i=1}^{n}X_i \\]

Taking expectation:

\\[ E(\bar X)=E\left(\frac{1}{n}\sum\_{i=1}^{n}X_i\right) \\]

Using linearity:

\\[ =\frac{1}{n}\sum\_{i=1}^{n}E(X_i) \\]

Since each observation has expected value \\(\mu\\):

\\[ =\frac{1}{n}\sum\_{i=1}^{n}\mu \\]

\\[ =\frac{1}{n}\times n\mu \\]

Therefore:

\\[ \boxed{E(\bar X)=\mu} \\]

Hence, the sample mean is an unbiased estimator of the population mean.

### **Example 2: Sample variance**

Consider the estimator:

\\[ \hat\sigma^2_n= \frac{1}{n}\sum\_{i=1}^{n}(X_i-\bar X)^2 \\]

For IID observations with finite variance:

\\[ E(\hat\sigma^2_n)=\frac{n-1}{n}\sigma^2 \\]

Therefore, it is biased downward.

Its bias is:

\\[ Bias(\hat\sigma^2_n) = \frac{n-1}{n}\sigma^2-\sigma^2 \\]

\\[ \boxed{Bias(\hat\sigma^2_n)=-\frac{\sigma^2}{n}} \\]

To remove this bias, we use:

\\[ \boxed{S^2=\frac{1}{n-1}\sum\_{i=1}^{n}(X_i-\bar X)^2} \\]

Then:

\\[ \boxed{E(S^2)=\sigma^2} \\]

### **Important examination point**

An unbiased estimator is not necessarily the best estimator.

An estimator can be unbiased but have very high variance.

We therefore need another measurement: Mean Squared Error.

## **3.2 Consistency**

### **Simple explanation**

Imagine you want to estimate the average height of students.

You initially select 5 students.

Your estimate may be inaccurate.

Then you select 100 students.

Your estimate generally becomes more stable.

Then you select 10,000 students.

Under suitable conditions, your estimate gets closer and closer to the actual population mean.

This property is called **Consistency**.

### **Mathematical definition**

An estimator \\(\hat\theta_n\\) is consistent for \\(\theta\\) if:

\\[ \boxed{ \hat\theta_n\xrightarrow{P}\theta } \\]

This means that for every \\(\epsilon>0\\):

\\[ \boxed{ \lim\_{n\to\infty} P(|\hat\theta_n-\theta|>\epsilon)=0 } \\]

Alternatively:

\\[ \lim\_{n\to\infty} P(|\hat\theta_n-\theta|<\epsilon)=1 \\]

The important concept is convergence in probability.

### **Example: Sample mean is consistent**

We know:

\\[ E(\bar X)=\mu \\]

and:

\\[ Var(\bar X)=\frac{\sigma^2}{n} \\]

Using Chebyshev's inequality:

\\[ P(|\bar X-\mu|\geq\epsilon) \leq \frac{Var(\bar X)}{\epsilon^2} \\]

Substitute variance:

\\[ \leq\frac{\sigma^2}{n\epsilon^2} \\]

Now take the limit:

\\[ \lim\_{n\to\infty} \frac{\sigma^2}{n\epsilon^2}=0 \\]

Therefore:

\\[ \boxed{\bar X\xrightarrow{P}\mu} \\]

Hence, the sample mean is a consistent estimator of the population mean when the IID observations have finite variance.

### **Unbiasedness vs Consistency**

| Unbiasedness                   | Consistency                                |
| ------------------------------ | ------------------------------------------ |
| Finite-sample property         | Large-sample property                      |
| \\(E(\hat\theta)=\theta\\)     | \\(\hat\theta_n\to\theta\\) in probability |
| Concerned with expected value  | Concerned with convergence                 |
| Does not guarantee consistency | Does not require unbiasedness              |

**Important:** An estimator can be biased but consistent.

For example:

\\[ \hat\theta_n=\frac{1}{n+1}\sum\_{i=1}^{n}X_i \\]

If \\(X_i\\) are IID with mean \\(\theta\\) and finite variance:

\\[ E(\hat\theta_n)=\frac{n}{n+1}\theta \\]

It is biased for finite \\(n\\), but:

\\[ \frac{n}{n+1}\bar X\xrightarrow{P}\theta \\]

Therefore, it is consistent.

## **3.3 Sufficiency**

### **Simple explanation**

Imagine you have 100 examination marks:

\\[ 10,20,30,40,50,\ldots \\]

You want to estimate the average marks.

Instead of remembering all 100 marks, suppose you calculate their total:

\\[ T=\sum\_{i=1}^{100}X_i \\]

For estimating the population mean, this total contains all the information needed from the observations about that parameter.

This idea leads to the concept of a **Sufficient Statistic**.

### **Mathematical definition**

Let:

\\[ X=(X_1,X_2,\ldots,X_n) \\]

be a random sample from a family of distributions indexed by parameter \\(\theta\\).

A statistic:

\\[ T=T(X) \\]

is sufficient for \\(\theta\\) if the conditional distribution of the sample \\(X\\), given \\(T=t\\), does not depend on \\(\theta\\).

Mathematically:

\\[ \boxed{f(X\mid T=t;\theta)\text{ is independent of }\theta} \\]

In simple words:

> Once we know the sufficient statistic, the remaining details of the sample provide no additional information about the unknown parameter.

### **Neyman–Fisher Factorization Theorem**

This is one of the most important tools for solving sufficiency problems.

Your IIT Module 3 slides introduce this theorem and demonstrate its application to Poisson distributions.

**Theorem:**

A statistic \\(T(X)\\) is sufficient for \\(\theta\\) if the joint probability distribution can be expressed as:

\\[ \boxed{ f(x_1,\ldots,x_n;\theta) = g(T(x),\theta)h(x_1,\ldots,x_n) } \\]

Where:

- \\(g\\) depends on the observations only through \\(T(X)\\) and on \\(\theta\\).
- \\(h\\) depends on the observations but not on \\(\theta\\).

### **Solved Example: Bernoulli Distribution**

Suppose:

\\[ X_1,X_2,\ldots,X_n\overset{iid}{\sim}Bernoulli(\theta) \\]

The PMF is:

\\[ f(x;\theta)=\theta^x(1-\theta)^{1-x} \\]

We want to show that:

\\[ T(X)=\sum\_{i=1}^{n}X_i \\]

is sufficient for \\(\theta\\).

**Step 1: Write the joint PMF.**

Because observations are independent:

\\[ f(x_1,\ldots,x_n;\theta) = \prod\_{i=1}^{n}\theta^{x_i}(1-\theta)^{1-x_i} \\]

**Step 2: Combine the powers.**

\\[ =\theta^{\sum x_i}(1-\theta)^{\sum(1-x_i)} \\]

Since:

\\[ \sum(1-x_i)=n-\sum x_i \\]

We get:

\\[ =\theta^{\sum x_i}(1-\theta)^{n-\sum x_i} \\]

**Step 3: Identify the statistic.**

Let:

\\[ T(X)=\sum\_{i=1}^{n}X_i \\]

Therefore:

\\[ f(x_1,\ldots,x_n;\theta) = \underbrace{\theta^{T(X)}(1-\theta)^{n-T(X)}}\_{g(T,\theta)} \times \underbrace{1}\_{h(x)} \\]

This satisfies the factorization theorem.

Hence:

\\[ \boxed{T(X)=\sum\_{i=1}^{n}X_i} \\]

is sufficient for \\(\theta\\).

**Important examination result**

If \\(X_i\\) are IID Bernoulli(\\(\theta\\)), then:

\\[ \boxed{\sum X_i\sim Binomial(n,\theta)} \\]

Both the sum and sample mean are sufficient statistics for \\(\theta\\), since they are one-to-one transformations of each other.

### **Another IIT example: Poisson distribution**

Your Module 3 slides also demonstrate sufficiency for the Poisson distribution.

If:

\\[ X_i\sim Poisson(\lambda) \\]

then:

\\[ f(x_i;\lambda)=\frac{e^{-\lambda}\lambda^{x_i}}{x_i!} \\]

The joint PMF is:

\\[ f(x_1,\ldots,x_n;\lambda) = \prod\_{i=1}^{n} \frac{e^{-\lambda}\lambda^{x_i}}{x_i!} \\]

Rearranging:

\\[ = \frac{1}{\prod x_i!} e^{-n\lambda} \lambda^{\sum x_i} \\]

We can write:

\\[ =g(T,\lambda)h(x) \\]

where:

\\[ T=\sum\_{i=1}^{n}X_i \\]

Therefore:

\\[ \boxed{\sum\_{i=1}^{n}X_i\text{ is sufficient for }\lambda} \\]

**Examination technique:** Whenever you encounter a sufficiency problem, try the Neyman–Fisher factorization theorem first.

Your IIT slides also cover the Rao–Blackwell theorem, which explains how sufficient statistics can be used to improve unbiased estimators.&#x20;

3.pdf



## **3.4 Mean Squared Error (MSE)**

### **Simple explanation**

Suppose the actual population mean is 50.

Two students estimate it:

- Student A estimates 49.
- Student B estimates 60.

Which estimate is better?

We calculate their errors:

\\[ Error_A=49-50=-1 \\]

\\[ Error_B=60-50=10 \\]

To compare errors without negative signs cancelling positive signs, we square them.

\\[ Error_A^2=1 \\]

\\[ Error_B^2=100 \\]

This is the basic idea behind Mean Squared Error.

### **Mathematical definition**

MSE is the expected squared difference between an estimator and the true parameter.

\\[ \boxed{ MSE(\hat\theta)=E[(\hat\theta-\theta)^2] } \\]

Your IIT Module 7 (Methods of Evaluating Estimators) introduces MSE as a criterion for comparing estimators.&#x20;

3.pdf



### **Important theorem: Bias-Variance Decomposition**

One of the most important formulas in this course is:

\\[ \boxed{ MSE(\hat\theta) = Var(\hat\theta)+Bias(\hat\theta)^2 } \\]

Let's derive it.

Starting with:

\\[ MSE(\hat\theta)=E[(\hat\theta-\theta)^2] \\]

Add and subtract \\(E(\hat\theta)\\):

\\[ =E[(\hat\theta-E(\hat\theta)+E(\hat\theta)-\theta)^2] \\]

Expanding:

\\[ =E[(\hat\theta-E(\hat\theta))^2] \\]

\\[ +2(E(\hat\theta)-\theta) E[\hat\theta-E(\hat\theta)] \\]

\\[ +(E(\hat\theta)-\theta)^2 \\]

We know:

\\[ E[\hat\theta-E(\hat\theta)]=0 \\]

Therefore, the middle term becomes zero.

Hence:

\\[ MSE(\hat\theta) = E[(\hat\theta-E(\hat\theta))^2] + (E(\hat\theta)-\theta)^2 \\]

Thus:

\\[ \boxed{ MSE(\hat\theta)=Var(\hat\theta)+Bias(\hat\theta)^2 } \\]

### **Numerical Example**

Suppose:

\\[ E(\hat\theta)=12 \\]

\\[ \theta=10 \\]

\\[ Var(\hat\theta)=4 \\]

First, calculate bias:

\\[ Bias(\hat\theta)=12-10=2 \\]

Now:

\\[ MSE=4+(2)^2 \\]

\\[ \boxed{MSE=8} \\]

### **Comparing two estimators**

Suppose the true parameter is 10.

| Property       | Estimator A | Estimator B |
| -------------- | ----------- | ----------- |
| Expected value | 10          | 11          |
| Bias           | 0           | 1           |
| Variance       | 5           | 2           |
| Bias squared   | 0           | 1           |
| MSE            | 5           | 3           |

Estimator A is unbiased, but estimator B has lower MSE.

Therefore, estimator B has lower expected squared estimation error.

**Important conclusion:** An unbiased estimator is not always preferable to a biased estimator. The choice depends on the criterion used to evaluate performance.

# **4. Master Formula Sheet – Chapters 1–3**

| Concept                 | Formula                                              |
| ----------------------- | ---------------------------------------------------- |
| Sample mean             | \\(\bar X=\frac{\sum X_i}{n}\\)                      |
| Expected sample mean    | \\(E(\bar X)=\mu\\)                                  |
| Variance of sample mean | \\(Var(\bar X)=\frac{\sigma^2}{n}\\)                 |
| Standard error          | \\(SE=\frac{\sigma}{\sqrt n}\\)                      |
| Bias                    | \\(E(\hat\theta)-\theta\\)                           |
| Unbiasedness            | \\(E(\hat\theta)=\theta\\)                           |
| Consistency             | \\(\hat\theta_n\xrightarrow{P}\theta\\)              |
| Sufficiency             | Conditional distribution independent of \\(\theta\\) |
| MSE                     | \\(E[(\hat\theta-\theta)^2]\\)                       |
| MSE decomposition       | \\(Var(\hat\theta)+Bias^2(\hat\theta)\\)             |
| Sample variance         | \\(\frac{\sum(X_i-\bar X)^2}{n-1}\\)                 |

# **5. Self-assessment – Test your understanding**

Try these questions before moving to the next chapters.

**Practice quiz**

0 / 6 answered

**Q1. Which of the following represents a population parameter?**

Sample mean

Sample variance

Population mean

Sample proportion

**Q2. An estimator is unbiased when:**

Its variance is zero

Its expected value equals the true parameter

Its MSE is always zero

It converges to zero

**Q3. Which expression defines consistency?**

E(θ̂) = θ

Var(θ̂) = 0

θ̂ₙ converges in probability to θ

MSE = 1

**Q4. For IID observations with variance σ², the variance of the sample mean is:**

σ²/n

nσ²

σ²/n²

n²σ²

**Q5. The MSE of an estimator is:**

Bias + Variance

Bias² − Variance

Variance + Bias²

Only variance

**Q6. Which theorem is commonly used to establish sufficiency through factorization?**

Central Limit Theorem

Neyman–Fisher Factorization Theorem

Bayes' Theorem

Chebyshev's Inequality

Submit answers

# **6. What comes next in DA-206?**

We have established the foundations. The remaining syllabus requires substantial mathematical derivations and numerical practice.

| Part    | Chapters                                                 | IIT material                     |
| ------- | -------------------------------------------------------- | -------------------------------- |
| Part 2  | Least Squares Estimation, Method of Moments              | Module 4                         |
| Part 3  | Maximum Likelihood Estimation                            | Module 5                         |
| Part 4  | Properties of MLE, Fisher Information, CRLB              | Module 6 and related CRLB slides |
| Part 5  | Confidence Intervals                                     | Module 7                         |
| Part 6  | Bootstrap Percentile Method                              | Module 7                         |
| Part 7  | Binary Hypothesis Testing, Type I/II errors, Power       | Module 8                         |
| Part 8  | Likelihood Ratio Test, Neyman–Pearson Lemma              | Module 9                         |
| Part 9  | Significance Testing and GLRT                            | Module 10                        |
| Part 10 | Classical vs Bayesian Statistics, Posterior Distribution | Module 11                        |
| Part 11 | MAP Estimation                                           | Module 12                        |
| Part 12 | Bayesian Least Mean Squares Estimation                   | Module 12                        |

The external reference I will use alongside your IIT slides is *Statistical Inference* by García-Portugués and Molina (2026), which provides a structured treatment of estimation, Fisher information, CRLB, confidence intervals, bootstrap and hypothesis testing. Penn State's STAT 415 open course is another useful source for worked mathematical examples.&#x20;

[image](https://www.google.com/s2/favicons?domain=https://egarpor.github.io\&sz=32)

Statistical Inference+2



**My recommendation:** Do not rush through DA-206. The most important skill is learning to identify which statistical method applies to a given probability distribution and then deriving the answer correctly.


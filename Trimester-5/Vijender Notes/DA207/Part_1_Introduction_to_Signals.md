# **DA207 – Signals and Systems: Detailed Study Notes**

We'll prepare a comprehensive set of study notes for the entire DA207 syllabus, using your IIT Guwahati lecture material as the primary reference and reputable online educational resources to supplement it.

The teaching approach will be **from absolute zero to university-level understanding**. I'll explain every concept as if teaching a five-year-old initially, then gradually introduce the mathematical and engineering terminology.

You won't need prior knowledge of Signals and Systems to follow these notes.

## **How I'll prepare your notes**

Every topic will follow this structure:

1. **Explain like I'm five:** A simple explanation using everyday examples and analogies.
2. **Why do we need this?** The real-world problem the concept solves.
3. **Formal definition:** The correct engineering and mathematical terminology.
4. **Mathematical representation:** Equations, symbols and explanations of every variable.
5. **Visual understanding:** Graphs, diagrams and signal illustrations wherever useful.
6. **Step-by-step derivations:** No unexplained mathematical jumps.
7. **Solved examples:** Basic, intermediate and IIT-level numerical problems.
8. **Important properties and formulas:** With explanations of when to use them.
9. **Common mistakes:** Conceptual and mathematical errors to avoid.
10. **Practice questions:** MCQs, numerical problems and conceptual questions, with solutions.

**Important:** Simple explanations will never replace mathematical accuracy. We'll introduce the intuition first and then build the exact mathematical definition.

# **Part 1 – Introduction to Signals**



Module 1 · Foundation

IIT DA207 Week 1



This part follows your IIT lecture slides, particularly *1(1).pdf*, pages 5–40. The slides introduce mathematical models, signal definitions, signal classifications, energy and power, periodicity, even/odd signals, exponential signals, sinusoids, unit step and unit impulse. I've supplemented these with MIT OpenCourseWare material.&#x20;

1(1).pdf

[image](https://www.google.com/s2/favicons?domain=https://ocw.mit.edu\&sz=32)

MIT OpenCourseWare+2



## **Chapter 1 – Understanding Signals**

### **1.1 First, what is a signal?**

Imagine you are talking to your friend.

When you speak:

- Your mouth creates sound.
- Sound travels through the air.
- A microphone receives the sound.
- The microphone converts the sound into an electrical voltage.
- A speaker can convert that electrical signal back into sound.

But how can a computer understand your voice?

It cannot directly understand sound as humans do. We represent the sound using numbers that describe how the sound changes over time.

That representation is called a **signal**.

[Tại Sao Micro Không Dây Bị Rè? Hướng Dẫn Cách Sửa Lỗi Chi Tiết](https://images.openai.com/static-rsc-4/w0K5MZN2lS1lzwXpUPLI3-LUcJWMsZ6zH_3Q75onohpdgCKHUNTctCtr8kM3KNkVcJWoPGvuA-P_bJ7TVOJ6Jxk2Eg_EeRx63KMrWSZPzW2usIS66gbIVqIIuKMDClPZgwv0FCKXWL_14ay8-VUqZDQjNWyw7-Khcrbuh1ShNPU?purpose=inline)

[thienvu.com.vn](https://thienvu.com.vn/tai-sao-micro-khong-day-bi-re-huong-dan-sua-loi-chi-tiet?srsltid=AfmBOook0VIuJaEqAy8j6QUfmrKgU9KC_D7UVl1tzWX_xFlAHdQqC1NU\&utm_source=chatgpt.com)

**Simple definition:**

A signal is something that carries information.

**Engineering definition:**

A signal is a mathematical function of one or more independent variables that represents or conveys information about a physical phenomenon or process.

Let's understand every word.

| Term                  | Meaning                                       |
| --------------------- | --------------------------------------------- |
| Mathematical function | A rule that gives us a value                  |
| Independent variable  | The quantity we use as an input, such as time |
| Information           | Something we want to communicate or measure   |
| Physical phenomenon   | Sound, temperature, voltage, heartbeat, etc.  |

For DA207, we will primarily study signals that depend on one independent variable: time.

### **1.2 Real-world examples of signals**

[On-Device Speech Recognition Privacy - Hello Diary Blog](https://images.openai.com/static-rsc-4/rAZul-5X4ezDPGahSoq56qG6KZs7Po0F1L9fp6zCLe5xFjXsQQ0ie0QmdGehfY8StcZHC3uWLgZhQ0QdSvVKVDqFNgjYn-DAGbb596xfB2cjMF33Co2OY6AeN8Z6CYldha2o62ycFLGUsRYnE9ujpKaKgjWGOVLL8UpnYvl5o24?purpose=inline)

**1. Speech signal**

Represents how the sound pressure or microphone voltage changes as someone speaks.

[心电图仪（ECG）液晶显示屏幕供应-立煌科技](https://images.openai.com/static-rsc-4/7tMAFEfSKXhYAdHP5P_VMnktzaswW_M6ybFabkZbutOHFXyQsouTkRmmP8suMbVwOfxk23vHBZD2JbHkJIfXiJ21sgYy5-39uxSB_zc39Lk9L5nP-MsyG3u4IaYkB2gzucGTxGPFRyikw8KlibGb1zpDi_odaT9nJUfa-DedBWM?purpose=inline)

**2. ECG signal**

Represents the electrical activity of the heart over time.

[Line Chart: Structure, Uses, How to Read & Trade](https://images.openai.com/static-rsc-4/aen9lUBp2l26MFQOcEtSsfQFyBOk8OuZx-pT7_Y81WTHHKLrfTAX-SJVk1RnydkSjUvCsizbJXQIY7Llx4UrOp_3Aaq8gGTDMyg_l1OUOkvFOOq8jK6xJ2LQ1E2L2Da-xt-PK8634Ziuu-3ns4YUIRj-Ectfz7VtM5G1K7wZ8ag?purpose=inline)

**3. Stock market signal**

Represents how a stock price or market index changes over time.

[TagPlus-TH,Digital Thermometer](https://images.openai.com/static-rsc-4/ioe3oNhGkCLfq3re5eNXgdRJO72jcBFU3D02dU9JechTwOTTCBpOyNnueF--x6fyVhPL-c4hsFsR2JA5qx7S4t6yboUQA_224vz2PNckfvxZtiayaUHdaSm4LUyejUAf2P6HymsuLFeMOoMxTh5ceTcJ4_SoyDaFVebpTkp_cU0?purpose=inline)

**4. Temperature signal**

Represents temperature measurements over time.

### **1.3 Mathematical representation of a signal**

Suppose we measure the temperature of a room.

| Time     | Temperature |
| -------- | ----------- |
| 9:00 AM  | 24°C        |
| 10:00 AM | 25°C        |
| 11:00 AM | 27°C        |
| 12:00 PM | 29°C        |
| 1:00 PM  | 30°C        |

We can represent this using a mathematical function:

\\[ x(t)=\text{Temperature at time }t \\]

Here:

- \\(x\\) = signal name.
- \\(t\\) = independent variable (time).
- \\(x(t)\\) = signal value at time \\(t\\).

For example:

\\[ x(10)=25 \\]

This means the temperature at 10 AM is 25°C, assuming our time variable is measured in hours from 9 AM.

**Important notation:**

- \\(x(t)\\): continuous-time signal.
- \\(x[n]\\): discrete-time signal.

We will study the difference shortly.

## **Chapter 2 – Types and Classification of Signals**

Your IIT slides introduce four major classification dimensions:

1. Continuity
2. Energy
3. Periodicity
4. Determinism

We will also study amplitude classification because it is important for understanding analog and digital signals.

### **2.1 Continuous-Time and Discrete-Time Signals**

This is one of the most important concepts in DA207.

Imagine recording your voice.

When you speak, sound exists continuously. It does not wait for a clock to tick every second before producing sound.

But a digital computer cannot process an infinite number of time points individually.

Therefore, we distinguish between continuous-time and discrete-time signals.

**A. Continuous-Time Signals (CT)**

Imagine watching a car's speedometer continuously.

The speed can be measured at any instant:

- 1.001 seconds
- 1.002 seconds
- 1.0025 seconds
- 1.00251 seconds

There is no restriction that time must be a whole number.

A continuous-time signal is represented by:

\\[ \boxed{x(t)} \\]

Where:

- \\(x\\) represents the signal.
- \\(t\\) represents continuous time.

Mathematically:

\\[ t\in\mathbb{R} \\]

This means time can take any real value within the signal's domain.

[How do Analog to Digital Converters (ADCs) work? | CircuitBread](https://images.openai.com/static-rsc-4/A1cS9pLhmep6lV_V8YB5LqUhjfM1XPeub8gi7WVEuASOWqgOcp2U-ZukrTM80z02drg-3uGTZaYx8ve_FtQ995uzmyTA01-r5GZDNC6bPnLVU66DjMJ9kI5aJ2jNL2daYrJ_pSGbkIZlHA8hEQYnnXoH9Rr5uqW9pxOpBw0cfJ4?purpose=inline)

[circuitbread.com](https://www.circuitbread.com/ee-faq/how-do-analog-to-digital-converters-adcs-work?utm_source=chatgpt.com)

Examples:

- Microphone voltage.
- Room temperature as it changes continuously.
- Analog ECG voltage.
- Electrical voltage in an AC circuit.

**B. Discrete-Time Signals (DT)**

Now imagine checking your room temperature only once every hour.

You collect:

\\[ 24,\ 25,\ 27,\ 29,\ 30 \\]

You do not have measurements for every possible instant. You only have values at specific time indices.

This is a discrete-time signal.

It is represented by:

\\[ \boxed{x[n]} \\]

Where:

- \\(x\\) represents the signal.
- \\(n\\) represents the discrete-time index.

Mathematically:

\\[ n\in\mathbb{Z} \\]

The index \\(n\\) is an integer.

[Discrete time signals in Discrete Mathematics - Tpoint Tech](https://images.openai.com/static-rsc-4/ifRnb7TYOQLbHC3j3f7VpVxP5HqGJlsK5PdqtdV_HtHj7xXH26GmxdxvbnTrCAWu_u9EJxNZN5zdGRijJe_wbD8DixJ8lwhvNR9UQtYwKua5UhffvzW8dslbzuuZR-qmZkSeNO1y2AechY4g4eofqqEWQW0ZQ5Vm2kP1f7ySt-c?purpose=inline)

[tpointtech.com](https://www.tpointtech.com/discrete-time-signals-in-discrete-mathematics?utm_source=chatgpt.com)

Examples:

- Daily stock market closing prices.
- Hourly temperature readings.
- Digital audio samples.
- Daily heart-rate measurements.

**Comparison**

| Property             | Continuous-time           | Discrete-time         |
| -------------------- | ------------------------- | --------------------- |
| Notation             | \\(x(t)\\)                | \\(x[n]\\)            |
| Independent variable | Real number               | Integer               |
| Time points          | Continuous                | Discrete              |
| Representation       | Continuous curve          | Sequence of values    |
| Example              | Analog microphone voltage | Digital audio samples |

**Remember this simple analogy**

- Continuous-time: Recording every moment of a movie.
- Discrete-time: Taking photographs at specific intervals.

The movie contains information continuously in time. The photographs capture information at selected time instants.

**Important distinction:** Discrete-time does not necessarily mean digital. A discrete-time signal can still have continuous-valued amplitudes. We will understand this next.

### **2.2 Continuous-Valued and Discrete-Valued Signals**

So far, we have discussed the time axis.

Now let's discuss the vertical axis, which represents signal amplitude.

Imagine a thermometer.

It might show:

\\[ 25.1^\circ C,\quad 25.15^\circ C,\quad 25.153^\circ C \\]

The amplitude can take values from a continuous range.

This is a continuous-valued signal.

**A. Continuous-Valued Signal**

The signal amplitude can take any value within a permitted range.

For example:

\\[ x(t)=25.5 \\]

Or:

\\[ x[n]=25.53 \\]

Notice that even \\(x[n]\\) can be continuous-valued!

**B. Discrete-Valued Signal**

The signal amplitude can take only specific allowed values.

Imagine a digital switch:

- OFF = 0
- ON = 1

It cannot produce 0.37 or 0.82 as its output.

Mathematically:

\\[ x[n]\in\\{0,1\\} \\]

This is a discrete-valued signal.

### **2.3 The four possible combinations**

This is extremely important because students often confuse discrete-time signals with digital signals.

There are two independent questions:

1. Is the time variable continuous or discrete?
2. Is the amplitude continuous or discrete?

## **Signal classification matrix**

**1. Continuous-time, continuous-valued**

Analog-type

[Trigonometry Without Pain](https://images.openai.com/static-rsc-4/yStjAPhOerjSDWPY5SA7WL79yr5-HKZ8KlbXicCOI24axTlsZpJsS_o-6Fo3eDisfTha7-jeWjy7kd2J9sMx3ipshXMwU-vw59RgWMHlB_4MXvUe_stzKvX6WTFkT2wtmu05NyFUPdUH3CkVOvkIeEpIaW-Rk1KpRL0YSBBEibo?purpose=inline)

Example: Microphone voltage before sampling.

**2. Continuous-time, discrete-valued**

Two-level signal

[Learn About Fourier Coefficients - Technical Articles](https://images.openai.com/static-rsc-4/pTmv7D-p_3EQZH0v9KTIDFChBYQn6Vge0M1bf45SP_s17FtsM19_A4z31e2V71rgAqZkOcn7AILx_NpoRhfUNEkW3rXr0usLCu3lfZzF3BRSByel1Njc4m7H2CeSsaWv8pJMOcboUel-rh1_E77XvqeKE4xy8uJQ-NHxNShN2UA?purpose=inline)

Example: An ideal switching waveform.

**3. Discrete-time, continuous-valued**

Sampled signal

[Fourier Transform Notes](https://images.openai.com/static-rsc-4/K6MpIUBP70sQ7cEcw9xg9KwvoKMaiJ7UCC12D-UjSVyNaJl3Ku9c5wWj5Pyzyo3ex5Dd98qpvwil78Ni92qg818WI3iA1c09YshQ_8CChoyY1we_dyjd7jCZDawAAa4CSa1e_9OgwcJqnqfH4SF2p39CkWcuU97kIV3D1KSbS0I?purpose=inline)

Example: Samples with unquantized amplitudes.

**4. Discrete-time, discrete-valued**

Digital signal

[Digital Modulation](https://images.openai.com/static-rsc-4/vnQyB-sGuV0_aoefLkoL94GlIzooIj8uquqkpCrsbHgwaxhgPfC1uxzuHaaU07J8dmElbaBzatcL_iB-veDgGP9l3QzWPb1994f8KCw0W6L3W_-dY2h2E1qNYSrcpqW28kg7RtvcF24_rlmoxqeh6VF90NMEtaOPXClm0igbTRw?purpose=inline)

Example: Binary digital data.

### **2.4 Analog versus Digital Signals**

Now we can understand the difference.

**Analog signal:**

Usually continuous in time and continuous in amplitude.

**Digital signal:**

Discrete in time and discrete in amplitude.

To convert an analog signal into a digital signal, we generally perform three operations:

**Analog signal**

Continuous time and amplitude

**Sampling**

Choose specific time instants

**Discrete-time signal**

Time is discrete; amplitude may remain continuous

**Quantization**

Approximate amplitudes using allowed levels

**Digital signal**

Discrete time and discrete amplitude

**Encoding**

Represent quantized levels using binary bits

**Binary representation**

# **0 and 1**

We will study sampling in detail later in DA207.

**Exam point:** Sampling discretizes time. Quantization discretizes amplitude. These are two different operations.

## **Chapter 3 – Energy and Power of Signals**

This topic is important because it helps us measure how much energy a signal contains and how much power it carries on average.

Let's start with a simple example.

Imagine a battery powering a small bulb.

- The battery supplies electrical energy.
- The bulb consumes electrical power.
- If the bulb is switched on for a longer time, more energy is consumed.

Signals work similarly. We can calculate their energy and average power mathematically.

### **3.1 What is instantaneous power?**

Suppose a voltage signal \\(x(t)\\) is connected across a resistor of resistance \\(R\\).

From basic electrical engineering:

\\[ P(t)=\frac{V^2(t)}{R} \\]

If we assume:

\\[ R=1\ \Omega \\]

Then:

\\[ \boxed{P(t)=|x(t)|^2} \\]

For real-valued signals, this is simply:

\\[ P(t)=x^2(t) \\]

For complex-valued signals, we use the magnitude squared:

\\[ |x(t)|^2=x(t)x^\*(t) \\]

Here \\(x^\*(t)\\) represents the complex conjugate.

**Remember:** Squaring the signal gives us instantaneous power when the signal represents voltage across a unit resistor.

### **3.2 Signal energy**

Energy means the total power consumed over time.

If a signal exists between \\(t_1\\) and \\(t_2\\), its energy is:

\\[ \boxed{ E=\int\_{t_1}^{t_2}|x(t)|^2dt } \\]

Let's solve an example.

**Example 1:**

Given:

\\[ x(t)=2,\quad 0\leq t\leq 3 \\]

Calculate its energy.

**Step 1: Write the formula**

\\[ E=\int_0^3 |x(t)|^2dt \\]

**Step 2: Substitute the signal**

\\[ E=\int_0^3 2^2dt \\]

\\[ E=\int_0^3 4dt \\]

**Step 3: Integrate**

\\[ E=4[t]\_0^3 \\]

\\[ E=4(3-0) \\]

Answer

\\[ \boxed{E=12} \\]

The signal contains 12 units of energy under the unit-resistance convention.

### **3.3 Average power**

Average power tells us how much power a signal consumes on average over an interval.

For a continuous-time signal:

\\[ P=\frac{1}{t_2-t_1} \int\_{t_1}^{t_2}|x(t)|^2dt \\]

Let's use the previous example.

\\[ x(t)=2,\quad 0\leq t\leq 3 \\]

We already calculated:

\\[ E=12 \\]

Therefore:

\\[ P=\frac{E}{3-0} \\]

\\[ \boxed{P=4} \\]

### **3.4 Energy and power over infinite time**

In DA207, we are often interested in signals that exist for all time.

For continuous-time signals, total energy is:

\\[ \boxed{ E=\int\_{-\infty}^{\infty}|x(t)|^2dt } \\]

Average power is:

\\[ \boxed{ P=\lim\_{T\rightarrow\infty} \frac{1}{2T} \int\_{-T}^{T}|x(t)|^2dt } \\]

For discrete-time signals:

\\[ \boxed{ E=\sum\_{n=-\infty}^{\infty}|x[n]|^2 } \\]

\\[ \boxed{ P=\lim\_{N\rightarrow\infty} \frac{1}{2N+1} \sum\_{n=-N}^{N}|x[n]|^2 } \\]

Notice the difference:

- Continuous-time: We integrate.
- Discrete-time: We sum.

This is because continuous-time signals have continuously varying time, whereas discrete-time signals are sequences of values.

### **3.5 Energy signals versus power signals**

There are two important categories.

**A. Energy signal**

A signal is called an energy signal if:

\\[ \boxed{0\<E<\infty} \\]

Its average power is:

\\[ \boxed{P=0} \\]

In simple language, it has a finite amount of total energy spread over time.

Example: A finite-duration pulse.

**B. Power signal**

A signal is called a power signal if:

\\[ \boxed{0\<P<\infty} \\]

Its total energy is generally infinite:

\\[ \boxed{E=\infty} \\]

Example: A nonzero periodic sinusoidal signal that continues forever.

### **3.6 Energy versus power: comparison**

| Property                  | Energy signal                                          | Power signal                   |
| ------------------------- | ------------------------------------------------------ | ------------------------------ |
| Total energy              | Finite and positive                                    | Infinite                       |
| Average power             | Zero                                                   | Finite and positive            |
| Typical example           | Finite pulse                                           | Periodic sinusoid              |
| Exists for infinite time? | Can be nonzero only over a finite or decaying interval | Usually continues indefinitely |

**Important mathematical result:**

A nonzero periodic signal has infinite total energy but finite average power, provided its average squared magnitude over one period is finite and nonzero.

### **3.7 Solved example – Sinusoidal signal**

Given:

\\[ x(t)=A\cos(\omega t) \\]

Find its average power assuming a unit resistance.

We know:

\\[ P=\frac{1}{T_0}\int_0^{T_0}|x(t)|^2dt \\]

Substitute:

\\[ P=\frac{A^2}{T_0} \int_0^{T_0}\cos^2(\omega t)dt \\]

Use the trigonometric identity:

\\[ \cos^2(\theta)=\frac{1+\cos(2\theta)}{2} \\]

Therefore:

\\[ P=\frac{A^2}{2T_0} \int_0^{T_0}[1+\cos(2\omega t)]dt \\]

Over one complete period, the cosine term integrates to zero.

Thus:

\\[ P=\frac{A^2}{2T_0}\times T_0 \\]

Important result

\\[ \boxed{P=\frac{A^2}{2}} \\]

This is one of the formulas worth remembering for examinations.

## **Chapter 4 – Periodic and Aperiodic Signals**

### **4.1 What does periodic mean?**

Imagine a clock.

The second hand moves around the clock and returns to its original position after a fixed interval.

The same pattern repeats again and again.

This is called periodic behaviour.

A signal is periodic if it repeats itself after a fixed interval of time.

[2.6.5: Amplitude, Period, and Frequency - K12 LibreTexts](https://images.openai.com/static-rsc-4/r1TZ9KoEeplEWwPzy5NMPrwQMTlwAa2E7B4f1Ddj5ZPQZ7saNAAtA27g9I0rY6QjYmnZI8867e52NQd4BHgbglNhDe5KUvadwOk65GohpWbFomqKbzH3TL83J925vAQQ59Vbr4UA1wFplU78q9NXND0Kk4857NAZeA-f5sN1ZN0?purpose=inline)

[k12.libretexts.org](https://k12.libretexts.org/Bookshelves/Mathematics/Trigonometry/02%3A_Trigonometric_Ratios/2.06%3A_Sine_and_Cosine_Graphs/2.6.05%3A_Amplitude_Period_and_Frequency?utm_source=chatgpt.com)

### **4.2 Continuous-time periodic signals**

A continuous-time signal is periodic if:

\\[ \boxed{x(t+T)=x(t)} \\]

Where:

- \\(x(t)\\) = original signal.
- \\(T\\) = period.
- \\(t\\) = time.

The period is the smallest positive value of \\(T\\) satisfying this equation for all \\(t\\).

**Example:**

\\[ x(t)=\sin(2\pi t) \\]

We know:

\\[ \sin(2\pi(t+1)) =\sin(2\pi t+2\pi) \\]

Since sine repeats every \\(2\pi\\):

\\[ \sin(2\pi t+2\pi)=\sin(2\pi t) \\]

Therefore:

\\[ \boxed{T_0=1\text{ second}} \\]

### **4.3 Frequency and angular frequency**

These are two important terms.

**Frequency (f)**

Frequency tells us how many cycles occur in one second.

\\[ \boxed{f=\frac{1}{T_0}} \\]

Unit: Hertz (Hz).

**Angular frequency (**\\(\omega_0\\)**)**

Angular frequency measures how quickly the signal completes its cycles in radians per second.

\\[ \boxed{\omega_0=2\pi f} \\]

Or:

\\[ \boxed{\omega_0=\frac{2\pi}{T_0}} \\]

Let's solve one.

Given:

\\[ T_0=0.5\text{ seconds} \\]

Frequency:

\\[ f=\frac{1}{0.5}=2\text{ Hz} \\]

Angular frequency:

\\[ \omega_0=2\pi(2) \\]

\\[ \boxed{\omega_0=4\pi\text{ rad/s}} \\]

### **4.4 Discrete-time periodic signals**

For discrete-time signals, periodicity is defined as:

\\[ \boxed{x[n+N]=x[n]} \\]

Where:

- \\(N\\) = positive integer period.
- \\(n\\) = integer time index.

**Important difference:**

For continuous-time signals, the period can be any positive real number.

For discrete-time signals, the period must be a positive integer.

Consider:

\\[ x[n]=\cos\left(\frac{\pi n}{2}\right) \\]

Calculate some values:

| n | x[n] |
| - | ---- |
| 0 | 1    |
| 1 | 0    |
| 2 | -1   |
| 3 | 0    |
| 4 | 1    |
| 5 | 0    |
| 6 | -1   |
| 7 | 0    |
| 8 | 1    |

We see the sequence repeats after four samples.

Therefore:

\\[ \boxed{N=4} \\]

### **4.5 Important condition for discrete-time sinusoidal periodicity**

Consider:

\\[ x[n]=\cos(\Omega_0n+\phi) \\]

This signal is periodic if there exist positive integers \\(N\\) and integer \\(k\\) such that:

\\[ \Omega_0N=2\pi k \\]

Rearranging:

\\[ \boxed{\frac{\Omega_0}{2\pi}=\frac{k}{N}} \\]

In other words, the normalized frequency must be rational.

This is a very important examination concept.

**Example 1:**

\\[ x[n]=\cos\left(\frac{\pi n}{4}\right) \\]

\\[ \frac{\Omega_0}{2\pi} =\frac{\pi/4}{2\pi} =\frac18 \\]

Since \\(1/8\\) is rational:

\\[ \boxed{N=8} \\]

**Example 2:**

\\[ x[n]=\cos(\sqrt{2}n) \\]

Here:

\\[ \frac{\sqrt{2}}{2\pi} \\]

is irrational.

Therefore, the signal is not periodic.

### **4.6 Periodic versus aperiodic signals**

[Chapter 4: Fourier Analysis and Continuous Fourier Transforms - Engineering LibreTexts](https://images.openai.com/static-rsc-4/4eH9KEf5ic0EzGaCK0cdkHYYurV9hjriFAYcJiU3ewkPsDb_Z_FTP6kG8g6MlBmnZXY146bOqFZfIIcRxv84M5463R12mAeX34W3fp_eQ2xCB0U5eHSRY4J89vKnkNfCSikFcDh9thre65a0NnzOgEtp6Xng2HRWt9Bp26tWC8o?purpose=inline)

**Periodic**

Repeats after a fixed interval.

[Periodic Waves](https://images.openai.com/static-rsc-4/1bJUun4DciVdsvu_Zc4ZTJmkIz35fCNXdp7CaT02FVe-74cbjjsPgUyEUI5Dj_JQCAjTvCim4WMEDeuQBUsAaArbGcoNNhhNyXM2ehgOMUwWCT0p9dsUlc2xXp_SgS8eiGy_QbRqmf2d-EeBytuj-thdKXKdLN8F-duqFi8DV10?purpose=inline)

**Aperiodic**

Does not repeat at any fixed positive interval.

Examples:

| Periodic              | Aperiodic            |
| --------------------- | -------------------- |
| Sine wave             | Single pulse         |
| Cosine wave           | One-time sound burst |
| Repeating square wave | Decaying exponential |

**Connection with energy and power:** A nonzero periodic signal generally behaves as a power signal. A finite-duration aperiodic pulse generally behaves as an energy signal.

## **Chapter 5 – Even and Odd Signals**

This topic is easier if we understand symmetry first.

Imagine looking at yourself in a mirror.

If the left and right sides of an object look identical, the object has mirror symmetry.

Signals can have similar symmetry around the vertical axis.

### **5.1 Even signals**

A signal is even if its left side is a mirror image of its right side.

Mathematically:

\\[ \boxed{x(-t)=x(t)} \\]

For discrete-time signals:

\\[ \boxed{x[-n]=x[n]} \\]

[Symmetry of the Graph of y = cos(t) – GeoGebra](https://images.openai.com/static-rsc-4/JCebP8KH8qgFrg3API5ipFrJnnSR5jzFvDie7B9iqJaPt9cA7oq6Nx5yOFRgwMuurYofhSe5y6aVdGQlOJ7DRWRLHN8NQOY_NOlTqw-HUOVD2hOAf8BZPPb5C-7INoDfC6d00Tje1wuBC_3bN5feG3NSc2yEJ84Ps_3LOS3P_rs?purpose=inline)

[geogebra.org](https://www.geogebra.org/m/HfwsSYk3?utm_source=chatgpt.com)

Examples:

\\[ x(t)=\cos(t) \\]

\\[ x(t)=t^2 \\]

Why is cosine even?

\\[ \cos(-t)=\cos(t) \\]

Therefore, cosine is an even function.

### **5.2 Odd signals**

An odd signal has symmetry around the origin.

Mathematically:

\\[ \boxed{x(-t)=-x(t)} \\]

For discrete-time signals:

\\[ \boxed{x[-n]=-x[n]} \\]

[Funzioni goniometriche pari e dispari](https://images.openai.com/static-rsc-4/qWamT9aSvOERhLjwFOZWCQnU9ObvW_xmqRwqNzd-ZX4nnbTDf5eSMNIm6P_5Yn2PzohaVRJAqWtWlf-EZMs8A0EM4dStx5d9JPUwEWlPS7ZOzS0dyRLH598btw5XQ2CcQyxNbydOkCa9y6wuGiIFQ6bq3286DAaqSVb5cGAuap8?purpose=inline)

[lezionidimatematica.net](https://www.lezionidimatematica.net/Angoli_goniometria/lezioni/angoli_goniometria_64.htm?utm_source=chatgpt.com)

Examples:

\\[ x(t)=\sin(t) \\]

\\[ x(t)=t^3 \\]

Why is sine odd?

\\[ \sin(-t)=-\sin(t) \\]

Therefore, sine is an odd function.

### **5.3 Comparison**

| Even signal                         | Odd signal        |
| ----------------------------------- | ----------------- |
| \\(x(-t)=x(t)\\)                    | \\(x(-t)=-x(t)\\) |
| Mirror symmetry about vertical axis | Origin symmetry   |
| Cosine                              | Sine              |
| \\(t^2\\)                           | \\(t^3\\)         |

### **5.4 Can every signal be expressed as an even and odd signal?**

Yes!

This is an important mathematical result from your IIT slides.

Any signal can be divided into two components:

1. Even component.
2. Odd component.

The even component is:

\\[ \boxed{ x_e(t)=\frac{x(t)+x(-t)}{2} } \\]

The odd component is:

\\[ \boxed{ x_o(t)=\frac{x(t)-x(-t)}{2} } \\]

The original signal is reconstructed by adding them:

\\[ \boxed{x(t)=x_e(t)+x_o(t)} \\]

**Let's solve an example.**

Given:

\\[ x(t)=t+2 \\]

Find its even and odd components.

**Step 1: Replace t with -t**

\\[ x(-t)=-t+2 \\]

**Step 2: Calculate the even component**

\\[ x_e(t)=\frac{x(t)+x(-t)}{2} \\]

\\[ =\frac{(t+2)+(-t+2)}{2} \\]

\\[ =\frac{4}{2} \\]

\\[ \boxed{x_e(t)=2} \\]

**Step 3: Calculate the odd component**

\\[ x_o(t)=\frac{x(t)-x(-t)}{2} \\]

\\[ =\frac{(t+2)-(-t+2)}{2} \\]

\\[ =\frac{2t}{2} \\]

\\[ \boxed{x_o(t)=t} \\]

**Verification:**

\\[ x_e(t)+x_o(t)=2+t \\]

Which is our original signal.

Therefore, the decomposition is correct.

## **Chapter 6 – Deterministic and Random Signals**

### **6.1 Deterministic signals**

Imagine a clock.

You know exactly where its second hand will be after 10 seconds.

Its behaviour can be predicted mathematically.

A deterministic signal is a signal whose values can be completely described or predicted using a mathematical rule.

Examples:

\\[ x(t)=5\sin(2\pi t) \\]

\\[ x[n]=2^n \\]

If we know the mathematical expression, we can calculate its value at any permitted time.

### **6.2 Random signals**

Now imagine tossing a coin.

You cannot predict with certainty whether the next result will be heads or tails.

Similarly, some signals contain unpredictable behaviour.

These are called random signals or stochastic signals.

Examples:

- Background noise in a microphone.
- Atmospheric noise.
- Random variations in communication channels.
- Noise generated by electronic components.

[2  Lab Session 1: Python’s Scientific Stack – 24BSE2113D- Partial Differential Equation, Transform and Optimization](https://images.openai.com/static-rsc-4/bfs7El1heNkBIOBuVsNz-8aiZsT_l0VkB-4DCFOyNdqlxtvxeTrrZMyloIRPL3DytBLwUmpDGR8l7VV4t_B-zmYw_h3Tjpso5AnpHky1xe1oq9OWp96zJLQcNCDIH3CrEYLsb9VLYkLE6r6dsFwh8wmCChcJVl6U5VYIYKXg99k?purpose=inline)

[sijuswamyresearch.github.io](https://sijuswamyresearch.github.io/PDE-T-and-OT/01-intro-python.html?utm_source=chatgpt.com)

| Deterministic             | Random                  |
| ------------------------- | ----------------------- |
| Predictable               | Not exactly predictable |
| Described by a known rule | Described statistically |
| Example: Sine wave        | Example: Noise          |

Random signals are studied using probability and statistics, which connect directly with your Data Science background.

## **Chapter 7 – Operations on Signals**

Your IIT syllabus explicitly mentions various signal operations.

Imagine drawing a waveform on paper. You can move it, stretch it, shrink it or turn it around.

These are signal transformations.

We primarily perform operations on the independent variable.

### **7.1 Time shifting**

Time shifting means moving a signal to the left or right without changing its shape.

There are two possibilities.

**A. Time delay (right shift)**

\\[ \boxed{y(t)=x(t-t_0)} \\]

If \\(t_0\\) is positive, the signal moves to the right.

Example:

\\[ x(t)=\sin(t) \\]

After a delay of 2 seconds:

\\[ y(t)=\sin(t-2) \\]

**B. Time advance (left shift)**

\\[ \boxed{y(t)=x(t+t_0)} \\]

The signal moves to the left.

[What is the Time Shifting Operation on Signals?](https://images.openai.com/static-rsc-4/84IR-XM-c7vaAmDNzFvlskE4OoK04nJ0s2DF4tnAmbx54Zc6gDZ9gX_UJSREjw5ZwE39MOaYGZ2RqN-dDnlvO4ObLk5I6M1TxUTYSVXTJceoIQt11H9szHTE8ro9t7Y5O78UdD-bzc6NuyHECtT9Ft6n07FGjpXv-5lNVU6s6wA?purpose=inline)

[tutorialspoint.com](https://www.tutorialspoint.com/signals_and_systems/what_is_the_time_shifting_operation_on_signals.htm?utm_source=chatgpt.com)

**Golden rule:** The sign inside the function works opposite to the direction of movement.

| Expression   | Movement   |
| ------------ | ---------- |
| \\(x(t-2)\\) | Right by 2 |
| \\(x(t+2)\\) | Left by 2  |

The same principle applies to discrete-time signals:

\\[ x[n-2]\quad\text{and}\quad x[n+2] \\]

### **7.2 Time scaling**

Time scaling means making a signal faster or slower.

The general expression is:

\\[ \boxed{y(t)=x(at)} \\]

Where \\(a\\) is a scaling factor.

**Case 1: Compression**

If:

\\[ a>1 \\]

The signal becomes faster or compressed along the time axis.

Example:

\\[ y(t)=x(2t) \\]

The signal completes its variations twice as fast.

**Case 2: Expansion**

If:

\\[ 0\<a<1 \\]

The signal becomes slower or expanded.

Example:

\\[ y(t)=x(0.5t) \\]

The signal takes twice as long to complete the same variations.

[4. operations of signals  | PPTX](https://images.openai.com/static-rsc-4/ihnR94SjdpJxxgnyM8bJdNuah4Q3pOqWTiNkvcMGckckRrVpHGqZTe8HwEwN1Yr0nSVVATn6hfb-2uXnT2D1Stwyn1osgM7QO2eAuALgBq424yfeubocoROYsqyquKAfnlu24dB_aoi4NFBem3QEB0OAEtTqM-HxY3A4Ry_8TQo?purpose=inline)

[slideshare.net](https://www.slideshare.net/slideshow/4-operations-of-signals/249786164?utm_source=chatgpt.com)

### **7.3 Time reversal**

Time reversal means flipping the signal around the vertical axis.

Mathematically:

\\[ \boxed{y(t)=x(-t)} \\]

Imagine playing a recording backwards.

That is the basic idea.

[信号的基本操作 | 定义、示例与常见问题 | JoVE Core](https://images.openai.com/static-rsc-4/eikIrqSKUk7wW3O1CtBUmyF_Et_yyx-5_cvN7SamcPIrTEZ48p9FPcoAyDBzBdM77vU2vvuqPmSFsx4Wn1o8WzG4OHS9syLEU79lVHvgo-4X_MwLbB4Afi8T5O3eOwZoPCYIg9pAdooG_LQ4jfGOyLy40X1q8QV2CTK-OTKpg8o?purpose=inline)

[jove.com](https://www.jove.com/cn/science-education/v/16044/basic-operations-on-signals?utm_source=chatgpt.com)

For discrete-time signals:

\\[ y[n]=x[-n] \\]

### **7.4 Amplitude scaling**

Amplitude scaling changes the height of a signal.

\\[ \boxed{y(t)=Ax(t)} \\]

Where \\(A\\) is a constant.

- If \\(A>1\\), amplitude increases.
- If \\(0\<A<1\\), amplitude decreases.
- If \\(A<0\\), amplitude is also inverted vertically.

Example:

\\[ x(t)=\sin(t) \\]

\\[ y(t)=3\sin(t) \\]

The new signal has three times the amplitude.

### **7.5 Summary of signal operations**

| Operation         | Mathematical expression | Effect             |
| ----------------- | ----------------------- | ------------------ |
| Delay             | \\(x(t-t_0)\\)          | Moves right        |
| Advance           | \\(x(t+t_0)\\)          | Moves left         |
| Compression       | \\(x(at), a>1\\)        | Faster             |
| Expansion         | \\(x(at), 0\<a<1\\)     | Slower             |
| Reversal          | \\(x(-t)\\)             | Flips horizontally |
| Amplitude scaling | \\(Ax(t)\\)             | Changes height     |

**Important:** When multiple operations are combined, their order matters. We will practise such problems separately.

## **Chapter 8 – Special Signals**

Your IIT lecture slides introduce some special signals that are used repeatedly throughout the course.

These are particularly important because Fourier analysis and LTI systems rely heavily on them.

### **8.1 Exponential signals**

Let's understand an exponential function first.

You have probably seen:

\\[ 2^1=2 \\]

\\[ 2^2=4 \\]

\\[ 2^3=8 \\]

\\[ 2^4=16 \\]

Notice that the values keep increasing.

This is exponential growth.

A general continuous-time exponential signal is:

\\[ \boxed{x(t)=Ce^{\alpha t}} \\]

Where:

- \\(C\\) = amplitude constant.
- \\(e\\) = Euler's number (approximately 2.71828).
- \\(\alpha\\) = exponential rate.
- \\(t\\) = time.

**Three important cases:**

[8.2: Funciones exponenciales - LibreTexts Español](https://images.openai.com/static-rsc-4/JMjUhM4j2U_OJcYDwMWGstKIO2SKV7htuMppMFywfMr7joPKh2Ycu7myTuwEiF1hIzHQwnHQoPqfXL3g0ysZmfGjV8xzYEPwN1nDszidRBN1BRzOai1FDvtkKeukkYDV1tVS83kH-Cvd7UVXRJTdLwC9xarrpuQlhY3YQc5Yxec?purpose=inline)

**Growth**

\\(\alpha>0\\)

[第四回-01 1階定数係数線形微分方程式](https://images.openai.com/static-rsc-4/BbLpQPm2ZAY3knKxm3-1SQBjgvrdNWQHKyM4H6pv4wSi9C9CnwrmDSqntux65xF_vQedXKGBr0NlkwgN4ETg-U_fsFJiohnyLmYD-cdut7XDQvTN_99kImiVCeqHpJLU19JxxRYSxjdnunlgKk9JrfMOdoju7YrHaPHVdOAZqaw?purpose=inline)

**Decay**

\\(\alpha<0\\)

[Constant Function - Definition, Graph, Characteristics, Examples](https://images.openai.com/static-rsc-4/0N5v6wPGiREyUWCWQhCE9G74HMmeUDCoh0UZtq8qUnzWoRlp5lFlv-As9UbxR6ukTFi8VF4vKR98i8QOv94TiXpoBG7mioz-_jUcQPZqyqkxxK0SL5PDHe_11cVnpvdWz3d6nKSZ6j-i0oNHMfiK7jFVV8kXeR6DRD8aRYvLBSQ?purpose=inline)

**Constant**

\\(\alpha=0\\)

Example of exponential decay:

\\[ x(t)=e^{-2t} \\]

At \\(t=0\\):

\\[ x(0)=1 \\]

At \\(t=1\\):

\\[ x(1)=e^{-2}\approx0.1353 \\]

The signal decreases over time.

### **8.2 Sinusoidal signals**

You have already seen sine and cosine in mathematics.

They are extremely important in Signals and Systems.

A general sinusoidal signal is:

\\[ \boxed{x(t)=A\cos(\omega_0t+\phi)} \\]

Let's understand each component.

| Symbol         | Meaning           |
| -------------- | ----------------- |
| \\(A\\)        | Amplitude         |
| \\(\omega_0\\) | Angular frequency |
| \\(t\\)        | Time              |
| \\(\phi\\)     | Phase angle       |

[What Is Amplitude, Frequency, and Phase? (Basic Signal Components) : MALMIJAL-M Blog](https://images.openai.com/static-rsc-4/zP414BDQdrKYPvhA5Bq8B1hQdEd3X2avhO0DZhj_W5EpT1ATzo95gYLdrOjjcHJ8UUcPrc0BIbzZ28zzZhxf_R4kI64zzmDSDS47JiNR1vsTqQpf0uek7PuB5S8oN7YiBU17D3iZQkwJKWDR73hmaPdojdWtGw1owS0B0muBp_4?purpose=inline)

[mmjal.com](https://mmjal.com/BLOG/?bmode=view\&idx=170257119\&utm_source=chatgpt.com)

**Amplitude:** Maximum height of the waveform.

**Frequency:** How many complete cycles occur per second.

**Phase:** How much the waveform is shifted horizontally relative to a reference signal.

The period is:

\\[ T_0=\frac{2\pi}{\omega_0} \\]

And frequency:

\\[ f=\frac{\omega_0}{2\pi} \\]

### **8.3 Complex exponential signals**

This is where complex numbers enter Signals and Systems.

You might wonder why we need complex numbers when ordinary sine and cosine functions already work.

The reason is that complex exponentials make mathematical analysis, especially Fourier analysis, much easier.

Euler's formula:

\\[ \boxed{e^{j\theta}=\cos\theta+j\sin\theta} \\]

Where:

\\[ j=\sqrt{-1} \\]

For a complex sinusoidal exponential:

\\[ e^{j\omega t} =\cos(\omega t)+j\sin(\omega t) \\]

It contains both cosine and sine components.

**Understanding the complex plane**

[Karmaşık Sayılarda sinus ve kosinus Fonksiyonları - Evrim Ağacı](https://images.openai.com/static-rsc-4/0e1vdpjc0vsZawZB78ApShU3LFaRtoYahA8VOE7yEv3FTMhZIZMEqH9hNAmSLFpPhRoyUs-E6gXMD4j1mXXslnEtIVSuKQH4C5DJi7EIq4I5AQmaLyXovdUTnb4l8n3EekfHU11HY0yu7JGOhUVR9z3-5ybbKTpfSXW40P9kKEs?purpose=inline)

[evrimagaci.org](https://evrimagaci.org/blog/karmasik-sayilarda-sinus-ve-kosinus-fonksiyonlari-17414?utm_source=chatgpt.com)

- Horizontal axis: Real component.
- Vertical axis: Imaginary component.
- \\(\cos\theta\\): Real part.
- \\(\sin\theta\\): Imaginary part.

As \\(\theta\\) changes, the point rotates around the unit circle.

**Euler's formulas for sine and cosine:**

From Euler's identity:

\\[ e^{j\theta}=\cos\theta+j\sin\theta \\]

And:

\\[ e^{-j\theta}=\cos\theta-j\sin\theta \\]

Adding both equations:

\\[ e^{j\theta}+e^{-j\theta}=2\cos\theta \\]

Therefore:

\\[ \boxed{ \cos\theta=\frac{e^{j\theta}+e^{-j\theta}}{2} } \\]

Subtracting:

\\[ e^{j\theta}-e^{-j\theta}=2j\sin\theta \\]

Therefore:

\\[ \boxed{ \sin\theta=\frac{e^{j\theta}-e^{-j\theta}}{2j} } \\]

These two formulas are extremely important for Fourier Series and Fourier Transform.

### **8.4 Complex exponential with growth or decay**

Your IIT slides also introduce:

\\[ x(t)=Ce^{\alpha t} \\]

Let:

\\[ C=Ae^{j\phi} \\]

And:

\\[ \alpha=\sigma+j\omega \\]

Then:

\\[ x(t)=Ae^{j\phi}e^{(\sigma+j\omega)t} \\]

Separating the real and imaginary parts:

\\[ \boxed{ x(t)=Ae^{\sigma t} [\cos(\omega t+\phi)+j\sin(\omega t+\phi)] } \\]

Here:

- \\(\sigma\\) controls growth or decay.
- \\(\omega\\) controls oscillation.
- \\(\phi\\) controls phase.

This is an important generalization of exponential and sinusoidal signals.

## **Chapter 9 – Unit Step and Unit Impulse**

These two signals are fundamental building blocks for the rest of DA207.

We will use them repeatedly when studying:

- LTI systems.
- Impulse response.
- Convolution.
- Fourier Transform.
- Sampling.

### **9.1 Unit step signal**

Imagine switching on a light.

Before pressing the switch, the light is OFF.

After pressing the switch, it becomes ON.

This is exactly the idea behind a unit step signal.

The continuous-time unit step is represented by:

\\[ \boxed{u(t)} \\]

Its mathematical definition is:

\\[ u(t)= \begin{cases} 0,&t<0\\\ 1,&t>0 \end{cases} \\]

The value at \\(t=0\\) is convention-dependent. A common convention is \\(u(0)=1/2\\), though some engineering contexts use 0 or 1.

[Sistemas y Señales](https://images.openai.com/static-rsc-4/T-7unV5Sd_pYSyghG16cHw6660kqAnHaVkpFd1QcqMXOgvY5FlC6nOca3kCIzQXFgDM2a4PDck9yjzTNDqnX2D2C24QpYFvjY5fOHIYJDQt1OhysiEPjHw8kiAxgZ7ugVqLCTRwvy6Oo_1ulfaewiRWATQ9UiKfky5budsviN2Q?purpose=inline)

[control.fi-b.unam.mx](https://control.fi-b.unam.mx/papime_sys/aplicaciones.php?utm_source=chatgpt.com)

**Discrete-time unit step:**

\\[ \boxed{ u[n]= \begin{cases} 0,&n<0\\\ 1,&n\geq0 \end{cases} } \\]

[digital signal processing - notes 0 - basics](https://images.openai.com/static-rsc-4/2JCavuki-CujLexjyP5C0vV3sq19VCnOsEkoeW9DfLg05K9ZWWL0KRXZkZXG2r4eDaM5vga1v4AGuCKT6bNQD80zck7Ilvt180AllAQd0zpXl5pmnFmnc235rTC8vUURrk3mbdYJTL3fjL-ai8_Ed4UR7wdEdlbugCiEnsh8WLs?purpose=inline)

[numoonchld.github.io](https://numoonchld.github.io/2019/06/30/dsp-notes-0-basics.html?utm_source=chatgpt.com)

### **9.2 Shifted unit step**

What happens if we switch the light ON at time \\(t=3\\)?

We use:

\\[ \boxed{u(t-3)} \\]

This means:

\\[ u(t-3)= \begin{cases} 0,&t<3\\\ 1,&t\geq3 \end{cases} \\]

Similarly:

\\[ u(t+3) \\]

means the step occurs at \\(t=-3\\).

### **9.3 Unit impulse signal**

Now imagine something different.

Instead of keeping the light ON, imagine a very brief flash.

It happens at one instant and has an extremely short duration.

The ideal unit impulse is represented by:

\\[ \boxed{\delta(t)} \\]

In continuous time, the Dirac delta has two defining properties:

**Property 1:**

\\[ \delta(t)=0,\quad t\neq0 \\]

**Property 2:**

\\[ \boxed{ \int\_{-\infty}^{\infty}\delta(t)\\,dt=1 } \\]

Think of it as an idealized pulse concentrated at one instant, with unit area.

[奈奎斯特采样定理推导(混叠现象) - 朱小勇 - 博客园](https://images.openai.com/static-rsc-4/3stlRr9BHZXdaCKRtO1_5A0HRrJ06_0H07WFpuF__7t9A-wVqm2GT5msmvQdJdeQA7i0mmdAwLzAiO0GR7jNOpOjsq9SrzrKpqOluyWpOgXN9p4qGpqRPukvTxeOQsYpgG_PWqNdYcMIVmghEhJIQx4RFmT-o-RigkWfViKcF_Y?purpose=inline)

[cnblogs.com](https://www.cnblogs.com/judes/p/17630861.html?utm_source=chatgpt.com)

**Important mathematical clarification:** The Dirac delta is not an ordinary function with a finite value at zero. It is a generalized function (distribution). Its area, rather than its height, is normalized to one.

### **9.4 Discrete-time unit impulse**

The discrete-time impulse is simpler.

It is represented by:

\\[ \boxed{\delta[n]} \\]

And defined as:

\\[ \delta[n]= \begin{cases} 1,&n=0\\\ 0,&n\neq0 \end{cases} \\]

[digital signal processing - notes 0 - basics](https://images.openai.com/static-rsc-4/P7iEIAhamNliHnPj0F8CKpK9gmzUsdtTLnOJ2a90DeQKWer-e5Y57omfOuqBM_fOvu6BrNhNvk2U3N7ByrBOtgXxj8CvM7YVlTwBHy0QrhzPQUj4tt_b8T_jNRYYjJiUjW1LDsFWy7jVt65djTyqHA5i3csDf9_LeSqekA_xNF0?purpose=inline)

[numoonchld.github.io](https://numoonchld.github.io/2019/06/30/dsp-notes-0-basics.html?utm_source=chatgpt.com)

Notice the difference:

- Discrete impulse: Value is exactly 1 at \\(n=0\\).
- Continuous Dirac impulse: Has unit area and is not an ordinary finite-valued function.

### **9.5 Shifted impulse**

For a discrete-time impulse:

\\[ \delta[n-n_0] \\]

The impulse occurs at \\(n=n_0\\).

Example:

\\[ \delta[n-3] \\]

This has value 1 at \\(n=3\\), and zero everywhere else.

### **9.6 Relationship between unit step and unit impulse**

This is an important relationship.

For discrete-time signals:

\\[ \boxed{\delta[n]=u[n]-u[n-1]} \\]

Why?

Let's compare the values:

| n  | u[n] | u[n-1] | Difference |
| -- | ---- | ------ | ---------- |
| -1 | 0    | 0      | 0          |
| 0  | 1    | 0      | 1          |
| 1  | 1    | 1      | 0          |
| 2  | 1    | 1      | 0          |

Only at \\(n=0\\) do we get 1.

Therefore, the result is the unit impulse.

For continuous time, the corresponding relationship is:

\\[ \boxed{\delta(t)=\frac{du(t)}{dt}} \\]

And:

\\[ \boxed{ u(t)=\int\_{-\infty}^{t}\delta(\tau)d\tau } \\]

### **9.7 Impulse sampling property**

Suppose we have a signal \\(x(t)\\).

Multiplying it by an impulse at \\(t=t_0\\) gives:

\\[ \boxed{ x(t)\delta(t-t_0) =x(t_0)\delta(t-t_0) } \\]

The impulse picks out the value of the signal at the location where the impulse occurs.

Integrating:

\\[ \boxed{ \int\_{-\infty}^{\infty} x(t)\delta(t-t_0)dt=x(t_0) } \\]

This is called the **sifting property** of the Dirac delta.

It will become particularly important when we study impulse response and sampling.

## **Chapter 10 – Quick Revision Sheet**

These are the formulas from Part 1 that you should keep handy.

| Concept                       | Formula                                                        |
| ----------------------------- | -------------------------------------------------------------- |
| Continuous-time signal        | \\(x(t)\\)                                                     |
| Discrete-time signal          | \\(x[n]\\)                                                     |
| Continuous-time energy        | \\(\int\_{-\infty}^{\infty}\|x(t)\|^2dt\\)                     |
| Discrete-time energy          | \\(\sum\_{n=-\infty}^{\infty}\|x[n]\|^2\\)                     |
| Continuous-time average power | \\(\lim\_{T\to\infty}\frac{1}{2T}\int\_{-T}^{T}\|x(t)\|^2dt\\) |
| Periodic CT signal            | \\(x(t+T_0)=x(t)\\)                                            |
| Periodic DT signal            | \\(x[n+N]=x[n]\\)                                              |
| Frequency                     | \\(f=1/T_0\\)                                                  |
| Angular frequency             | \\(\omega_0=2\pi/T_0\\)                                        |
| Even signal                   | \\(x(-t)=x(t)\\)                                               |
| Odd signal                    | \\(x(-t)=-x(t)\\)                                              |
| Even component                | \\(\frac{x(t)+x(-t)}{2}\\)                                     |
| Odd component                 | \\(\frac{x(t)-x(-t)}{2}\\)                                     |
| Euler's identity              | \\(e^{j\theta}=\cos\theta+j\sin\theta\\)                       |
| Unit step                     | \\(u(t)\\)                                                     |
| Unit impulse                  | \\(\delta(t)\\)                                                |
| Step-impulse relationship     | \\(\delta(t)=du(t)/dt\\)                                       |

## **Chapter 11 – Knowledge Check**

Try these questions without looking at the notes. These are designed to check whether you understand the fundamentals.

**Part 1 – Practice test**

0/8 answered

**Q1. Which notation represents a discrete-time signal?**

x(t)

x[n]

X(s)

X(ω)

**Q2. Which operation converts continuous time into discrete time?**

Quantization

Sampling

Encoding

Amplitude scaling

**Q3. A signal with finite positive energy is called:**

Power signal

Random signal

Energy signal

Periodic signal

**Q4. What is the fundamental period of cos(πn/2)?**

2

4

8

π

**Q5. Which signal is even?**

sin(t)

t³

cos(t)

t

**Q6. What happens to x(t-3)?**

Moves left by 3

Moves right by 3

Amplitude triples

Time reverses

**Q7. What is the average power of A cos(ω₀t) over a period, for unit resistance?**

A²

A²/2

2A²

A/2

**Q8. What is the discrete-time unit impulse value at n = 0?**

0

-1

1

Infinity

Submit answers

## **References and study sources**

I've used the following resources to supplement your IIT material:

1. **IIT Guwahati – DA207 Week 1:** Your uploaded lecture slides, *1(1).pdf*, especially pages 5–40.&#x20;

   1(1).pdf

2. **MIT OpenCourseWare – Signals and Systems:** Lecture 1 and lecture notes on signals and systems. [MIT lecture notes](https://ocw.mit.edu/courses/res-6-007-signals-and-systems-spring-2011/pages/lecture-notes/?utm_source=chatgpt.com).&#x20;

   [image](https://www.google.com/s2/favicons?domain=https://ocw.mit.edu\&sz=32)

   MIT OpenCourseWare+1

3. **EPFL – Signals and Systems lecture notes:** Useful supplementary explanations of continuous-time, discrete-time and periodic signals. [EPFL lecture notes](https://moodle.epfl.ch/pluginfile.php/3114568/mod_resource/content/8/lecture_notes_EE-406%20-%202026.pdf?utm_source=chatgpt.com#page=9).&#x20;

   [image](https://www.google.com/s2/favicons?domain=https://moodle.epfl.ch\&sz=32)

   moodle.epfl.ch



## **What comes next?**

Next study installment

**Part 2 – Systems and Their Properties**

Based on your IIT Guwahati Week 2 slides, *2(1).pdf*.

Topics:

1. What is a system?
2. Input-output representation.
3. Continuous-time and discrete-time systems.
4. Systems connected in series, parallel and feedback.
5. Systems with memory and memoryless systems.
6. Invertibility.
7. Causality and non-causality.
8. Stability (BIBO stability).
9. Time invariance and time variance.
10. Linearity and superposition.

    2(1).pdf

**Study recommendation:** Complete Part 1 and attempt the eight questions before moving forward. We will build the notes sequentially so that every mathematical concept needed for Fourier Series, Fourier Transform, sampling and LTI systems is properly understood.


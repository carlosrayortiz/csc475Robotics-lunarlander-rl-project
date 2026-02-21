## CSE 475: Introduction to Robotics
### [cite_start]Winter 2026 [cite: 3]
[cite_start]**Instructor:** Vince Kurtz [cite: 3]

---

### [cite_start]Advanced Topics #2: Reinforcement Learning [cite: 4]

#### **1. Overview**
[cite_start]In this assignment, you will explore **Reinforcement Learning (RL)** as a technique for robot control by training an RL policy to control a simulated robot[cite: 6, 7]. [cite_start]This is a formal written report that should be professional, self-contained, and suitable for demonstrating your skills to potential employers[cite: 20, 21, 24].

#### **2. Instructions**
* [cite_start]**Flexibility:** You may use any simulator, any RL algorithm, and any robot model[cite: 8].
* [cite_start]**Recommendations:** It is strongly recommended to use an existing RL implementation and pre-tuned hyperparameters for a specific robot and task[cite: 9].
* [cite_start]**Hardware:** Training typically relies on GPU simulation[cite: 15]. [cite_start]If your personal computer is insufficient, use **Google Colab** for free basic GPU access[cite: 16].
* [cite_start]**Resources:** Use external resources wisely and cite them appropriately[cite: 17]. Suggested tools include:
    * [cite_start]MuJoCo Playground, MjLab, Isaac Lab, or Gymnasium[cite: 11, 12, 13, 14].
    * [cite_start]OpenAI "spinning up" tutorial and IsaacLab getting started documentation[cite: 18].

#### **3. Deliverables**
1.  [cite_start]**PDF Report:** A complete document with professional technical writing and clear, captioned figures[cite: 19, 21, 22].
2.  [cite_start]**Video:** A short video showing your trained policy running in simulation[cite: 19, 40].
3.  [cite_start]**External Resources Statement:** This is required per the syllabus; failure to include it results in a zero[cite: 44, 45].

---

#### **4. Report Questions to Address**
Your report must answer the following points:
* [cite_start]The basic idea behind training an RL policy for robotic control[cite: 27].
* [cite_start]Details on your setup: Which robot, task/goal, simulator, and RL algorithm did you use?[cite: 28, 29, 30, 31].
* [cite_start]Training metrics: How long did training take, and how did performance change over time?[cite: 32, 34].
* [cite_start]**Mathematical Reward Function:** You must describe the reward function mathematically[cite: 35].
* [cite_start]**Analysis:** What are the limitations of your policy, and how would you address them?[cite: 36].
* [cite_start]**Comparison:** Discuss the advantages and disadvantages of RL compared to PID and MPC[cite: 37, 38].
* [cite_start]**Graphs:** Include a plot showing the **average reward** during the training process[cite: 39].

---

#### **5. [cite_start]Grading Rubric (100 Points Total)** [cite: 42]

| Grade | Criteria |
| :--- | :--- |
| **90-100** | Professional, polished, and self-contained. Max 1-2 typos. Every question addressed clearly. Graphs strongly support conclusions. References cited. [cite_start]Code is clean and documented. [cite: 43] |
| **80-89** | Generally clear but may have formatting or organizational issues. Good technical understanding. All questions addressed, though some may lack depth. [cite_start]Functional code. [cite: 43] |
| **70-79** | Basic but incomplete understanding. Implementation runs but may contain errors. Code may be missing or have major mistakes. [cite_start]Writing or figures may hinder understanding. [cite: 43] |
| **60-69** | Limited understanding of core concepts. Supporting data unclear/missing. Major issues in code/conclusions. [cite_start]Very poor presentation. [cite: 43] |
| **< 60** | [cite_start]Incomplete, extremely poorly written, or contains major technical errors. [cite: 43] |
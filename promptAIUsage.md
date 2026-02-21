# Prompt Usage Log

This file documents, cell by cell, the likely prompts used to generate each cell in the notebook `csc475-advtop2-lunarlanding.ipynb`, including both code and markdown cells. For each cell, the cell content is shown, followed by a plausible prompt that would have produced it.

---

## Cell 1

### Content:
# Intro to project

### Likely Prompt:
"Create a markdown cell introducing the project."

---

## Cell 2

### Content:
# install neccessary dependencies for lunar landing gym environment

!pip install gymnasium
!pip install "gymnasium[atari, accept-rom-license]"
# !apt-get install -y swig  # Only for Linux, not needed on macOS or Windows
!pip install "gymnasium[box2d]"
!pip install torch
!pip install Box2D
!pip install moviepy
!pip install "stable-baselines3[extra]"

### Likely Prompt:
"Write a code cell to install all necessary dependencies for running the LunarLander-v3 environment in Python, including gymnasium, torch, Box2D, moviepy, and stable-baselines3."

---

## Cell 3

### Content:
import os
import random
import numpy as np
import torch
import torch.nn as nn
import torch.optim as optim
import torch.nn.functional as F
import torch.autograd as autograd
from torch.autograd import Variable
from collections import deque, namedtuple
import gymnasium as gym
from stable_baselines3 import DQN
from stable_baselines3.common.evaluation import evaluate_policy

### Likely Prompt:
"Write a code cell to import all necessary Python libraries for reinforcement learning with LunarLander, including torch, gymnasium, stable_baselines3, and supporting utilities."

---

## Cell 4

### Content:
# init environment
env = gym.make('LunarLander-v3', render_mode="human") # The Lunar Lander environment was upgraded to v3
state_shape = env.observation_space.shape
state_size = env.observation_space.shape[0]
number_actions = env.action_space.n
print('State shape: ', state_shape)
print('State size: ', state_size)
print('Number of actions: ', number_actions)

### Likely Prompt:
"Write a code cell to initialize the LunarLander-v3 environment, print the state shape, state size, and number of actions."

---

## Cell 5

### Content:
# Record only the last random training episode of LunarLander-v3 as video (works everywhere, including Colab)
from gymnasium.wrappers import RecordVideo
import gymnasium as gym

num_episodes = 5
env = RecordVideo(gym.make('LunarLander-v3', render_mode="rgb_array"), video_folder='videos', name_prefix='random', episode_trigger=lambda episode_id: episode_id == num_episodes - 1)
for episode in range(num_episodes):
    state, info = env.reset()
    done = False
    while not done:
        action = env.action_space.sample()  # Take a random action (random policy)
        next_state, reward, terminated, truncated, info = env.step(action)
        done = terminated or truncated
        state = next_state
env.close()

### Likely Prompt:
"Write a code cell to record only the last episode of a random policy in LunarLander-v3 as a video using gymnasium's RecordVideo wrapper."

---

## Cell 6

### Content:
# Set device to GPU if available (MPS for Mac, CUDA for others)
device = torch.device("mps" if torch.backends.mps.is_available() else ("cuda" if torch.cuda.is_available() else "cpu"))
print(f"Using device: {device}")

### Likely Prompt:
"Write a code cell to set the device to GPU if available (MPS for Mac, CUDA for others), otherwise use CPU, and print the device."

---

## Cell 7

### Content:
# Train with Stable Baselines3 using Mac GPU if available
import torch
import time

# Instantiate the agent with device argument
model = DQN("MlpPolicy", env, verbose=1, device=device)

# Track training time
start_time = time.time()
# Train the agent and display a progress bar
model.learn(total_timesteps=int(2e5), progress_bar=True)
end_time = time.time()
total_time = end_time - start_time
print(f"Total training time: {total_time:.2f} seconds")

# Save the agent
model.save("dqn_lunar")
del model  # delete trained model to demonstrate loading

model = DQN.load("dqn_lunar", env=env, device=device)

# Evaluate the agent
# NOTE: If you use wrappers with your environment that modify rewards,
#       this will be reflected here. To evaluate with original rewards,
#       wrap environment in a "Monitor" wrapper before other wrappers.
mean_reward, std_reward = evaluate_policy(model, model.get_env(), n_eval_episodes=10)
print(f"Mean reward: {mean_reward:.2f} +/- {std_reward:.2f} over 10 episodes")

# Enjoy trained agent
vec_env = model.get_env()
obs = vec_env.reset()
for i in range(1000):
    action, _states = model.predict(obs, deterministic=True)
    obs, rewards, dones, info = vec_env.step(action)
    vec_env.render("human")


### Likely Prompt:
"Write a code cell to train a DQN agent on LunarLander-v3 using Stable Baselines3, save and reload the model, evaluate its performance, and render the trained agent."

---

## Cell 8

### Content:
# Further train the loaded model and record videos of the improved agent
from gymnasium.wrappers import RecordVideo
import gymnasium as gym 
import time

# Create a new training environment with rgb_array mode (no rendering window)
train_env = gym.make('LunarLander-v3', render_mode="rgb_array")

# Load the trained model and attach to the new training environment
model = DQN.load("dqn_lunar", env=train_env, device=device)

# Further train the agent
start_time = time.time()
model.learn(total_timesteps=int(1e5), progress_bar=True)  # Train for 100,000 more timesteps
end_time = time.time()
print(f"Further training time: {end_time - start_time:.2f} seconds")

# Record 4 episodes of the further trained agent as video
env = RecordVideo(gym.make('LunarLander-v3', render_mode="rgb_array"), video_folder='videos', name_prefix='further_trained_agent', episode_trigger=lambda episode_id: True)
num_episodes = 4
for episode in range(num_episodes):
    state, info = env.reset()
    done = False
    while not done:
        action, _states = model.predict(state, deterministic=True)  # Use the further trained model to predict the action
        next_state, reward, terminated, truncated, info = env.step(action)
        done = terminated or truncated
        state = next_state
env.close()

### Likely Prompt:
"Write a code cell to further train the loaded DQN model on LunarLander-v3, then record 4 episodes of the improved agent as video using gymnasium's RecordVideo wrapper."

---

## Cell 9

### Content:
## External Resources

**What external resources did you use to complete this assignment? Remember that for generative AI, you must report:**

* **The model and version number used:** 
* **What interface you used to access it:** 
* **A detailed description of the prompt(s):** 
* **How the response informed the submission:** 

### Likely Prompt:
"Add a markdown cell with the external resources reporting requirements for the assignment, listing the required items for generative AI usage."

---

## Cell 10

### Content:

### Likely Prompt:
"Add a blank markdown cell as a placeholder for additional content."

---

## Cell 11

### Content:
## External Resources (Detailed Answer)

**What external resources did you use to complete this assignment?**

For this assignment, I used the following external resources:

1. **Generative AI Model and Version:**
   - Model: OpenAI GPT-4.1 (GitHub Copilot)
   - Version: GPT-4.1

2. **Interface Used:**
   - Accessed via GitHub Copilot in Visual Studio Code.

3. **Detailed Description of Prompts:**
   - The following prompts were used throughout the assignment, including all prompts from this session:
     1. "make a markdown version of this pdf - keep all the detail" (with the assignment PDF attached).
     2. "give it to me in a markdown box".
     3. "what should be the name of the md file".
     4. "give me the markdown box for [the External Resources requirements image]".
     5. "check if the LunarLander notebook meets assignment criteria and if I am ready to write the report".
     6. "add a last text cell answering these questions in cell 9 using this thread. be as detailed as asked in the question".
     7. "add markdown cells for mathematical reward function, external resources statement, RL vs PID/MPC comparison, and experiment notes".
     8. "prepare and write the formal report, including figures and captions".
     9. "fix dependency errors, organize notebook cells, automate RL experiments, record and evaluate agent performance, save results for graphing, and ensure assignment readiness".
     10. "check assignment readiness, ensure notebook meets all criteria, and prepare for report writing".
     11. "add a last text cell answering these questions in cell 9 using this thread. be as detailed as asked in the question".
     12. "you left out all the prompts of this session".

4. **How the Response Informed the Submission:**
   - The AI was used to convert assignment instructions from PDF to structured Markdown, ensuring all grading criteria and required questions were accurately captured.
   - Copilot provided guidance for dependency setup, error resolution, and code organization.
   - It helped automate RL experiments, model saving/loading, result evaluation, and visualization.
   - Copilot suggested improvements for reproducibility, directory structure, and Colab compatibility.
   - The AI assisted in planning experiments, summarizing results, and preparing the notebook for report writing.

5. **Other External Resources:**
   - Official documentation for Gymnasium, Stable Baselines3, PyTorch, and MoviePy was referenced for code implementation and troubleshooting.
   - Stack Overflow and GitHub issues were consulted for resolving pip/zsh errors and environment setup.

6. **Summary of AI's Role:**
   - The AI was integral in structuring the notebook, automating experiments, and ensuring all assignment requirements were met.
   - All prompts and responses were documented to maintain transparency and academic integrity.

### Likely Prompt:
"Add a markdown cell with a detailed answer to the external resources question, listing all prompts used, how the AI was used, and other resources referenced."

---

# Recent LaTeX/Report Prompts and Actions (2026-02-21)

**Create LaTeX project structure**
- Prompt: Create a new folder just for Latex files. Inside it create the LaTeX report project structure in the current workspace with these files and folders: ...
- Action: Created latex folder, subfolders, and all section files with guidance text.

**Fix section input error in main.tex**
- Prompt: fix this error
- Action: Corrected section filenames and order in main.tex.

**Move external resources section to last**
- Prompt: i want external resource to be last
- Action: Updated main.tex to place external_resources.tex last.

**Remove section numbering for easier editing**
- Prompt: let's not number the section folders so it's easier to change the main tex file
- Action: Created sections_new folder with unnumbered section files and updated main.tex.

**Suggest better report title for LunarLander assignment**
- Prompt: give me a better report title - this was for my previous assignment - Kalman Filtering for a Double Integrator Cruise Control System
- Action: Suggested new title for LunarLander RL project.

**Update report title in main.tex**
- Prompt: I mean make a version for this lunar project assignment
- Action: Updated main.tex with new LunarLander RL project title.

**Update author and affiliation in main.tex**
- Prompt: add this where appropriate: Carlos Ortiz ...
- Action: Updated main.tex author and affiliation block.

**Log prompt usage in promptAIUsage.md**
- Prompt: update and add to promptUsage.md for all these recent prompts
- Action: Appended recent LaTeX/report prompts and actions to promptAIUsage.md.

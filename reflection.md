# Raspberry Pi: Evaluation

Over the last five weeks of working with the Raspberry Pi, I found a new way of programming by using different hardware. I learned quite a few new things about the Raspberry Pi and working in its terminal. Before these lessons, I did not have much experience of using commands to control a whole computer, so it was interesting to learn about a new area. I became more comfortable using the console and started to understand how useful the Raspberry Pi could be, not just for the lessons but also for my own projects in the future.

## Working in the terminal

One of the things I found interesting was creating different types of files and saving them in different locations on the computer. I learned how to create files and folders with commands and how to navigate through directories in the terminal to find them. I think this is a useful skill because it saves a lot of time and makes projects easier, especially when working with multiple files. It also showed me how many different types of files there are. However, I found it difficult to remember the correct commands and to keep track of which directory I was working in.

I also learned how to keep the Raspberry Pi up to date with `sudo apt update` and `sudo apt upgrade`. The first command refreshes the list of available software and the second installs the newer versions, which bring security and bug fixes. We also learned how to create aliases, which are shortcuts so you don't have to type a whole command into the console every time.

##  Shell scripting and connecting Bash to Python

I wrote several Bash scripts: `code.sh`, `variables.sh` (variables, system variables like `$USER` and `$HOME`, and `read` for user input), `git_start.sh` (which stages, commits and pushes my work) and `run_pipeline.sh`. The pipeline script passes a username and a topic to a Python script, `process_data.py`, which reads them with `sys.argv`. This showed me that each language has its strengths: Bash is good at running programs and handling files, and Python is better for processing data.

##  What went wrong and what I learned from it

When I came back to my repository to prepare this submission, I found that `run_pipeline.sh` no longer worked. It said `process_data.py` did not exist, even though I could see the file. The reason was exactly the problem I mentioned above: knowing which directory I am working in. The script used a relative path, so Bash looked for the Python file in my current folder instead of the `Python/` folder. It had worked in October, but when I tidied my files into folders in my "Clean up" commit, I broke it without noticing, because I did not test it afterwards. I fixed it so the script finds files relative to its own location, then tested it from three different folders. The biggest lesson for me is to test after every change, not just once at the end.

I also noticed that my Python files did not have execute permission (`-rw-r--r--`), so I fixed them with `chmod +x`. Reading the permissions in `ls -l` now makes sense to me.

## GitHub and version control

Connecting the Raspberry Pi to GitHub was probably one of the most interesting parts of the lessons. I think this is important for my development as a Creative Computing student, because GitHub lets me store my projects, keep track of changes and access my work from different devices. Looking back at my history, some of my commit messages, like "Clean up" and "Nature", don't explain what changed, so this time I wrote clearer ones. I also learned that GitHub no longer accepts a normal password from the terminal, so I had to create a personal access token to push my work.

##  Using AI

I used AI tools in two ways. In week 5 I used Google Gemini to add error checking to my pipeline script. It worked, but I didn't save my prompt, so I could only reconstruct it from memory for my AI log. Next time I will record prompts as I go. When preparing this submission I used Claude. At first it fixed everything and gave me a finished repository, but I rejected that, deleted the copy and started again, so that I typed every command and made every commit myself and understood what I was submitting. I think AI is most useful when it explains why something is wrong, not when it just gives the answer. I also learned that AI suggestions still need testing: the script it wrote for system information only works safely because it checks whether Pi-only commands exist before using them.

## The future

Thinking about the future, I would like to use the Raspberry Pi for personal projects. One idea I find particularly interesting is connecting several Raspberry Pi devices and giving each one a different job. For example, one could manage files, another could run applications and another could handle different services. This would let me experiment with building my own small network and learn how to make devices communicate with each other. It might be challenging at first, but it would be a good way to develop my knowledge of networking, programming, databases and system management.

I would also like to use a Raspberry Pi as a separate computer for programming, where I can experiment with different languages, test applications and practise writing scripts. I could also program it to run scripts or tasks automatically while I am away from home, for example with `cron`. This would save me time and would be a useful tool to have.

## Conclusion

Overall, the lessons were a useful and positive experience, because they introduced me to skills I probably would not have explored on my own. I sometimes found the commands confusing and needed time to understand them, but I feel much more confident now than at the beginning. Two things I would improve are practising more outside the classroom and testing my scripts after every change. In the end, I learned that the Raspberry Pi is more than a small computer for basic exercises: it can be used for much bigger projects involving automation, networking and communication between devices. I will keep researching what else it can do.

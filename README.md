# My Dev files

The core thing for this is to have a fast style of getting repos and initializing dev environments.

the install scripts are the actuall scripts that i will run to set up my dev environment.
The dev_install.sh script is the main script that i will run to set up my dev environment.
The starting.sh script is the one that will download the main things for an os examples: update, download git e.t.c.
The extra.sh script is the one that will install extra things like docker, kubernetes e.t.c.
The applecations.sh script is the one that will install applications like zed, dbeaver, localsent, sourcegit e.t.c.

The operating systems that i want to support are:
Ubuntu( ^26.04 LTS).
Arch(Hyprland).

I also want to get through the workflows the git repos that my account have.
And write them to them to the repos.db

- The check_for_new_repos.yml is the workflow that check is there are new repos.
- The get_repos.yml is the workflow that gets the repos ssh and html paths.
- The write_repo_paths.yml is the workflow that writes the repo paths to the repos.db.

For writing the config files i want to use the initialize_conf.sh script.

And just for backfall reasons i want to have a check for the paths through the path_finder.sh script.
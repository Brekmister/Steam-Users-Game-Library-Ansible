# Ansible Repository for bulk fetching game libraries of Publicly Viewable Steam Accounts

**Important Note:** Steam limits API calls to 200,000 requests per public IP and steam user per day. This application will run 1 request per account. Please take that into consideration when running this program so you don't get flagged for DOS'ing Steam.

This is a pretty basic Ansible playbook that takes in a CSV file and fetches the libraries of publicly viewable steam accounts and downloads them into a series of JSON files and a consolidated CSV file.

## Using and Running
Ansible is required. If you are already running an environment where ansible runs, great!

All you need to do is see the required variables, enter those into the `get-steam-libraries.yaml` file within the commented areas, save the file and run ansible.

To run the script, run `ansible-playbook ./get-steam-libraries.yaml` within your ansible environment

### Docker and Podman

If you like running Ansible inside Docker or Podman, There are helper scripts that automatically builds, starts and, runs ansible containers for you for linux distros using `bash`. When running the script, it will automatically take you into a ansible environment suitable for this project no matter the state of the container.

`ansible-shell-docker.sh` is for those who run docker
`ansible-shell-podman.sh` is for those who run podman

### Windows

If on Windows, you will want to run this under WSL (Any distribution is fine)

Within WSL, if you want to have a easier time, install either [Podman](https://podman.io/docs/installation) or, [Docker](https://docs.docker.com/engine/install/) using the linux instructions for your WSL distribution.

With that, you can then run `wsl ./ansible-shell-docker.sh` or `wsl ./ansible-shell-podman.sh` to get into the ansible environment if you are coming from powershell/cmd otherwise, see above Using and running.

## Required Variables

 - **api_key:** Get this from [Steam's Dev Community Site](https://steamcommunity.com/dev) - When registering it will ask for a domain, you can use one of your own domains that you own or just make something up. (It doesn't matter what domain you use, it's only significant to you) - This is a very sensitive key so keep it somewhere safe like a password manager. Whoever has this key essentially has full access to your steam account.
 - **steam_account_csv:** Linux path to a CSV comma delimmited file of accounts with 2 columns:
   - `account_name`: Nice username for the steam account, doesn't have to match up to the actual username, is only locally significant
   - `account_id`: Required. Uses the SteamID64 type which most of the time can be found by looking at the URL of the profile of a user. As long as the user doesn't have a vanity customized url.
 - **timezone**: (Actually optional) Your local [timezone](https://en.wikipedia.org/wiki/List_of_tz_database_time_zones) (Use TZ identifier) - If not specified then it will use the ansible environment time which is UTC if running in a container.


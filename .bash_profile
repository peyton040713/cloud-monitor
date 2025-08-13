# .bash_profile

# Get the aliases and functions
if [ -f ~/.bashrc ]; then
	. ~/.bashrc
fi

# User specific environment and startup programs

PATH=$PATH:$HOME/bin

export PATH

export PATH= /opt/cloud_monitor/alertmanager/alertmanager-0.28.1.linux-amd64:$PATH

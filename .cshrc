谢少雄 11:04:16
##########################
## COMMON USED COMMANDS ##
##########################
#module ava
#module load
#module unload
#module list

#################################
## LOAD ALL RELAVENT SOFTWARES ##
#################################
module load synopsys/vcs/P-2019.06
module load synopsys/verdi/P-2019.06-SP1-1
#module load synopsys/verdi/R-2020.12-SP1
module load synopsys/spyglass/P-2019.06-SP1-1
module load synopsys/finesim/O-2018.09-SP2
#module load cadence/ic/6.1.7-isr22
module load cadence/ic/6.1.8
module load cadence/spectre/20.1
module load cadence/xcelium/18.03
#module load mathwork/2021b
module load mathwork/2023b
module load cliosoft/sos/7.05.p3

####################
## ALIAS COMMANDS ##
####################
alias cd "cd \!* ; ls"
alias vc 'vim ~/.cshrc'
alias gc 'gvim ~/.cshrc'
alias sc 'source ~/.cshrc'
alias clc 'clear'
alias vimrc 'gvim ~/.vimrc'
alias vir 'virtuoso&'
alias ADC '/home/project/adda/workarea/ADC/xie_shaoxiong'
alias pdf 'evince'
alias simu_plot 'cd /home/project/smicv3e/workarea/T_Sensor/yang_geng/chip_v0/analog/simu_plot/'
alias xie 'cd /home/project/smicv3e/workarea/converter/xie_shaoxiong/saradc_12b/work/digital/'
alias yang 'cd /home/project/smicv3e/workarea/converter/yang_geng/saradc_12b/work/analog/'
alias smic 'cd /home/project/smicv3e/workarea/converter/xie_shaoxiong/saradc_12b/work/digital/'
alias hhgrace 'cd /home/project/hhgrace110/workarea/converter/xie_shaoxiong/saradc_12b/work/digital/'
## coloring commands
alias ls 'ls --color=auto'
alias ll 'ls -lh --color=auto'
alias la 'ls -lha --color=auto'
alias matlab 'matlab -softwareopengl -nosplash'

##########################
## ENVRONMENT VIRIABLES ##
##########################
setenv VCS_HOME /opt/synopsys/vcs/P-2019.06
setenv VERDI_HOME /opt/synopsys/verdi/P-2019.06-SP1-1
setenv DW_HOME /opt/synopsys/syn/P-2019.03-SP4/dw
setenv CDS_HOME /opt/cadence/IC618/

#########################
## SOFTWARE  VIRIABLES ##
#########################
# Avoid CIW text overlapping after changing the fontsize
setenv CDS_2DFORM_FONT_SCALING 1
# Set libManger.log save path
setenv CDS_LOG_PATH ~/libManLogs

###########################
## PROJECT VIRIABLES     ##
###########################
setenv SDM /home/project/adda/workarea/ADC/xie_shaoxiong
setenv T_Sensor /home/project/smicv3e/workarea/T_Sensor/xie_shaoxiong/chip_v0
setenv XC18B20 /home/project/smicv3e/workarea/T_Sensor/xie_shaoxiong/chip_v0
setenv SAR /home/project/smicv3e/workarea/converter/xie_shaoxiong/saradc_12b/work/digital

###########################
## SEMICONDUCTOR PROCESS ##
###########################
setenv SMIC180 /home/pdk/SMICV3E

########################
## SAVE TERMINAL PATH ##
########################
# save current path into .last_dir file
alias sd 'pwd >! ~/.last_dir'

# if .last_dir not exit then create it
if ( ! -e ~/.last_dir ) then
    touch ~/.last_dir
    pwd >! ~/.last_dir
endif

cd `cat ~/.last_dir`

####################
## OTHER SETTINGS ##
####################
#export TERM=xterm-256color
#set prompt = "%{\033[1;32m%}%n@%m:%~%{\033[0m%} > "
#set prompt = '[%n@%m %c]$ '
#set prompt = "%n@%m:%~ > "
#set prompt = "%{\033[1;34m%}%n%{\033[0m%}@%{\033[1;31m%}%m%{\033[0m%}:%{\033[1;36m%}%~%{\033[0m%} > "
set prompt = "[%{\033[35m%}%n@%{\033[31m%}%m%{\033[0m%}:%{\033[34m%} %{\033[0m%}%c] >> "

# AUTO correction
set autolist
set filec

# common settings
set history = 500
set savehist = (200 merge)

##################
## SOURCE INFO. ##
##################
echo "########################################"
echo "###            SHAOXIONG,            ###"
echo "### your ~/.cshrc has been sourced   ###"
echo "###          happy coding            ###"
echo "########################################"
sleep 0.5
clear

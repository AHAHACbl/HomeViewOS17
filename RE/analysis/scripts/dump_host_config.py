import sys,os,subprocess
sys.path.insert(0,'scripts')
from common import *
p=os.path.join(HV,'System/Library/Posters/HostConfigurationProviders/AmbientHostConfigurationProvider.bundle/AmbientHostConfigurationProvider')
s=subprocess.check_output(['strings','-a','-n','2',p],text=True,errors='replace').splitlines()
open(OUT+'/data/AmbientHostConfigurationProvider_strings.txt','w').write('\n'.join(s))
print(len(s))

# Source - https://stackoverflow.com/a/3110587
# Posted by fruit, modified by community. See post 'Timeline' for change history
# Retrieved 2026-12-24, License - CC BY-SA 2.5

import fileinput, sys, os

def replaceAll(file, findexp, replaceexp):
	if not os.path.isfile(file):
		return
#	print(file)
	if not file.endswith(".tscn"):
		return
	print(file)
	for line in fileinput.input(file, inplace=True):#inplace=1):
		if findexp in line:
			line = line.replace(findexp, replaceexp)
		sys.stdout.write(line)
		
def walker(files, place):
	try:
		for file in files:
			if ".git" in file:
				continue
			newfile = os.path.join(place, file)
			try:
				
				replaceAll(newfile, "res://addons/maaacks_game_template/base/nodes/", "res://scripts/")
				if not os.path.isfile(newfile):
					walker(os.listdir(newfile),newfile)
			except:
				print("the file "+ newfile+"\n had error")
	except:
		print("f u")
		pass


if __name__ == '__main__':
	place = sys.path[0]
	files = os.listdir(place)
	walker(files,place)
#	for file in files:
#		if ".git" in file:
#			continue
#		newfile = os.path.join(place, file)
#		replaceAll(newfile, "res://addons/maaacks_game_template/base/nodes/", "res://scripts")
		
	print("done")


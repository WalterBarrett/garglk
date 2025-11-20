blorb.o: blorb.cpp blorb.h iff.h io.h types.h
branch.o: branch.cpp branch.h memory.h types.h process.h stack.h util.h
dict.o: dict.cpp dict.h types.h memory.h options.h stack.h process.h \
 unicode.h util.h zterp.h
glkautosave.o: glkautosave.cpp glkautosave.h osdep.h screen.h iff.h io.h \
 types.h util.h
glkstart.o: glkstart.cpp options.h stack.h types.h screen.h iff.h io.h \
 util.h zterp.h
iff.o: iff.cpp iff.h io.h types.h
io.o: io.cpp io.h types.h osdep.h screen.h iff.h util.h unicode.h
mathop.o: mathop.cpp mathop.h branch.h process.h stack.h types.h util.h \
 zterp.h
memory.o: memory.cpp memory.h types.h branch.h meta.h iff.h io.h \
 process.h stack.h screen.h util.h zterp.h
meta.o: meta.cpp meta.h iff.h io.h types.h memory.h objects.h options.h \
 stack.h osdep.h screen.h util.h process.h stash.h unicode.h zterp.h
objects.o: objects.cpp objects.h types.h branch.h memory.h process.h \
 stack.h screen.h iff.h io.h util.h zterp.h
options.o: options.cpp meta.h iff.h io.h types.h options.h stack.h \
 osdep.h screen.h util.h patches.h zterp.h
osdep.o: osdep.cpp io.h types.h options.h stack.h osdep.h screen.h iff.h \
 util.h zterp.h
patches.o: patches.cpp patches.h memory.h types.h process.h stack.h \
 util.h zterp.h
process.o: process.cpp process.h stack.h types.h branch.h dict.h mathop.h \
 memory.h objects.h options.h random.h iff.h io.h screen.h util.h sound.h \
 zoom.h zterp.h
random.o: random.cpp random.h iff.h io.h types.h options.h stack.h \
 process.h stash.h util.h zterp.h
screen.o: screen.cpp screen.h iff.h io.h types.h util.h branch.h dict.h \
 memory.h meta.h objects.h options.h stack.h osdep.h process.h sound.h \
 stash.h unicode.h zterp.h
sound.o: sound.cpp sound.h types.h iff.h io.h process.h stack.h zterp.h
stack.o: stack.cpp stack.h types.h branch.h iff.h io.h memory.h meta.h \
 options.h osdep.h screen.h util.h process.h random.h stash.h zterp.h \
 glkautosave.h
stash.o: stash.cpp stash.h types.h
unicode.o: unicode.cpp unicode.h types.h memory.h options.h stack.h \
 util.h zterp.h
util.o: util.cpp util.h types.h process.h stack.h screen.h iff.h io.h \
 zterp.h
zoom.o: zoom.cpp zoom.h screen.h iff.h io.h types.h util.h zterp.h
zterp.o: zterp.cpp zterp.h types.h blorb.h iff.h io.h branch.h memory.h \
 meta.h options.h stack.h osdep.h screen.h util.h patches.h process.h \
 random.h sound.h unicode.h v1234.h
glkstart.o: glkstart.cpp options.h stack.h types.h screen.h iff.h io.h \
 util.h zterp.h

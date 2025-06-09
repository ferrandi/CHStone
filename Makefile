BENCHMARKS=\
	adpcm \
	aes \
	blowfish \
	dfadd \
	dfdiv \
	dfmul \
	dfsin \
	gsm \
	jpeg \
	mips \
	motion \
	sha

.PHONY: all clean $(BENCHMARKS)

$(BENCHMARKS):
	cd $@; MAKEFLAGS= vitis_hls hls.tcl

all: $(BENCHMARKS)

clean:
	@( for b in $(BENCHMARKS); do rm -rf $${b}/$${b}_syn $${b}/vitis_hls.log ; done )

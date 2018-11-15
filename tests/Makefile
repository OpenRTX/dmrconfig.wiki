TESTS   = t1-id \
          t2-digital \
          t3-analog \
          t4-scanlists \
          t5-zones \
          t6-contacts \
          t7-grouplists \
          t8-parse380 \
          t9-messages \
          t10-md380 \
          t11-uv380 \
          t12-parse5r \
          t13-gd77 \
          t14-parse77 \
          t15-d868uv \
          t16-parse868uv \
          t17-parse6x2

all:

tests:
	for t in $(TESTS); do \
            printf "$$t - "; \
	    ./$$t.sh 2> $$t.stderr > /dev/null; \
	    if diff -q $$t.correct $$t.stderr; \
            then echo "test PASS"; \
            else echo "test FAIL"; fi \
        done

clean:
	rm -f *result* *.stderr

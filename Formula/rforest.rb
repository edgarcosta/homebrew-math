class Rforest < Formula
  desc "Computing Hasse-Witt matrices of hyperelliptic curves in average polynomial-time"
  homepage "http://math.mit.edu/~drew/"
  # tag "math"
  url "http://math.mit.edu/~drew/rforest_v1.0.tar"
  sha256 "0fb76fc185ad3d30c147f5c72c8d517527573ca5f61eb1c68579be696a130376"

  depends_on "gmp"

  patch :DATA

  def install
    system "make"
    lib.install "librforest.a"
    include.install "rforest.h"
    bin.install "test_rforest"
  end

  test do
    output = shell_output("#{bin}/test_rforest 1 2 1000 2")
    assert_match "Trace sum", output
  end
end
__END__
diff --git a/makefile b/makefile
--- a/makefile
+++ b/makefile
@@ -1,7 +1,7 @@
-CC = gcc
+#CC = gcc
 ##### using -fPIC slows things down by a few percent, not a big deal
-CFLAGS = -O3 -fPIC -fomit-frame-pointer -funroll-loops -m64 -pedantic -std=gnu11
+CFLAGS = -O3 -fPIC -fomit-frame-pointer -funroll-loops -pedantic -std=gnu11
 LDFLAGS =
-INCLUDES = -I/usr/local/include
-LIBS = -L/usr/local/lib -lgmp -lm
+INCLUDES =
+LIBS = -lgmp -lm

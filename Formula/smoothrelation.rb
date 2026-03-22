class Smoothrelation < Formula
  desc "Endomorphism ring of an ordinary elliptic curve over a finite field"
  homepage "http://math.mit.edu/~drew/"
  # tag "math"
  url "http://math.mit.edu/~drew/smooth_relation_v1.3.tar"
  sha256 "11581074c8cdb84cfb5495746c9d6a1db9c63b612cf047cd580949920635e3e9"
  license "GPL-2.0-or-later"

  depends_on "gmp"

  patch :DATA

  def install
    system "make"
    bin.install "smoothrelation"
  end

  test do
    output = shell_output("#{bin}/smoothrelation -1000003 100 0 0 1")
    assert_match "Smooth", output
  end
end
__END__
diff --git a/makefile b/makefile
--- a/makefile
+++ b/makefile
@@ -1,8 +1,8 @@
-CC = gcc
-CFLAGS = -O3 -Wall  -fomit-frame-pointer -funroll-loops -m64 -pedantic -std=gnu99
-LDFLAGS = -static
-INCLUDES = -I/usr/local/include
+#CC = gcc
+CFLAGS = -O3 -Wall -fcommon -fomit-frame-pointer -funroll-loops -m64 -std=gnu99
+LDFLAGS =
+INCLUDES =
 LIBS = -lgmp -lm

-HEADERS = mpzutil.h mpzqform.h mpzsmoothscan.h
-OBJECTS = mpzutil.o mpzqform.o mpzsmoothscan.o smoothrelation.o
+HEADERS = mpzutil.h mpzqform.h mpzsmoothscan.h prime.h
+OBJECTS = mpzutil.o mpzqform.o mpzsmoothscan.o prime.o smoothrelation.o

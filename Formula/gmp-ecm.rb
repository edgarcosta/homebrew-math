class GmpEcm < Formula
  desc "Elliptic Curve Method for integer factorization"
  homepage "https://gitlab.inria.fr/zimmerma/ecm"
  url "https://gitlab.inria.fr/zimmerma/ecm/uploads/ad3e5019fef98819ceae58b78f4cce93/ecm-7.0.6.tar.gz"
  sha256 "7d20ece61ab6a20ad85f2c18064cabd77dc46a96ff894b5220dbb16e4666e8a5"
  license "LGPL-3.0-or-later"

  depends_on "gmp"

  def install
    system "./configure", "--prefix=#{prefix}",
                          "--with-gmp=#{Formula["gmp"].opt_prefix}",
                          "--enable-shared"
    system "make"
    system "make", "install"
  end

  test do
    assert_match "**********", pipe_output("#{bin}/ecm 100", "121\n")
  end
end

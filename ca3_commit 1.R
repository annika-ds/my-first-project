#q2
f <- function(x) {
  x + 3
}

g <- function(x) {
  x^2 - 4
}

curve(f, -4,  4, ylim = c(-6, 12),
      col = "blue", lwd = 2)
curve(g, -4, 4,
      col = "red", lwd = 2, add = TRUE)

h <- function(x) {
  f(x)-g(x)
}#area should be 26.0283
r1 <- uniroot(h, interval = c(-3, -2), tol = 1e-08)
r2 <- uniroot(h, interval = c(3, 6), tol = 1e-08)
r1$root
r2$root

a_f <- integrate(f,r1$root,r2$root)$value

a_g <- integrate(g,r1$root,r2$root)$value

area <- a_f - a_g
area

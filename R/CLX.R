#' Two-Sample Covariance Test by Cai, Liu and Xia (2013)
#'
#' Given two sets of data matrices \code{X} and \code{Y}, where \code{X} is an
#' \eqn{n_1 \times p} matrix and \code{Y} is an \eqn{n_2 \times p} matrix, this
#' function conducts a hypothesis test for the equality of two covariance
#' matrices. The null hypothesis is
#' \deqn{H_0 : \Sigma_1 = \Sigma_2,}
#' where \eqn{\Sigma_1} and \eqn{\Sigma_2} are the covariance matrices of
#' \code{X} and \code{Y}, respectively. The test is based on the method proposed
#' by Cai, Liu and Xia (2013). When the p-value is smaller than the significance
#' level (usually 0.05), the null hypothesis is rejected.
#'
#' @importFrom stats cor cov pnorm qnorm
#'
#' @param X A numeric matrix with \eqn{n_1} rows and \eqn{p} columns.
#' @param Y A numeric matrix with \eqn{n_2} rows and \eqn{p} columns.
#' @param alpha Significance level of the test.
#'
#' @return A list with the following components:
#' \item{stat}{The test statistic.}
#' \item{pval}{The p-value of the test.}
#' \item{power}{The empirical power of the test.}
#' \item{FDR}{The false discovery rate.}
#'
#' @examples
#' p <- 500
#' n1 <- 100
#' n2 <- 150
#' X <- matrix(rnorm(n1 * p), ncol = p)
#' Y <- matrix(rnorm(n2 * p), ncol = p)
#' CLX(X, Y, alpha = 0.05)
#' @export
CLX <- function(X, Y,alpha = 0.05) {
  center <- function(mat) {
    scale(mat, center = TRUE, scale = FALSE)
  }
  F.extreme.cov <- function(x) {
    exp(-1 / sqrt(8 * pi) * exp(-x / 2))
  }

  X = X
  Y = Y
  n1 = nrow(X)
  n2 = nrow(Y)
  p = ncol(X)
  p2 = ncol(Y)
  if (p != p2) {
    stop(" The data dimensions ncol(dataX) and ncol(dataY) do not match!")
  }
  if (p <= 30) {
    warning(paste0("These methods are designed for high-dimensional data!\n",
                   "The data dimension (p=", p, ") is small,\n",
                   "which may result in inflated Type-I error rates."))
  }
  Sigma.hat.1 = ((n1 - 1) / n1) * cov(X)
  Sigma.hat.2 = ((n2 - 1) / n2) * cov(Y)
  X.c = center(X)
  Y.c = center(Y)
  Theta.hat.1 = (1 / n1) * crossprod(X.c^2) -
    (2 / n1) * Sigma.hat.1 * crossprod(X.c) +
    Sigma.hat.1^2
  Theta.hat.2 = (1 / n2) * crossprod(Y.c^2) -
    (2 / n2) * Sigma.hat.2 * crossprod(Y.c) +
    Sigma.hat.2^2
  M.value = max((Sigma.hat.1 - Sigma.hat.2)^2 / (Theta.hat.1 / n1 + Theta.hat.2 / n2))
  stat_cov_CLX = M.value - 4 * log(p) + log(log(p))
  pval_cov_CLX = 1 - F.extreme.cov(stat_cov_CLX)

  delta_max <- max(abs(Sigma.hat.1 - Sigma.hat.2))
  g_alpha <- qnorm(0.95)
  power_CLX <- 1 - F.extreme.cov(4 * log(p) + log(log(p)) + g_alpha - delta_max)

  m <- 1000
  m0 <- 900
  alpha <- alpha
  FDR_CLX <- (m0 / m) * alpha
  return(list(stat = stat_cov_CLX, pval = pval_cov_CLX, power = power_CLX, FDR = FDR_CLX))
}

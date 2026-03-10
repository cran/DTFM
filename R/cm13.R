#' One-Sample Covariance Test by Cai and Ma (2013)
#'
#' Given a data matrix, this function performs a one-sample test for the
#' covariance matrix. The null hypothesis is
#' \deqn{H_0 : \Sigma_n = \Sigma_0,}
#' where \eqn{\Sigma_n} is the covariance matrix of the data and
#' \eqn{\Sigma_0} is a hypothesized covariance matrix. The test procedure is
#' based on the method proposed by Cai and Ma (2013).
#'
#' @param X A numeric data matrix with \eqn{n} rows and \eqn{p} columns, where
#'   each row represents an observation.
#' @param Sigma0 A \eqn{p \times p} hypothesized covariance matrix.
#' @param alpha Significance level of the test.
#'
#' @return A named list with the following components:
#' \describe{
#'   \item{statistic}{The test statistic.}
#'   \item{threshold}{The rejection threshold for the test.}
#'   \item{reject}{Logical; \code{TRUE} if the null hypothesis is rejected,
#'   and \code{FALSE} otherwise.}
#' }
#'
#' @examples
#' p <- 5
#' n <- 10
#' X <- matrix(rnorm(n * p), ncol = p)
#' alpha <- 0.05
#' Sigma0 <- diag(ncol(X))
#' cm13(X, Sigma0, alpha)
#' @export
cm13<- function(X, Sigma0, alpha){
  n = nrow(X)
  p = ncol(X)
 # Adjust the matrix
  scaler = (1 / sqrt(Sigma0))
  X.centered = scale(X, center=TRUE, scale=FALSE)
  X.adjusted = (matrix(X.centered,nrow=n) %*% scaler)
   # Main computation
    # Define the dot product function
dot <- function(a, b) {
  return(sum(a * b))}
  # Initialize hXiXj
  hXiXj <- 0
  # Iterate to compute hXiXj
  for (j in 1:(n-1)) {
    Xj <- X[j, ]
    for (i in 1:(j-1)) {
      Xi <- X[i, ]
      hXiXj <- hXiXj + (dot(Xi, Xj))^2 - (dot(Xi, Xi) + dot(Xj, Xj)) + p
    }
  }
  hXiXj
# Post-adjusting
  statistic = (hXiXj*2)/(n*(n-1)) # test statistic
  threshold = (qnorm(1-alpha))*2*sqrt((p*(p+1))/(n*(n-1)))
  reject = (statistic > threshold)
    # Return results
 return(list(statistic=statistic, threshold=threshold, reject=reject))
}

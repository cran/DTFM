#' Truncated Factor Model Data Generator
#'
#' The \code{TFM} function generates truncated factor model data using methods
#' implemented in the \pkg{tmvtnorm} package. It currently supports truncated
#' multivariate normal and truncated multivariate Student-\eqn{t} distributions.
#'
#' @param n Total number of observations.
#' @param mu Mean vector of the distribution.
#' @param sigma Covariance matrix of the distribution.
#' @param lower Lower bound of the truncation interval.
#' @param upper Upper bound of the truncation interval.
#' @param distribution_type A character string specifying the distribution type.
#'   Possible values are \code{"truncated_normal"} and
#'   \code{"truncated_student"}.
#' @param df Degrees of freedom for the truncated Student-\eqn{t} distribution.
#'   Only required when \code{distribution_type = "truncated_student"}.
#'
#' @return A matrix containing the generated truncated factor model data.
#'
#' @examples
#' set.seed(123)
#' n <- 100
#' mu <- c(0, 1)
#' sigma <- matrix(c(1, 0.7, 0.7, 3), 2, 2)
#' lower <- c(-2, -3)
#' upper <- c(3, 3)
#' X_norm <- TFM(n, mu, sigma, lower, upper,
#'               distribution_type = "truncated_normal")
#' X_t <- TFM(n, mu, sigma, lower, upper,
#'            distribution_type = "truncated_student", df = 5)
#' @importFrom tmvtnorm rtmvnorm rtmvt
#' @export

TFM <- function(n, mu, sigma, lower, upper, distribution_type, df = 4) {
  
  # 验证输入
  if(missing(lower)) lower <- rep(-Inf, length(mu))
  if(missing(upper)) upper <- rep(Inf, length(mu))
  
  switch(distribution_type,
         "truncated_normal" = {
           # 使用 tmvtnorm 的 rtmvnorm
           X = rtmvnorm(n, mean = mu, sigma = sigma, lower = lower, upper = upper)
         },
         "truncated_student" = {

           X = rtmvt(n, mean = mu, sigma = sigma, df = df, lower = lower, upper = upper)
         },
         "truncated_laplace" = {
           stop("Error: 'truncated_laplace' is not supported by tmvtnorm package. Please remove this option or implement a custom sampler.")
         },
         "truncated_power_exponential" = {
           stop("Error: 'truncated_power_exponential' is not supported by tmvtnorm package. Please remove this option or implement a custom sampler.")
         },
         "kotz_type" = {
           stop("Error: 'kotz_type' is not supported by tmvtnorm package. Please remove this option or implement a custom sampler.")
         },
         "truncated_slash" = {
           stop("Error: 'truncated_slash' is not supported by tmvtnorm package. Please remove this option or implement a custom sampler.")
         },
         {
           stop("Invalid distribution type. Supported types: 'truncated_normal', 'truncated_student'.")
         }
  )
  return(X)
}

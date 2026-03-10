#' Daily Google Stock Data
#'
#' Daily OHLCV data for Google (ticker: GOOG) from 2018-01-01 to 2020-12-31, split-adjusted.
#'
#' @format A data frame with 756 rows and 10 variables:
#' \describe{
#'   \item{open, high, low, close}{Raw OHLC prices (USD)}
#'   \item{adjOpen, adjHigh, adjLow, adjClose}{Split-adjusted OHLC prices (USD)}
#'   \item{volume}{Raw trading volume (shares)}
#'   \item{adjVolume}{Split-adjusted trading volume (shares)}
#' }
#' @source \url{https://finance.yahoo.com/}
"GOOG"

#' Admission Prediction Data
#'
#' A dataset containing parameters relevant to graduate admission prediction.
#'
#' @format A data frame representing student profiles.
"admission_predict"

#' Concrete Compressive Strength
#'
#' Data about the compressive strength of concrete based on its ingredients and age.
#'
#' @format A data frame with component details and strength values.
"concrete"

#' Real Estate Valuation
#'
#' Historical market data of real estate valuation.
#'
#' @format A data frame with property attributes and price.
"real_estate_valuation"

#' Taxi Trip Pricing
#'
#' Data recording taxi trip details and pricing.
#'
#' @format A data frame with trip duration, distance, and fare.
"taxi_trip_pricing"

#' White Wine Quality
#'
#' Physicochemical tests of white Portuguese "Vinho Verde" wine.
#'
#' @format A data frame with chemical properties and quality score.
"winequality.white"

#' Yacht Hydrodynamics
#'
#' Data concerning the hydrodynamics of sailing yachts.
#'
#' @format A data frame with hull geometry and resistance.
"yacht_hydrodynamics"

#' New Energy Vehicle Purchase Intention Survey Data
#'
#' A questionnaire survey on consumers' purchase intention toward new energy vehicles (NEVs)
#' and its influencing factors. The dataset includes (i) household vehicle purchase history,
#' (ii) attitudes toward policy/product/economic/firm factors measured on a 5-point Likert scale,
#' and (iii) demographic information.
#'
#' The Likert scale options are:
#' A = Strongly disagree, B = Disagree, C = Neutral, D = Agree, E = Strongly agree.
#'
#' @format A data frame with 520 rows and multiple variables:
#' \describe{
#'   \item{household_ice_owned}{Whether the household has purchased an internal-combustion (fuel) vehicle (single choice).}
#'   \item{household_nev_owned}{Whether the household has purchased a new energy vehicle (single choice).}
#'
#'   \item{policy_subsidy_intention}{Effect of subsidy policies (e.g., toll exemptions, lower purchase price, low-interest loans) on NEV purchase intention (Likert 5-point).}
#'   \item{policy_license_intention}{Effect of license-plate policies (e.g., free registration, road-restriction privileges) on NEV purchase intention (Likert 5-point).}
#'   \item{environmental_intention}{Effect of environmental concerns on NEV purchase intention (Likert 5-point).}
#'   \item{infrastructure_intention}{Effect of charging infrastructure convenience on NEV purchase intention (Likert 5-point).}
#'
#'   \item{driving_experience_factor}{Effect of driving experience (product factor) on NEV purchase intention (Likert 5-point).}
#'   \item{battery_performance_factor}{Effect of battery performance (range, lifespan, capacity, charging efficiency) on NEV purchase intention (Likert 5-point).}
#'   \item{safety_factor}{Effect of safety and technology maturity/reliability on NEV purchase intention (Likert 5-point).}
#'
#'   \item{depreciation_cost_factor}{Effect of depreciation/durability concerns (economic factor) on NEV purchase intention (Likert 5-point).}
#'   \item{purchase_cost_factor}{Effect of purchase price (economic factor) on NEV purchase intention (Likert 5-point).}
#'   \item{charging_cost_factor}{Effect of charging cost (economic factor) on NEV purchase intention (Likert 5-point).}
#'   \item{maintenance_cost_factor}{Effect of maintenance/repair cost (economic factor) on NEV purchase intention (Likert 5-point).}
#'
#'   \item{service_factor}{Effect of firm service (pre-sales and after-sales) on NEV purchase intention (Likert 5-point).}
#'   \item{brand_factor}{Effect of brand (firm factor) on NEV purchase intention (Likert 5-point).}
#'   \item{technology_advantage_factor}{Effect of perceived technological advantages (firm factor) on NEV purchase intention (Likert 5-point).}
#'
#'   \item{purchase_intent}{Stated intention to purchase an NEV (Likert 5-point).}
#'   \item{recommend_intent}{Willingness to recommend NEVs to others (Likert 5-point).}
#'   \item{repurchase_intent}{Willingness to prioritize buying an NEV next time (Likert 5-point).}
#'
#'   \item{gender}{Gender (single choice).}
#'   \item{age}{Age group (single choice).}
#'   \item{education}{Education level (single choice).}
#'   \item{occupation}{Occupation (single choice).}
#'   \item{hukou}{Household registration type (rural/urban; single choice).}
#'   \item{household_income}{Average monthly household income (categorical; single choice).}
#' }
#'
#' @source Consumer survey dataset on NEV purchase intention and influencing factors.
#'
"new_energy_vehicle"

#' Chinese Herbal Tea Consumer Survey Data
#'
#' A questionnaire survey on consumers' perceptions and intentions regarding Chinese herbal tea (CHT).
#' The dataset is used in the real-data analysis for covariance-based hypothesis testing and related
#' factor-structure exploration.
#'
#' Most variables are measured on a 5-point Likert scale (coded as integers 1--5), where larger values
#' indicate stronger agreement/more positive evaluation. One variable contains a rare special code
#' (\code{-2}) that should be treated as missing/invalid in downstream analysis.
#'
#' @format A data frame with 723 rows and 15 variables:
#' \describe{
#'   \item{a1_price_reasonable}{Perceived price reasonableness of Chinese herbal tea products (Likert 5-point; 1 = strongly disagree, 5 = strongly agree).}
#'   \item{a2_brand_awareness}{Perceived brand awareness/familiarity influencing evaluation or purchase intention (Likert 5-point).}
#'   \item{a3_packaging_appeal}{Perceived attractiveness of packaging/appearance (Likert 5-point).}
#'   \item{a4_taste_flavor}{Perceived taste and flavor satisfaction (Likert 5-point).}
#'
#'   \item{b1_nutrition_value}{Perceived nutritional value (Likert 5-point). Note: a rare value \code{-2} appears and is recommended to be recoded to \code{NA}.}
#'   \item{b2_safety_assurance}{Perceived safety assurance (e.g., ingredient safety, quality control) (Likert 5-point).}
#'   \item{b3_health_benefit}{Perceived health benefits (Likert 5-point).}
#'
#'   \item{c1_celebrity_endorsement}{Influence of celebrity endorsement on purchase/consumption intention (Likert 5-point).}
#'   \item{c2_ip_collaboration}{Influence of IP/brand collaborations (co-branding) on purchase/consumption intention (Likert 5-point).}
#'   \item{c3_tcm_institution_collab}{Influence of collaboration with traditional Chinese medicine (TCM) institutions/organizations on purchase/consumption intention (Likert 5-point).}
#'   \item{c4_discount_promotion}{Influence of discounts and promotions on purchase/consumption intention (Likert 5-point).}
#'
#'   \item{q26_gov_support_increases_willingness}{Agreement that government support/policies would increase willingness to purchase/consume Chinese herbal tea (Likert 5-point).}
#'   \item{q27_future_purchase_intent}{Future purchase/consumption intention (Likert 5-point).}
#'   \item{q28_future_recommend_intent}{Future intention to recommend Chinese herbal tea to others (Likert 5-point).}
#'   \item{q29_satisfaction}{Overall satisfaction with Chinese herbal tea products/experience (Likert 5-point).}
#' }
#'
#' @source Consumer survey dataset on Chinese herbal tea perceptions, marketing influences, and behavioral intentions.
#'
"Chinese_Herbal_Tea"
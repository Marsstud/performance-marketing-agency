import { CalculatorInputs, CalculatorResult } from "@/types";

const NICHE_CONFIG: Record<string, { basePercentage: number; fixedFee: number }> = {
  ecommerce: { basePercentage: 15, fixedFee: 500 },
  saas: { basePercentage: 20, fixedFee: 800 },
  education: { basePercentage: 18, fixedFee: 600 },
  healthcare: { basePercentage: 12, fixedFee: 700 },
  "real-estate": { basePercentage: 10, fixedFee: 1000 },
  finance: { basePercentage: 12, fixedFee: 900 },
  beauty: { basePercentage: 16, fixedFee: 550 },
  fitness: { basePercentage: 17, fixedFee: 580 },
  other: { basePercentage: 15, fixedFee: 600 },
};

const CALL_CENTER_MULTIPLIER = 1.3; // +30% к комиссии при подключении колл-центра
const DEFAULT_CONVERSION = 0.02; // 2% по умолчанию
const CPL_RATIO = 0.15; // Стоимость лида составляет 15% от среднего чека

export function calculateCommission(inputs: CalculatorInputs): CalculatorResult {
  const config = NICHE_CONFIG[inputs.niche] || NICHE_CONFIG.other;
  const conversion = inputs.currentConversion || DEFAULT_CONVERSION;
  
  // Прогноз количества продаж
  // CPL (Cost Per Lead) = средний чек * коэффициент
  const costPerLead = inputs.averageCheck * CPL_RATIO;
  // Количество лидов = бюджет / стоимость лида
  const projectedLeads = Math.floor(inputs.adBudget / costPerLead);
  // Количество продаж = лиды * конверсия
  const projectedSales = Math.floor(projectedLeads * conversion);

  // Модель с процентом
  const basePercentage = config.basePercentage;
  const percentageWithCallCenter = inputs.callCenterEnabled
    ? basePercentage * CALL_CENTER_MULTIPLIER
    : basePercentage;

  // Модель с фиксом
  const baseFee = config.fixedFee;
  const feeWithCallCenter = inputs.callCenterEnabled
    ? baseFee * CALL_CENTER_MULTIPLIER
    : baseFee;

  // Наш доход
  const ourRevenuePercentage = (projectedSales * inputs.averageCheck * percentageWithCallCenter) / 100;
  const ourRevenueFixed = projectedSales * feeWithCallCenter;

  // Доход клиента
  const clientRevenuePercentage = (projectedSales * inputs.averageCheck) - ourRevenuePercentage;
  const clientRevenueFixed = (projectedSales * inputs.averageCheck) - ourRevenueFixed;

  return {
    percentageModel: {
      basePercentage,
      withCallCenter: percentageWithCallCenter,
    },
    fixedModel: {
      baseFee,
      withCallCenter: feeWithCallCenter,
    },
    projectedSales,
    ourRevenue: {
      percentage: Math.round(ourRevenuePercentage),
      fixed: Math.round(ourRevenueFixed),
    },
    clientRevenue: {
      percentage: Math.round(clientRevenuePercentage),
      fixed: Math.round(clientRevenueFixed),
    },
  };
}

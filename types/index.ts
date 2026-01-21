export type BusinessNiche =
  | "ecommerce"
  | "saas"
  | "education"
  | "healthcare"
  | "real-estate"
  | "finance"
  | "beauty"
  | "fitness"
  | "other";

export interface CalculatorInputs {
  niche: BusinessNiche;
  averageCheck: number;
  currentConversion?: number;
  adBudget: number;
  callCenterEnabled: boolean;
}

export interface CalculatorResult {
  percentageModel: {
    basePercentage: number;
    withCallCenter: number;
  };
  fixedModel: {
    baseFee: number;
    withCallCenter: number;
  };
  projectedSales: number;
  ourRevenue: {
    percentage: number;
    fixed: number;
  };
  clientRevenue: {
    percentage: number;
    fixed: number;
  };
}

export interface LeadFormData {
  name: string;
  company: string;
  email: string;
  phone: string;
  businessDescription: string;
  preferredPaymentModel: "percentage" | "fixed" | "both";
  callCenterInterest: boolean;
}

export interface CaseStudy {
  id: string;
  title: string;
  niche: string;
  metrics: {
    adBudget: number;
    leads: number;
    sales: number;
    clientRevenue: number;
    ourCommission: number;
    roi: number;
  };
  description: string;
}

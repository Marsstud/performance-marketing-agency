"use client";

import { useState } from "react";
import { motion, AnimatePresence } from "framer-motion";
import { CalculatorInputs, BusinessNiche } from "@/types";
import { calculateCommission } from "@/lib/calculator";
import { Calculator as CalculatorIcon, TrendingUp, Sparkles, ArrowRight, Zap } from "lucide-react";

const NICHES: { value: BusinessNiche; label: string; icon: string }[] = [
  { value: "ecommerce", label: "E-commerce", icon: "🛍️" },
  { value: "saas", label: "SaaS", icon: "💻" },
  { value: "education", label: "Образование", icon: "🎓" },
  { value: "healthcare", label: "Здоровье", icon: "🏥" },
  { value: "real-estate", label: "Недвижимость", icon: "🏠" },
  { value: "finance", label: "Финансы", icon: "💰" },
  { value: "beauty", label: "Красота", icon: "💄" },
  { value: "fitness", label: "Фитнес", icon: "💪" },
  { value: "other", label: "Другое", icon: "⭐" },
];

const formatCurrency = (value: number) => {
  return value.toLocaleString("ru-RU") + " ₸";
};

export default function Calculator() {
  const [inputs, setInputs] = useState<CalculatorInputs>({
    niche: "ecommerce",
    averageCheck: 50000,
    currentConversion: undefined,
    adBudget: 1000000,
    callCenterEnabled: false,
  });

  const [isCalculating, setIsCalculating] = useState(false);
  const result = calculateCommission(inputs);

  const handleCalculate = () => {
    setIsCalculating(true);
    setTimeout(() => setIsCalculating(false), 800);
  };

  return (
    <section id="calculator" className="relative py-40 px-4 bg-gradient-to-b from-white via-slate-50 to-white dark:from-slate-950 dark:via-slate-900 dark:to-slate-950 overflow-hidden">
      {/* Animated background elements */}
      <motion.div 
        className="absolute top-0 right-0 w-[600px] h-[600px] rounded-full opacity-20 blur-[150px]"
        style={{
          background: "radial-gradient(circle, rgba(14, 165, 233, 0.3) 0%, transparent 70%)",
        }}
        animate={{
          scale: [1, 1.2, 1],
          opacity: [0.2, 0.3, 0.2],
        }}
        transition={{ duration: 10, repeat: Infinity }}
      />
      <motion.div 
        className="absolute bottom-0 left-0 w-[600px] h-[600px] rounded-full opacity-20 blur-[150px]"
        style={{
          background: "radial-gradient(circle, rgba(217, 70, 239, 0.3) 0%, transparent 70%)",
        }}
        animate={{
          scale: [1, 1.3, 1],
          opacity: [0.2, 0.4, 0.2],
        }}
        transition={{ duration: 12, repeat: Infinity, delay: 1 }}
      />

      <div className="max-w-7xl mx-auto relative z-10">
        <motion.div
          initial={{ opacity: 0, y: 40 }}
          whileInView={{ opacity: 1, y: 0 }}
          viewport={{ once: true }}
          transition={{ duration: 0.8 }}
          className="text-center mb-20"
        >
          <motion.div
            initial={{ opacity: 0, scale: 0.8 }}
            whileInView={{ opacity: 1, scale: 1 }}
            viewport={{ once: true }}
            whileHover={{ scale: 1.05 }}
            className="inline-flex items-center gap-3 px-6 py-3 rounded-full bg-gradient-to-r from-primary-500/10 via-accent-500/10 to-primary-500/10 backdrop-blur-xl border border-primary-500/30 mb-8 shadow-lg"
            style={{
              boxShadow: "0 0 40px rgba(14, 165, 233, 0.2)",
            }}
          >
            <motion.div
              animate={{ rotate: [0, 360] }}
              transition={{ duration: 4, repeat: Infinity, ease: "linear" }}
            >
              <CalculatorIcon className="w-5 h-5 text-primary-500" />
            </motion.div>
            <span className="text-base font-bold gradient-text-animated">Калькулятор</span>
          </motion.div>
          <h2 className="text-5xl md:text-8xl font-display font-black mb-8 text-slate-900 dark:text-white tracking-tighter">
            Рассчитайте стоимость
          </h2>
          <p className="text-xl md:text-3xl text-slate-600 dark:text-slate-400 max-w-3xl mx-auto font-light">
            Узнайте ваш потенциальный доход за <span className="font-bold gradient-text-animated">несколько секунд</span>
          </p>
        </motion.div>

        <div className="grid lg:grid-cols-2 gap-10 lg:gap-16">
          {/* Input form */}
          <motion.div
            initial={{ opacity: 0, x: -40 }}
            whileInView={{ opacity: 1, x: 0 }}
            viewport={{ once: true }}
            transition={{ duration: 0.8 }}
            className="relative"
          >
            <div className="card-premium p-10 md:p-12">
              <div className="flex items-center gap-5 mb-10">
                <motion.div 
                  className="w-16 h-16 rounded-2xl bg-gradient-to-br from-primary-500 to-accent-500 flex items-center justify-center shadow-2xl"
                  whileHover={{ rotate: 360, scale: 1.1 }}
                  transition={{ duration: 0.6 }}
                >
                  <CalculatorIcon className="w-8 h-8 text-white" />
                </motion.div>
                <div>
                  <h3 className="text-3xl font-black text-slate-900 dark:text-white">
                    Параметры расчета
                  </h3>
                  <p className="text-slate-500 dark:text-slate-400 mt-1">Заполните данные о вашем бизнесе</p>
                </div>
              </div>

              <div className="space-y-7">
                <motion.div whileFocus={{ scale: 1.02 }}>
                  <label className="block text-base font-bold text-slate-700 dark:text-slate-300 mb-3">
                    Ниша бизнеса
                  </label>
                  <div className="relative">
                    <select
                      value={inputs.niche}
                      onChange={(e) => {
                        setInputs({ ...inputs, niche: e.target.value as BusinessNiche });
                        handleCalculate();
                      }}
                      className="w-full px-6 py-5 rounded-2xl border-2 border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800 text-slate-900 dark:text-white focus:ring-4 focus:ring-primary-500/30 focus:border-primary-500 transition-all font-semibold text-lg appearance-none cursor-pointer hover:border-primary-500"
                    >
                      {NICHES.map((niche) => (
                        <option key={niche.value} value={niche.value}>
                          {niche.icon} {niche.label}
                        </option>
                      ))}
                    </select>
                    <ArrowRight className="absolute right-6 top-1/2 -translate-y-1/2 w-5 h-5 text-slate-400 rotate-90 pointer-events-none" />
                  </div>
                </motion.div>

                <motion.div whileFocus={{ scale: 1.02 }}>
                  <label className="block text-base font-bold text-slate-700 dark:text-slate-300 mb-3">
                    Средний чек продукта
                  </label>
                  <div className="relative group">
                    <input
                      type="number"
                      value={inputs.averageCheck}
                      onChange={(e) => {
                        setInputs({ ...inputs, averageCheck: Number(e.target.value) });
                        handleCalculate();
                      }}
                      min="0"
                      className="w-full px-6 py-5 rounded-2xl border-2 border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800 text-slate-900 dark:text-white focus:ring-4 focus:ring-primary-500/30 focus:border-primary-500 transition-all font-bold text-xl group-hover:border-primary-500/50"
                    />
                    <span className="absolute right-6 top-1/2 -translate-y-1/2 text-slate-400 font-bold text-lg">₸</span>
                  </div>
                </motion.div>

                <motion.div whileFocus={{ scale: 1.02 }}>
                  <label className="block text-base font-bold text-slate-700 dark:text-slate-300 mb-3">
                    Текущая конверсия <span className="text-slate-400 font-normal text-sm">(опционально)</span>
                  </label>
                  <div className="relative group">
                    <input
                      type="number"
                      value={inputs.currentConversion ? (inputs.currentConversion * 100).toFixed(1) : ""}
                      onChange={(e) => {
                        setInputs({
                          ...inputs,
                          currentConversion: e.target.value ? Number(e.target.value) / 100 : undefined,
                        });
                        handleCalculate();
                      }}
                      min="0"
                      max="100"
                      step="0.1"
                      placeholder="2.0"
                      className="w-full px-6 py-5 rounded-2xl border-2 border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800 text-slate-900 dark:text-white placeholder:text-slate-400 focus:ring-4 focus:ring-primary-500/30 focus:border-primary-500 transition-all font-bold text-xl group-hover:border-primary-500/50"
                    />
                    <span className="absolute right-6 top-1/2 -translate-y-1/2 text-slate-400 font-bold text-lg">%</span>
                  </div>
                </motion.div>

                <motion.div whileFocus={{ scale: 1.02 }}>
                  <label className="block text-base font-bold text-slate-700 dark:text-slate-300 mb-3">
                    Планируемый рекламный бюджет
                  </label>
                  <div className="relative group">
                    <input
                      type="number"
                      value={inputs.adBudget}
                      onChange={(e) => {
                        setInputs({ ...inputs, adBudget: Number(e.target.value) });
                        handleCalculate();
                      }}
                      min="0"
                      className="w-full px-6 py-5 rounded-2xl border-2 border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800 text-slate-900 dark:text-white focus:ring-4 focus:ring-primary-500/30 focus:border-primary-500 transition-all font-bold text-xl group-hover:border-primary-500/50"
                    />
                    <span className="absolute right-6 top-1/2 -translate-y-1/2 text-slate-400 font-bold text-lg">₸</span>
                  </div>
                </motion.div>

                <motion.div 
                  className="relative overflow-hidden"
                  whileHover={{ scale: 1.02 }}
                >
                  <label className="flex items-center gap-5 p-6 rounded-2xl bg-gradient-to-r from-slate-50 to-slate-100 dark:from-slate-800/50 dark:to-slate-800/30 border-2 border-slate-200 dark:border-slate-700 cursor-pointer transition-all hover:border-accent-500 hover:shadow-lg">
                    <input
                      type="checkbox"
                      checked={inputs.callCenterEnabled}
                      onChange={(e) => {
                        setInputs({ ...inputs, callCenterEnabled: e.target.checked });
                        handleCalculate();
                      }}
                      className="w-7 h-7 rounded-lg border-2 border-slate-300 dark:border-slate-600 text-accent-600 focus:ring-accent-500 cursor-pointer"
                    />
                    <span className="text-lg font-bold text-slate-700 dark:text-slate-300 flex-1">
                      Подключить наш колл-центр
                    </span>
                    <Sparkles className="w-6 h-6 text-accent-500" />
                  </label>
                </motion.div>
              </div>
            </div>
          </motion.div>

          {/* Results */}
          <motion.div
            initial={{ opacity: 0, x: 40 }}
            whileInView={{ opacity: 1, x: 0 }}
            viewport={{ once: true }}
            transition={{ duration: 0.8 }}
            className="space-y-8"
          >
            <AnimatePresence mode="wait">
              {isCalculating ? (
                <motion.div
                  key="loading"
                  initial={{ opacity: 0 }}
                  animate={{ opacity: 1 }}
                  exit={{ opacity: 0 }}
                  className="h-full flex items-center justify-center"
                >
                  <motion.div
                    animate={{ rotate: 360 }}
                    transition={{ duration: 1, repeat: Infinity, ease: "linear" }}
                    className="w-20 h-20 border-4 border-primary-500/30 border-t-primary-500 rounded-full"
                  />
                </motion.div>
              ) : (
                <motion.div
                  key="results"
                  initial={{ opacity: 0, y: 20 }}
                  animate={{ opacity: 1, y: 0 }}
                  className="space-y-8"
                >
                  {/* Projected sales card */}
                  <motion.div
                    whileHover={{ scale: 1.03, rotateX: 5 }}
                    className="relative overflow-hidden rounded-3xl shadow-2xl"
                    style={{
                      background: "linear-gradient(135deg, #0ea5e9 0%, #d946ef 100%)",
                      boxShadow: "0 30px 80px rgba(14, 165, 233, 0.4)",
                    }}
                  >
                    <div className="absolute inset-0 opacity-30">
                      <motion.div
                        className="absolute inset-0"
                        animate={{
                          backgroundPosition: ["0% 0%", "100% 100%"],
                        }}
                        transition={{ duration: 20, repeat: Infinity, ease: "linear" }}
                        style={{
                          backgroundImage: "linear-gradient(45deg, transparent 30%, rgba(255,255,255,0.1) 50%, transparent 70%)",
                          backgroundSize: "200% 200%",
                        }}
                      />
                    </div>
                    <div className="relative z-10 p-10">
                      <div className="flex items-center gap-5 mb-8">
                        <motion.div
                          animate={{ rotate: [0, 360] }}
                          transition={{ duration: 3, repeat: Infinity, ease: "linear" }}
                          className="w-16 h-16 rounded-2xl bg-white/20 backdrop-blur-sm flex items-center justify-center"
                        >
                          <TrendingUp className="w-8 h-8 text-white" />
                        </motion.div>
                        <div>
                          <h3 className="text-2xl font-bold text-white">Прогноз продаж</h3>
                          <p className="text-white/80 text-lg">При вашем бюджете</p>
                        </div>
                      </div>
                      <motion.div 
                        className="text-9xl font-display font-black text-white mb-4"
                        initial={{ scale: 0.8 }}
                        animate={{ scale: 1 }}
                        transition={{ type: "spring", stiffness: 100 }}
                      >
                        {result.projectedSales}
                      </motion.div>
                      <p className="text-white/90 text-2xl font-semibold">продаж</p>
                    </div>
                  </motion.div>

                  {/* Percentage model */}
                  <motion.div
                    whileHover={{ scale: 1.02 }}
                    className="card-premium p-10"
                  >
                    <div className="flex items-center justify-between mb-8">
                      <h3 className="text-3xl font-black text-slate-900 dark:text-white">
                        % от продажи
                      </h3>
                      <div className="px-5 py-2 rounded-full bg-gradient-to-r from-primary-500 to-accent-500 shadow-lg">
                        <span className="text-lg font-black text-white">
                          {result.percentageModel.withCallCenter.toFixed(1)}%
                        </span>
                      </div>
                    </div>
                    <div className="space-y-5">
                      <div className="flex justify-between items-center p-6 rounded-2xl bg-slate-50 dark:bg-slate-800/50">
                        <span className="text-slate-600 dark:text-slate-400 font-semibold text-lg">
                          Наша комиссия
                        </span>
                        <span className="text-2xl font-black text-primary-600 dark:text-primary-400">
                          {formatCurrency(result.ourRevenue.percentage)}
                        </span>
                      </div>
                      <motion.div 
                        className="flex justify-between items-center p-8 rounded-2xl bg-gradient-to-r from-success-50 to-success-100 dark:from-success-900/20 dark:to-success-800/20 border-2 border-success-300 dark:border-success-700"
                        whileHover={{ scale: 1.02 }}
                      >
                        <span className="text-success-700 dark:text-success-300 font-black text-xl flex items-center gap-2">
                          <Zap className="w-6 h-6" />
                          Ваш доход
                        </span>
                        <span className="text-4xl font-display font-black text-success-600 dark:text-success-400">
                          {formatCurrency(result.clientRevenue.percentage)}
                        </span>
                      </motion.div>
                    </div>
                  </motion.div>

                  {/* Fixed model */}
                  <motion.div
                    whileHover={{ scale: 1.02 }}
                    className="card-premium p-10"
                  >
                    <div className="flex items-center justify-between mb-8">
                      <h3 className="text-3xl font-black text-slate-900 dark:text-white">
                        Фиксированная плата
                      </h3>
                      <div className="px-5 py-2 rounded-full bg-gradient-to-r from-accent-500 to-success-500 shadow-lg">
                        <span className="text-sm font-black text-white">
                          {formatCurrency(result.fixedModel.withCallCenter)} / продажа
                        </span>
                      </div>
                    </div>
                    <div className="space-y-5">
                      <div className="flex justify-between items-center p-6 rounded-2xl bg-slate-50 dark:bg-slate-800/50">
                        <span className="text-slate-600 dark:text-slate-400 font-semibold text-lg">
                          Наша комиссия
                        </span>
                        <span className="text-2xl font-black text-primary-600 dark:text-primary-400">
                          {formatCurrency(result.ourRevenue.fixed)}
                        </span>
                      </div>
                      <motion.div 
                        className="flex justify-between items-center p-8 rounded-2xl bg-gradient-to-r from-success-50 to-success-100 dark:from-success-900/20 dark:to-success-800/20 border-2 border-success-300 dark:border-success-700"
                        whileHover={{ scale: 1.02 }}
                      >
                        <span className="text-success-700 dark:text-success-300 font-black text-xl flex items-center gap-2">
                          <Zap className="w-6 h-6" />
                          Ваш доход
                        </span>
                        <span className="text-4xl font-display font-black text-success-600 dark:text-success-400">
                          {formatCurrency(result.clientRevenue.fixed)}
                        </span>
                      </motion.div>
                    </div>
                  </motion.div>
                </motion.div>
              )}
            </AnimatePresence>
          </motion.div>
        </div>
      </div>
    </section>
  );
}

"use client";

import { motion } from "framer-motion";
import { TrendingUp, Users, DollarSign, Target, ArrowUpRight } from "lucide-react";
import { CaseStudy } from "@/types";

const cases: CaseStudy[] = [
  {
    id: "1",
    title: "E-commerce: интернет-магазин электроники",
    niche: "E-commerce",
    metrics: {
      adBudget: 5000000,
      leads: 1250,
      sales: 312,
      clientRevenue: 15600000,
      ourCommission: 2340000,
      roi: 212,
    },
    description: "Запустили рекламу в Яндекс.Директ и Facebook Ads. Оптимизировали воронку и увеличили конверсию с 1.5% до 3.2%.",
  },
  {
    id: "2",
    title: "SaaS: CRM для малого бизнеса",
    niche: "SaaS",
    metrics: {
      adBudget: 3000000,
      leads: 800,
      sales: 160,
      clientRevenue: 12800000,
      ourCommission: 2560000,
      roi: 327,
    },
    description: "Создали лендинг с автоматической регистрацией пробного периода. Подключили колл-центр для обработки лидов.",
  },
  {
    id: "3",
    title: "Образование: онлайн-курсы",
    niche: "Education",
    metrics: {
      adBudget: 4000000,
      leads: 2000,
      sales: 400,
      clientRevenue: 20000000,
      ourCommission: 3600000,
      roi: 400,
    },
    description: "Разработали воронку с вебинаром и автоматической продажей. ROI превысил 400% за 3 месяца.",
  },
];

const formatCurrency = (value: number) => {
  return value.toLocaleString("ru-RU") + " ₸";
};

export default function CaseStudies() {
  return (
    <section id="cases" className="relative py-32 px-4 bg-gradient-to-b from-white to-slate-50 dark:from-slate-950 dark:to-slate-900 overflow-hidden">
      {/* Декоративные элементы */}
      <div className="absolute top-0 right-1/4 w-96 h-96 bg-success-500/5 rounded-full blur-3xl"></div>
      <div className="absolute bottom-0 left-1/4 w-96 h-96 bg-primary-500/5 rounded-full blur-3xl"></div>

      <div className="max-w-7xl mx-auto relative z-10">
        <motion.div
          initial={{ opacity: 0, y: 30 }}
          whileInView={{ opacity: 1, y: 0 }}
          viewport={{ once: true }}
          transition={{ duration: 0.6 }}
          className="text-center mb-20"
        >
          <motion.div
            initial={{ opacity: 0, scale: 0.9 }}
            whileInView={{ opacity: 1, scale: 1 }}
            viewport={{ once: true }}
            className="inline-flex items-center gap-2 px-4 py-2 rounded-full bg-success-100 dark:bg-success-900/30 mb-6"
          >
            <TrendingUp className="w-4 h-4 text-success-600 dark:text-success-400" />
            <span className="text-sm font-semibold text-success-700 dark:text-success-300">Кейсы</span>
          </motion.div>
          <h2 className="text-5xl md:text-7xl font-display font-bold mb-6 text-slate-900 dark:text-white">
            Реальные результаты
          </h2>
          <p className="text-xl md:text-2xl text-slate-600 dark:text-slate-400 max-w-3xl mx-auto">
            Результаты наших клиентов за последние 6 месяцев
          </p>
        </motion.div>

        <div className="grid md:grid-cols-2 lg:grid-cols-3 gap-6 lg:gap-8">
          {cases.map((caseStudy, index) => (
            <motion.div
              key={caseStudy.id}
              initial={{ opacity: 0, y: 40 }}
              whileInView={{ opacity: 1, y: 0 }}
              viewport={{ once: true }}
              transition={{ duration: 0.6, delay: index * 0.1 }}
              whileHover={{ y: -8, scale: 1.02 }}
              className="group relative glass bg-white/80 dark:bg-slate-900/80 backdrop-blur-xl rounded-3xl p-8 border border-slate-200/50 dark:border-slate-800/50 hover:border-success-500/50 transition-all duration-300 overflow-hidden"
            >
              <div className="absolute top-0 right-0 w-32 h-32 bg-gradient-to-br from-success-500/10 to-primary-500/10 rounded-full blur-2xl"></div>
              <div className="relative z-10">
                <div className="mb-6">
                  <span className="inline-flex items-center gap-2 px-4 py-2 rounded-full bg-primary-100 dark:bg-primary-900/30 border border-primary-200 dark:border-primary-800">
                    <span className="text-sm font-bold text-primary-700 dark:text-primary-300">
                      {caseStudy.niche}
                    </span>
                  </span>
                </div>
                <h3 className="text-2xl font-bold mb-4 text-slate-900 dark:text-white group-hover:text-primary-600 dark:group-hover:text-primary-400 transition-colors">
                  {caseStudy.title}
                </h3>
                <p className="text-slate-600 dark:text-slate-400 mb-8 leading-relaxed text-lg">
                  {caseStudy.description}
                </p>

                <div className="space-y-4 border-t border-slate-200 dark:border-slate-700 pt-6">
                  <div className="flex items-center justify-between p-4 rounded-xl bg-slate-50 dark:bg-slate-800/50">
                    <div className="flex items-center gap-3 text-slate-600 dark:text-slate-400">
                      <DollarSign className="w-5 h-5" />
                      <span className="font-medium">Рекламный бюджет</span>
                    </div>
                    <span className="font-bold text-slate-900 dark:text-white text-lg">
                      {formatCurrency(caseStudy.metrics.adBudget)}
                    </span>
                  </div>
                  <div className="flex items-center justify-between p-4 rounded-xl bg-slate-50 dark:bg-slate-800/50">
                    <div className="flex items-center gap-3 text-slate-600 dark:text-slate-400">
                      <Users className="w-5 h-5" />
                      <span className="font-medium">Продаж</span>
                    </div>
                    <span className="font-bold text-slate-900 dark:text-white text-lg">
                      {caseStudy.metrics.sales}
                    </span>
                  </div>
                  <div className="flex items-center justify-between p-4 rounded-xl bg-success-50 dark:bg-success-900/20 border-2 border-success-200 dark:border-success-800">
                    <div className="flex items-center gap-3 text-success-700 dark:text-success-300">
                      <Target className="w-5 h-5" />
                      <span className="font-bold">Доход клиента</span>
                    </div>
                    <span className="font-bold text-success-600 dark:text-success-400 text-xl">
                      {formatCurrency(caseStudy.metrics.clientRevenue)}
                    </span>
                  </div>
                  <div className="flex items-center justify-between p-6 rounded-2xl bg-gradient-to-r from-success-500 to-primary-500 text-white">
                    <div className="flex items-center gap-3">
                      <TrendingUp className="w-6 h-6" />
                      <span className="font-bold text-lg">ROI</span>
                    </div>
                    <span className="text-4xl font-display font-bold">
                      {caseStudy.metrics.roi}%
                    </span>
                  </div>
                </div>
              </div>
            </motion.div>
          ))}
        </div>
      </div>
    </section>
  );
}

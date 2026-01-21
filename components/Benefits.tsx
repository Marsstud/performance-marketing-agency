"use client";

import { motion } from "framer-motion";
import { Target, DollarSign, Zap, Shield, TrendingUp, Users } from "lucide-react";

const benefits = [
  {
    icon: Target,
    title: "Оплата за результат",
    description: "Вы платите только процент от реальных продаж или фиксированную плату за лид. Никаких предоплат за услуги.",
    gradient: "from-primary-500 to-accent-500",
  },
  {
    icon: DollarSign,
    title: "Только рекламный бюджет",
    description: "Единственные расходы — это ваш рекламный бюджет. Разработка сайта и воронки — наша забота.",
    gradient: "from-success-500 to-primary-500",
  },
  {
    icon: Zap,
    title: "Быстрый запуск",
    description: "Запускаем рекламу и начинаем привлекать клиентов уже через несколько дней после старта проекта.",
    gradient: "from-accent-500 to-success-500",
  },
  {
    icon: Shield,
    title: "Гарантия результата",
    description: "Мы заинтересованы в вашем успехе так же, как и вы. Наш доход напрямую зависит от ваших продаж.",
    gradient: "from-primary-500 to-success-500",
  },
  {
    icon: TrendingUp,
    title: "Масштабирование",
    description: "По мере роста вашего бизнеса мы автоматически увеличиваем объемы и оптимизируем воронки.",
    gradient: "from-accent-500 to-primary-500",
  },
  {
    icon: Users,
    title: "Колл-центр по запросу",
    description: "Опционально подключаем профессиональный колл-центр для обработки лидов и увеличения конверсии.",
    gradient: "from-success-500 to-accent-500",
  },
];

export default function Benefits() {
  return (
    <section id="benefits" className="relative py-32 px-4 bg-gradient-to-b from-white to-slate-50 dark:from-slate-950 dark:to-slate-900 overflow-hidden">
      {/* Декоративные элементы */}
      <div className="absolute top-0 left-0 w-96 h-96 bg-primary-500/5 rounded-full blur-3xl"></div>
      <div className="absolute bottom-0 right-0 w-96 h-96 bg-accent-500/5 rounded-full blur-3xl"></div>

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
            className="inline-flex items-center gap-2 px-4 py-2 rounded-full bg-primary-100 dark:bg-primary-900/30 mb-6"
          >
            <span className="text-sm font-semibold text-primary-700 dark:text-primary-300">Преимущества</span>
          </motion.div>
          <h2 className="text-5xl md:text-7xl font-display font-bold mb-6 text-slate-900 dark:text-white">
            Почему выбирают нас
          </h2>
          <p className="text-xl md:text-2xl text-slate-600 dark:text-slate-400 max-w-3xl mx-auto">
            Мы работаем на результат, а не на процесс. Ваш успех — наш успех.
          </p>
        </motion.div>

        <div className="grid md:grid-cols-2 lg:grid-cols-3 gap-6 lg:gap-8">
          {benefits.map((benefit, index) => {
            const Icon = benefit.icon;
            return (
              <motion.div
                key={benefit.title}
                initial={{ opacity: 0, y: 30 }}
                whileInView={{ opacity: 1, y: 0 }}
                viewport={{ once: true }}
                transition={{ duration: 0.5, delay: index * 0.1 }}
                whileHover={{ y: -8, scale: 1.02 }}
                className="group relative glass bg-white/60 dark:bg-slate-900/60 backdrop-blur-xl rounded-3xl p-8 border border-slate-200/50 dark:border-slate-800/50 hover:border-primary-500/50 transition-all duration-300"
              >
                <div className={`absolute inset-0 bg-gradient-to-br ${benefit.gradient} opacity-0 group-hover:opacity-5 rounded-3xl transition-opacity duration-300`}></div>
                <div className="relative z-10">
                  <div className={`w-16 h-16 rounded-2xl bg-gradient-to-br ${benefit.gradient} flex items-center justify-center mb-6 group-hover:scale-110 transition-transform duration-300 shadow-lg`}>
                    <Icon className="w-8 h-8 text-white" />
                  </div>
                  <h3 className="text-2xl font-bold mb-4 text-slate-900 dark:text-white group-hover:text-primary-600 dark:group-hover:text-primary-400 transition-colors">
                    {benefit.title}
                  </h3>
                  <p className="text-slate-600 dark:text-slate-400 leading-relaxed text-lg">
                    {benefit.description}
                  </p>
                </div>
              </motion.div>
            );
          })}
        </div>
      </div>
    </section>
  );
}

"use client";

import { motion } from "framer-motion";
import { FileText, Rocket, BarChart3, CheckCircle, ArrowRight } from "lucide-react";

const steps = [
  {
    number: "01",
    icon: FileText,
    title: "Заявка и анализ",
    description: "Вы оставляете заявку, мы анализируем ваш бизнес и нишу, рассчитываем оптимальную модель сотрудничества.",
    color: "from-primary-500 to-accent-500",
  },
  {
    number: "02",
    icon: Rocket,
    title: "Создание воронки",
    description: "Разрабатываем и запускаем сайт или воронку продаж, оптимизированную под вашу целевую аудиторию.",
    color: "from-accent-500 to-success-500",
  },
  {
    number: "03",
    icon: BarChart3,
    title: "Запуск рекламы",
    description: "Вы оплачиваете рекламный бюджет, мы запускаем таргетированную рекламу и начинаем привлекать лидов.",
    color: "from-success-500 to-primary-500",
  },
  {
    number: "04",
    icon: CheckCircle,
    title: "Мониторинг и оптимизация",
    description: "Отслеживаем метрики в реальном времени, оптимизируем воронку и рекламу для максимального ROI.",
    color: "from-primary-500 to-accent-500",
  },
];

export default function HowItWorks() {
  return (
    <section id="how-it-works" className="relative py-32 px-4 bg-gradient-to-b from-slate-50 via-white to-slate-50 dark:from-slate-900 dark:via-slate-950 dark:to-slate-900 overflow-hidden">
      {/* Декоративные элементы */}
      <div className="absolute top-1/4 right-0 w-96 h-96 bg-accent-500/5 rounded-full blur-3xl"></div>
      <div className="absolute bottom-1/4 left-0 w-96 h-96 bg-primary-500/5 rounded-full blur-3xl"></div>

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
            className="inline-flex items-center gap-2 px-4 py-2 rounded-full bg-accent-100 dark:bg-accent-900/30 mb-6"
          >
            <span className="text-sm font-semibold text-accent-700 dark:text-accent-300">Процесс</span>
          </motion.div>
          <h2 className="text-5xl md:text-7xl font-display font-bold mb-6 text-slate-900 dark:text-white">
            Как мы работаем
          </h2>
          <p className="text-xl md:text-2xl text-slate-600 dark:text-slate-400 max-w-3xl mx-auto">
            Простой и прозрачный процесс от заявки до результата
          </p>
        </motion.div>

        <div className="grid md:grid-cols-2 lg:grid-cols-4 gap-6 lg:gap-8">
          {steps.map((step, index) => {
            const Icon = step.icon;
            return (
              <motion.div
                key={step.number}
                initial={{ opacity: 0, y: 40 }}
                whileInView={{ opacity: 1, y: 0 }}
                viewport={{ once: true }}
                transition={{ duration: 0.6, delay: index * 0.15 }}
                className="relative group"
              >
                <div className="glass bg-white/80 dark:bg-slate-900/80 backdrop-blur-xl rounded-3xl p-8 border border-slate-200/50 dark:border-slate-800/50 hover:border-primary-500/50 transition-all duration-300 h-full card-hover">
                  <div className={`text-7xl font-display font-bold bg-gradient-to-br ${step.color} bg-clip-text text-transparent mb-6`}>
                    {step.number}
                  </div>
                  <div className={`w-16 h-16 rounded-2xl bg-gradient-to-br ${step.color} flex items-center justify-center mb-6 group-hover:scale-110 transition-transform duration-300 shadow-lg`}>
                    <Icon className="w-8 h-8 text-white" />
                  </div>
                  <h3 className="text-2xl font-bold mb-4 text-slate-900 dark:text-white">
                    {step.title}
                  </h3>
                  <p className="text-slate-600 dark:text-slate-400 leading-relaxed text-lg mb-6">
                    {step.description}
                  </p>
                  {index < steps.length - 1 && (
                    <div className="hidden lg:block absolute top-1/2 -right-4 transform -translate-y-1/2 z-10">
                      <div className="w-8 h-8 rounded-full bg-gradient-to-r from-primary-500 to-accent-500 flex items-center justify-center shadow-lg">
                        <ArrowRight className="w-4 h-4 text-white" />
                      </div>
                    </div>
                  )}
                </div>
              </motion.div>
            );
          })}
        </div>
      </div>
    </section>
  );
}

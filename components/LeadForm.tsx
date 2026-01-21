"use client";

import { useState } from "react";
import { motion } from "framer-motion";
import { useForm } from "react-hook-form";
import { zodResolver } from "@hookform/resolvers/zod";
import { z } from "zod";
import { Send, CheckCircle2, Mail, Phone, Building, User, MessageSquare, Sparkles } from "lucide-react";
import { LeadFormData } from "@/types";

const formSchema = z.object({
  name: z.string().min(2, "Имя должно содержать минимум 2 символа"),
  company: z.string().min(2, "Название компании обязательно"),
  email: z.string().email("Некорректный email"),
  phone: z.string().min(10, "Некорректный номер телефона"),
  businessDescription: z.string().min(10, "Опишите ваш бизнес подробнее"),
  preferredPaymentModel: z.enum(["percentage", "fixed", "both"]),
  callCenterInterest: z.boolean(),
});

type FormData = z.infer<typeof formSchema>;

export default function LeadForm() {
  const [isSubmitted, setIsSubmitted] = useState(false);
  const [isSubmitting, setIsSubmitting] = useState(false);

  const {
    register,
    handleSubmit,
    formState: { errors },
    reset,
  } = useForm<FormData>({
    resolver: zodResolver(formSchema),
    defaultValues: {
      preferredPaymentModel: "both",
      callCenterInterest: false,
    },
  });

  const onSubmit = async (data: FormData) => {
    setIsSubmitting(true);
    try {
      const response = await fetch("/api/leads", {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify(data),
      });

      if (response.ok) {
        setIsSubmitted(true);
        reset();
        setTimeout(() => setIsSubmitted(false), 5000);
      } else {
        throw new Error("Ошибка отправки формы");
      }
    } catch (error) {
      console.error("Error submitting form:", error);
      alert("Произошла ошибка. Пожалуйста, попробуйте еще раз.");
    } finally {
      setIsSubmitting(false);
    }
  };

  return (
    <section id="contact" className="relative py-32 px-4 bg-gradient-to-br from-slate-950 via-slate-900 to-slate-950 overflow-hidden">
      {/* Декоративные элементы */}
      <div className="absolute top-0 left-0 w-96 h-96 bg-primary-500/10 rounded-full blur-3xl"></div>
      <div className="absolute bottom-0 right-0 w-96 h-96 bg-accent-500/10 rounded-full blur-3xl"></div>
      <div className="absolute inset-0 bg-[linear-gradient(to_right,#80808012_1px,transparent_1px),linear-gradient(to_bottom,#80808012_1px,transparent_1px)] bg-[size:24px_24px]"></div>

      <div className="max-w-5xl mx-auto relative z-10">
        <motion.div
          initial={{ opacity: 0, y: 30 }}
          whileInView={{ opacity: 1, y: 0 }}
          viewport={{ once: true }}
          transition={{ duration: 0.6 }}
          className="text-center mb-16"
        >
          <motion.div
            initial={{ opacity: 0, scale: 0.9 }}
            whileInView={{ opacity: 1, scale: 1 }}
            viewport={{ once: true }}
            className="inline-flex items-center gap-2 px-4 py-2 rounded-full bg-white/5 backdrop-blur-md border border-white/10 mb-6"
          >
            <Mail className="w-4 h-4 text-primary-400" />
            <span className="text-sm font-semibold text-slate-300">Контакты</span>
          </motion.div>
          <h2 className="text-5xl md:text-7xl font-display font-bold mb-6 text-white">
            Оставьте заявку
          </h2>
          <p className="text-xl md:text-2xl text-slate-400 max-w-3xl mx-auto">
            Расскажите о вашем бизнесе, и мы предложим оптимальную модель сотрудничества
          </p>
        </motion.div>

        <motion.div
          initial={{ opacity: 0, y: 40 }}
          whileInView={{ opacity: 1, y: 0 }}
          viewport={{ once: true }}
          transition={{ duration: 0.6 }}
          className="glass bg-white/10 dark:bg-slate-900/10 backdrop-blur-xl rounded-3xl shadow-2xl p-8 md:p-12 border border-white/10"
        >
          {isSubmitted ? (
            <motion.div
              initial={{ scale: 0.9, opacity: 0 }}
              animate={{ scale: 1, opacity: 1 }}
              className="text-center py-16"
            >
              <motion.div
                initial={{ scale: 0 }}
                animate={{ scale: 1 }}
                transition={{ delay: 0.2, type: "spring" }}
                className="w-20 h-20 bg-gradient-to-br from-success-500 to-success-600 rounded-2xl flex items-center justify-center mx-auto mb-6 shadow-lg"
              >
                <CheckCircle2 className="w-10 h-10 text-white" />
              </motion.div>
              <h3 className="text-3xl font-bold mb-3 text-white">
                Заявка отправлена!
              </h3>
              <p className="text-slate-400 text-lg">
                Мы свяжемся с вами в ближайшее время
              </p>
            </motion.div>
          ) : (
            <form onSubmit={handleSubmit(onSubmit)} className="space-y-6">
              <div className="grid md:grid-cols-2 gap-6">
                <div className="relative">
                  <label className="block text-sm font-semibold text-slate-300 mb-3">
                    <User className="w-4 h-4 inline mr-2" />
                    Имя *
                  </label>
                  <input
                    {...register("name")}
                    type="text"
                    className="w-full px-5 py-4 rounded-xl border-2 border-white/10 bg-white/5 backdrop-blur-sm text-white placeholder:text-slate-500 focus:ring-2 focus:ring-primary-500 focus:border-primary-500 transition-all font-medium"
                    placeholder="Ваше имя"
                  />
                  {errors.name && (
                    <p className="mt-2 text-sm text-red-400">{errors.name.message}</p>
                  )}
                </div>

                <div className="relative">
                  <label className="block text-sm font-semibold text-slate-300 mb-3">
                    <Building className="w-4 h-4 inline mr-2" />
                    Компания *
                  </label>
                  <input
                    {...register("company")}
                    type="text"
                    className="w-full px-5 py-4 rounded-xl border-2 border-white/10 bg-white/5 backdrop-blur-sm text-white placeholder:text-slate-500 focus:ring-2 focus:ring-primary-500 focus:border-primary-500 transition-all font-medium"
                    placeholder="Название компании"
                  />
                  {errors.company && (
                    <p className="mt-2 text-sm text-red-400">{errors.company.message}</p>
                  )}
                </div>
              </div>

              <div className="grid md:grid-cols-2 gap-6">
                <div className="relative">
                  <label className="block text-sm font-semibold text-slate-300 mb-3">
                    <Mail className="w-4 h-4 inline mr-2" />
                    Email *
                  </label>
                  <input
                    {...register("email")}
                    type="email"
                    className="w-full px-5 py-4 rounded-xl border-2 border-white/10 bg-white/5 backdrop-blur-sm text-white placeholder:text-slate-500 focus:ring-2 focus:ring-primary-500 focus:border-primary-500 transition-all font-medium"
                    placeholder="email@example.com"
                  />
                  {errors.email && (
                    <p className="mt-2 text-sm text-red-400">{errors.email.message}</p>
                  )}
                </div>

                <div className="relative">
                  <label className="block text-sm font-semibold text-slate-300 mb-3">
                    <Phone className="w-4 h-4 inline mr-2" />
                    Телефон *
                  </label>
                  <input
                    {...register("phone")}
                    type="tel"
                    placeholder="+7 (777) 123-45-67"
                    className="w-full px-5 py-4 rounded-xl border-2 border-white/10 bg-white/5 backdrop-blur-sm text-white placeholder:text-slate-500 focus:ring-2 focus:ring-primary-500 focus:border-primary-500 transition-all font-medium"
                  />
                  {errors.phone && (
                    <p className="mt-2 text-sm text-red-400">{errors.phone.message}</p>
                  )}
                </div>
              </div>

              <div>
                <label className="block text-sm font-semibold text-slate-300 mb-3">
                  <MessageSquare className="w-4 h-4 inline mr-2" />
                  Описание бизнеса *
                </label>
                <textarea
                  {...register("businessDescription")}
                  rows={5}
                  className="w-full px-5 py-4 rounded-xl border-2 border-white/10 bg-white/5 backdrop-blur-sm text-white placeholder:text-slate-500 focus:ring-2 focus:ring-primary-500 focus:border-primary-500 transition-all font-medium resize-none"
                  placeholder="Расскажите о вашем бизнесе, продукте, целевой аудитории..."
                />
                {errors.businessDescription && (
                  <p className="mt-2 text-sm text-red-400">
                    {errors.businessDescription.message}
                  </p>
                )}
              </div>

              <div>
                <label className="block text-sm font-semibold text-slate-300 mb-3">
                  Предпочтительная модель оплаты
                </label>
                <select
                  {...register("preferredPaymentModel")}
                  className="w-full px-5 py-4 rounded-xl border-2 border-white/10 bg-white/5 backdrop-blur-sm text-white focus:ring-2 focus:ring-primary-500 focus:border-primary-500 transition-all font-medium"
                >
                  <option value="both" className="bg-slate-900">Рассмотреть оба варианта</option>
                  <option value="percentage" className="bg-slate-900">% от продажи</option>
                  <option value="fixed" className="bg-slate-900">Фиксированная плата за лид</option>
                </select>
              </div>

              <div className="flex items-center gap-4 p-5 rounded-xl bg-white/5 border-2 border-white/10">
                <input
                  {...register("callCenterInterest")}
                  type="checkbox"
                  id="callCenterInterest"
                  className="w-6 h-6 rounded-lg border-2 border-white/20 bg-white/5 text-primary-600 focus:ring-primary-500 cursor-pointer"
                />
                <label
                  htmlFor="callCenterInterest"
                  className="text-base font-semibold text-slate-300 cursor-pointer flex-1 flex items-center gap-2"
                >
                  <Sparkles className="w-5 h-5 text-accent-400" />
                  Интересует подключение колл-центра
                </label>
              </div>

              <motion.button
                type="submit"
                disabled={isSubmitting}
                whileHover={{ scale: 1.02 }}
                whileTap={{ scale: 0.98 }}
                className="w-full bg-gradient-to-r from-primary-600 to-accent-600 hover:from-primary-700 hover:to-accent-700 disabled:from-slate-600 disabled:to-slate-600 text-white font-bold px-8 py-5 rounded-xl transition-all flex items-center justify-center gap-3 text-lg shadow-2xl shadow-primary-500/50"
              >
                {isSubmitting ? (
                  <>
                    <div className="w-5 h-5 border-2 border-white/30 border-t-white rounded-full animate-spin"></div>
                    Отправка...
                  </>
                ) : (
                  <>
                    Отправить заявку
                    <Send className="w-5 h-5" />
                  </>
                )}
              </motion.button>
            </form>
          )}
        </motion.div>
      </div>
    </section>
  );
}

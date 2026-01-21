/**
 * Утилита для отправки уведомлений в Telegram через Bot API
 */

export interface TelegramConfig {
  botToken: string;
  chatId: string;
}

function formatTelegramMessage(data: {
  name: string;
  company: string;
  email: string;
  phone: string;
  businessDescription: string;
  preferredPaymentModel: string;
  callCenterInterest: boolean;
}): string {
  const paymentModelMap: Record<string, string> = {
    both: "Оба варианта",
    percentage: "% от продажи",
    fixed: "Фикс за лид",
  };

  return `
🎯 <b>Новая заявка</b>

👤 <b>Имя:</b> ${data.name}
🏢 <b>Компания:</b> ${data.company}
📧 <b>Email:</b> ${data.email}
📱 <b>Телефон:</b> ${data.phone}

📝 <b>Описание бизнеса:</b>
${data.businessDescription}

💰 <b>Модель оплаты:</b> ${paymentModelMap[data.preferredPaymentModel] || data.preferredPaymentModel}
📞 <b>Колл-центр:</b> ${data.callCenterInterest ? "✅ Да" : "❌ Нет"}
  `.trim();
}

export async function sendTelegramNotification(
  data: {
    name: string;
    company: string;
    email: string;
    phone: string;
    businessDescription: string;
    preferredPaymentModel: string;
    callCenterInterest: boolean;
  },
  config?: TelegramConfig
): Promise<boolean> {
  const botToken = config?.botToken || process.env.TELEGRAM_BOT_TOKEN;
  const chatId = config?.chatId || process.env.TELEGRAM_CHAT_ID;

  if (!botToken || !chatId) {
    console.warn(
      "Telegram Bot Token или Chat ID не настроены. Пропускаем отправку уведомления."
    );
    return false;
  }

  try {
    const message = formatTelegramMessage(data);
    const url = `https://api.telegram.org/bot${botToken}/sendMessage`;

    const response = await fetch(url, {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
      },
      body: JSON.stringify({
        chat_id: chatId,
        text: message,
        parse_mode: "HTML",
      }),
    });

    if (!response.ok) {
      const errorData = await response.json();
      console.error("Telegram API error:", errorData);
      return false;
    }

    return true;
  } catch (error) {
    console.error("Error sending Telegram notification:", error);
    return false;
  }
}

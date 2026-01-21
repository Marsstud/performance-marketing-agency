import { NextRequest, NextResponse } from "next/server";
import { LeadFormData } from "@/types";
import { sendTelegramNotification } from "@/lib/telegram";

export async function POST(request: NextRequest) {
  try {
    const data: LeadFormData = await request.json();

    // Валидация данных
    if (!data.name || !data.email || !data.phone || !data.company) {
      return NextResponse.json(
        { error: "Обязательные поля не заполнены" },
        { status: 400 }
      );
    }

    // Отправка уведомления в Telegram
    await sendTelegramNotification({
      name: data.name,
      company: data.company,
      email: data.email,
      phone: data.phone,
      businessDescription: data.businessDescription,
      preferredPaymentModel: data.preferredPaymentModel,
      callCenterInterest: data.callCenterInterest,
    });

    // TODO: Сохранение в базу данных
    // await saveLeadToDatabase(data);

    return NextResponse.json(
      { message: "Заявка успешно отправлена", data },
      { status: 200 }
    );
  } catch (error) {
    console.error("Error processing lead:", error);
    return NextResponse.json(
      { error: "Ошибка обработки заявки" },
      { status: 500 }
    );
  }
}

import SwiftUI

@main
struct AlostadhApp: App {
    var body: some Scene {
        WindowGroup {
            BookingView()
        }
    }
}

private struct BookingView: View {
    @State private var grade = "الأول الابتدائي"
    @State private var lessonCount = 1
    @State private var showConfirmation = false

    private let grades = [
        "الأول الابتدائي", "الثاني الابتدائي", "الثالث الابتدائي",
        "الرابع الابتدائي", "الخامس الابتدائي", "السادس الابتدائي",
        "الأول المتوسط", "الثاني المتوسط", "الثالث المتوسط",
        "الأول الثانوي", "الثاني الثانوي", "الثالث الثانوي"
    ]
    private let lessonPrice = 50

    private var totalPrice: Int {
        max(0, lessonCount - 1) * lessonPrice
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .trailing, spacing: 22) {
                    VStack(alignment: .trailing, spacing: 12) {
                        Text("استعد للقدرات على طريقتك")
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(Color.teal)

                        Text("درس يناسب صفك،\nوسعر واضح من البداية.")
                            .font(.largeTitle.bold())
                            .foregroundStyle(Color(red: 0.06, green: 0.17, blue: 0.27))
                            .multilineTextAlignment(.trailing)

                        Text("دروس قدرات أونلاين تناسب صفك الدراسي.")
                            .font(.body)
                            .foregroundStyle(.secondary)
                    }
                    .frame(maxWidth: .infinity, alignment: .trailing)

                    HStack(spacing: 8) {
                        Text("ثم 50 ريالًا للدرس")
                        Text("الأول مجانًا")
                            .font(.title2.bold())
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                    .foregroundStyle(Color(red: 0.08, green: 0.35, blue: 0.25))
                    .background(Color(red: 0.93, green: 0.98, blue: 0.96))
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    .frame(maxWidth: .infinity, alignment: .trailing)

                    VStack(alignment: .trailing, spacing: 16) {
                        VStack(alignment: .trailing, spacing: 8) {
                            Text("الصف الدراسي")
                                .font(.headline)
                            Picker("الصف الدراسي", selection: $grade) {
                                ForEach(grades, id: \.self) { value in
                                    Text(value).tag(value)
                                }
                            }
                            .pickerStyle(.menu)
                            .frame(maxWidth: .infinity, alignment: .trailing)
                            .padding(.horizontal, 12)
                            .background(Color(uiColor: .secondarySystemBackground))
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                        }

                        Stepper(value: $lessonCount, in: 1...40) {
                            VStack(alignment: .trailing, spacing: 4) {
                                Text("عدد الدروس")
                                    .font(.headline)
                                Text("\(lessonCount)")
                                    .foregroundStyle(.secondary)
                            }
                        }

                        HStack {
                            Text("\(totalPrice) ريال")
                                .font(.title2.bold())
                                .foregroundStyle(.white)
                            Spacer()
                            Text("\(lessonCount) درس للصف \(grade)")
                                .foregroundStyle(.white.opacity(0.82))
                                .multilineTextAlignment(.trailing)
                        }
                        .padding(16)
                        .background(Color(red: 0.06, green: 0.17, blue: 0.27))
                        .clipShape(RoundedRectangle(cornerRadius: 14))

                        Button {
                            showConfirmation = true
                        } label: {
                            Text("تأكيد طلب الحجز")
                                .font(.headline)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 14)
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(Color(red: 0.15, green: 0.46, blue: 0.37))
                        .alert("تم تجهيز طلبك", isPresented: $showConfirmation) {
                            Button("حسنًا", role: .cancel) {}
                        } message: {
                            Text("طلبك: \(lessonCount) درس للصف \(grade)، بإجمالي \(totalPrice) ريال (أول درس مجاني). لم يُرسل الطلب للأستاذ.")
                        }

                        Text("سيظهر التأكيد داخل التطبيق فقط؛ لا يُرسل الطلب للأستاذ ولا يُحفظ بعد إغلاق التطبيق.")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.trailing)
                    }
                    .frame(maxWidth: .infinity, alignment: .trailing)
                }
                .padding(20)
            }
            .background(Color(uiColor: .systemGroupedBackground))
            .navigationTitle("الأستاذ")
            .navigationBarTitleDisplayMode(.inline)
            .environment(\.layoutDirection, .rightToLeft)
        }
    }
}

import SwiftUI
import PhotosUI

@main
struct PaymentDetailDemoApp: App {
    var body: some Scene {
        WindowGroup { ContentView() }
    }
}

struct ContentView: View {
    @AppStorage("v3.merchant") private var merchant = "示例商户名称"
    @AppStorage("v3.amount") private var amount = "27.77"
    @AppStorage("v3.status") private var status = "演示状态"
    @AppStorage("v3.time") private var paidAt = "2026年12月25日 18:48:15"
    @AppStorage("v3.product") private var product = "示例商品信息"
    @AppStorage("v3.merchantName") private var merchantName = "示例商户名称"
    @AppStorage("v3.acquirer") private var acquirer = "示例支付服务机构"
    @AppStorage("v3.method") private var method = "示例支付方式"
    @AppStorage("v3.txn") private var transactionNo = "DEMO202612250001"
    @AppStorage("v3.merchantNo") private var merchantNo = "MERCHANT-DEMO-0001"
    @AppStorage("v3.serviceTitle") private var serviceTitle = "账单服务"
    @AppStorage("v3.service1") private var service1 = "对订单有疑惑"
    @AppStorage("v3.service2") private var service2 = "发起演示请求"
    @AppStorage("v3.service3") private var service3 = "在此商户的演示"
    @AppStorage("v3.service4") private var service4 = "申请演示凭证"
    @AppStorage("v3.provider") private var provider = "本服务为演示内容"

    @State private var tab = 0
    @State private var pickerItem: PhotosPickerItem?
    @State private var logoData = UserDefaults.standard.data(forKey: "v3.logo")
    @State private var showReset = false

    private let ink = Color(red: 0.12, green: 0.12, blue: 0.12)
    private let secondaryInk = Color(red: 0.48, green: 0.48, blue: 0.48)
    private let linkBlue = Color(red: 0.36, green: 0.46, blue: 0.65)
    private let line = Color(red: 0.89, green: 0.89, blue: 0.89)

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                Picker("模式", selection: $tab) {
                    Text("编辑内容").tag(0)
                    Text("页面预览").tag(1)
                }
                .pickerStyle(.segmented)
                .padding(.horizontal, 16)
                .padding(.vertical, 9)

                if tab == 0 { editor } else { preview }
            }
            .background(Color(uiColor: .systemGroupedBackground))
            .navigationTitle("支付详情演示")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("恢复默认") { showReset = true }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button(tab == 0 ? "预览" : "编辑") { tab = 1 - tab }
                        .fontWeight(.semibold)
                }
            }
            .alert("恢复默认演示内容？", isPresented: $showReset) {
                Button("取消", role: .cancel) {}
                Button("恢复", role: .destructive) { reset() }
            }
            .onChange(of: pickerItem) { _, item in
                Task {
                    guard let data = try? await item?.loadTransferable(type: Data.self) else { return }
                    logoData = data
                    UserDefaults.standard.set(data, forKey: "v3.logo")
                }
            }
        }
    }

    private var editor: some View {
        Form {
            Section("商户图片") {
                HStack(spacing: 14) {
                    logo(size: 62)
                    VStack(alignment: .leading, spacing: 8) {
                        PhotosPicker(selection: $pickerItem, matching: .images) {
                            Label("从相册上传 / 更换", systemImage: "photo")
                        }
                        if logoData != nil {
                            Button("移除图片", role: .destructive) {
                                logoData = nil
                                UserDefaults.standard.removeObject(forKey: "v3.logo")
                            }
                            .font(.caption)
                        }
                    }
                }
                .padding(.vertical, 4)
            }

            Section("顶部区域") {
                field("商户名称", $merchant)
                field("金额", $amount, .decimalPad)
            }

            Section("交易详情") {
                field("当前状态", $status)
                field("支付时间", $paidAt)
                field("商品", $product)
                field("商户全称", $merchantName)
                field("收单机构", $acquirer)
                field("支付方式", $method)
                field("交易单号", $transactionNo)
                field("商户单号", $merchantNo)
            }

            Section("底部服务区域") {
                field("服务区标题", $serviceTitle)
                field("左上服务", $service1)
                field("右上服务", $service2)
                field("左下服务", $service3)
                field("右下服务", $service4)
                field("底部说明", $provider)
            }

            Section {
                Text("编辑内容自动保存在本机。预览固定显示演示水印，不生成真实支付凭证。")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
    }

    private func field(_ title: String, _ value: Binding<String>, _ keyboard: UIKeyboardType = .default) -> some View {
        HStack(spacing: 10) {
            Text(title).foregroundStyle(.secondary).frame(width: 100, alignment: .leading)
            TextField(title, text: value)
                .multilineTextAlignment(.trailing)
                .keyboardType(keyboard)
                .textInputAutocapitalization(.never)
        }
    }

    private var preview: some View {
        GeometryReader { geo in
            let scale = min(geo.size.width / 834.0, 1.0)
            ScrollView {
                VStack(spacing: 0) {
                    // Header area modeled on the supplied screenshot proportions.
                    HStack {
                        Image(systemName: "xmark")
                            .font(.system(size: 23, weight: .regular))
                            .foregroundStyle(ink)
                        Spacer()
                    }
                    .padding(.horizontal, 68)
                    .padding(.top, 31)
                    .frame(height: 92)

                    VStack(spacing: 0) {
                        logo(size: 76)
                            .padding(.top, 67)
                        Text(merchant)
                            .font(.system(size: 30, weight: .regular))
                            .foregroundStyle(ink)
                            .multilineTextAlignment(.center)
                            .padding(.top, 35)
                        Text("−\(amount.isEmpty ? "0.00" : amount)")
                            .font(.system(size: 57, weight: .medium, design: .rounded))
                            .foregroundStyle(ink)
                            .padding(.top, 42)
                            .padding(.bottom, 91)
                    }

                    Rectangle().fill(line).frame(height: 1).padding(.horizontal, 60)

                    VStack(spacing: 0) {
                        detailRow("当前状态", status)
                        detailRow("支付时间", paidAt)
                        detailRow("商品", product)
                        detailRow("商户全称", merchantName)
                        detailRow("收单机构", acquirer)
                        detailRow("支付方式", method, valueColor: linkBlue)
                        detailRow("交易单号", transactionNo)
                        detailRow("商户单号", merchantNo)
                    }
                    .padding(.horizontal, 60)
                    .padding(.top, 37)
                    .padding(.bottom, 75)

                    Rectangle().fill(Color(red: 0.93, green: 0.93, blue: 0.93)).frame(height: 17)

                    HStack {
                        Text("商家小程序")
                            .font(.system(size: 25))
                            .foregroundStyle(ink)
                        Spacer()
                        Image(systemName: "link")
                            .foregroundStyle(Color.purple.opacity(0.8))
                        Text("演示入口")
                            .font(.system(size: 23))
                            .foregroundStyle(secondaryInk)
                        Image(systemName: "chevron.right")
                            .foregroundStyle(.gray.opacity(0.7))
                    }
                    .padding(.horizontal, 60)
                    .frame(height: 96)

                    Rectangle().fill(Color(red: 0.93, green: 0.93, blue: 0.93)).frame(height: 17)

                    VStack(alignment: .leading, spacing: 0) {
                        Text(serviceTitle)
                            .font(.system(size: 25))
                            .foregroundStyle(ink)
                            .padding(.top, 36)
                            .padding(.bottom, 31)

                        Rectangle().fill(line).frame(height: 1)

                        LazyVGrid(columns: [GridItem(.flexible(), alignment: .leading), GridItem(.flexible(), alignment: .leading)], alignment: .leading, spacing: 38) {
                            serviceItem("questionmark.circle", service1)
                            serviceItem("checklist", service2)
                            serviceItem("doc.text", service3)
                            serviceItem("star.circle", service4)
                        }
                        .padding(.top, 43)
                        .padding(.bottom, 45)
                    }
                    .padding(.horizontal, 60)

                    Rectangle().fill(Color(red: 0.93, green: 0.93, blue: 0.93)).frame(height: 1)
                    Text(provider)
                        .font(.system(size: 21))
                        .foregroundStyle(Color.gray.opacity(0.55))
                        .frame(maxWidth: .infinity)
                        .frame(height: 190)
                        .background(Color(red: 0.94, green: 0.94, blue: 0.94))
                }
                .frame(width: min(geo.size.width, 834))
                .background(Color.white)
                .overlay {
                    Text("演示版 · 非真实交易凭证")
                        .font(.system(size: 25, weight: .bold))
                        .foregroundStyle(.red.opacity(0.22))
                        .rotationEffect(.degrees(-24))
                        .multilineTextAlignment(.center)
                        .allowsHitTesting(false)
                }
                .frame(maxWidth: .infinity)
            }
            .background(Color(uiColor: .systemGroupedBackground))
        }
    }

    private func detailRow(_ title: String, _ value: String, valueColor: Color = Color(red: 0.12, green: 0.12, blue: 0.12)) -> some View {
        HStack(alignment: .firstTextBaseline, spacing: 20) {
            Text(title)
                .font(.system(size: 25))
                .foregroundStyle(secondaryInk)
                .frame(width: 145, alignment: .leading)
            Text(value)
                .font(.system(size: 25))
                .foregroundStyle(valueColor)
                .fixedSize(horizontal: false, vertical: true)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(.vertical, 12)
    }

    private func serviceItem(_ icon: String, _ title: String) -> some View {
        HStack(spacing: 15) {
            Image(systemName: icon)
                .font(.system(size: 27, weight: .regular))
                .frame(width: 32)
            Text(title)
                .font(.system(size: 23))
                .lineLimit(2)
                .minimumScaleFactor(0.8)
        }
        .foregroundStyle(linkBlue)
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    @ViewBuilder
    private func logo(size: CGFloat) -> some View {
        Group {
            if let data = logoData, let image = UIImage(data: data) {
                Image(uiImage: image).resizable().scaledToFill()
            } else {
                Image(systemName: "building.2.crop.circle")
                    .resizable().scaledToFit().padding(12)
                    .foregroundStyle(.blue)
                    .background(Color.blue.opacity(0.08))
            }
        }
        .frame(width: size, height: size)
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }

    private func reset() {
        merchant = "示例商户名称"
        amount = "27.77"
        status = "演示状态"
        paidAt = "2026年12月25日 18:48:15"
        product = "示例商品信息"
        merchantName = "示例商户名称"
        acquirer = "示例支付服务机构"
        method = "示例支付方式"
        transactionNo = "DEMO202612250001"
        merchantNo = "MERCHANT-DEMO-0001"
        serviceTitle = "账单服务"
        service1 = "对订单有疑惑"
        service2 = "发起演示请求"
        service3 = "在此商户的演示"
        service4 = "申请演示凭证"
        provider = "本服务为演示内容"
        logoData = nil
        UserDefaults.standard.removeObject(forKey: "v3.logo")
    }
}

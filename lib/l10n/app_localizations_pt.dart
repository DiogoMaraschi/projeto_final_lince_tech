// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appName => 'Gestão Comercial';

  @override
  String get dashboardTitle => 'Painel';

  @override
  String get dashboardViewPage => 'Ver página';

  @override
  String get dashboardViewList => 'Ver lista';

  @override
  String get dashboardMonthlySummary => 'Resumo do mês';

  @override
  String get dashboardDeliveredOrders => 'Entregues';

  @override
  String get dashboardPendingOrders => 'Pendentes';

  @override
  String get dashboardEstimatedRevenue => 'Faturamento estimado';

  @override
  String get dashboardTopSellingProducts => 'Produtos mais vendidos';

  @override
  String get dashboardLoadFailed =>
      'Não foi possível carregar o resumo do painel.';

  @override
  String get commonSave => 'Salvar';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonDelete => 'Excluir';

  @override
  String get commonEdit => 'Editar';

  @override
  String get commomPhone => 'Telefone';

  @override
  String get commomHintPhone => '(47)99900-5060';

  @override
  String get commomEmail => 'E-mail';

  @override
  String get commomHintEmail => 'seuemail@dominio.com';

  @override
  String get commomAddImage => 'Adicionar Imagem';

  @override
  String get commomCnpj => 'CNPJ';

  @override
  String get commomHintCnpj => 'Ex: 11.222.333/0001-81';

  @override
  String get productTitle => 'Cadastro de Produto';

  @override
  String get productName => 'Nome do Produto';

  @override
  String get productHintName => 'Ex: Bola de Futebol';

  @override
  String get productBarcode => 'Código de Barras';

  @override
  String get productHintBarcode => '7891234567895';

  @override
  String get productBarcodeInvalid =>
      'Informe um código EAN-13 válido com 13 dígitos.';

  @override
  String get barcodeScannerTitle => 'Ler código de barras';

  @override
  String get barcodeScannerCameraError =>
      'Não foi possível acessar a câmera. Verifique a permissão nas configurações do dispositivo.';

  @override
  String get productDescription => 'Descrição';

  @override
  String get productHintDescription => 'Descreva detalhes do produto';

  @override
  String get productBrand => 'Marca';

  @override
  String get productHintBrand => 'Ex: Nike';

  @override
  String get carrierTitle => 'Cadastro de Transportadora';

  @override
  String get carrierName => 'Nome da Transportadora';

  @override
  String get carrierHintName => 'Ex: Transportadora Boa Vista';

  @override
  String get carrierLegalName => 'Razão Social';

  @override
  String get carrierHintLegalName => 'Ex: Transportadora Boa Vista LTDA';

  @override
  String get carrierCostPerKm => 'Custo por km';

  @override
  String get carrierHintCostPerKm => 'Ex: 7,20';

  @override
  String get carrierMinimumPrice => 'Preço mínimo';

  @override
  String get carrierHintMinimumPrice => 'Ex: 2,30';

  @override
  String get addressTitle => 'Endereço';

  @override
  String get addressCep => 'CEP';

  @override
  String get addressHintCep => 'Ex: 89110-001';

  @override
  String get addressState => 'Estado';

  @override
  String get addressHintState => 'Ex: SC';

  @override
  String get addressCity => 'Cidade';

  @override
  String get addressHintCity => 'Ex: Gaspar';

  @override
  String get addressStreet => 'Rua';

  @override
  String get addressHintStreet => 'Ex: Rua Gisele Brick Maraschi';

  @override
  String get addressNumber => 'Número';

  @override
  String get addressHintNumber => 'Ex: 20';

  @override
  String get addressNeighborhood => 'Bairro';

  @override
  String get addressHintNeighborhood => 'Ex: Santa Terezinha';

  @override
  String get addressComplement => 'Complemento';

  @override
  String get addressHintComplement => 'Ex: Sala 01';

  @override
  String get costumerCategoryGym => 'Academia';

  @override
  String get costumerCategorySchool => 'Escola';

  @override
  String get costumerCategoryOther => 'Outro';

  @override
  String get paymentTypeCreditCard => 'Cartão de crédito';

  @override
  String get paymentTypeCash => 'Em espécie';

  @override
  String get paymentTypeBankTransfer => 'Transferência bancária (TED/DOC)';

  @override
  String get paymentTypePix => 'Pix';

  @override
  String get profileTitle => 'Perfil';

  @override
  String get profilePreferences => 'Preferências';

  @override
  String get profileDarkMode => 'Modo Escuro';

  @override
  String get profileStoreInformation => 'Informações da loja';

  @override
  String get profileLanguage => 'Idioma';

  @override
  String get storeTitle => 'Informações da loja';

  @override
  String get storeCompanyName => 'Nome da empresa';

  @override
  String get storeHintCompanyName => 'Digite o nome da empresa';

  @override
  String get customerTitle => 'Cadastro de Cliente';

  @override
  String get customerListTitle => 'Clientes';

  @override
  String get customerListSearchHint => 'Buscar por nome, razão social ou CNPJ';

  @override
  String get customerChooseOption => 'Escolha uma opção';

  @override
  String get productListTitle => 'Produtos';

  @override
  String get productListSearchHint =>
      'Buscar por nome, marca ou código de barras';

  @override
  String get carrierListTitle => 'Transportadoras';

  @override
  String get carrierListSearchHint => 'Buscar por nome, razão social ou CNPJ';

  @override
  String get productListEmpty => 'Nenhum produto cadastrado';

  @override
  String get customerListEmpty => 'Nenhum cliente cadastrado';

  @override
  String get carrierListEmpty => 'Nenhuma transportadora cadastrada';

  @override
  String get listSearchNoResults =>
      'Nenhum resultado encontrado para esta busca.';

  @override
  String get productDeleteConfirmationTitle => 'Excluir produto?';

  @override
  String get productDeleteConfirmationMessage =>
      'O produto não será exibido na lista, mas seus dados serão mantidos.';

  @override
  String get carrierDeleteConfirmationTitle => 'Excluir transportadora?';

  @override
  String get carrierDeleteConfirmationMessage =>
      'A transportadora não será exibida na lista, mas seus dados serão mantidos.';

  @override
  String get customerDeleteConfirmationTitle => 'Excluir cliente?';

  @override
  String get customerDeleteConfirmationMessage =>
      'O cliente não será exibido na lista, mas seus dados serão mantidos.';

  @override
  String get orderDeleteConfirmationTitle => 'Excluir pedido?';

  @override
  String get orderDeleteConfirmationMessage =>
      'O pedido não será exibido na lista, mas seus dados serão mantidos.';

  @override
  String get navCustomers => 'Clientes';

  @override
  String get navCarriers => 'Transportadoras';

  @override
  String get navProducts => 'Produtos';

  @override
  String get navProfile => 'Perfil';

  @override
  String get customerName => 'Nome do cliente';

  @override
  String get customerHintName => 'Ex: Academia Central';

  @override
  String get customerLegalName => 'Razão social';

  @override
  String get customerHintLegalName => 'Ex: Academia Central Ltda.';

  @override
  String get establishmentType => 'Tipo de estabelecimento';

  @override
  String get productPrice => 'Preço';

  @override
  String get productSaveFailed => 'Não foi possível salvar o produto.';

  @override
  String get barcodeAlreadyRegistered =>
      'Este código de barras já está cadastrado.';

  @override
  String get productNotFound => 'Produto não encontrado.';

  @override
  String get productsLoadFailed => 'Não foi possível carregar os produtos.';

  @override
  String get productHintPrice => 'Ex: 49,90';

  @override
  String get orderPending => 'Pendente';

  @override
  String get orderDelivered => 'Entregue';

  @override
  String get orderListTitle => 'Pedidos';

  @override
  String get orderListEmpty => 'Nenhum pedido foi encontrado';

  @override
  String get orderSummaryLoadError => 'Não foi possível carregar os pedidos.';

  @override
  String get tryAgain => 'Tentar novamente';

  @override
  String get orderSelectProducts => 'Selecionar produtos';

  @override
  String get orderSearchProducts => 'Buscar por nome ou EAN';

  @override
  String get orderProductsLoadError => 'Erro ao carregar produtos';

  @override
  String get orderNoProducts => 'Nenhum produto cadastrado';

  @override
  String orderPrice(String price) {
    return 'Preço: $price';
  }

  @override
  String get commonAdd => 'Adicionar';

  @override
  String orderAddProducts(String count) {
    return 'Adicionar ao pedido - $count produtos';
  }

  @override
  String get orderSelectCustomer => 'Selecionar cliente';

  @override
  String get orderSearchCustomer => 'Buscar por nome ou CNPJ';

  @override
  String get orderCustomersLoadError => 'Erro ao carregar clientes';

  @override
  String get customerSaveFailed => 'Não foi possível salvar o cliente.';

  @override
  String get customerNotFound => 'Cliente não encontrado.';

  @override
  String get cnpjAlreadyRegistered => 'Este CNPJ já está cadastrado.';

  @override
  String get customersLoadFailed => 'Não foi possível carregar os clientes.';

  @override
  String get locationNotObtained =>
      'Não foi possível obter a localização do endereço.';

  @override
  String get carrierSaveFailed => 'Não foi possível salvar a transportadora.';

  @override
  String get carrierNotFound => 'Transportadora não encontrada.';

  @override
  String get carriersLoadFailed =>
      'Não foi possível carregar as transportadoras.';

  @override
  String get orderNoCustomers => 'Nenhum cliente cadastrado';

  @override
  String get orderSelectCarrier => 'Selecionar transportadora';

  @override
  String get orderSearchCarrier => 'Buscar por nome ou CNPJ';

  @override
  String get orderCarriersLoadError => 'Erro ao carregar transportadoras';

  @override
  String get orderNoCarriers => 'Nenhuma transportadora cadastrada';

  @override
  String get orderSelectPayment => 'Selecionar forma de pagamento';

  @override
  String get paymentInFull => 'À vista';

  @override
  String get paymentInstallments => 'Parcelado';

  @override
  String get commonFinish => 'Concluir';

  @override
  String get orderTitleNew => 'Novo pedido';

  @override
  String get orderCustomer => 'Cliente';

  @override
  String get orderSelectCustomerUpper => 'Selecionar cliente';

  @override
  String get orderProducts => 'Produtos';

  @override
  String get orderAddProduct => 'Adicionar produto';

  @override
  String get orderAddProductUpper => 'Adicionar produto';

  @override
  String get orderNoProductsHint => 'Adicione os itens que o cliente solicitou';

  @override
  String get orderCarrier => 'Transportadora';

  @override
  String get orderSelectCarrierUpper => 'Selecionar transportadora';

  @override
  String get orderDeliveryAddress => 'Endereço de entrega';

  @override
  String get orderPaymentType => 'Forma de pagamento';

  @override
  String get orderSelectPaymentUpper => 'Selecionar forma de pagamento';

  @override
  String get orderInstallments => 'Parcelas';

  @override
  String get orderSummary => 'Resumo do pedido';

  @override
  String get orderDistanceNotCalculated => 'Distância não calculada';

  @override
  String get orderSubtotalProducts => 'Subtotal dos produtos';

  @override
  String get orderDiscounts => 'Descontos';

  @override
  String get orderDelivery => 'Entrega';

  @override
  String get orderDeliveryDate => 'Data de entrega';

  @override
  String get orderEstimatedDeliveryDate => 'Previsão de entrega';

  @override
  String get orderDeliveredOn => 'Entregue em';

  @override
  String get orderEstimatedOn => 'Previsão';

  @override
  String get orderSelectDeliveryDate => 'Selecione uma data';

  @override
  String get orderPaymentFee => 'Taxa do pagamento';

  @override
  String get orderPdfHeading => 'PEDIDO';

  @override
  String orderPdfIssuedAt(String date) {
    return 'EMITIDO EM: $date';
  }

  @override
  String get orderPdfFreight => 'Frete';

  @override
  String get orderPdfProduct => 'Produto';

  @override
  String get orderPdfQuantity => 'Qtd.';

  @override
  String get orderPdfUnitPrice => 'Preço un.';

  @override
  String get orderTotal => 'Total';

  @override
  String get orderPaymentNotesTitle => 'Observações do pagamento';

  @override
  String get orderNotesTitle => 'Observações';

  @override
  String get orderPaymentNotesLabel => 'Observações do pagamento';

  @override
  String get orderNotesLabel => 'Observações do pedido';

  @override
  String get orderNotesHint => 'Adicione uma observação';

  @override
  String get commonWarning => 'Aviso';

  @override
  String get commonFillRequired => 'Preencha todos os campos';

  @override
  String get commonError => 'Erro';

  @override
  String get orderSaveError => 'Não foi possível salvar o pedido.';

  @override
  String get invalidOrder => 'Revise os dados do pedido e tente novamente.';

  @override
  String get deliveryNotCalculated =>
      'Calcule o frete antes de salvar o pedido.';

  @override
  String get profileCoordinatesMissing =>
      'Configure a localização da loja no perfil antes de calcular o frete.';

  @override
  String get profileLoadFailed => 'Não foi possível carregar o perfil.';

  @override
  String get orderSaveFailed => 'Não foi possível salvar o pedido.';

  @override
  String get orderNotFound =>
      'O pedido não foi encontrado. Atualize a lista e tente novamente.';

  @override
  String get orderDeliverySaveFailed =>
      'Não foi possível marcar o pedido como entregue.';

  @override
  String get orderDeliveryOrderNotFound =>
      'O pedido não foi encontrado. Atualize a lista e tente novamente.';

  @override
  String get orderAlreadyDelivered =>
      'Este pedido já foi marcado como entregue.';

  @override
  String get orderCannotEditDelivered =>
      'Este pedido já foi entregue e não pode ser editado.';

  @override
  String get orderEdit => 'Editar pedido';

  @override
  String get orderSave => 'Salvar pedido';

  @override
  String get orderDelete => 'Excluir';

  @override
  String get profileStoreLocation => 'Localização da loja';

  @override
  String get profileSaveError => 'Não foi possível salvar o perfil.';

  @override
  String get storeLocation => 'Localização da loja';

  @override
  String get customerLocation => 'Localização do cliente';

  @override
  String deliveryDistance(String distance) {
    return 'Distância da entrega: $distance km';
  }

  @override
  String commonContact(String value) {
    return 'Contato: $value';
  }

  @override
  String get productDiscount => 'Desc.';

  @override
  String get productSubtotal => 'Subtotal';

  @override
  String paymentInstallmentUnit(String count, String value) {
    return '${count}x de $value';
  }

  @override
  String get navHome => 'Início';

  @override
  String get navOrders => 'Pedidos';

  @override
  String get navRecords => 'Cadastros';

  @override
  String get navStore => 'Minha loja';

  @override
  String orderNumber(String id) {
    return 'Pedido #$id';
  }

  @override
  String orderProductsCountSingular(String count) {
    return '$count produto';
  }

  @override
  String orderProductsCountPlural(String count) {
    return '$count produtos';
  }

  @override
  String get commonRequired => 'Campo obrigatório';

  @override
  String get cnpjDigitsInvalid => 'CNPJ deve possuir 14 dígitos';

  @override
  String get cnpjInvalid => 'CNPJ inválido';

  @override
  String get phoneRequired => 'Telefone é obrigatório';

  @override
  String get phoneInvalid => 'Telefone inválido';

  @override
  String get emailRequired => 'E-mail é obrigatório';

  @override
  String get emailInvalid => 'E-mail inválido';

  @override
  String get cepRequired => 'CEP é obrigatório';

  @override
  String get cepInvalid => 'CEP inválido';

  @override
  String get moneyMustBePositive => 'Informe um valor maior que zero';

  @override
  String get carrierMinimumShort => 'mín.';

  @override
  String orderDeliveryCalculation(
    String distance,
    String rate,
    String minimum,
  ) {
    return '$distance km × $rate/km · mínimo $minimum';
  }

  @override
  String productEAN(String value) {
    return 'EAN: $value';
  }

  @override
  String get imageSourceTakePhoto => 'Tirar foto';

  @override
  String get imageSourceChooseGallery => 'Escolher da galeria';

  @override
  String get removeImage => 'Remover imagem';
}

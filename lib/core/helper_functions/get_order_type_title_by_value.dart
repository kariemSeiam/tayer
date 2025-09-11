String getOrderTypeTitleByValue(String? value) {
  switch (value) {
    case "Supermarket":
      return "سوبر ماركت";
    case "Butchery":
      return "جزارة";
    case "SpiceShop":
      return "عطارة";
    case "Bakery":
      return "مخبز";
    case "Pharmacy":
      return "صيدلية";
    case "ClothingStore":
      return "محل ملابس";
    case "HouseholdProducts":
      return "منتجات منزلية";
    case "Electronics":
      return "أدوات كهربائية";
    case "Others":
      return "اخري";
    default:
      return "غير معروف";
  }
}

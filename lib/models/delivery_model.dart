class DeliveryModel {
  String? sId;
  String? userId;
  String? pickupId;
  String? dropId;
  String? storeId;
  String? driverId;
  String? assignedTo;
  String? deliveryStatus;
  String? formStatus;
  double? lat;
  double? lng;
  String? assignStatus;
  String? createdAt;
  String? updatedAt;
  int? iV;
  PickupData? pickup;
  DropoffData? dropof;

  DeliveryModel(
      {this.sId,
        this.userId,
        this.pickupId,
        this.dropId,
        this.storeId,
        this.driverId,
        this.assignedTo,
        this.deliveryStatus,
        this.formStatus,
        this.lat,
        this.lng,
        this.assignStatus,
        this.createdAt,
        this.updatedAt,
        this.iV,
        this.pickup,
        this.dropof});

  DeliveryModel.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    userId = json['user_id'];
    pickupId = json['pickup_id'];
    dropId = json['drop_id'];
    storeId = json['store_id'];
    driverId = json['driver_id'];
    assignedTo = json['assigned_to'];
    deliveryStatus = json['delivery_status'];
    formStatus = json['form_status'];
    lat = double.tryParse(json['lat'].toString());
    lng = double.tryParse(json['lng'].toString());
    assignStatus = json['assign_status'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
    pickup = json['pickup'] != null ? new PickupData.fromJson(json['pickup']) : null;
    dropof = json['dropof'] != null ? new DropoffData.fromJson(json['dropof']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['user_id'] = this.userId;
    data['pickup_id'] = this.pickupId;
    data['drop_id'] = this.dropId;
    data['store_id'] = this.storeId;
    data['driver_id'] = this.driverId;
    data['assigned_to'] = this.assignedTo;
    data['delivery_status'] = this.deliveryStatus;
    data['form_status'] = this.formStatus;
    data['lat'] = this.lat;
    data['lng'] = this.lng;
    data['assign_status'] = this.assignStatus;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;
    if (this.pickup != null) {
      data['pickup'] = this.pickup!.toJson();
    }
    if (this.dropof != null) {
      data['dropof'] = this.dropof!.toJson();
    }
    return data;
  }
}

class PickupData {
  String? sId;
  String? userId;
  String? parcelId;
  String? firstName;
  String? lastName;
  String? organisation;
  String? phone;
  String? altPhone;
  String? email;
  String? website;
  String? country;
  String? place;
  String? state;
  String? postalCode;
  String? address1;
  String? address2;
  String? addressType;
  String? specialInstructions;
  String? pickupInstructions;
  String? pickupTime;
  String? pickupDate;
  double? lat;
  double? lng;
  String? createdAt;
  String? updatedAt;
  int? iV;

  PickupData(
      {this.sId,
        this.userId,
        this.parcelId,
        this.firstName,
        this.lastName,
        this.organisation,
        this.phone,
        this.altPhone,
        this.email,
        this.website,
        this.country,
        this.place,
        this.state,
        this.postalCode,
        this.address1,
        this.address2,
        this.addressType,
        this.specialInstructions,
        this.pickupInstructions,
        this.pickupTime,
        this.pickupDate,
        this.lat,
        this.lng,
        this.createdAt,
        this.updatedAt,
        this.iV});

  PickupData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    userId = json['user_id'];
    parcelId = json['parcel_id'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    organisation = json['organisation'];
    phone = json['phone'];
    altPhone = json['alt_phone'];
    email = json['email'];
    website = json['website'];
    country = json['country'];
    place = json['place'];
    state = json['state'];
    postalCode = json['postal_code'];
    address1 = json['address1'];
    address2 = json['address2'];
    addressType = json['address_type'];
    specialInstructions = json['special_instructions'];
    pickupInstructions = json['pickup_instructions'];
    pickupTime = json['pickup_time'];
    pickupDate = json['pickup_date'];
    lat = json['lat'] != null ? (json['lat'] as num).toDouble() : null;
    lng = json['lng'] != null ? (json['lng'] as num).toDouble() : null;
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['user_id'] = this.userId;
    data['parcel_id'] = this.parcelId;
    data['first_name'] = this.firstName;
    data['last_name'] = this.lastName;
    data['organisation'] = this.organisation;
    data['phone'] = this.phone;
    data['alt_phone'] = this.altPhone;
    data['email'] = this.email;
    data['website'] = this.website;
    data['country'] = this.country;
    data['place'] = this.place;
    data['state'] = this.state;
    data['postal_code'] = this.postalCode;
    data['address1'] = this.address1;
    data['address2'] = this.address2;
    data['address_type'] = this.addressType;
    data['special_instructions'] = this.specialInstructions;
    data['pickup_instructions'] = this.pickupInstructions;
    data['pickup_time'] = this.pickupTime;
    data['pickup_date'] = this.pickupDate;
    data['lat'] = this.lat;
    data['lng'] = this.lng;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;
    return data;
  }
}

class DropoffData {
  String? sId;
  String? userId;
  String? parcelId;
  String? firstName;
  String? lastName;
  String? organisation;
  String? phone;
  String? altPhone;
  String? email;
  String? website;
  String? country;
  String? place;
  String? state;
  String? postalCode;
  String? address1;
  String? address2;
  String? addressType;
  String? specialInstructions;
  String? dropInstructions;
  int? urgent;
  String? valueItem;
  double? lat;
  double? lng;
  String? createdAt;
  String? updatedAt;
  int? iV;

  DropoffData(
      {this.sId,
        this.userId,
        this.parcelId,
        this.firstName,
        this.lastName,
        this.organisation,
        this.phone,
        this.altPhone,
        this.email,
        this.website,
        this.country,
        this.place,
        this.state,
        this.postalCode,
        this.address1,
        this.address2,
        this.addressType,
        this.specialInstructions,
        this.dropInstructions,
        this.urgent,
        this.valueItem,
        this.lat,
        this.lng,
        this.createdAt,
        this.updatedAt,
        this.iV});

  DropoffData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    userId = json['user_id'];
    parcelId = json['parcel_id'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    organisation = json['organisation'];
    phone = json['phone'];
    altPhone = json['alt_phone'];
    email = json['email'];
    website = json['website'];
    country = json['country'];
    place = json['place'];
    state = json['state'];
    postalCode = json['postal_code'];
    address1 = json['address1'];
    address2 = json['address2'];
    addressType = json['address_type'];
    specialInstructions = json['special_instructions'];
    dropInstructions = json['drop_instructions'];
    urgent = json['urgent'];
    valueItem = json['value_item'];
    lat = json['lat'] != null ? (json['lat'] as num).toDouble() : null;
    lng = json['lng'] != null ? (json['lng'] as num).toDouble() : null;
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['user_id'] = this.userId;
    data['parcel_id'] = this.parcelId;
    data['first_name'] = this.firstName;
    data['last_name'] = this.lastName;
    data['organisation'] = this.organisation;
    data['phone'] = this.phone;
    data['alt_phone'] = this.altPhone;
    data['email'] = this.email;
    data['website'] = this.website;
    data['country'] = this.country;
    data['place'] = this.place;
    data['state'] = this.state;
    data['postal_code'] = this.postalCode;
    data['address1'] = this.address1;
    data['address2'] = this.address2;
    data['address_type'] = this.addressType;
    data['special_instructions'] = this.specialInstructions;
    data['drop_instructions'] = this.dropInstructions;
    data['urgent'] = this.urgent;
    data['value_item'] = this.valueItem;
    data['lat'] = this.lat;
    data['lng'] = this.lng;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;
    return data;
  }
}


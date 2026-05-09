# 🏗️ Application Payment System – UML Design

This repository contains the UML class diagram design for a flexible Application Payment System.

⚠️ Note:
This repository currently contains **design documentation only (no implementation code)**.
The purpose is to demonstrate understanding of:
- Object-Oriented Design
- Abstract Factory Pattern
- Strategy Pattern
- UML Class Diagrams

---

# 📌 System Overview

The system supports:

- Multiple application types:
    - E-Commerce
    - Gaming

- Multiple payment methods:
    - Credit Card
    - UPI
    - Wallet

The design ensures:
- Loose coupling
- Runtime flexibility
- Scalability
- Clean architecture

---

# 🧠 Design Patterns Used

## 1️⃣ Abstract Factory Pattern

Used to create different types of applications without exposing object creation logic.

Factory Interface:
- `ApplicationFactory`

Concrete Factories:
- `ECommerceFactory`
- `GamingFactory`

Purpose:
> To create application objects dynamically.

---

## 2️⃣ Strategy Pattern

Used to dynamically change payment method behavior at runtime.

Strategy Interface:
- `PaymentMethod`

Concrete Strategies:
- `CreditCard`
- `UPI`
- `Wallet`

Purpose:
> To allow runtime switching of payment algorithms.

---

# 📊 UML Class Diagram

[![UML Diagram](https://mermaid.ink/img/pako:eNqlVWFrozAY_ivhhUHHOdFaq5VeYXS34z4MxsY4GH7J9K0KmkgS4bpe__ul6tp5c7Xb8sGY5Hme983zJrqBiMcIAUQ5lfIqo4mgRchCdnZGvve2eunySSpBI0Wu9YOL9VF8yGpxclmWeRZRlXHW0sgmZES3-TxjCsWKRrhYNFPfIoFU4SvO6Py1whUvaKaltwf9H0teFCgi_E_9E1I_aZGx5Cs6PZud_zXNN0m-j-zkcEJJDjLkJZOPFaVhHatJSlmc4y1dF8jUqO1vUKU8NkjMq6ccz_tLsvfwwxKNDZ_hv91atwLvIpqQw5a30cm9vgsKk9NuQSflY2aXgkcopcaP-nxZCowztaRiLzLEeLj9dSr0N81zVMPo7mZq8w559S7rJHrnm4jDnt9hXtdLplkpBwzvuVkXF4ueIx-Q5mrLviOxo3QTDkglUYIBichiCJSo0AB9pDRcD6F2LQSVYoEhBPo1xhWtchWCtk3TSsoeOS9emIJXSQrBiuZSj6oy1pm0X-I9BFmMYskrpiBwawUINvAHAtsxJ47lTzzHcyczzx8bsNazvulMnfF4ajkz3_U8Z7o14LmOaZm-7ViWPbbdievN7KljwK5iXNy0f4Jdt_0H5fQLtQ?type=png)](https://mermaid.live/edit#pako:eNqlVWFrozAY_ivhhUHHOdFaq5VeYXS34z4MxsY4GH7J9K0KmkgS4bpe__ul6tp5c7Xb8sGY5Hme983zJrqBiMcIAUQ5lfIqo4mgRchCdnZGvve2eunySSpBI0Wu9YOL9VF8yGpxclmWeRZRlXHW0sgmZES3-TxjCsWKRrhYNFPfIoFU4SvO6Py1whUvaKaltwf9H0teFCgi_E_9E1I_aZGx5Cs6PZud_zXNN0m-j-zkcEJJDjLkJZOPFaVhHatJSlmc4y1dF8jUqO1vUKU8NkjMq6ccz_tLsvfwwxKNDZ_hv91atwLvIpqQw5a30cm9vgsKk9NuQSflY2aXgkcopcaP-nxZCowztaRiLzLEeLj9dSr0N81zVMPo7mZq8w559S7rJHrnm4jDnt9hXtdLplkpBwzvuVkXF4ueIx-Q5mrLviOxo3QTDkglUYIBichiCJSo0AB9pDRcD6F2LQSVYoEhBPo1xhWtchWCtk3TSsoeOS9emIJXSQrBiuZSj6oy1pm0X-I9BFmMYskrpiBwawUINvAHAtsxJ47lTzzHcyczzx8bsNazvulMnfF4ajkz3_U8Z7o14LmOaZm-7ViWPbbdievN7KljwK5iXNy0f4Jdt_0H5fQLtQ)
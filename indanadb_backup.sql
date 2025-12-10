--
-- PostgreSQL database dump
--

\restrict IcYcUfrNzMspFWmpTy2I2NAUqjwE2QUDmVAQsxo4R8oQtxZcFrWYUPLFeOcm8WA

-- Dumped from database version 16.11 (Ubuntu 16.11-0ubuntu0.24.04.1)
-- Dumped by pg_dump version 16.11 (Ubuntu 16.11-0ubuntu0.24.04.1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: CreditNoteStatus; Type: TYPE; Schema: public; Owner: indana
--

CREATE TYPE public."CreditNoteStatus" AS ENUM (
    'DRAFT',
    'POSTED',
    'VOID'
);


ALTER TYPE public."CreditNoteStatus" OWNER TO indana;

--
-- Name: DeliveryItemStatus; Type: TYPE; Schema: public; Owner: indana
--

CREATE TYPE public."DeliveryItemStatus" AS ENUM (
    'PENDING',
    'DELIVERED',
    'PARTIALLY_RETURNED',
    'RETURNED',
    'CANCELLED'
);


ALTER TYPE public."DeliveryItemStatus" OWNER TO indana;

--
-- Name: DeliveryStatus; Type: TYPE; Schema: public; Owner: indana
--

CREATE TYPE public."DeliveryStatus" AS ENUM (
    'PENDING',
    'IN_TRANSIT',
    'DELIVERED',
    'RETURNED',
    'CANCELLED',
    'PARTIALLY_RETURNED'
);


ALTER TYPE public."DeliveryStatus" OWNER TO indana;

--
-- Name: DiscountType; Type: TYPE; Schema: public; Owner: indana
--

CREATE TYPE public."DiscountType" AS ENUM (
    'PER_CRATE',
    'OVERALL'
);


ALTER TYPE public."DiscountType" OWNER TO indana;

--
-- Name: DiscountUnit; Type: TYPE; Schema: public; Owner: indana
--

CREATE TYPE public."DiscountUnit" AS ENUM (
    'AMOUNT',
    'PERCENTAGE'
);


ALTER TYPE public."DiscountUnit" OWNER TO indana;

--
-- Name: DiscountValueType; Type: TYPE; Schema: public; Owner: indana
--

CREATE TYPE public."DiscountValueType" AS ENUM (
    'AMOUNT',
    'PERCENTAGE'
);


ALTER TYPE public."DiscountValueType" OWNER TO indana;

--
-- Name: InvoiceStatus; Type: TYPE; Schema: public; Owner: indana
--

CREATE TYPE public."InvoiceStatus" AS ENUM (
    'DRAFT',
    'SENT',
    'DELIVERED',
    'PAID',
    'OVERDUE',
    'CANCELLED',
    'COMPLETED',
    'RETURNED'
);


ALTER TYPE public."InvoiceStatus" OWNER TO indana;

--
-- Name: InvoiceType; Type: TYPE; Schema: public; Owner: indana
--

CREATE TYPE public."InvoiceType" AS ENUM (
    'PRODUCT'
);


ALTER TYPE public."InvoiceType" OWNER TO indana;

--
-- Name: ManagementStockStatus; Type: TYPE; Schema: public; Owner: indana
--

CREATE TYPE public."ManagementStockStatus" AS ENUM (
    'IN',
    'OUT',
    'OPNAME_ADJUSTMENT'
);


ALTER TYPE public."ManagementStockStatus" OWNER TO indana;

--
-- Name: OpnameStatus; Type: TYPE; Schema: public; Owner: indana
--

CREATE TYPE public."OpnameStatus" AS ENUM (
    'IN_PROGRESS',
    'COMPLETED',
    'RECONCILED'
);


ALTER TYPE public."OpnameStatus" OWNER TO indana;

--
-- Name: OrderStatus; Type: TYPE; Schema: public; Owner: indana
--

CREATE TYPE public."OrderStatus" AS ENUM (
    'NEW',
    'PROCESSING',
    'COMPLETED',
    'CANCELLED',
    'PENDING_CONFIRMATION',
    'IN_PROCESS',
    'CANCELED'
);


ALTER TYPE public."OrderStatus" OWNER TO indana;

--
-- Name: PaidStatus; Type: TYPE; Schema: public; Owner: indana
--

CREATE TYPE public."PaidStatus" AS ENUM (
    'PENDING',
    'CLEARED',
    'CANCELED'
);


ALTER TYPE public."PaidStatus" OWNER TO indana;

--
-- Name: PaymentMethod; Type: TYPE; Schema: public; Owner: indana
--

CREATE TYPE public."PaymentMethod" AS ENUM (
    'CASH',
    'TRANSFER_BANK',
    'CHECK'
);


ALTER TYPE public."PaymentMethod" OWNER TO indana;

--
-- Name: PaymentStatus; Type: TYPE; Schema: public; Owner: indana
--

CREATE TYPE public."PaymentStatus" AS ENUM (
    'UNPAID',
    'PAID'
);


ALTER TYPE public."PaymentStatus" OWNER TO indana;

--
-- Name: PaymentType; Type: TYPE; Schema: public; Owner: indana
--

CREATE TYPE public."PaymentType" AS ENUM (
    'IMMEDIATE',
    'DEFERRED'
);


ALTER TYPE public."PaymentType" OWNER TO indana;

--
-- Name: PreparationStatus; Type: TYPE; Schema: public; Owner: indana
--

CREATE TYPE public."PreparationStatus" AS ENUM (
    'WAITING_PREPARATION',
    'PREPARING',
    'CANCELLED_PREPARATION',
    'READY_FOR_DELIVERY'
);


ALTER TYPE public."PreparationStatus" OWNER TO indana;

--
-- Name: ProductionStatus; Type: TYPE; Schema: public; Owner: indana
--

CREATE TYPE public."ProductionStatus" AS ENUM (
    'IN_PROGRESS',
    'COMPLETED',
    'CANCELLED'
);


ALTER TYPE public."ProductionStatus" OWNER TO indana;

--
-- Name: PurchaseOrderStatus; Type: TYPE; Schema: public; Owner: indana
--

CREATE TYPE public."PurchaseOrderStatus" AS ENUM (
    'PENDING',
    'PROCESSING',
    'READY_FOR_DELIVERY',
    'COMPLETED',
    'CANCELLED'
);


ALTER TYPE public."PurchaseOrderStatus" OWNER TO indana;

--
-- Name: ReturnStatus; Type: TYPE; Schema: public; Owner: indana
--

CREATE TYPE public."ReturnStatus" AS ENUM (
    'REQUESTED',
    'APPROVED',
    'REJECTED',
    'COMPLETED'
);


ALTER TYPE public."ReturnStatus" OWNER TO indana;

--
-- Name: StockConfirmationStatus; Type: TYPE; Schema: public; Owner: indana
--

CREATE TYPE public."StockConfirmationStatus" AS ENUM (
    'WAITING_CONFIRMATION',
    'STOCK_AVAILABLE',
    'INSUFFICIENT_STOCK',
    'CONFIRMED',
    'REJECTED'
);


ALTER TYPE public."StockConfirmationStatus" OWNER TO indana;

--
-- Name: StockMovementType; Type: TYPE; Schema: public; Owner: indana
--

CREATE TYPE public."StockMovementType" AS ENUM (
    'PRODUCTION_IN',
    'SALES_OUT',
    'RETURN_IN',
    'ADJUSTMENT_IN',
    'ADJUSTMENT_OUT',
    'OPNAME_ADJUSTMENT',
    'SWAP_OUT',
    'SWAP_IN'
);


ALTER TYPE public."StockMovementType" OWNER TO indana;

--
-- Name: SwapStatus; Type: TYPE; Schema: public; Owner: indana
--

CREATE TYPE public."SwapStatus" AS ENUM (
    'PENDING',
    'COMPLETED',
    'CANCELED'
);


ALTER TYPE public."SwapStatus" OWNER TO indana;

--
-- Name: TargetType; Type: TYPE; Schema: public; Owner: indana
--

CREATE TYPE public."TargetType" AS ENUM (
    'MONTHLY',
    'QUARTERLY',
    'YEARLY'
);


ALTER TYPE public."TargetType" OWNER TO indana;

--
-- Name: TransactionType; Type: TYPE; Schema: public; Owner: indana
--

CREATE TYPE public."TransactionType" AS ENUM (
    'INCOME',
    'EXPENSE'
);


ALTER TYPE public."TransactionType" OWNER TO indana;

--
-- Name: UserRole; Type: TYPE; Schema: public; Owner: indana
--

CREATE TYPE public."UserRole" AS ENUM (
    'OWNER',
    'ADMIN',
    'SALES',
    'WAREHOUSE',
    'HELPER',
    'KEUANGAN'
);


ALTER TYPE public."UserRole" OWNER TO indana;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: _prisma_migrations; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public._prisma_migrations (
    id character varying(36) NOT NULL,
    checksum character varying(64) NOT NULL,
    finished_at timestamp with time zone,
    migration_name character varying(255) NOT NULL,
    logs text,
    rolled_back_at timestamp with time zone,
    started_at timestamp with time zone DEFAULT now() NOT NULL,
    applied_steps_count integer DEFAULT 0 NOT NULL
);


ALTER TABLE public._prisma_migrations OWNER TO indana;

--
-- Name: categories; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.categories (
    id text NOT NULL,
    name text NOT NULL,
    description text,
    "isActive" boolean DEFAULT true NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    code text NOT NULL
);


ALTER TABLE public.categories OWNER TO indana;

--
-- Name: company_profiles; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.company_profiles (
    id text NOT NULL,
    name text NOT NULL,
    address text NOT NULL,
    city text NOT NULL,
    phone text,
    owner text NOT NULL,
    "bankAccountNumber" text NOT NULL,
    "bankAccountNumber2" text,
    "accountType1" text DEFAULT 'BCA'::text NOT NULL,
    "accountType2" text,
    "accountHolderName1" text,
    "accountHolderName2" text,
    "isActive" boolean DEFAULT true NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    code text NOT NULL
);


ALTER TABLE public.company_profiles OWNER TO indana;

--
-- Name: company_targets; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.company_targets (
    id text NOT NULL,
    "targetType" public."TargetType" DEFAULT 'MONTHLY'::public."TargetType" NOT NULL,
    "targetPeriod" text NOT NULL,
    "targetAmount" double precision NOT NULL,
    "achievedAmount" double precision DEFAULT 0 NOT NULL,
    "isActive" boolean DEFAULT true NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public.company_targets OWNER TO indana;

--
-- Name: credit_note_lines; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.credit_note_lines (
    id text NOT NULL,
    "creditNoteId" text NOT NULL,
    "invoiceLineId" text NOT NULL,
    "productId" text,
    qty double precision NOT NULL,
    "unitPrice" double precision NOT NULL,
    discount double precision DEFAULT 0 NOT NULL,
    "taxRate" double precision DEFAULT 0 NOT NULL,
    "lineTotal" double precision NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public.credit_note_lines OWNER TO indana;

--
-- Name: credit_notes; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.credit_notes (
    id text NOT NULL,
    "creditNoteNo" text NOT NULL,
    "creditNoteDate" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "customerId" text NOT NULL,
    "invoiceId" text NOT NULL,
    subtotal double precision DEFAULT 0 NOT NULL,
    "taxAmount" double precision DEFAULT 0 NOT NULL,
    total double precision DEFAULT 0 NOT NULL,
    status public."CreditNoteStatus" DEFAULT 'DRAFT'::public."CreditNoteStatus" NOT NULL,
    currency text DEFAULT 'IDR'::text NOT NULL,
    notes text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public.credit_notes OWNER TO indana;

--
-- Name: customer_visits; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.customer_visits (
    id text NOT NULL,
    "visitDate" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    latitude double precision NOT NULL,
    longitude double precision NOT NULL,
    notes text,
    "photoUrl" text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "customerId" text NOT NULL,
    "salesId" text NOT NULL
);


ALTER TABLE public.customer_visits OWNER TO indana;

--
-- Name: customers; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.customers (
    id text NOT NULL,
    name text NOT NULL,
    email text,
    phone text,
    address text NOT NULL,
    city text NOT NULL,
    latitude double precision,
    longitude double precision,
    "creditLimit" double precision DEFAULT 0 NOT NULL,
    "isActive" boolean DEFAULT true NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    code text NOT NULL
);


ALTER TABLE public.customers OWNER TO indana;

--
-- Name: deliveries; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.deliveries (
    id text NOT NULL,
    code text NOT NULL,
    "invoiceId" text NOT NULL,
    "helperId" text NOT NULL,
    "deliveryDate" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    status public."DeliveryStatus" DEFAULT 'PENDING'::public."DeliveryStatus" NOT NULL,
    "completedAt" timestamp(3) without time zone,
    notes text,
    "returnReason" text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "swapId" text
);


ALTER TABLE public.deliveries OWNER TO indana;

--
-- Name: delivery_items; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.delivery_items (
    id text NOT NULL,
    "deliveryId" text NOT NULL,
    "invoiceItemId" text,
    "quantityToDeliver" double precision NOT NULL,
    "quantityDelivered" double precision DEFAULT 0 NOT NULL,
    "quantityReturned" double precision DEFAULT 0 NOT NULL,
    status public."DeliveryItemStatus" DEFAULT 'PENDING'::public."DeliveryItemStatus" NOT NULL,
    notes text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public.delivery_items OWNER TO indana;

--
-- Name: delivery_notes; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.delivery_notes (
    id text NOT NULL,
    code text NOT NULL,
    "deliveryDate" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "driverName" text NOT NULL,
    "vehicleNumber" text NOT NULL,
    notes text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "customerId" text NOT NULL,
    "warehouseUserId" text NOT NULL,
    "deliveryAddress" text,
    "deliveryCity" text,
    "deliveryPostalCode" text,
    "invoiceId" text NOT NULL
);


ALTER TABLE public.delivery_notes OWNER TO indana;

--
-- Name: expense_items; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.expense_items (
    id text NOT NULL,
    description text NOT NULL,
    quantity double precision NOT NULL,
    price double precision NOT NULL,
    discount double precision DEFAULT 0 NOT NULL,
    "discountType" public."DiscountValueType" DEFAULT 'AMOUNT'::public."DiscountValueType" NOT NULL,
    "totalPrice" double precision NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "expenseId" text NOT NULL
);


ALTER TABLE public.expense_items OWNER TO indana;

--
-- Name: expenses; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.expenses (
    id text NOT NULL,
    code text NOT NULL,
    "expenseDate" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "dueDate" timestamp(3) without time zone,
    status public."InvoiceStatus" DEFAULT 'DRAFT'::public."InvoiceStatus" NOT NULL,
    subtotal double precision DEFAULT 0 NOT NULL,
    tax double precision DEFAULT 0 NOT NULL,
    "taxPercentage" double precision DEFAULT 0 NOT NULL,
    discount double precision DEFAULT 0 NOT NULL,
    "discountType" public."DiscountValueType" DEFAULT 'AMOUNT'::public."DiscountValueType" NOT NULL,
    "shippingCost" double precision DEFAULT 0 NOT NULL,
    "totalAmount" double precision DEFAULT 0 NOT NULL,
    notes text,
    "createdBy" text,
    "updatedBy" text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public.expenses OWNER TO indana;

--
-- Name: field_visits; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.field_visits (
    id text NOT NULL,
    "customerId" text,
    "storeId" text,
    "storeName" text,
    "storeAddress" text,
    "visitDate" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "checkInTime" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "checkOutTime" timestamp(3) without time zone,
    latitude double precision NOT NULL,
    longitude double precision NOT NULL,
    photos text[] DEFAULT ARRAY[]::text[],
    notes text,
    "visitPurpose" text NOT NULL,
    result text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "salesId" text NOT NULL
);


ALTER TABLE public.field_visits OWNER TO indana;

--
-- Name: invoice_items; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.invoice_items (
    id text NOT NULL,
    quantity double precision NOT NULL,
    price double precision NOT NULL,
    "totalPrice" double precision NOT NULL,
    "finalPrice" double precision DEFAULT 0 NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "invoiceId" text NOT NULL,
    "productId" text NOT NULL,
    discount double precision DEFAULT 0 NOT NULL,
    "discountType" public."DiscountValueType" DEFAULT 'AMOUNT'::public."DiscountValueType" NOT NULL
);


ALTER TABLE public.invoice_items OWNER TO indana;

--
-- Name: invoices; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.invoices (
    id text NOT NULL,
    code text NOT NULL,
    "invoiceDate" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "dueDate" timestamp(3) without time zone,
    status public."InvoiceStatus" DEFAULT 'DRAFT'::public."InvoiceStatus" NOT NULL,
    subtotal double precision DEFAULT 0 NOT NULL,
    tax double precision DEFAULT 0 NOT NULL,
    "totalAmount" double precision DEFAULT 0 NOT NULL,
    "paidAmount" double precision DEFAULT 0 NOT NULL,
    "remainingAmount" double precision DEFAULT 0 NOT NULL,
    notes text,
    "customerId" text,
    discount double precision DEFAULT 0 NOT NULL,
    "discountType" public."DiscountValueType" DEFAULT 'AMOUNT'::public."DiscountValueType" NOT NULL,
    "actualDiscount" double precision DEFAULT 0 NOT NULL,
    "paymentStatus" public."PaymentStatus" DEFAULT 'UNPAID'::public."PaymentStatus" NOT NULL,
    "updatedBy" text,
    "purchaseOrderId" text,
    "shippingCost" double precision DEFAULT 0 NOT NULL,
    "taxPercentage" double precision DEFAULT 0 NOT NULL,
    type public."InvoiceType" DEFAULT 'PRODUCT'::public."InvoiceType" NOT NULL,
    "statusPreparation" public."PreparationStatus" DEFAULT 'WAITING_PREPARATION'::public."PreparationStatus" NOT NULL,
    "useDeliveryNote" boolean DEFAULT false NOT NULL,
    "allowRedelivery" boolean DEFAULT false NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "createdBy" text,
    "cancelReason" text,
    "canceledAt" timestamp(3) without time zone,
    "canceledBy" text,
    "isCanceled" boolean DEFAULT false NOT NULL,
    "taxAmount" double precision DEFAULT 0 NOT NULL
);


ALTER TABLE public.invoices OWNER TO indana;

--
-- Name: management_stock_items; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.management_stock_items (
    id text NOT NULL,
    quantity double precision NOT NULL,
    "managementStockId" text NOT NULL,
    "productId" text NOT NULL,
    "stockOpnamesId" text,
    notes text
);


ALTER TABLE public.management_stock_items OWNER TO indana;

--
-- Name: management_stocks; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.management_stocks (
    id text NOT NULL,
    "managementDate" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    notes text,
    "producedById" text NOT NULL,
    status public."ManagementStockStatus" DEFAULT 'IN'::public."ManagementStockStatus" NOT NULL,
    "stockOpnameId" text,
    code text NOT NULL
);


ALTER TABLE public.management_stocks OWNER TO indana;

--
-- Name: notifications; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.notifications (
    id text NOT NULL,
    title text NOT NULL,
    message text NOT NULL,
    type text NOT NULL,
    "isGlobal" boolean DEFAULT false NOT NULL,
    "isRead" boolean DEFAULT false NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public.notifications OWNER TO indana;

--
-- Name: order_items; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.order_items (
    id text NOT NULL,
    quantity double precision NOT NULL,
    price double precision NOT NULL,
    "totalPrice" double precision NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "orderId" text NOT NULL,
    "productId" text NOT NULL,
    discount double precision DEFAULT 0 NOT NULL,
    "discountType" public."DiscountUnit" DEFAULT 'AMOUNT'::public."DiscountUnit"
);


ALTER TABLE public.order_items OWNER TO indana;

--
-- Name: orders; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.orders (
    id text NOT NULL,
    "orderNumber" text NOT NULL,
    "orderDate" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "deliveryDate" timestamp(3) without time zone,
    status public."OrderStatus" DEFAULT 'NEW'::public."OrderStatus" NOT NULL,
    "totalAmount" double precision DEFAULT 0 NOT NULL,
    notes text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "customerId" text NOT NULL,
    "salesId" text NOT NULL,
    "adminNotes" text,
    "canceledAt" timestamp(3) without time zone,
    "completedAt" timestamp(3) without time zone,
    "confirmedAt" timestamp(3) without time zone,
    "confirmedBy" text,
    "requiresConfirmation" boolean DEFAULT false NOT NULL,
    "deliveryAddress" text NOT NULL,
    "deliveryCity" text,
    "deliveryNotesOrder" text,
    "deliveryPostalCode" text,
    discount double precision DEFAULT 0 NOT NULL,
    "shippingCost" double precision DEFAULT 0 NOT NULL,
    "dueDate" timestamp(3) without time zone NOT NULL,
    "discountType" public."DiscountType" DEFAULT 'OVERALL'::public."DiscountType",
    "paymentDeadline" timestamp(3) without time zone,
    "paymentType" public."PaymentType" DEFAULT 'IMMEDIATE'::public."PaymentType" NOT NULL,
    "discountUnit" public."DiscountUnit" DEFAULT 'AMOUNT'::public."DiscountUnit" NOT NULL,
    "totalDiscount" double precision DEFAULT 0 NOT NULL,
    subtotal double precision DEFAULT 0 NOT NULL
);


ALTER TABLE public.orders OWNER TO indana;

--
-- Name: payments; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.payments (
    "paymentDate" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    amount double precision NOT NULL,
    notes text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "invoiceId" text NOT NULL,
    id text NOT NULL,
    method public."PaymentMethod" NOT NULL,
    reference text,
    "paymentCode" text NOT NULL,
    "proofUrl" text,
    status public."PaidStatus" DEFAULT 'PENDING'::public."PaidStatus" NOT NULL,
    "userId" text NOT NULL,
    "namaBankPenerbit" text,
    "namaPenerima" text,
    "namaPengirim" text,
    "nomorCek" text,
    "rekeningPenerima" text,
    "rekeningPengirim" text,
    "tanggalCek" timestamp(3) without time zone,
    "tanggalJatuhTempo" timestamp(3) without time zone
);


ALTER TABLE public.payments OWNER TO indana;

--
-- Name: production_log_items; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.production_log_items (
    id text NOT NULL,
    quantity double precision NOT NULL,
    "productionLogId" text NOT NULL,
    "productId" text NOT NULL,
    notes text
);


ALTER TABLE public.production_log_items OWNER TO indana;

--
-- Name: production_logs; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.production_logs (
    id text NOT NULL,
    "productionDate" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    status public."ProductionStatus" DEFAULT 'COMPLETED'::public."ProductionStatus" NOT NULL,
    notes text,
    "producedById" text NOT NULL,
    code text NOT NULL
);


ALTER TABLE public.production_logs OWNER TO indana;

--
-- Name: products; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.products (
    id text NOT NULL,
    name text NOT NULL,
    description text,
    unit text NOT NULL,
    price double precision NOT NULL,
    cost double precision NOT NULL,
    "minStock" integer DEFAULT 0 NOT NULL,
    "currentStock" integer DEFAULT 0 NOT NULL,
    "bottlesPerCrate" integer DEFAULT 24 NOT NULL,
    "isActive" boolean DEFAULT true NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "categoryId" text NOT NULL,
    code text NOT NULL,
    "sellingPrice" double precision,
    "taxId" text,
    "salaryPerBottle" double precision DEFAULT 0 NOT NULL
);


ALTER TABLE public.products OWNER TO indana;

--
-- Name: purchase_order_items; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.purchase_order_items (
    id text NOT NULL,
    quantity double precision NOT NULL,
    "purchaseOrderId" text NOT NULL,
    "productId" text NOT NULL,
    price double precision DEFAULT 0 NOT NULL,
    "totalPrice" double precision DEFAULT 0 NOT NULL,
    discount double precision DEFAULT 0 NOT NULL,
    "discountType" public."DiscountValueType" DEFAULT 'AMOUNT'::public."DiscountValueType" NOT NULL
);


ALTER TABLE public.purchase_order_items OWNER TO indana;

--
-- Name: purchase_orders; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.purchase_orders (
    id text NOT NULL,
    "poDate" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    status public."PurchaseOrderStatus" DEFAULT 'PENDING'::public."PurchaseOrderStatus" NOT NULL,
    notes text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "creatorId" text NOT NULL,
    dateline timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    code text NOT NULL,
    "totalAmount" double precision DEFAULT 0 NOT NULL,
    "dateStockConfirmation" timestamp(3) without time zone,
    "notesStockConfirmation" text,
    "statusStockConfirmation" public."StockConfirmationStatus" DEFAULT 'WAITING_CONFIRMATION'::public."StockConfirmationStatus" NOT NULL,
    "userStockConfirmationId" text,
    "orderId" text NOT NULL,
    "orderLevelDiscount" double precision DEFAULT 0 NOT NULL,
    "orderLevelDiscountType" public."DiscountValueType" DEFAULT 'AMOUNT'::public."DiscountValueType" NOT NULL,
    "paymentDeadline" timestamp(3) without time zone,
    "paymentMethod" text,
    "shippingCost" double precision DEFAULT 0 NOT NULL,
    "taxPercentage" double precision DEFAULT 0 NOT NULL,
    "totalDiscount" double precision DEFAULT 0 NOT NULL,
    "totalPayment" double precision DEFAULT 0 NOT NULL,
    "totalTax" double precision DEFAULT 0 NOT NULL,
    "taxAmount" double precision DEFAULT 0 NOT NULL
);


ALTER TABLE public.purchase_orders OWNER TO indana;

--
-- Name: sales_return_items; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.sales_return_items (
    id text NOT NULL,
    quantity double precision NOT NULL,
    "returnId" text NOT NULL,
    "productId" text NOT NULL
);


ALTER TABLE public.sales_return_items OWNER TO indana;

--
-- Name: sales_returns; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.sales_returns (
    id text NOT NULL,
    "returnDate" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    reason text NOT NULL,
    status public."ReturnStatus" DEFAULT 'REQUESTED'::public."ReturnStatus" NOT NULL,
    notes text,
    "orderId" text,
    "invoiceId" text NOT NULL,
    "requesterId" text NOT NULL,
    "processorId" text
);


ALTER TABLE public.sales_returns OWNER TO indana;

--
-- Name: sales_targets; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.sales_targets (
    id text NOT NULL,
    "userId" text NOT NULL,
    "targetType" public."TargetType" DEFAULT 'MONTHLY'::public."TargetType" NOT NULL,
    "targetPeriod" text NOT NULL,
    "targetAmount" double precision NOT NULL,
    "achievedAmount" double precision DEFAULT 0 NOT NULL,
    "isActive" boolean DEFAULT true NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public.sales_targets OWNER TO indana;

--
-- Name: settings; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.settings (
    id text NOT NULL,
    key text NOT NULL,
    value text NOT NULL,
    description text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public.settings OWNER TO indana;

--
-- Name: stock_movements; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.stock_movements (
    id text NOT NULL,
    "movementDate" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    type public."StockMovementType" NOT NULL,
    quantity double precision NOT NULL,
    "previousStock" integer NOT NULL,
    "newStock" integer NOT NULL,
    reference text,
    notes text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "productId" text NOT NULL,
    "userId" text NOT NULL,
    "ordersId" text,
    "ManagementStockItemsId" text,
    "stockOpnameItemId" text,
    "productionItemsId" text,
    "swapId" text
);


ALTER TABLE public.stock_movements OWNER TO indana;

--
-- Name: stock_opname_items; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.stock_opname_items (
    id text NOT NULL,
    "systemStock" integer NOT NULL,
    "physicalStock" integer NOT NULL,
    difference integer NOT NULL,
    "opnameId" text NOT NULL,
    "productId" text NOT NULL,
    notes text
);


ALTER TABLE public.stock_opname_items OWNER TO indana;

--
-- Name: stock_opnames; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.stock_opnames (
    id text NOT NULL,
    "opnameDate" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    status public."OpnameStatus" DEFAULT 'RECONCILED'::public."OpnameStatus" NOT NULL,
    notes text,
    "conductedById" text NOT NULL,
    code text NOT NULL
);


ALTER TABLE public.stock_opnames OWNER TO indana;

--
-- Name: stores; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.stores (
    id text NOT NULL,
    name text NOT NULL,
    address text NOT NULL,
    city text,
    phone text,
    latitude double precision,
    longitude double precision,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public.stores OWNER TO indana;

--
-- Name: swap_details; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.swap_details (
    id text NOT NULL,
    "swapId" text NOT NULL,
    "oldItemId" text NOT NULL,
    "replacementItemId" text NOT NULL,
    "oldItemCogs" double precision NOT NULL,
    "replacementItemCogs" double precision NOT NULL,
    "oldItemQuantity" double precision DEFAULT 1 NOT NULL,
    "replacementItemQuantity" double precision DEFAULT 1 NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public.swap_details OWNER TO indana;

--
-- Name: swaps; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.swaps (
    id text NOT NULL,
    "invoiceId" text NOT NULL,
    "swapDate" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    status public."SwapStatus" DEFAULT 'PENDING'::public."SwapStatus" NOT NULL,
    notes text,
    difference double precision DEFAULT 0 NOT NULL,
    "baseTotal" double precision DEFAULT 0 NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "createdBy" text,
    code text NOT NULL
);


ALTER TABLE public.swaps OWNER TO indana;

--
-- Name: taxes; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.taxes (
    id text NOT NULL,
    nominal text NOT NULL,
    notes text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "isActive" boolean DEFAULT false NOT NULL
);


ALTER TABLE public.taxes OWNER TO indana;

--
-- Name: transaction_items; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.transaction_items (
    id text NOT NULL,
    description text NOT NULL,
    quantity double precision NOT NULL,
    price double precision NOT NULL,
    "totalPrice" double precision NOT NULL,
    "transactionId" text NOT NULL
);


ALTER TABLE public.transaction_items OWNER TO indana;

--
-- Name: transactions; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.transactions (
    id text NOT NULL,
    "transactionDate" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    type public."TransactionType" NOT NULL,
    amount double precision NOT NULL,
    description text NOT NULL,
    category text NOT NULL,
    reference text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "userId" text
);


ALTER TABLE public.transactions OWNER TO indana;

--
-- Name: user_notifications; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.user_notifications (
    id text NOT NULL,
    "isRead" boolean DEFAULT false NOT NULL,
    "readAt" timestamp(3) without time zone,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "userId" text NOT NULL,
    "notificationId" text NOT NULL
);


ALTER TABLE public.user_notifications OWNER TO indana;

--
-- Name: users; Type: TABLE; Schema: public; Owner: indana
--

CREATE TABLE public.users (
    id text NOT NULL,
    email text NOT NULL,
    name text NOT NULL,
    password text NOT NULL,
    role public."UserRole" DEFAULT 'SALES'::public."UserRole" NOT NULL,
    phone text,
    address text,
    "isActive" boolean DEFAULT true NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public.users OWNER TO indana;

--
-- Data for Name: _prisma_migrations; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public._prisma_migrations (id, checksum, finished_at, migration_name, logs, rolled_back_at, started_at, applied_steps_count) FROM stdin;
\.


--
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.categories (id, name, description, "isActive", "createdAt", "updatedAt", code) FROM stdin;
cmgn5b2g80009k1ymxmq4b1wh	Minyak	\N	t	2025-10-12 03:29:24.009	2025-10-12 03:29:24.009	KTG/10/2025/0001
\.


--
-- Data for Name: company_profiles; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.company_profiles (id, name, address, city, phone, owner, "bankAccountNumber", "bankAccountNumber2", "accountType1", "accountType2", "accountHolderName1", "accountHolderName2", "isActive", "createdAt", "updatedAt", code) FROM stdin;
cmgn57f0e0008k1ymubr1b7oq	CV. HM Jaya Berkah	Tanah merah	Bangkalan	087753833139	LAILATUL QAMARIYAH	1855999911	1851745578 	BCA	BCA	CV. HM Jaya Berkah	Lailatul qamariyah	t	2025-10-12 03:26:33.662	2025-10-16 02:10:55.097	001
\.


--
-- Data for Name: company_targets; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.company_targets (id, "targetType", "targetPeriod", "targetAmount", "achievedAmount", "isActive", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: credit_note_lines; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.credit_note_lines (id, "creditNoteId", "invoiceLineId", "productId", qty, "unitPrice", discount, "taxRate", "lineTotal", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: credit_notes; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.credit_notes (id, "creditNoteNo", "creditNoteDate", "customerId", "invoiceId", subtotal, "taxAmount", total, status, currency, notes, "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: customer_visits; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.customer_visits (id, "visitDate", latitude, longitude, notes, "photoUrl", "createdAt", "updatedAt", "customerId", "salesId") FROM stdin;
\.


--
-- Data for Name: customers; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.customers (id, name, email, phone, address, city, latitude, longitude, "creditLimit", "isActive", "createdAt", "updatedAt", code) FROM stdin;
cmgu6agd1001mk1ym46rwmjud	Farid husin (mik maryam)	\N	085655449798	bancaran, bangkalan	bangkalan	\N	\N	0	t	2025-10-17 01:31:18.228	2025-10-17 01:31:18.228	CST/10/2025/0001
cmgu79ad5001nk1ymfy31kx2g	tk abdurrahman jaddih	\N	085735217004	jaddih	Bangkalan	\N	\N	0	t	2025-10-17 01:58:23.403	2025-10-17 01:58:23.403	CST/10/2025/0002
cmgu7cwgs001ok1ym9zbgqqct	Modhe Grosir	\N	0817877967	Galis	bangkalan	\N	\N	0	t	2025-10-17 02:01:12.028	2025-10-17 02:01:12.028	CST/10/2025/0003
cmgu7nwm1001pk1ymdjyxcrfp	al-hasan	\N	083850121469	pandanan	Bangkalan	\N	\N	0	t	2025-10-17 02:09:45.42	2025-10-17 02:09:45.42	CST/10/2025/0004
cmgu7qgwd001rk1ymwsyi28bm	al-ummah	\N	085336368283	keleyan	Bangkalan	\N	\N	0	t	2025-10-17 02:11:45.037	2025-10-17 02:11:45.037	CST/10/2025/0006
cmgu81fgu001sk1ymm4kq2atb	h. wasik	\N	085336483541	jaddih	Bangkalan	\N	\N	0	t	2025-10-17 02:20:16.383	2025-10-17 02:20:16.383	CST/10/2025/0007
cmgu82gh4001tk1ymyy3xcroh	M. rosul jaya	\N	087754367276	sreseh	Bangkalan	\N	\N	0	t	2025-10-17 02:21:04.36	2025-10-17 02:21:04.36	CST/10/2025/0008
cmgu8uwjv001uk1ymnfmdmx5f	asis 	\N	0817311150	Paeng	Bangkalan	\N	\N	0	t	2025-10-17 02:43:11.562	2025-10-17 02:43:11.562	CST/10/2025/0009
cmgu8vth2001vk1ym6zqx4r9r	tk muksin	\N	087757635544	sreseh	Bangkalan	\N	\N	0	t	2025-10-17 02:43:54.23	2025-10-17 02:43:54.23	CST/10/2025/0010
cmgu8y7py001wk1ymfslno3pw	Tk Noer	\N	082134802197	sreseh	Bangkalan	\N	\N	0	t	2025-10-17 02:45:46.006	2025-10-17 02:45:46.006	CST/10/2025/0011
cmgu8z4ix001xk1ymp17uhlw7	tk sumber rejeki	\N	085961496809	sreseh	Bangkalan	\N	\N	0	t	2025-10-17 02:46:28.521	2025-10-17 02:46:28.521	CST/10/2025/0012
cmgu8zr3u001yk1ymiuf9b9m2	Tk wahyu	\N	085852736601	sreseh	Bangkalan	\N	\N	0	t	2025-10-17 02:46:57.786	2025-10-17 02:46:57.786	CST/10/2025/0013
cmgu92zye001zk1ym0kwqyhaz	tk abadi	\N	081952475250	arosbaya	Bangkalan	\N	\N	0	t	2025-10-17 02:49:29.21	2025-10-17 02:49:29.21	CST/10/2025/0014
cmgyksc1c0020k1ymn45qadk5	Anda	\N	+62 878-5081-5837	Banyusangkah	Bangkalan	-7.0542733	112.7855517	0	t	2025-10-20 03:28:11.76	2025-10-20 03:28:11.76	CUST-1760930891755
cmh1nf4760000k179iv43oeig	tk tima	\N	081333627272	blega	Bangkalan	\N	\N	0	t	2025-10-22 07:05:12.449	2025-10-22 07:05:12.449	CST/10/2025/0015
cmh1nfvu90001k179dlnm43kz	Tk Kembar jaya 	\N	081331233310	Galis	Bangkalan	\N	\N	0	t	2025-10-22 07:05:48.273	2025-10-22 07:05:48.273	CST/10/2025/0016
cmh1nhjy70002k179evyb80ix	Tk totok	\N	082334779477	Perumnas Besel	Bangkalan	\N	\N	0	t	2025-10-22 07:07:06.175	2025-10-22 07:07:06.175	CST/10/2025/0017
cmh1ni7080003k179q10r32ci	Tk Riski Jaya	\N	081336925296	Bangkalan	Bangkalan	\N	\N	0	t	2025-10-22 07:07:36.056	2025-10-22 07:07:36.056	CST/10/2025/0018
cust_1762672626675	Saichona	\N	+62 896-1320-0904	Tanah merah	Bangkalan	\N	\N	0	t	2025-11-09 07:17:06.678	2025-11-09 07:17:06.676	CST/11/2025/0001
cust_1762673013241	Riski jaya	\N	+62 813-3692-5296	Burneh,, Langkap	Bangkalan	\N	\N	0	t	2025-11-09 07:23:33.242	2025-11-09 07:23:33.241	CST/11/2025/0002
cust_1762689812440	Subadar	\N	+62 878 50808040	Tanah merah	Bangkalan	\N	\N	0	t	2025-11-09 12:03:32.44	2025-11-09 12:03:32.44	CST/11/2025/0003
cmhsjanit002rk1fn8oeko17g	Mangga 2	\N	087750910901	Hasyim asyari	Bangkalan	-7.0015846	112.7738444	0	t	2025-11-10 02:39:32.501	2025-11-10 02:39:32.501	CUST-1762742372500
cmhsjdj1x002wk1fno0kch49x	Sumber harta	\N	082843255466	Kh moh toha	Bangkalan	-7.0015542	112.7738104	0	t	2025-11-10 02:41:46.678	2025-11-10 02:41:46.678	CUST-1762742506677
cmhsjgej00031k1fncbl6u7vv	Alifta	\N	083995467889	Raya bancaran	Bangkalan	-7.0015616	112.7738892	0	t	2025-11-10 02:44:00.781	2025-11-10 02:44:00.781	CUST-1762742640780
cmhsj4jpn002mk1fnymp3ht0n	Yonam	\N	082134484222	Halim perdana kusuma	Bangkalan	-7.0015565	112.7739121	0	t	2025-11-10 02:34:47.627	2025-11-10 02:47:02.122	CUST-1762742087626
cmhsjxi9s0038k1fnhou7h10q	Sederhana	\N	089663254778	Pasar sore pocokan	Bangkalan	-6.9795169	112.7987752	0	t	2025-11-10 02:57:18.784	2025-11-10 02:57:18.784	CUST-1762743438783
cust_1762752872515	Arya jaya	\N	+62 878-5089-7677	Raya sepuluh	Bangkalan	\N	\N	0	t	2025-11-10 05:34:32.516	2025-11-10 05:34:32.515	CST/11/2025/0005
cust_1762832094531	Toyyib	\N	+62 819-3731-3717	Naroan	Bangkalan	\N	\N	0	t	2025-11-11 03:34:54.532	2025-11-11 03:34:54.531	CST/11/2025/0006
cmhu12e6n006ck1fnkk9njl21	Pak kadir	\N	087850334665	Perum besel	Bangkalan	-7.0349331	112.7934867	0	t	2025-11-11 03:44:46.415	2025-11-11 03:44:46.415	CUST-1762832686414
cmhu2f766006hk1fnkwem8k4k	Empat saudara	\N	083124579888	Ps tonaan	Bangkalan	-7.0110721	112.8330868	0	t	2025-11-11 04:22:43.469	2025-11-11 04:22:43.469	CUST-1762834963467
cmhu2u2x8006mk1fn8k4upko7	Barokah mong mong	\N	082135795111	Glegge	Bangkalan	-7.0110731	112.8334617	0	t	2025-11-11 04:34:17.804	2025-11-11 04:34:17.804	CUST-1762835657802
cmhu37cfy006rk1fnifvb37z2	Annur	\N	085995654655	Ps tonaan	Bangkalan	-7.0110545	112.8334786	0	t	2025-11-11 04:44:36.67	2025-11-11 04:44:36.67	CUST-1762836276669
cust_1762836527433	Malia	\N	+62 878-4942-2457	Ps tonaan	Bangkalan	\N	\N	0	t	2025-11-11 04:48:47.433	2025-11-11 04:48:47.433	CST/11/2025/0007
cust_1762836726631	Sumiah	\N	+6285735211334	Ps tonaan	Bangkalan	\N	\N	0	t	2025-11-11 04:52:06.631	2025-11-11 04:52:06.631	CST/11/2025/0008
cust_1762860491015	Hasil tani3	\N	+62 813-3174-1971	Sepuluh dalam	Bangkalan	\N	\N	0	t	2025-11-11 11:28:11.016	2025-11-11 11:28:11.015	CST/11/2025/0010
cmhvhfqoq000ak1gwma9ononx	H toyib	\N	085230333098	Ps seddeng	Bangkalan	-7.103093	112.940626	0	t	2025-11-12 04:10:49.178	2025-11-12 04:14:06.018	CUST-1762920649177
cmhvhq0ui000nk1gwzyyjdetc	Ghina	\N	087852330354	Ps seddeng	Bangkalan	-7.1030071	112.9405569	0	t	2025-11-12 04:18:48.906	2025-11-12 04:18:48.906	CUST-1762921128905
cmhvi51xz001hk1gwmkz9cst5	Pusaka	\N	081932396706	Ps galis	Bangkalan	-7.1104442	112.959174	0	t	2025-11-12 04:30:30.167	2025-11-12 04:30:30.167	CUST-1762921830166
cmhvirvmu001qk1gw95jo61fz	Derina berkah	\N	082301032579	Ps galis	Bangkalan	-7.1108791	112.9597303	0	t	2025-11-12 04:48:15.079	2025-11-12 04:48:15.079	CUST-1762922895078
cmhvkz334001xk1gw188smdl8	H sukron	\N	085236801030	Seddeng laok	Bangkalan	-7.1052248	112.9401434	0	t	2025-11-12 05:49:50.56	2025-11-12 05:49:50.56	CUST-1762926590557
cmhvr28ol0026k1gwesxujj4b	Fadilah	\N	085100346964	Depan ps galis	Bangkalan	-7.0818843	112.8647292	0	t	2025-11-12 08:40:15.476	2025-11-12 08:40:15.476	CUST-1762936815474
cust_1762937850281	Yaqini	\N	+62 812-4928-2021	Tanah merah	Bangkalan	\N	\N	0	t	2025-11-12 08:57:30.283	2025-11-12 08:57:30.281	CST/11/2025/0011
cust_1762989875348	Rabani	\N	+62 823-3103-0010	Sreseh	Bangkalan	\N	\N	0	t	2025-11-12 23:24:35.351	2025-11-12 23:24:35.348	CST/11/2025/0013
cust_1762860381887	Hadi grosir	\N	+62 853-3091-7091	Kemayoran	Bangkalan	\N	\N	0	t	2025-11-11 11:26:21.89	2025-11-21 10:11:32.505	CST/11/2025/0009
cust_1762938011992	Salsabila	\N	+62 857-3269-6070	Tanah merah	Bangkalan	\N	\N	0	t	2025-11-12 09:00:11.993	2025-11-24 07:01:41.986	CST/11/2025/0012
cust_1762689962733	Mode grosir	\N	+62 817-877-967	Galis	Bangkalan	\N	\N	0	t	2025-11-09 12:06:02.736	2025-11-25 23:49:41.866	CST/11/2025/0004
cust_1762989975381	H. Rosul	\N	+62 877-5436-7276	Sreseh	Bangkalan	\N	\N	0	t	2025-11-12 23:26:15.382	2025-11-12 23:26:15.381	CST/11/2025/0014
cmhwu311q0068k1gwrlt9hw8k	Amanah	\N	085750633446	Ps tonaan	Bangkalan	-7.0827836	112.8690859	0	t	2025-11-13 02:52:37.262	2025-11-13 02:52:37.262	CUST-1763002357260
cust_1763012109530	Imaz	\N	+62 856-0799-9403	Tanjung bumi	Bangkalan	\N	\N	0	t	2025-11-13 05:35:09.531	2025-11-13 05:35:09.53	CST/11/2025/0015
cust_1763021860610	Badrut	\N	+62 823-3084-5881	Jengkar	Bangkalan	\N	\N	0	t	2025-11-13 08:17:40.612	2025-11-13 08:17:40.61	CST/11/2025/0016
cust_1763049720888	Hasim	\N	+62 877-0284-4443	Tenaong	Bangkalan	\N	\N	0	t	2025-11-13 16:02:00.89	2025-11-13 16:02:00.888	CST/11/2025/0017
cmgu7pbqz001qk1ym8dmixp2s	barokah	\N	+62 877-2377-7395	Kelampis	Bangkalan	\N	\N	0	t	2025-10-17 02:10:51.707	2025-11-13 16:06:22.472	CST/10/2025/0005
cust_1763092447751	Mama papa	\N	087783555345	Raya tongguh	Arosbaya	\N	\N	0	t	2025-11-14 03:54:07.752	2025-11-14 03:54:07.751	CST/11/2025/0018
cmhydun8c00a5k1gwtns9h2zl	Tamik	\N	085235442652	Ps arosbaya	Bangkalan	-6.9424033	112.839072	0	t	2025-11-14 04:53:44.605	2025-11-14 04:53:44.605	CUST-1763096024602
cmhydvsac00a8k1gwimjuq7we	Hj um	\N	082335978654	Ps arosbaya	Arosbaya	-6.9424033	112.839072	0	t	2025-11-14 04:54:37.812	2025-11-14 04:54:37.812	CUST-1763096077811
cmhyf12j700abk1gwhuck5fzk	Nadhira	\N	089654325778	Raya arosbaya	Arosbaya	-6.9390892	112.839371	0	t	2025-11-14 05:26:43.987	2025-11-14 05:26:43.987	CUST-1763098003986
cust_1763099605957	Inuk	\N	082335665788	Ps arosbaya	Arosbaya	\N	\N	0	t	2025-11-14 05:53:25.958	2025-11-14 05:53:25.957	CST/11/2025/0019
cust_1763101694839	BLC	\N	+62 852-3555-2004	Bancaran	Bangkalan	\N	\N	0	t	2025-11-14 06:28:14.84	2025-11-14 06:28:14.839	CST/11/2025/0020
cust_1763109530730	Sampurna	\N	+62 852-3555-2354	Sepuluh	Bangkalan	\N	\N	0	t	2025-11-14 08:38:50.734	2025-11-14 08:38:50.73	CST/11/2025/0021
cust_1763109695712	Annajah	\N	082246394802	Kombengan	Bangkalan	\N	\N	0	t	2025-11-14 08:41:35.713	2025-11-14 08:41:35.712	CST/11/2025/0022
cust_1763109833288	Abdullah	\N	087743922996	Katol	Bangkalan	\N	\N	0	t	2025-11-14 08:43:53.289	2025-11-14 08:43:53.288	CST/11/2025/0023
cust_1763179433192	Agen sosis	\N	+62 821-4123-5412	Galis Lantek	Bangkalan	\N	\N	0	t	2025-11-15 04:03:53.194	2025-11-15 04:03:53.192	CST/11/2025/0024
cust_1763182645805	Barokah jaya	\N	089850678654	Raya galis	Galis	\N	\N	0	t	2025-11-15 04:57:25.806	2025-11-15 04:57:25.805	CST/11/2025/0025
cust_1763182676715	Yuniar	\N	+62 857-5558-2029	Cantian	Bangkalan	\N	\N	0	t	2025-11-15 04:57:56.716	2025-11-15 04:57:56.715	CST/11/2025/0026
cust_1763183092518	Arsa	\N	+62 819-9927-6376	Bangkalan	Bangkalan	\N	\N	0	t	2025-11-15 05:04:52.52	2025-11-15 05:04:52.518	CST/11/2025/0027
cust_1763192959484	Sudi	\N	+62 819-9927-7444	Raya blega	Bangkalan	\N	\N	0	t	2025-11-15 07:49:19.485	2025-11-15 07:49:19.484	CST/11/2025/0028
cust_1763344426578	Kembar jaya	\N	+62 813-3123-3310	Galis	Bangkalan	\N	\N	0	t	2025-11-17 01:53:46.579	2025-11-17 01:53:46.578	CST/11/2025/0029
cmi2jxqm900lmk1gw6s5vfz8i	Enam satria	\N	087850966544	Ps blega	Blega	-7.128625	113.0621467	0	t	2025-11-17 02:55:11.361	2025-11-17 02:55:11.361	CUST-1763348111355
cmi2lpdww00mpk1gwrb2hud6j	H sunari	\N	085335334903	Ps blega	Blega	-7.1286811	113.062356	0	t	2025-11-17 03:44:40.88	2025-11-17 03:44:40.88	CUST-1763351080879
cmi2ly6gd00mwk1gwgmgio0q5	Jaya abadi	\N	085608497724	Depan ps blega	Blega	-7.1284163	113.0625774	0	t	2025-11-17 03:51:31.117	2025-11-17 03:51:31.117	CUST-1763351491116
cmi2m442700n5k1gwthlz1tdl	H wasilah	\N	087850654996	Ps blega	Blega	-7.1284799	113.0620219	0	t	2025-11-17 03:56:07.952	2025-11-17 03:56:07.952	CUST-1763351767950
cust_1763351911048	Nawati	\N	089556345789	Ps blega	Blega	\N	\N	0	t	2025-11-17 03:58:31.049	2025-11-17 03:58:31.048	CST/11/2025/0031
cmi2m966s00nck1gwn2skrdap	H Ridoi	\N	085964887331	Ps blega	Blega	-7.1284799	113.0620219	0	t	2025-11-17 04:00:03.988	2025-11-17 04:00:03.988	CUST-1763352003987
cmi2lda4z00mdk1gw035lmsz5	Mohde	\N	085335090244	Ps blega	Blega	-7.1289869	113.0620059	0	t	2025-11-17 03:35:16.115	2025-11-17 04:19:57.499	CUST-1763350516114
cmi2nqmg100nnk1gwbse8ty8c	Nusantara	\N	083850172738	Samping ps blega	Blega	-7.129042	113.0629609	0	t	2025-11-17 04:41:37.825	2025-11-17 04:41:37.825	CUST-1763354497824
cmi2rdha000nxk1gwj5qc0pw4	Sederhana paterongan	\N	082332852346	Desa paterongan	Galis	-7.1245977	112.9709584	0	t	2025-11-17 06:23:23.064	2025-11-17 06:23:23.064	CUST-1763360603062
cust_1763362071389	Nc Mart galis,, lantek	\N	+62 852-3133-2927	Galis, lantek	Bangkalan	\N	\N	0	t	2025-11-17 06:47:51.39	2025-11-17 06:47:51.389	CST/11/2025/0032
cust_1763366192079	Nadia	\N	+62 878-6440-6056	Psr blega	Bangkalan	\N	\N	0	t	2025-11-17 07:56:32.08	2025-11-17 07:56:32.079	CST/11/2025/0033
cust_1763366756508	Kepank,, tanah merah	\N	+62 818-1848-7888	Tanah merah	Bangkalan	\N	\N	0	t	2025-11-17 08:05:56.509	2025-11-17 08:05:56.508	CST/11/2025/0034
cust_1763367090674	Kepank, galis	\N	+62 818-1848-7888	Galis	Bangkalan	\N	\N	0	t	2025-11-17 08:11:30.675	2025-11-17 08:11:30.674	CST/11/2025/0035
cmi3zyphv0006k1jvu8flu15k	Restu ibu	\N	083223567998	Raya trageh	Tanah merah	-7.1008212	112.8286618	0	t	2025-11-18 03:11:36.595	2025-11-18 03:11:36.595	CUST-1763435496594
cust_1763436097732	Sinar Mulya	\N	085364456772	Ps trageh	Tanah merah	\N	\N	0	t	2025-11-18 03:21:37.732	2025-11-18 03:21:37.732	CST/11/2025/0036
cmi40il90000fk1jv6bq1ox9o	Bintang mulya	\N	089664355888	Ps trageh	Tanah merah	-7.1021033	112.8303617	0	t	2025-11-18 03:27:04.212	2025-11-18 03:27:04.212	CUST-1763436424211
cmi40rprs000kk1jvbszv78qx	Inayah	\N	083225667443	Ps trageh	Tanah merah	-7.1022063	112.8304719	0	t	2025-11-18 03:34:09.976	2025-11-18 03:34:09.976	CUST-1763436849975
cmi414x6b000rk1jvty17rx9g	Fatimah	\N	082554678223	Ps trageh	Tanah merah	-7.1020409	112.8303817	0	t	2025-11-18 03:44:26.099	2025-11-18 03:44:26.099	CUST-1763437466098
cust_1763437649404	Zeini	\N	089233544223	Ps trageh	Tanah merah	\N	\N	0	t	2025-11-18 03:47:29.404	2025-11-18 03:47:29.404	CST/11/2025/0037
cust_1763437927018	Berkah jaya	\N	081324557648	Ps trageh	Tanah merah	\N	\N	0	t	2025-11-18 03:52:07.02	2025-11-18 03:52:07.018	CST/11/2025/0038
cust_1763441569977	Ningsih	\N	+62 823-3892-5044	Psr labeng	Bangkalan	\N	\N	0	t	2025-11-18 04:52:49.979	2025-11-18 04:52:49.977	CST/11/2025/0039
cust_1763441657194	Hotijah	\N	+62 852-3081-8326	Psr labeng	Bangkalan	\N	\N	0	t	2025-11-18 04:54:17.195	2025-11-18 04:54:17.194	CST/11/2025/0040
cust_1763441735813	Berkah	\N	+62 856-0693-8826	Psr labeng	Bangkalan	\N	\N	0	t	2025-11-18 04:55:35.814	2025-11-18 04:55:35.813	CST/11/2025/0041
cust_1763441953009	Nazar	\N	+62 823-0131-5559	Galis	Bangkalan	\N	\N	0	t	2025-11-18 04:59:13.01	2025-11-18 04:59:13.009	CST/11/2025/0042
cust_1763442103013	Mandala	\N	+62 857-0681-7083	Mandalay, tnh merah laok	Bangkalan	\N	\N	0	t	2025-11-18 05:01:43.014	2025-11-18 05:01:43.013	CST/11/2025/0043
cmhyaao9b009qk1gw0d1hilp6	Hidayah	\N	+62 858-5672-4502	Katol barat	Bangkalan	-6.9846633	112.8470795	0	t	2025-11-14 03:14:13.967	2025-11-28 05:50:17.866	CUST-1763090053964
cust_1763442529223	H. Yusuf	\N	+62 852-3220-6710	Psr labeng	Bangkalan	\N	\N	0	t	2025-11-18 05:08:49.223	2025-11-18 05:08:49.223	CST/11/2025/0044
cmi4ai38p005gk1jv2q5ytnir	Sahabat	\N	089335628004	Ps tanah merah	Tanah merah	-7.0818693	112.8647738	0	t	2025-11-18 08:06:37.033	2025-11-18 08:06:37.033	CUST-1763453197032
cmi5h13s800fjk1jv4p57s3cx	Risky klampis	\N	081232238560	Belakang BRI klampis	Klampis	-6.8946608	112.9073961	0	t	2025-11-19 03:57:08.072	2025-11-19 03:57:08.072	CUST-1763524628071
cmi5he7d700gkk1jv5f1o11w4	H ruk	\N	089234554001	Ps klampis	Klampis	-6.8947386	112.9078197	0	t	2025-11-19 04:07:19.243	2025-11-19 04:07:19.243	CUST-1763525239242
cmi5hpmsh00gvk1jvlzsh5w9h	Masa indah	\N	089335600955	Ps klampis	Klampis	-6.8948079	112.9080093	0	t	2025-11-19 04:16:12.45	2025-11-19 04:16:12.45	CUST-1763525772449
cmi5i10oe00h4k1jv3ecd7x3i	Sariah klampis	\N	085344800955	Ps klampis	Klampis	-6.8952897	112.9078832	0	t	2025-11-19 04:25:03.662	2025-11-19 04:25:03.662	CUST-1763526303661
cust_1763527567103	H nikmah	\N	0877850663445	Pa klampis	Klampis	\N	\N	0	t	2025-11-19 04:46:07.104	2025-11-19 04:46:07.103	CST/11/2025/0045
cust_1763527614684	Zainab	\N	089365445006	Ps klampis	Klampis	\N	\N	0	t	2025-11-19 04:46:54.685	2025-11-19 04:46:54.684	CST/11/2025/0046
cust_1763527671422	Sampurna indah	\N	081225994667	Ps klampis	Klampis	\N	\N	0	t	2025-11-19 04:47:51.423	2025-11-19 04:47:51.422	CST/11/2025/0047
cust_1764217787974	Iin	\N	087750336445	Ps arosbaya	Arosbaya	\N	\N	0	t	2025-11-27 04:29:47.974	2025-11-27 04:29:47.974	CST/11/2025/0071
cmi5j8xxg00i1k1jvc44inanm	Rejeki	\N	082330650944	Depan ps klampis	Klampis	-6.8948025	112.9076938	0	t	2025-11-19 04:59:12.964	2025-11-19 04:59:12.964	CUST-1763528352963
cmi5ic7l400hfk1jvotfwegmd	H ju	\N	085644584001	Ps klampis	Klampis	-6.8951732	112.9079027	0	t	2025-11-19 04:33:45.832	2025-11-19 05:00:11.156	CUST-1763526825831
cust_1763528952261	Puncak Jaya 1	\N	+62 878-6266-2891	Sepuluh dalam	Bangkalan	\N	\N	0	t	2025-11-19 05:09:12.262	2025-11-19 05:09:12.261	CST/11/2025/0048
cust_1763529037947	Puncak Jaya 2	\N	+62 822-4562-5600	Sepuluh dalam	Bangkalan	\N	\N	0	t	2025-11-19 05:10:37.947	2025-11-19 05:10:37.947	CST/11/2025/0049
cust_1763534385913	Kepank, arosbaya	\N	+62 818-1848-7888	Arosbaya	Bangkalan	\N	\N	0	t	2025-11-19 06:39:45.914	2025-11-19 06:39:45.913	CST/11/2025/0050
cmi6ubu7v00ovk1jv06kydk10	Sahabat jaya	\N	081335695460	Ps bancaran	Bangkalan	-7.013946	112.7603081	0	t	2025-11-20 02:57:10.074	2025-11-20 02:57:10.074	CUST-1763607430072
cust_1763607542504	Asia jaya	\N	089578664224	Ps bancaran	Bangkalan	\N	\N	0	t	2025-11-20 02:59:02.505	2025-11-20 02:59:02.504	CST/11/2025/0051
cmi6vnxmt00pdk1jv5y2zyj0m	Ridho mart	\N	085335446001	Raya sbanenh	Bangkalan	-7.0021329	112.7734864	0	t	2025-11-20 03:34:33.99	2025-11-20 03:34:33.99	CUST-1763609673989
cmi6wmqf200pvk1jvnykdvkfn	Juwita	\N	083850664820	Jl mayjen sungkono	Bangkalan	-7.0322532	112.7516283	0	t	2025-11-20 04:01:37.598	2025-11-20 04:01:37.598	CUST-1763611297597
cust_1763618986348	Kepank jeddih	\N	+62 852-5710-5175	Jeddih	Bangkalan	\N	\N	0	t	2025-11-20 06:09:46.351	2025-11-20 06:09:46.348	CST/11/2025/0052
cmi71hfj800quk1jv7bv1fhyz	Tokma	\N	082113042777	Depan dr hikmah	Bangkalan	-7.0808861	112.7512783	0	t	2025-11-20 06:17:28.292	2025-11-20 06:17:28.292	CUST-1763619448290
cmi8bz95a016qk1jvtwm9o9f4	H ali	\N	087849330665	Ps kamal	Kamal	-7.166035	112.721405	0	t	2025-11-21 03:59:02.158	2025-11-21 03:59:02.158	CUST-1763697542157
cust_1763698701239	Ahmad	\N	+62 853-3490-0471	Kamal	Bangkalan	\N	\N	0	t	2025-11-21 04:18:21.24	2025-11-21 04:18:21.239	CST/11/2025/0053
cmi8fbskw017jk1jvbc31ui5y	Fatonah	\N	089998633007	Ps kamal	Kamal	-7.1658259	112.7209104	0	t	2025-11-21 05:32:46.064	2025-11-21 05:32:46.064	CUST-1763703166062
cust_1763769911585	Umar	\N	+62 812-9847-676	Modung	Bangkalan	\N	\N	0	t	2025-11-22 00:05:11.587	2025-11-22 00:05:11.585	CST/11/2025/0054
cust_1763781483915	Nc mart batangan	\N	087849260557	Raya batangan	Tanah merah	\N	\N	0	t	2025-11-22 03:18:03.915	2025-11-22 03:18:03.915	CST/11/2025/0055
cmi9qoxmm0036k1pybz363mpq	Asri	\N	082133422665	Ps tanah merah	Tanah merah	-7.0898763	112.8886623	0	t	2025-11-22 03:38:41.086	2025-11-22 03:38:41.086	CUST-1763782721085
cust_1763793628378	Nur hidayat 1	\N	+62 823-3660-7370	Tanah merah	Bangkalan	\N	\N	0	t	2025-11-22 06:40:28.378	2025-11-22 06:40:28.378	CST/11/2025/0056
cust_1763793695417	Al mira	\N	+62 823-3660-7370	Brakas, 	Bangkalan	\N	\N	0	t	2025-11-22 06:41:35.418	2025-11-22 06:41:35.417	CST/11/2025/0057
cust_1763961924325	Mik banjar	\N	+62 857-5558-3099	Tanah merah	Bangkalan	\N	\N	0	t	2025-11-24 05:25:24.326	2025-11-24 05:25:24.325	CST/11/2025/0058
cust_1763965122758	Maryam	\N	+62 857-5558-2029	Tanah merah	Bangkalan	\N	\N	0	t	2025-11-24 06:18:42.759	2025-11-24 06:18:42.758	CST/11/2025/0059
cust_1763344681096	Man ikhsan	\N	+62 831-8997-6850	Dumajah timur	Bangkalan	\N	\N	0	t	2025-11-17 01:58:01.096	2025-11-24 06:58:59.67	CST/11/2025/0030
cust_1763968392044	Gafur	\N	+62 819-3934-3823	Kapor	Bangkalan	\N	\N	0	t	2025-11-24 07:13:12.045	2025-11-24 07:13:12.044	CST/11/2025/0060
cust_1764044641988	Romlah, tahu	\N	+62 812-9184-1485	Psr kamal	Unknown	\N	\N	0	t	2025-11-25 04:24:01.99	2025-11-25 04:24:01.988	CST/11/2025/0061
cust_1764044751457	Tatik barokah	\N	+62 812-9184-1382	Psr kamal	Bangkalan	\N	\N	0	t	2025-11-25 04:25:51.458	2025-11-25 04:25:51.457	CST/11/2025/0062
cust_1764081503007	Terracota cafe	\N	+62 878-5090-2815	Bangkalan	Bangkalan	\N	\N	0	t	2025-11-25 14:38:23.008	2025-11-25 14:38:23.007	CST/11/2025/0063
cust_1764129077576	Bintang anugrah	\N	085233004969	Raya kapor	Burneh	\N	\N	0	t	2025-11-26 03:51:17.577	2025-11-26 03:51:17.576	CST/11/2025/0064
cust_1764129180028	Monalisa	\N	081332505666	Raya sobih	Burneh	\N	\N	0	t	2025-11-26 03:53:00.029	2025-11-26 03:53:00.028	CST/11/2025/0065
cust_1764129384015	Khotijah	\N	+62 856-4849-0445	Psr. Labeng	Bangkalan	\N	\N	0	t	2025-11-26 03:56:24.016	2025-11-26 03:56:24.015	CST/11/2025/0066
cust_1764129564216	Maryam labeng	\N	+62 838-3009-9584	Psr labeng	Bangkalan	\N	\N	0	t	2025-11-26 03:59:24.217	2025-11-26 03:59:24.216	CST/11/2025/0067
cust_1764133897660	Latifah	\N	+62 838-3009-9595	Psr labeng	Bangkalan	\N	\N	0	t	2025-11-26 05:11:37.66	2025-11-26 05:11:37.66	CST/11/2025/0068
cust_1764151368622	Agen sosis, dumajeh	\N	+62 819-1121-7201	Dumajeh, tanah merah	Bangkalan	\N	\N	0	t	2025-11-26 10:02:48.624	2025-11-26 10:02:48.622	CST/11/2025/0069
cust_1764217706183	Suliha	\N	081955633088	Ps arosbaya	Arosbaya	\N	\N	0	t	2025-11-27 04:28:26.183	2025-11-27 04:28:26.183	CST/11/2025/0070
cust_1764235090804	Zhafarina	\N	+62 819-3934-3823	Sepuluh	Bangkalan	\N	\N	0	t	2025-11-27 09:18:10.804	2025-11-27 09:18:10.804	CST/11/2025/0072
cust_1764237442003	Toko mas maju jaya	\N	+62 819-3934-3823	Tanah merah	Bangkalan	\N	\N	0	t	2025-11-27 09:57:22.004	2025-11-27 09:57:22.003	CST/11/2025/0073
cmii9iiz100tak1pyhzwun16x	Pojok	\N	087852345666	Depan ps galis	Galis	-7.1106295	112.9595183	0	t	2025-11-28 02:47:44.269	2025-11-28 02:47:44.269	CUST-1764298064268
cust_1764308884283	Al mukarromin	\N	+62 823-3729-7514	Katol timur,, 	Bangkalan	\N	\N	0	t	2025-11-28 05:48:04.283	2025-11-28 05:48:04.283	CST/11/2025/0074
cust_1764309118200	Al barokah	\N	+62 817-0302-0635	Debung	Bangkalan	\N	\N	0	t	2025-11-28 05:51:58.201	2025-11-28 05:51:58.2	CST/11/2025/0075
cust_1764391889985	Bintang perdamaian	\N	+62 823-3850-4433	Psr kwanyar	Bangkalan	\N	\N	0	t	2025-11-29 04:51:29.985	2025-11-29 04:51:29.985	CST/11/2025/0076
cmilsf9zi012hk1pyyxszpkld	Mitra anda	\N	085233555808	Ps kwanyar	Kwanyar	-7.0362638	112.7320069	0	t	2025-11-30 14:00:23.886	2025-11-30 14:00:23.886	CUST-1764511223884
cmimmuzaz0150k1pykpromgum	Kembar barokah	\N	082442665777	Bangkalan	Bangkalan	-7.0348967	112.7319233	0	t	2025-12-01 04:12:25.019	2025-12-01 04:12:25.019	CUST-1764562345018
cmimmruyq014tk1py36y6jmtq	Ana palu	\N	085923440667	Ps aeng taber	Tanjung bumi	-7.0348967	112.7319233	0	t	2025-12-01 04:09:59.425	2025-12-01 04:16:13.714	CUST-1764562199424
cust_1764570749307	Citra alam	\N	+62 821-4389-9996	Jambu	Bangkalan	\N	\N	0	t	2025-12-01 06:32:29.309	2025-12-01 06:32:29.307	CST/12/2025/0001
cust_1764642621507	Ulfa	\N	+62 878-1578-2401	Bangkalan	Bangkalan	\N	\N	0	t	2025-12-02 02:30:21.507	2025-12-02 02:30:21.507	CST/12/2025/0002
cust_1764643957942	Bangkit	\N	085233400662	Ps socah	Socah	\N	\N	0	t	2025-12-02 02:52:37.943	2025-12-02 02:52:37.942	CST/12/2025/0003
cmio0chh10193k1pyocznh0lh	Abdurrahman	\N	085222454888	Ps jeddih	Socah	-7.0948047	112.7104996	0	t	2025-12-02 03:17:42.901	2025-12-02 03:17:42.901	CUST-1764645462900
cmio0dfxp0196k1pycjneytk6	Azizah	\N	082133544666	Ps jeddih	Socah	-7.0948047	112.7104996	0	t	2025-12-02 03:18:27.566	2025-12-02 03:18:27.566	CUST-1764645507565
cmio1b0ql019fk1pylggmwx9z	Lukman	\N	089887556002	Ps jeddih	Socah	-7.081092	112.7138088	0	t	2025-12-02 03:44:34.173	2025-12-02 03:44:34.173	CUST-1764647074172
cmio1fxur019ik1pycnxtr0po	Nawwir	\N	087750860224	Raya keleyan	Socah	-7.0812793	112.7138427	0	t	2025-12-02 03:48:23.715	2025-12-02 03:48:23.715	CUST-1764647303715
cust_1764737504464	Sederhana klampis	\N	085233566755	Ps klampis	Klampis	\N	\N	0	t	2025-12-03 04:51:44.464	2025-12-03 04:51:44.464	CST/12/2025/0004
cust_1764741168967	Arohmah	\N	087783245663	Raya tobadung	Klampis	\N	\N	0	t	2025-12-03 05:52:48.969	2025-12-03 05:52:48.967	CST/12/2025/0005
cust_1764773961406	Surya indah patemon	\N	+62 852-3627-2021	Patemon	Bangkalan	\N	\N	0	t	2025-12-03 14:59:21.408	2025-12-03 14:59:21.406	CST/12/2025/0006
cust_1764774091112	Sabar	\N	+62 819-1771-1816	Batah barat	Bangkalan	\N	\N	0	t	2025-12-03 15:01:31.113	2025-12-03 15:01:31.112	CST/12/2025/0007
cust_1764837952697	Ko'ol	\N	+62 877-5278-7255	Klampis	Bangkalan	\N	\N	0	t	2025-12-04 08:45:52.698	2025-12-04 08:45:52.697	CST/12/2025/0008
cust_1764839938365	Umik	\N	+62 878-1578-2401	Dhumajeh	Bangkalan	\N	\N	0	t	2025-12-04 09:18:58.366	2025-12-04 09:18:58.365	CST/12/2025/0009
cust_1764947859430	Aisi jaya	\N	+62 852-3047-9458	Banyuates	Sampang	\N	\N	0	t	2025-12-05 15:17:39.431	2025-12-05 15:17:39.43	CST/12/2025/0010
cust_1764993847026	H laila	\N	085988622344	Ps seddeng	Galis	\N	\N	0	t	2025-12-06 04:04:07.027	2025-12-06 04:04:07.026	CST/12/2025/0011
cust_1764997946234	Neng hos	\N	+62 878-1578-2401	Tanah merah	Bangkalan	\N	\N	0	t	2025-12-06 05:12:26.627	2025-12-06 05:12:26.234	CST/12/2025/0012
cust_1765243547698	Noula	\N	+62 878-4949-5152	Patemon	Bangkalan	\N	\N	0	t	2025-12-09 01:25:48.088	2025-12-09 01:25:47.698	CST/12/2025/0013
cust_1765256190249	Novan jaya	\N	085932554113	Raya burneh	Burneh	\N	\N	0	t	2025-12-09 04:56:30.25	2025-12-09 04:56:30.249	CST/12/2025/0014
\.


--
-- Data for Name: deliveries; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.deliveries (id, code, "invoiceId", "helperId", "deliveryDate", status, "completedAt", notes, "returnReason", "createdAt", "updatedAt", "swapId") FROM stdin;
cmhvdiapn00ask1fnl9f2sx6z	DLV/11/2025/0018	cmhvcrzrn008lk1fn3441kra5	cmgm48o4n0004k1ymnqg3muxa	2025-11-12 00:00:00	DELIVERED	2025-11-12 07:07:27.989		\N	2025-11-12 02:20:49.979	2025-11-12 07:07:32.934	\N
cmhshnbxy002jk1fn65b2zgwx	DLV/11/2025/0003	cmhsf5q0a001ak1fnj6ugdj7o	cmgm48o4n0004k1ymnqg3muxa	2025-11-10 00:00:00	DELIVERED	2025-11-10 04:40:52.462		\N	2025-11-10 01:53:24.789	2025-11-10 04:41:10.159	\N
cmhyjjdxh00bgk1gw8jpvmxxx	DLV/11/2025/0029	cmhy7naev0091k1gw4gfc3lje	cmgm48o4n0004k1ymnqg3muxa	2025-11-14 00:00:00	DELIVERED	2025-11-14 07:33:14.442		\N	2025-11-14 07:32:57.029	2025-11-27 09:47:56.063	\N
cmhvdhccz00agk1fnjtpw4c27	DLV/11/2025/0014	cmhvcva4f0095k1fn9uitgwir	cmgm48o4n0004k1ymnqg3muxa	2025-11-12 00:00:00	DELIVERED	2025-11-12 03:21:29.745		\N	2025-11-12 02:20:05.46	2025-11-12 03:21:45.31	\N
cmhvdhuqc00amk1fn7l20axe3	DLV/11/2025/0016	cmhvcvh4s009bk1fnf4964vel	cmgm48o4n0004k1ymnqg3muxa	2025-11-12 00:00:00	DELIVERED	2025-11-12 03:34:02.329		\N	2025-11-12 02:20:29.268	2025-11-12 03:34:24.746	\N
cmhx0dsjq007xk1gwd6an11ts	DLV/11/2025/0026	cmhwt15uz005dk1gwyliso9mc	cmgm48o4n0004k1ymnqg3muxa	2025-11-13 00:00:00	DELIVERED	2025-11-13 06:04:30.506		\N	2025-11-13 05:48:57.158	2025-11-13 06:04:52.845	\N
cmhwuuq6d006pk1gwnz9foorb	DLV/11/2025/0020	cmhwslkl70045k1gwprd9dkox	cmgm48o4n0004k1ymnqg3muxa	2025-11-13 00:00:00	DELIVERED	2025-11-13 03:14:31.668		\N	2025-11-13 03:14:09.541	2025-11-13 03:15:26.184	\N
cmhvdhkcm00ajk1fnn1zlbacg	DLV/11/2025/0015	cmhvcsucv008rk1fn3mry6w71	cmgm48o4n0004k1ymnqg3muxa	2025-11-12 00:00:00	DELIVERED	2025-11-12 03:41:50.636		\N	2025-11-12 02:20:15.815	2025-11-12 03:41:55.869	\N
cmhvdgokk00aak1fnrf44hcia	DLV/11/2025/0012	cmhvcv2o6008zk1fncsbu0a9n	cmgm48o4n0004k1ymnqg3muxa	2025-11-12 00:00:00	DELIVERED	2025-11-12 04:07:48.397		\N	2025-11-12 02:19:34.628	2025-11-12 04:07:52.097	\N
cmi2ll1qd00mnk1gwrpjuvjt5	DLV/11/2025/0043	cmi2fzbzu00i9k1gwi02k6qn5	cmgm48o4n0004k1ymnqg3muxa	2025-11-17 00:00:00	DELIVERED	2025-11-17 03:41:38.88		\N	2025-11-17 03:41:18.47	2025-11-27 14:41:01.63	\N
cmhwuwv19006uk1gw41668lac	DLV/11/2025/0021	cmhwskfbh003rk1gw2yd6wqeq	cmgm48o4n0004k1ymnqg3muxa	2025-11-13 00:00:00	DELIVERED	2025-11-13 03:25:50.446		\N	2025-11-13 03:15:49.15	2025-11-13 03:25:56.507	\N
cmhtxcov2005lk1fn03ixwm5p	DLV/11/2025/0004	cmhsf72t1001kk1fnc9rhr8ar	cmgm48o4n0004k1ymnqg3muxa	2025-11-11 00:00:00	DELIVERED	2025-11-11 02:00:57.538		\N	2025-11-11 02:00:48.35	2025-11-11 05:24:27.253	\N
cmhu0r23b0066k1fnbc7yv759	DLV/11/2025/0009	cmhtwp3dx004sk1fnus2vadag	cmgm48o4n0004k1ymnqg3muxa	2025-11-11 00:00:00	DELIVERED	2025-11-11 03:43:56.922		\N	2025-11-11 03:35:57.527	2025-11-11 05:28:11.284	\N
cmhtzz1pf005yk1fn0aie5n5u	DLV/11/2025/0007	cmhtwk3tt004ak1fnqk91qtji	cmgm48o4n0004k1ymnqg3muxa	2025-11-11 00:00:00	DELIVERED	2025-11-11 03:19:19.016		\N	2025-11-11 03:14:10.659	2025-11-11 05:29:03.642	\N
cmhtzmckx005vk1fnj6m9asn8	DLV/11/2025/0006	cmhtwltkp004gk1fnvro6r5to	cmgm48o4n0004k1ymnqg3muxa	2025-11-11 00:00:00	DELIVERED	2025-11-11 03:13:43.645		\N	2025-11-11 03:04:18.226	2025-11-11 05:29:17.503	\N
cmhwwaz6i007ck1gw3dxkjzwc	DLV/11/2025/0024	cmhwt5nvr005vk1gw80v0gi19	cmgm48o4n0004k1ymnqg3muxa	2025-11-13 00:00:00	DELIVERED	2025-11-13 04:54:15.729		\N	2025-11-13 03:54:47.323	2025-11-18 04:08:38.9	\N
cmhwvais90071k1gwdi8ehg4o	DLV/11/2025/0022	cmhwsy35o0057k1gwzt8qrbmy	cmgm48o4n0004k1ymnqg3muxa	2025-11-13 00:00:00	DELIVERED	2025-11-13 03:29:19.198		\N	2025-11-13 03:26:26.458	2025-11-13 03:29:23.128	\N
cmhvdh4q900adk1fnq80ud664	DLV/11/2025/0013	cmhvcr2mo008fk1fncy8fxg1f	cmgm48o4n0004k1ymnqg3muxa	2025-11-12 00:00:00	DELIVERED	2025-11-12 04:25:55.792		\N	2025-11-12 02:19:55.569	2025-11-12 04:26:02.009	\N
cmhx0yj0d0082k1gwwzihyqbm	DLV/11/2025/0027	cmhwt1szs005jk1gw1xt4m1s4	cmgm48o4n0004k1ymnqg3muxa	2025-11-13 00:00:00	DELIVERED	2025-11-13 06:17:42.824		\N	2025-11-13 06:05:04.573	2025-11-13 06:17:48.819	\N
cmhsgd8ih002dk1fnwovu9dcf	DLV/11/2025/0002	cmhsf8ats001qk1fnfwj4olh0	cmgm48o4n0004k1ymnqg3muxa	2025-11-10 00:00:00	DELIVERED	2025-11-10 01:18:00.641		\N	2025-11-10 01:17:34.17	2025-11-12 04:30:30.829	\N
cmhu09ixw0061k1fnts7lfpo6	DLV/11/2025/0008	cmhtwnsto004mk1fn4f8bsuvo	cmgm48o4n0004k1ymnqg3muxa	2025-11-11 00:00:00	DELIVERED	2025-11-11 03:34:05.249		\N	2025-11-11 03:22:19.556	2025-11-12 04:31:01.024	\N
cmi2lk5ke00mjk1gwz72a1yti	DLV/11/2025/0042	cmi2fyprd00hzk1gw2xuty0hw	cmgm48o4n0004k1ymnqg3muxa	2025-11-17 00:00:00	DELIVERED	2025-11-17 03:41:01.157		\N	2025-11-17 03:40:36.782	2025-11-29 08:13:00.062	\N
cmhvdigwn00avk1fnff0j3dc4	DLV/11/2025/0019	cmhvcvvd8009hk1fn19ty3jmg	cmgm48o4n0004k1ymnqg3muxa	2025-11-12 00:00:00	DELIVERED	2025-11-12 03:36:55.049		\N	2025-11-12 02:20:58.008	2025-11-12 06:44:39.801	\N
cmhwvhm640076k1gwzir7plxa	DLV/11/2025/0023	cmhwspwjd004bk1gwo2u0vj6x	cmgm48o4n0004k1ymnqg3muxa	2025-11-13 00:00:00	DELIVERED	2025-11-13 03:40:58.962		\N	2025-11-13 03:31:57.436	2025-11-13 03:41:02.357	\N
cmhvdi2ko00apk1fniwpgckcw	DLV/11/2025/0017	cmhvcwu19009tk1fnybvxva81	cmgm48o4n0004k1ymnqg3muxa	2025-11-12 00:00:00	DELIVERED	2025-11-12 07:04:05.46		\N	2025-11-12 02:20:39.432	2025-11-12 07:04:12.853	\N
cmhsg88tp002ak1fnnj6ltha3	DLV/11/2025/0001	cmhrnrq1w000fk1fnfu0dm1g4	cmgm48o4n0004k1ymnqg3muxa	2025-11-10 00:00:00	DELIVERED	2025-11-10 01:18:36.919		\N	2025-11-10 01:13:41.294	2025-11-19 15:12:53.385	\N
cmhyk23e100bnk1gw9tecq0rl	DLV/11/2025/0030	cmhy7nizd009bk1gwgw7hhcoi	cmgm48o4n0004k1ymnqg3muxa	2025-11-14 00:00:00	DELIVERED	2025-11-14 07:48:01.577		\N	2025-11-14 07:47:29.834	2025-11-14 07:48:07.816	\N
cmhwyeivn007nk1gw4hhrcsdn	DLV/11/2025/0025	cmhwsr5ko004lk1gw9d2z8dr5	cmgm48o4n0004k1ymnqg3muxa	2025-11-13 00:00:00	DELIVERED	2025-11-13 04:56:19.47		\N	2025-11-13 04:53:32.051	2025-11-13 04:56:35.703	\N
cmhzr7igx00fhk1gwr39hlgu7	DLV/11/2025/0033	cmhzmz66u00evk1gw5wrotryk	cmgm48o4n0004k1ymnqg3muxa	2025-11-15 00:00:00	DELIVERED	2025-11-15 04:07:47.852		\N	2025-11-15 03:55:26.146	2025-11-15 04:07:53.555	\N
cmhzpou4200f7k1gwh5pralf5	DLV/11/2025/0031	cmhzmwp3m00d7k1gw1t1gjbbk	cmgm48o4n0004k1ymnqg3muxa	2025-11-15 00:00:00	DELIVERED	2025-11-15 03:13:13.126		\N	2025-11-15 03:12:55.153	2025-11-15 03:13:29.74	\N
cmhydd2o000a2k1gwnpbbyq7j	DLV/11/2025/0028	cmhy7nuoa009hk1gwzkeg810a	cmgm48o4n0004k1ymnqg3muxa	2025-11-14 00:00:00	DELIVERED	2025-11-14 05:14:55.492		\N	2025-11-14 04:40:04.798	2025-11-14 06:33:34.944	\N
cmhztz1km00gfk1gwa3eve1dw	DLV/11/2025/0037	cmhzmylwy00e7k1gwlhn36ym3	cmgm48o4n0004k1ymnqg3muxa	2025-11-15 00:00:00	DELIVERED	2025-11-15 05:18:42.34		\N	2025-11-15 05:12:49.846	2025-11-15 05:18:46.19	\N
cmhu12ckk0069k1fncaa5ezep	DLV/11/2025/0010	cmhtwq4yk004yk1fnwmuskmrl	cmgm48o4n0004k1ymnqg3muxa	2025-11-11 00:00:00	DELIVERED	2025-11-11 05:15:06.314		\N	2025-11-11 03:44:44.324	2025-11-27 14:39:01.76	\N
cmhzt1mvk00fok1gwau47jlbx	DLV/11/2025/0034	cmhzmx2vb00ddk1gwmxprnjj0	cmgm48o4n0004k1ymnqg3muxa	2025-11-15 00:00:00	DELIVERED	2025-11-15 04:47:10.294		\N	2025-11-15 04:46:51.151	2025-11-15 04:47:12.14	\N
cmhzr6ciq00fck1gw81xx3v23	DLV/11/2025/0032	cmhzmwani00d1k1gw0sjx787z	cmgm48o4n0004k1ymnqg3muxa	2025-11-15 00:00:00	DELIVERED	2025-11-15 03:54:46.571		\N	2025-11-15 03:54:31.779	2025-11-15 03:54:51.245	\N
cmhzt2eu500ftk1gwpfrhh9iz	DLV/11/2025/0035	cmhzmxsfj00dpk1gwij6eqgt5	cmgm48o4n0004k1ymnqg3muxa	2025-11-15 00:00:00	DELIVERED	2025-11-15 04:47:53.101		\N	2025-11-15 04:47:27.39	2025-11-15 04:48:01.299	\N
cmhzt3jjq00fyk1gwcv8mr4my	DLV/11/2025/0036	cmhzmyykf00ehk1gwct7x591v	cmgm48o4n0004k1ymnqg3muxa	2025-11-15 00:00:00	DELIVERED	2025-11-15 04:48:38.85		\N	2025-11-15 04:48:20.151	2025-11-15 04:48:41.584	\N
cmhzvhavv00glk1gwg89ouv4t	DLV/11/2025/0038	cmhzmycbx00e1k1gwm59pgpok	cmgm48o4n0004k1ymnqg3muxa	2025-11-15 00:00:00	DELIVERED	2025-11-15 05:55:13.885		\N	2025-11-15 05:55:01.339	2025-11-15 05:55:18.451	\N
cmhzwspqf00gtk1gwhah0rpal	DLV/11/2025/0040	cmhzmzjdx00f1k1gw3kuec1cv	cmgm48o4n0004k1ymnqg3muxa	2025-11-15 00:00:00	DELIVERED	2025-11-15 06:32:09.758		\N	2025-11-15 06:31:53.416	2025-11-15 06:32:12.717	\N
cmhzvnfs000gqk1gwlvm9x8bj	DLV/11/2025/0039	cmhzmy1rw00dvk1gw6wp9pvnm	cmgm48o4n0004k1ymnqg3muxa	2025-11-15 00:00:00	DELIVERED	2025-11-15 06:39:52.86		\N	2025-11-15 05:59:47.616	2025-11-15 06:39:56.224	\N
cmi12b5d700hak1gwlr9e3q59	DLV/11/2025/0041	cmhy7mspv008vk1gw7vs40ojl	cmgm48o4n0004k1ymnqg3muxa	2025-11-16 00:00:00	DELIVERED	2025-11-16 01:55:18.699	Nambah 1 lagi 	\N	2025-11-16 01:53:57.737	2025-11-16 01:55:54.614	\N
cmhvdga0u00a7k1fngm31cdff	DLV/11/2025/0011	cmhvcwmcp009nk1fn27x3wpsw	cmgm48o4n0004k1ymnqg3muxa	2025-11-12 00:00:00	DELIVERED	2025-11-12 07:22:58.226		\N	2025-11-12 02:19:15.774	2025-11-25 14:01:47.996	\N
cmhtz6zm0005sk1fn1ngkahu0	DLV/11/2025/0005	cmhtwqenc0058k1fnjebrvpra	cmgm48o4n0004k1ymnqg3muxa	2025-11-11 00:00:00	DELIVERED	2025-11-11 03:03:07.118		\N	2025-11-11 02:52:21.575	2025-11-18 01:31:06.635	\N
cmi2lynsw00n0k1gw0i5i3bsu	DLV/11/2025/0044	cmi2ihg4a00ktk1gwhrdco0np	cmgm48o4n0004k1ymnqg3muxa	2025-11-17 00:00:00	DELIVERED	2025-11-17 05:27:11.597		\N	2025-11-17 03:51:53.6	2025-11-17 05:27:16.32	\N
cmi420ex9001ak1jvrinnvp8p	DLV/11/2025/0058	cmi3wki7g00tpk1gwli7nvxig	cmgm48o4n0004k1ymnqg3muxa	2025-11-18 00:00:00	DELIVERED	2025-11-18 04:13:35.128		\N	2025-11-18 04:08:55.437	2025-11-18 04:13:38.641	\N
cmi5h4zeh00gak1jvwsxvmd7s	DLV/11/2025/0072	cmi5chl0f0089k1jviagoikdt	cmgm48o4n0004k1ymnqg3muxa	2025-11-19 00:00:00	DELIVERED	2025-11-19 04:53:12.617		\N	2025-11-19 04:00:09.017	2025-11-19 04:53:15.892	\N
cmi4207u10017k1jvk5ux5mut	DLV/11/2025/0057	cmi3wkc8000tjk1gwn0uslp5r	cmgm48o4n0004k1ymnqg3muxa	2025-11-18 00:00:00	DELIVERED	2025-11-18 04:14:00.064		\N	2025-11-18 04:08:46.249	2025-11-18 04:14:02.405	\N
cmi2t4o6200ofk1gwk9h4di24	DLV/11/2025/0046	cmi2g773l00ixk1gw77fl31jh	cmgm48o4n0004k1ymnqg3muxa	2025-11-17 00:00:00	DELIVERED	2025-11-17 07:12:52.179		\N	2025-11-17 07:12:31.323	2025-11-17 07:12:55.379	\N
cmi46bsrm004xk1jv5h69mk9t	DLV/11/2025/0065	cmi3wl5r400uvk1gwsu4q2i4a	cmgm48o4n0004k1ymnqg3muxa	2025-11-18 00:00:00	DELIVERED	2025-11-18 06:29:10.601		\N	2025-11-18 06:09:45.058	2025-11-18 06:29:31.526	\N
cmi2t5ich00okk1gwr8km7sel	DLV/11/2025/0047	cmi2iicfk00l3k1gwfrwpoqv4	cmgm48o4n0004k1ymnqg3muxa	2025-11-17 00:00:00	DELIVERED	2025-11-17 07:13:27.957		\N	2025-11-17 07:13:10.434	2025-11-17 07:13:30.085	\N
cmi41zzou0011k1jvm3ve6cq5	DLV/11/2025/0056	cmi3wk6t100t9k1gwhq4h1cj1	cmgm48o4n0004k1ymnqg3muxa	2025-11-18 00:00:00	DELIVERED	2025-11-18 04:14:19.334		\N	2025-11-18 04:08:35.694	2025-11-18 04:14:21.15	\N
cmi2t66v900oqk1gw8sl0jxha	DLV/11/2025/0048	cmi2gedmb00jxk1gwm1fhyota	cmgm48o4n0004k1ymnqg3muxa	2025-11-17 00:00:00	DELIVERED	2025-11-17 07:13:58.827		\N	2025-11-17 07:13:42.214	2025-11-17 07:14:00.561	\N
cmi2t6xkw00ovk1gwgkxf3n2i	DLV/11/2025/0049	cmi2gbmqv00jfk1gw79apjnig	cmgm48o4n0004k1ymnqg3muxa	2025-11-17 00:00:00	DELIVERED	2025-11-17 07:14:46.254		\N	2025-11-17 07:14:16.832	2025-11-17 07:14:47.39	\N
cmi6vejpx00pbk1jvkitr0s9v	DLV/11/2025/0083	cmi6rggen00lek1jvbggbaodt	cmgm48o4n0004k1ymnqg3muxa	2025-11-20 00:00:00	DELIVERED	2025-11-20 03:48:39.292		\N	2025-11-20 03:27:16.054	2025-11-27 09:54:30.134	\N
cmi427qim001jk1jvuioq8ffx	DLV/11/2025/0059	cmi3wksr100u1k1gwcsebjdow	cmgm48o4n0004k1ymnqg3muxa	2025-11-18 00:00:00	DELIVERED	2025-11-18 04:14:51.445		\N	2025-11-18 04:14:37.054	2025-11-18 04:14:54.119	\N
cmi2u39jb00p7k1gwulvmht8j	DLV/11/2025/0051	cmi2iizw100ldk1gw6qf5j469	cmgm48o4n0004k1ymnqg3muxa	2025-11-17 00:00:00	DELIVERED	2025-11-17 07:39:49.598		\N	2025-11-17 07:39:25.319	2025-11-17 07:39:58.242	\N
cmi2pch2b00ntk1gwjc4p3ore	DLV/11/2025/0045	cmi2g8jvh00j3k1gw3mem5fjv	cmgm48o4n0004k1ymnqg3muxa	2025-11-17 00:00:00	DELIVERED	2025-11-17 07:12:15.245		\N	2025-11-17 05:26:36.897	2025-11-18 01:30:26.74	\N
cmi3we75100rzk1gw9kotz98g	DLV/11/2025/0054	cmi2gdlgx00jrk1gwku1eqxdu	cmgm48o4n0004k1ymnqg3muxa	2025-11-17 00:00:00	DELIVERED	2025-11-18 01:33:02.056		\N	2025-11-18 01:31:40.838	2025-11-18 01:33:05.046	\N
cmi5h4onp00g7k1jv6pgbko5k	DLV/11/2025/0071	cmi5chxts008pk1jvvjt1r5l9	cmgm48o4n0004k1ymnqg3muxa	2025-11-19 00:00:00	DELIVERED	2025-11-19 04:21:20.187		\N	2025-11-19 03:59:55.093	2025-11-19 04:21:24.813	\N
cmi5l9y3g00j2k1jvuuxnemvw	DLV/11/2025/0080	cmi5cm0y300avk1jv5d6gvnmc	cmgm48o4n0004k1ymnqg3muxa	2025-11-19 00:00:00	DELIVERED	2025-11-19 06:46:41.198		\N	2025-11-19 05:55:59.068	2025-11-28 00:08:19.072	\N
cmi428adv001pk1jvlj8561tx	DLV/11/2025/0060	cmi3wknpl00tvk1gwy7s3v4nu	cmgm48o4n0004k1ymnqg3muxa	2025-11-18 00:00:00	DELIVERED	2025-11-18 04:16:35.44		\N	2025-11-18 04:15:02.804	2025-11-18 04:16:37.769	\N
cmi2t84b000p0k1gwyoe3y1l9	DLV/11/2025/0050	cmi2gc1iq00jlk1gwn2kbgkxw	cmgm48o4n0004k1ymnqg3muxa	2025-11-17 00:00:00	DELIVERED	2025-11-17 07:15:35.361		\N	2025-11-17 07:15:12.204	2025-11-27 09:49:10.19	\N
cmi42zf61003rk1jvuu6sp85f	DLV/11/2025/0062	cmi3wkwil00ubk1gwdfriv8pz	cmgm48o4n0004k1ymnqg3muxa	2025-11-18 00:00:00	DELIVERED	2025-11-18 04:46:19.253		\N	2025-11-18 04:36:08.713	2025-11-18 04:46:21.938	\N
cmi3zxgpw0001k1jv260zhahe	DLV/11/2025/0055	cmi3wlheg00vxk1gwc006rc39	cmgm48o4n0004k1ymnqg3muxa	2025-11-18 00:00:00	DELIVERED	2025-11-18 03:15:59.655		\N	2025-11-18 03:10:38.563	2025-11-18 03:16:04.259	\N
cmi428l9x001sk1jvyuzood1u	DLV/11/2025/0061	cmi3wl95t00v9k1gwbez7lz8r	cmgm48o4n0004k1ymnqg3muxa	2025-11-18 00:00:00	DELIVERED	2025-11-18 04:46:43.893		\N	2025-11-18 04:15:16.917	2025-11-18 04:46:46.712	\N
cmi47yplk005bk1jv6xswh6l8	DLV/11/2025/0067	cmi3wle0400vfk1gwyudx90ib	cmgm48o4n0004k1ymnqg3muxa	2025-11-18 00:00:00	DELIVERED	2025-11-18 07:27:32.474	Net	\N	2025-11-18 06:55:33.657	2025-11-18 07:28:08.694	\N
cmi43pal50044k1jvb337973w	DLV/11/2025/0063	cmi3wjyaz00szk1gw4tkz91q2	cmgm48o4n0004k1ymnqg3muxa	2025-11-18 00:00:00	DELIVERED	2025-11-18 06:02:34.641		\N	2025-11-18 04:56:15.833	2025-11-18 06:02:37.318	\N
cmi5gx0pp00fhk1jvzvjxf6eb	DLV/11/2025/0070	cmi5cizcn009hk1jvl2p4rt9n	cmgm48o4n0004k1ymnqg3muxa	2025-11-19 00:00:00	DELIVERED	2025-11-19 04:27:31.343		\N	2025-11-19 03:53:57.47	2025-11-19 04:27:33.798	\N
cmi461vho004ok1jviiygskiw	DLV/11/2025/0064	cmi3wllwn00wfk1gwqv6rbvz7	cmgm48o4n0004k1ymnqg3muxa	2025-11-18 00:00:00	DELIVERED	2025-11-18 06:09:21.131		\N	2025-11-18 06:02:02.027	2025-11-18 06:09:24.143	\N
cmi5l7cuu00ikk1jv1b6lmckz	DLV/11/2025/0077	cmi5ct4fl00dnk1jvynevbf1m	cmgm48o4n0004k1ymnqg3muxa	2025-11-19 00:00:00	DELIVERED	2025-11-19 05:54:37.215		\N	2025-11-19 05:53:58.23	2025-11-27 09:42:45.284	\N
cmi5gfekg00f9k1jvj56enh87	DLV/11/2025/0068	cmi5cltwl00apk1jvrdp9zunt	cmgm48o4n0004k1ymnqg3muxa	2025-11-19 00:00:00	DELIVERED	2025-11-19 03:53:13.719		\N	2025-11-19 03:40:15.616	2025-11-19 03:53:16.713	\N
cmi5j21qo00hxk1jvrnosfxm9	DLV/11/2025/0075	cmi5ci8th0095k1jv9i0dh39x	cmgm48o4n0004k1ymnqg3muxa	2025-11-19 00:00:00	DELIVERED	2025-11-19 04:54:09.336		\N	2025-11-19 04:53:51.313	2025-11-19 04:54:12.585	\N
cmi5hhx4p00gsk1jvofbl0eho	DLV/11/2025/0074	cmi5ci3ck008vk1jvwfq9wy06	cmgm48o4n0004k1ymnqg3muxa	2025-11-19 00:00:00	DELIVERED	2025-11-19 04:20:50.752		\N	2025-11-19 04:10:12.602	2025-11-19 04:20:53.895	\N
cmi5gwqc800fek1jv7p9uxcx1	DLV/11/2025/0069	cmi5citac009bk1jvudykwjxo	cmgm48o4n0004k1ymnqg3muxa	2025-11-19 00:00:00	DELIVERED	2025-11-19 04:28:11.455		\N	2025-11-19 03:53:44.024	2025-11-19 04:28:13.226	\N
cmi5h59um00gdk1jv4u6d8bs9	DLV/11/2025/0073	cmi5chsri008fk1jv9t6i6dq3	cmgm48o4n0004k1ymnqg3muxa	2025-11-19 00:00:00	DELIVERED	2025-11-19 04:52:44.162		\N	2025-11-19 04:00:22.559	2025-11-19 04:52:48.05	\N
cmi5l96mk00ixk1jv0la1a24k	DLV/11/2025/0079	cmi5cmvxn00b5k1jvbr1za6o0	cmgm48o4n0004k1ymnqg3muxa	2025-11-19 00:00:00	DELIVERED	2025-11-19 05:55:36.305		\N	2025-11-19 05:55:23.469	2025-11-19 05:55:37.534	\N
cmi5ja5ym00i7k1jv3x0r5t2k	DLV/11/2025/0076	cmi5cjzt7009zk1jvuru6onwr	cmgm48o4n0004k1ymnqg3muxa	2025-11-19 00:00:00	DELIVERED	2025-11-19 05:54:08.141		\N	2025-11-19 05:00:10.03	2025-11-19 05:54:19.39	\N
cmi5l8il000isk1jv68sz5h5y	DLV/11/2025/0078	cmi5cj5qa009nk1jvj1k5z92v	cmgm48o4n0004k1ymnqg3muxa	2025-11-19 00:00:00	DELIVERED	2025-11-19 05:55:06.374		\N	2025-11-19 05:54:52.309	2025-11-19 05:55:08.222	\N
cmi3we1jq00rvk1gwea82jwxg	DLV/11/2025/0053	cmi2u6ypa00pnk1gwjlzsyr4r	cmgm48o4n0004k1ymnqg3muxa	2025-11-18 00:00:00	DELIVERED	2025-11-18 01:33:27.338		\N	2025-11-18 01:31:33.591	2025-11-28 08:36:50.565	\N
cmi6vdrfa00p5k1jv0bw4ncem	DLV/11/2025/0082	cmi6rm7ps00m6k1jv0u3u4qo4	cmgm48o4n0004k1ymnqg3muxa	2025-11-20 00:00:00	DELIVERED	2025-11-20 03:26:54.268		\N	2025-11-20 03:26:39.382	2025-11-20 03:26:58.818	\N
cmi5n3j6w00jik1jvvjclllbi	DLV/11/2025/0081	cmi5cqrla00clk1jvc9tv977z	cmgm48o4n0004k1ymnqg3muxa	2025-11-19 00:00:00	DELIVERED	2025-11-19 08:36:10.411		\N	2025-11-19 06:46:59.048	2025-11-19 08:36:12.902	\N
cmi6w5q0400pnk1jvms8ov2cr	DLV/11/2025/0084	cmi6rraqy00nsk1jvrgydte7b	cmgm48o4n0004k1ymnqg3muxa	2025-11-20 00:00:00	DELIVERED	2025-11-20 03:49:00.924		\N	2025-11-20 03:48:23.908	2025-11-20 03:49:07.63	\N
cmi6wmppj00psk1jv1tid4wr7	DLV/11/2025/0085	cmi6riwca00lqk1jvwapta0t7	cmgm48o4n0004k1ymnqg3muxa	2025-11-20 00:00:00	DELIVERED	2025-11-20 04:23:59.357		\N	2025-11-20 04:01:36.679	2025-11-20 04:24:03.013	\N
cmi47hglz0054k1jvk6lplnm1	DLV/11/2025/0066	cmi3wl02o00uhk1gwmkoj3f4k	cmgm48o4n0004k1ymnqg3muxa	2025-11-18 00:00:00	DELIVERED	2025-11-18 06:55:20.477		\N	2025-11-18 06:42:08.855	2025-11-25 14:02:25.18	\N
cmi6xf4fy00q1k1jv7l3rs035	DLV/11/2025/0086	cmi6rihmr00lkk1jvyp7ou4td	cmgm48o4n0004k1ymnqg3muxa	2025-11-20 00:00:00	DELIVERED	2025-11-20 04:25:25.143		\N	2025-11-20 04:23:42.141	2025-11-21 09:40:57.78	\N
cmi6xt2y100q8k1jvqm3am305	DLV/11/2025/0087	cmi6rs6h000nyk1jvsln4h8rt	cmgm48o4n0004k1ymnqg3muxa	2025-11-20 00:00:00	DELIVERED	2025-11-20 04:34:52.106		\N	2025-11-20 04:34:33.385	2025-11-20 04:41:44.459	\N
cmi6yrsn400qdk1jvnfehc2zj	DLV/11/2025/0088	cmi6rqtrg00nmk1jv6s3v8yqm	cmgm48o4n0004k1ymnqg3muxa	2025-11-20 00:00:00	DELIVERED	2025-11-20 05:02:01.445		\N	2025-11-20 05:01:32.992	2025-11-20 05:02:04.014	\N
cmi6yszhk00qik1jv771xyph0	DLV/11/2025/0089	cmi6rsxka00o4k1jvotasd9gn	cmgm48o4n0004k1ymnqg3muxa	2025-11-20 00:00:00	DELIVERED	2025-11-20 05:02:42.969		\N	2025-11-20 05:02:28.521	2025-11-20 05:02:44.998	\N
cmiea8kzi00cik1pyo6vf6rio	DLV/11/2025/0112	cmidwz1pi00b1k1pymv3zoy9s	cmgm48o4n0004k1ymnqg3muxa	2025-11-25 00:00:00	DELIVERED	2025-11-25 07:57:06.295		\N	2025-11-25 07:56:55.23	2025-12-04 02:34:08.915	\N
cmi71sbk700r0k1jvc4o4smgn	DLV/11/2025/0090	cmi6rnb5000muk1jvg2aq9uc0	cmgm48o4n0004k1ymnqg3muxa	2025-11-20 00:00:00	DELIVERED	2025-11-20 06:26:15.437		\N	2025-11-20 06:25:56.359	2025-11-20 06:26:17.87	\N
cmieae3uh00ddk1py7r00nkq9	DLV/11/2025/0118	cmidwwwea00alk1pykha830x4	cmgm48o4n0004k1ymnqg3muxa	2025-11-25 00:00:00	DELIVERED	2025-11-25 08:01:30.511		\N	2025-11-25 08:01:12.953	2025-11-29 08:30:05.012	\N
cmi8azcgu014xk1jvj0ut515k	DLV/11/2025/0092	cmi868rkp00trk1jvpnr3fwkt	cmgm48o4n0004k1ymnqg3muxa	2025-11-21 00:00:00	DELIVERED	2025-11-21 03:31:29.886		\N	2025-11-21 03:31:06.846	2025-11-21 03:31:33.886	\N
cmi9rlp8b003lk1pycx45d600	DLV/11/2025/0102	cmi9lai8i0025k1pyeruyqe7z	cmgm48o4n0004k1ymnqg3muxa	2025-11-22 00:00:00	DELIVERED	2025-11-22 06:05:16.763		\N	2025-11-22 04:04:09.851	2025-11-22 06:05:19.406	\N
cmi8b0eoh015kk1jvrrs6kodg	DLV/11/2025/0093	cmi86649l00tbk1jv29wa7kcb	cmgm48o4n0004k1ymnqg3muxa	2025-11-21 00:00:00	DELIVERED	2025-11-21 03:32:20.978		\N	2025-11-21 03:31:56.369	2025-11-21 03:32:33.011	\N
cmi8b1nvi016ik1jvdl2cx3jj	DLV/11/2025/0094	cmi866ln000tlk1jve3uh3uic	cmgm48o4n0004k1ymnqg3muxa	2025-11-21 00:00:00	DELIVERED	2025-11-21 03:33:17.298		\N	2025-11-21 03:32:54.942	2025-11-21 03:33:20.944	\N
cmicslw6h007sk1pyzr71b8ml	DLV/11/2025/0110	cmiazk4p00054k1pyv8aaooyn	cmgm48o4n0004k1ymnqg3muxa	2025-11-24 00:00:00	DELIVERED	2025-11-24 07:01:08.662		\N	2025-11-24 06:55:37.001	2025-11-24 07:01:11.569	\N
cmi8d1oal016yk1jv2mdng45d	DLV/11/2025/0095	cmi86945500u5k1jv48vtx6bt	cmgm48o4n0004k1ymnqg3muxa	2025-11-21 00:00:00	DELIVERED	2025-11-21 04:29:09.54		\N	2025-11-21 04:28:54.717	2025-11-21 04:29:11.447	\N
cmick00e60060k1pyhacjj1rm	DLV/11/2025/0103	cmiazj04z004uk1pynbuhm7ck	cmgm48o4n0004k1ymnqg3muxa	2025-11-24 00:00:00	DELIVERED	2025-11-24 02:54:55.638		\N	2025-11-24 02:54:39.1	2025-11-24 02:54:58.861	\N
cmi8d36gp0178k1jvflpjxayy	DLV/11/2025/0097	cmi86rkp500vnk1jvrjhs03bk	cmgm48o4n0004k1ymnqg3muxa	2025-11-21 00:00:00	DELIVERED	2025-11-21 04:30:31.772		\N	2025-11-21 04:30:04.921	2025-11-21 04:30:34.064	\N
cmi8d2a8j0173k1jvk0oqpdj7	DLV/11/2025/0096	cmi86hjev00uhk1jveq9iv66v	cmgm48o4n0004k1ymnqg3muxa	2025-11-21 00:00:00	DELIVERED	2025-11-21 04:29:42.289		\N	2025-11-21 04:29:23.155	2025-11-21 09:41:50.015	\N
cmick0pqz0066k1pyakvdzoj4	DLV/11/2025/0104	cmiazkgqs005ek1pyilc95571	cmgm48o4n0004k1ymnqg3muxa	2025-11-24 00:00:00	DELIVERED	2025-11-24 02:55:28.889		\N	2025-11-24 02:55:11.963	2025-11-24 02:55:33.984	\N
cmi8d47yo017ek1jvh29o4qf7	DLV/11/2025/0098	cmi86qc1k00v7k1jvt6ytz3c4	cmgm48o4n0004k1ymnqg3muxa	2025-11-21 00:00:00	DELIVERED	2025-11-21 10:56:33.398		\N	2025-11-21 04:30:53.52	2025-11-28 08:05:50.805	\N
cmi8qwqrx000lk1pyoji2gb66	DLV/11/2025/0099	cmi6rwab900oqk1jv0tvjgte0	cmgm48o4n0004k1ymnqg3muxa	2025-11-21 00:00:00	DELIVERED	2025-11-21 10:57:21.56		\N	2025-11-21 10:56:59.277	2025-11-21 10:57:25.924	\N
cmieabmb300cwk1pydks3ocgb	DLV/11/2025/0115	cmidww1pb00afk1pyslsil3lk	cmgm48o4n0004k1ymnqg3muxa	2025-11-25 00:00:00	DELIVERED	2025-11-25 07:59:40.079		\N	2025-11-25 07:59:16.912	2025-11-25 07:59:42.144	\N
cmi9ozw4g002yk1pyx1015u4g	DLV/11/2025/0100	cmi9ov8s3002sk1pyqv1qu38h	cmgm48o4n0004k1ymnqg3muxa	2025-11-22 00:00:00	DELIVERED	2025-11-22 02:51:34.491		\N	2025-11-22 02:51:13.121	2025-11-22 02:51:36.867	\N
cmicnlqkk006gk1pyic4y6s3x	DLV/11/2025/0106	cmi8g5c4i018dk1jv11wr22b6	cmgm48o4n0004k1ymnqg3muxa	2025-11-24 00:00:00	DELIVERED	2025-11-24 04:35:51.028		\N	2025-11-24 04:35:31.65	2025-11-24 04:35:53.829	\N
cmieaeuh400dgk1pyy3i8eoki	DLV/11/2025/0119	cmidx09fy00blk1pyfne6jjjb	cmgm48o4n0004k1ymnqg3muxa	2025-11-25 00:00:00	DELIVERED	2025-11-25 08:02:10.244		\N	2025-11-25 08:01:47.464	2025-11-25 08:02:12.125	\N
cmicnpb03006lk1pyypfd6yoc	DLV/11/2025/0107	cmib090ks005uk1pylhm5po2n	cmgm48o4n0004k1ymnqg3muxa	2025-11-24 00:00:00	DELIVERED	2025-11-24 04:38:39.425		\N	2025-11-24 04:38:18.1	2025-11-24 04:38:41.937	\N
cmiea7pl900cfk1pyy4ly74fb	DLV/11/2025/0111	cmidwv9n500a9k1pyqc76on6r	cmgm48o4n0004k1ymnqg3muxa	2025-11-25 00:00:00	DELIVERED	2025-11-25 07:56:35.183		\N	2025-11-25 07:56:14.539	2025-12-04 08:43:36.801	\N
cmicnqbut006qk1pyc1koftje	DLV/11/2025/0108	cmi8g55em0187k1jvficbnp9a	cmgm48o4n0004k1ymnqg3muxa	2025-11-24 00:00:00	DELIVERED	2025-11-24 04:39:27.311		\N	2025-11-24 04:39:05.861	2025-11-24 04:39:33.147	\N
cmieacfjj00d1k1pyp8egjm6l	DLV/11/2025/0116	cmidwt0hs009jk1pyky9k6yd4	cmgm48o4n0004k1ymnqg3muxa	2025-11-25 00:00:00	DELIVERED	2025-11-25 08:00:12.717		\N	2025-11-25 07:59:54.799	2025-11-25 08:00:15.214	\N
cmicnr7bp006vk1py7cr09x73	DLV/11/2025/0109	cmi8g5k3e018jk1jv4jisozsb	cmgm48o4n0004k1ymnqg3muxa	2025-11-24 00:00:00	DELIVERED	2025-11-24 04:40:00.452		\N	2025-11-24 04:39:46.646	2025-11-24 04:40:02.123	\N
cmiea95gb00cmk1pyem4iyi63	DLV/11/2025/0113	cmiaziqis004ok1pyzu894yyj	cmgm48o4n0004k1ymnqg3muxa	2025-11-25 00:00:00	DELIVERED	2025-11-25 07:57:50.505		\N	2025-11-25 07:57:21.755	2025-11-25 07:57:54.587	\N
cmick1vra006bk1py52guja2n	DLV/11/2025/0105	cmiaziad6004ik1pyw3e35wfp	cmgm48o4n0004k1ymnqg3muxa	2025-11-24 00:00:00	DELIVERED	2025-11-24 02:56:22.619		\N	2025-11-24 02:56:06.406	2025-11-25 07:58:40.68	\N
cmieaa76g00crk1pyf0ptl81y	DLV/11/2025/0114	cmidwug5q00a3k1py8tylyy8t	cmgm48o4n0004k1ymnqg3muxa	2025-11-25 00:00:00	DELIVERED	2025-11-25 07:59:02.109		\N	2025-11-25 07:58:10.648	2025-11-25 07:59:03.606	\N
cmiead7v700d8k1pyw18mod5z	DLV/11/2025/0117	cmidwtzif009xk1pyntze15s2	cmgm48o4n0004k1ymnqg3muxa	2025-11-25 00:00:00	DELIVERED	2025-11-25 08:00:51.014		\N	2025-11-25 08:00:31.508	2025-11-25 08:00:56.048	\N
cmi9rky8b003ek1pyfoj0smmf	DLV/11/2025/0101	cmi9l773u001jk1pyni2tzrtf	cmgm48o4n0004k1ymnqg3muxa	2025-11-22 00:00:00	DELIVERED	2025-11-22 04:03:51.472		\N	2025-11-22 04:03:34.858	2025-12-04 02:28:40.474	\N
cmieafnrg00dlk1pyk17w6eek	DLV/11/2025/0120	cmidwzapy00bbk1pyhhj3tu1v	cmgm48o4n0004k1ymnqg3muxa	2025-11-25 00:00:00	DELIVERED	2025-11-25 08:02:52.864		\N	2025-11-25 08:02:25.421	2025-11-25 08:02:54.917	\N
cmifez5wx00gwk1pyg7kkfvkw	DLV/11/2025/0121	cmifbl5mk00fok1pynn6nuw66	cmgm48o4n0004k1ymnqg3muxa	2025-11-26 00:00:00	DELIVERED	2025-11-26 03:01:29.059		\N	2025-11-26 02:57:20.048	2025-11-26 03:01:31.396	\N
cmiflbbpc00iak1pyxk6b8hzu	DLV/11/2025/0125	cmifbn87500gqk1pyon6jmoiz	cmgm48o4n0004k1ymnqg3muxa	2025-11-26 00:00:00	DELIVERED	2025-11-26 05:55:02.159		\N	2025-11-26 05:54:45.121	2025-11-26 05:55:04.907	\N
cmifl97h900hrk1pyu9vpm6pt	DLV/11/2025/0122	cmidwy45q00ark1pya816gzu8	cmgm48o4n0004k1ymnqg3muxa	2025-11-26 00:00:00	DELIVERED	2025-11-26 05:53:54.397		\N	2025-11-26 05:53:06.332	2025-11-26 05:53:56.654	\N
cmifl9ghx00hvk1pyuimtuy6y	DLV/11/2025/0123	cmifbhi4300f8k1pyrd3wdb76	cmgm48o4n0004k1ymnqg3muxa	2025-11-26 00:00:00	DELIVERED	2025-11-26 05:54:13.976		\N	2025-11-26 05:53:18.021	2025-11-26 05:54:16.193	\N
cmifl9pg600hzk1pycsb35snm	DLV/11/2025/0124	cmifbm0ul00g2k1pyal0oc9yd	cmgm48o4n0004k1ymnqg3muxa	2025-11-26 00:00:00	DELIVERED	2025-11-26 05:54:29.7		\N	2025-11-26 05:53:29.623	2025-11-26 05:54:32.964	\N
cmiflc2j600ifk1pywqwomwlr	DLV/11/2025/0126	cmifbmzqo00ggk1py62v91vwb	cmgm48o4n0004k1ymnqg3muxa	2025-11-26 00:00:00	DELIVERED	2025-11-26 05:55:34.965		\N	2025-11-26 05:55:19.891	2025-12-02 11:36:55.953	\N
cmigs771h00mak1pygjb1x9rf	DLV/11/2025/0127	cmigrag7j00lck1py49k17etf	cmgm48o4n0004k1ymnqg3muxa	2025-11-27 00:00:00	DELIVERED	2025-11-27 01:55:36.09		\N	2025-11-27 01:55:15.941	2025-11-27 01:55:38.224	\N
cmigxv2qi00nik1py383e9b30	DLV/11/2025/0128	cmifbh2se00f2k1pyltc43ied	cmgm48o4n0004k1ymnqg3muxa	2025-11-27 00:00:00	DELIVERED	2025-11-27 04:34:02.118		\N	2025-11-27 04:33:48.187	2025-11-27 04:34:05.47	\N
cmigxvxr400nnk1pywstb93zw	DLV/11/2025/0129	cmigr5pjd00k6k1pyuat2t197	cmgm48o4n0004k1ymnqg3muxa	2025-11-27 00:00:00	DELIVERED	2025-11-27 04:34:41.081		\N	2025-11-27 04:34:28.384	2025-11-27 04:35:07.12	\N
cmi73pfqi00r6k1jvjm0wg8oh	DLV/11/2025/0091	cmi6ro7p300n4k1jvesuqurbf	cmgm48o4n0004k1ymnqg3muxa	2025-11-20 00:00:00	DELIVERED	2025-11-20 07:20:01.534		\N	2025-11-20 07:19:41.033	2025-11-27 09:51:49.531	\N
cmigz6p8c00otk1py05qxfrbw	DLV/11/2025/0130	cmigr3eyp00jok1pyppplu8jp	cmgm48o4n0004k1ymnqg3muxa	2025-11-27 00:00:00	DELIVERED	2025-11-27 05:11:04.417		\N	2025-11-27 05:10:50.173	2025-11-27 05:11:10.67	\N
cmigz89ri00oyk1py2bwduqit	DLV/11/2025/0131	cmigr7igp00kik1pydbzxd4xh	cmgm48o4n0004k1ymnqg3muxa	2025-11-27 00:00:00	DELIVERED	2025-11-27 05:12:18.214		\N	2025-11-27 05:12:03.438	2025-11-27 05:12:22.046	\N
cmijxqq4b010kk1pyzh19mpe4	DLV/11/2025/0149	cmiibm4vb00v8k1pysv367p89	cmgm48o4n0004k1ymnqg3muxa	2025-11-29 00:00:00	DELIVERED	2025-11-29 06:53:59.179		\N	2025-11-29 06:53:43.739	2025-11-29 06:54:01.34	\N
cmimpjde3015mk1py7vv6m06r	DLV/12/2025/0003	cmilsqvsj0133k1py5nb0ywev	cmgm48o4n0004k1ymnqg3muxa	2025-12-01 00:00:00	DELIVERED	2025-12-01 05:27:40.403		\N	2025-12-01 05:27:22.251	2025-12-07 02:50:47.395	\N
cmiihnlzv00wpk1py3gqhr0yz	DLV/11/2025/0142	cmigywkqn00o9k1pyvmrd82yr	cmgm48o4n0004k1ymnqg3muxa	2025-11-28 00:00:00	DELIVERED	2025-11-28 06:36:12.121		\N	2025-11-28 06:35:38.396	2025-11-28 06:36:13.794	\N
cmigzb7h300p9k1pyjgipy7o4	DLV/11/2025/0133	cmigr4cpm00k0k1py7vxssieu	cmgm48o4n0004k1ymnqg3muxa	2025-11-27 00:00:00	DELIVERED	2025-11-27 05:14:38.935		\N	2025-11-27 05:14:20.439	2025-11-27 05:14:41.234	\N
cmigzbx8o00pek1py49ekvs9p	DLV/11/2025/0134	cmigr8ajm00kwk1pysc57fa53	cmgm48o4n0004k1ymnqg3muxa	2025-11-27 00:00:00	DELIVERED	2025-11-27 05:15:17.499		\N	2025-11-27 05:14:53.833	2025-11-27 05:15:21.575	\N
cmigzdfzs00pjk1pyp8lqf1m4	DLV/11/2025/0135	cmifbk7ra00fik1py1p5dfrem	cmgm48o4n0004k1ymnqg3muxa	2025-11-27 00:00:00	DELIVERED	2025-11-27 05:16:18.963		\N	2025-11-27 05:16:04.793	2025-11-27 05:16:21.799	\N
cmiihp9i800wvk1pyb26fazlj	DLV/11/2025/0143	cmii64yb100rck1pys55xvnkq	cmgm48o4n0004k1ymnqg3muxa	2025-11-28 00:00:00	DELIVERED	2025-11-28 06:37:17.845		\N	2025-11-28 06:36:55.521	2025-11-28 06:37:21.326	\N
cmih4112c00psk1pyw52rj5a2	DLV/11/2025/0136	cmigr29qk00jik1pysqbaeg8o	cmgm48o4n0004k1ymnqg3muxa	2025-11-27 00:00:00	DELIVERED	2025-11-27 07:26:39.667		\N	2025-11-27 07:26:23.651	2025-11-27 07:26:41.642	\N
cmih41vbl00pxk1pyicbkuxsn	DLV/11/2025/0137	cmigr400h00juk1py2xn2lge9	cmgm48o4n0004k1ymnqg3muxa	2025-11-27 00:00:00	DELIVERED	2025-11-27 07:27:17.438		\N	2025-11-27 07:27:02.865	2025-11-27 07:27:19.386	\N
cmijxrdy7010qk1py8yq8n3mx	DLV/11/2025/0150	cmiibnv0h00vnk1py9pa4xapw	cmgm48o4n0004k1ymnqg3muxa	2025-11-29 00:00:00	DELIVERED	2025-11-29 06:54:30.807		\N	2025-11-29 06:54:14.624	2025-11-29 06:54:33.037	\N
cmijpcy0x00zck1py4nuhymf4	DLV/11/2025/0145	cmiibgo1m00tzk1pyb3rie6b5	cmgm48o4n0004k1ymnqg3muxa	2025-11-29 00:00:00	DELIVERED	2025-11-29 02:59:30.238		\N	2025-11-29 02:59:03.873	2025-11-29 02:59:32.475	\N
cmiihk74700w7k1py0dr7rrao	DLV/11/2025/0138	cmigyvzjc00o3k1pytkoso6ar	cmgm48o4n0004k1ymnqg3muxa	2025-11-28 00:00:00	DELIVERED	2025-11-28 06:33:16.145		\N	2025-11-28 06:32:59.142	2025-11-28 06:33:19.161	\N
cmimpmcuq0162k1pypov073ij	DLV/12/2025/0006	cmilsqggp012nk1py6i1x65b3	cmgm48o4n0004k1ymnqg3muxa	2025-12-01 00:00:00	DELIVERED	2025-12-01 05:30:14.522		\N	2025-12-01 05:29:41.523	2025-12-10 06:25:45.231	\N
cmiilbvxk00x6k1pyusr6xru3	DLV/11/2025/0144	cmigxh5sr00msk1pyf00u9g1w	owner123	2025-11-28 00:00:00	DELIVERED	2025-11-29 02:59:41.737		\N	2025-11-28 08:18:29.865	2025-11-29 02:59:45.249	\N
cmiihly8p00wgk1py2urpmcvu	DLV/11/2025/0140	cmigxhz4z00myk1py01p01m1f	cmgm48o4n0004k1ymnqg3muxa	2025-11-28 00:00:00	DELIVERED	2025-11-28 06:34:54.423		\N	2025-11-28 06:34:20.953	2025-11-28 06:34:56.442	\N
cmimpi69a015hk1pyss1vqe05	DLV/12/2025/0002	cmilsr4mt013hk1pyaertfv4d	cmgm48o4n0004k1ymnqg3muxa	2025-12-01 00:00:00	DELIVERED	2025-12-01 05:26:53.662		\N	2025-12-01 05:26:26.35	2025-12-01 05:26:59.065	\N
cmiihmwpj00wkk1py14c6nopz	DLV/11/2025/0141	cmii65fut00rsk1pyvz1ehqqn	cmgm48o4n0004k1ymnqg3muxa	2025-11-28 00:00:00	DELIVERED	2025-11-28 06:35:19.929		\N	2025-11-28 06:35:05.623	2025-11-28 06:35:22.087	\N
cmijxs1vy010vk1pyj5vtis8z	DLV/11/2025/0151	cmijm14fv00xuk1pypgydhvv8	cmgm48o4n0004k1ymnqg3muxa	2025-11-29 00:00:00	DELIVERED	2025-11-29 06:54:59.086		\N	2025-11-29 06:54:45.646	2025-11-29 06:55:00.877	\N
cmijxsruj0111k1pyj315d8u9	DLV/11/2025/0152	cmijm1p4300y4k1py9q5tki0w	cmgm48o4n0004k1ymnqg3muxa	2025-11-29 00:00:00	DELIVERED	2025-11-29 06:55:32.315		\N	2025-11-29 06:55:19.291	2025-11-29 06:55:33.864	\N
cmijxozgs010ak1py8teh28j0	DLV/11/2025/0147	cmiibh03l00u7k1pygl9v59si	cmgm48o4n0004k1ymnqg3muxa	2025-11-29 00:00:00	DELIVERED	2025-11-29 06:52:53.803		\N	2025-11-29 06:52:22.539	2025-11-29 06:52:56.99	\N
cmijxtdt20116k1pycmpuwtyy	DLV/11/2025/0153	cmijm3atw00ywk1py30hqm8jd	cmgm48o4n0004k1ymnqg3muxa	2025-11-29 00:00:00	DELIVERED	2025-11-29 06:56:03.625		\N	2025-11-29 06:55:47.75	2025-11-29 06:56:05.483	\N
cmijxq1ct010fk1pyc462tdvu	DLV/11/2025/0148	cmiiblszu00v2k1py6m9o4uma	cmgm48o4n0004k1ymnqg3muxa	2025-11-29 00:00:00	DELIVERED	2025-11-29 06:53:29.17		\N	2025-11-29 06:53:11.645	2025-11-29 06:53:30.757	\N
cmijxu2vc011dk1pyzcsupbyq	DLV/11/2025/0154	cmijm2nc200ygk1py4adog8fk	cmgm48o4n0004k1ymnqg3muxa	2025-11-29 00:00:00	DELIVERED	2025-11-29 06:56:49.917		\N	2025-11-29 06:56:20.232	2025-12-08 02:43:04.974	\N
cmiihkuz500wck1py764r7dd5	DLV/11/2025/0139	cmigyxhby00ojk1pyh2e0j2da	cmgm48o4n0004k1ymnqg3muxa	2025-11-28 00:00:00	DELIVERED	2025-11-28 06:33:50.295		\N	2025-11-28 06:33:30.066	2025-12-08 02:43:43.852	\N
cmik0uiyo011lk1pylx3gysjn	DLV/11/2025/0155	cmijm2a3k00yak1py8ebwd3k9	owner123	2025-11-29 00:00:00	DELIVERED	2025-11-29 08:20:54.567		\N	2025-11-29 08:20:39.936	2025-11-29 08:20:57.669	\N
cmimpkb2u015rk1pyfjpzkq8d	DLV/12/2025/0004	cmimhkd4o014ok1pyrcopajyb	cmgm48o4n0004k1ymnqg3muxa	2025-12-01 00:00:00	DELIVERED	2025-12-01 05:28:25.021		\N	2025-12-01 05:28:05.91	2025-12-01 05:28:26.967	\N
cmijs8bvq00zlk1pyx4y0jazs	DLV/11/2025/0146	cmijm2wcr00yqk1py4a51fqky	owner123	2025-11-29 00:00:00	DELIVERED	2025-11-29 04:19:40.97		\N	2025-11-29 04:19:27.397	2025-12-02 02:04:54.496	\N
cmimplewx015wk1py5iwcmzql	DLV/12/2025/0005	cmilsris9013tk1pyzzyfhbap	cmgm48o4n0004k1ymnqg3muxa	2025-12-01 00:00:00	DELIVERED	2025-12-01 05:29:16.325		\N	2025-12-01 05:28:57.538	2025-12-01 05:29:18.823	\N
cmimu2osi016bk1py31nqilie	DLV/12/2025/0007	cmilsr9f7013nk1pyv1plgncl	cmgm48o4n0004k1ymnqg3muxa	2025-12-01 00:00:00	DELIVERED	2025-12-01 07:34:40.411		\N	2025-12-01 07:34:21.953	2025-12-01 07:34:49.887	\N
cmio8jkv701aik1py6s8nna46	DLV/12/2025/0010	cminzunws018yk1pywqfks3j6	cmgm48o4n0004k1ymnqg3muxa	2025-12-02 00:00:00	DELIVERED	2025-12-02 07:07:40.029		\N	2025-12-02 07:07:10.819	2025-12-02 07:07:42.16	\N
cmimu3q1e016ik1pyz8ptjgt6	DLV/12/2025/0008	cmimdhd9s014bk1pyxs64d6d8	cmgm48o4n0004k1ymnqg3muxa	2025-12-01 00:00:00	DELIVERED	2025-12-01 07:35:42.543		\N	2025-12-01 07:35:10.226	2025-12-01 07:35:49.589	\N
cmio8kmug01ank1pyjfvftki3	DLV/12/2025/0011	cminwmww6017sk1py5gqknjwr	cmgm48o4n0004k1ymnqg3muxa	2025-12-02 00:00:00	DELIVERED	2025-12-02 07:08:21.109		\N	2025-12-02 07:08:00.04	2025-12-02 07:08:28.575	\N
cmio8i4qk01aek1py76t6c9t3	DLV/12/2025/0009	cmilsqpvc012tk1py24v7rlbc	cmgm48o4n0004k1ymnqg3muxa	2025-12-02 00:00:00	DELIVERED	2025-12-02 07:06:38.027		\N	2025-12-02 07:06:03.258	2025-12-02 07:06:46.049	\N
cmipfx4x901f0k1py5jppoyjs	DLV/12/2025/0012	cmipc20ud01euk1pylhnag4om	cmgm48o4n0004k1ymnqg3muxa	2025-12-03 00:00:00	DELIVERED	2025-12-03 03:22:03.669		\N	2025-12-03 03:21:26.828	2025-12-03 03:22:06.036	\N
cmipgnuo501f5k1py2ucr4k0z	DLV/12/2025/0013	cmipbvuiy01dxk1pyvv69v01h	cmgm48o4n0004k1ymnqg3muxa	2025-12-03 00:00:00	DELIVERED	2025-12-03 03:46:26.796		\N	2025-12-03 03:42:13.253	2025-12-03 03:46:28.892	\N
cmipnbchk01fkk1pyycl0akbh	DLV/12/2025/0014	cmipbzfdx01ehk1pymzcx244s	cmgm48o4n0004k1ymnqg3muxa	2025-12-03 00:00:00	DELIVERED	2025-12-03 06:48:51.237		\N	2025-12-03 06:48:27.127	2025-12-03 06:48:54.007	\N
cmipnchxs01fok1pycwp6rdkc	DLV/12/2025/0015	cminwmcw0017ck1pys0jkm0li	cmgm48o4n0004k1ymnqg3muxa	2025-12-03 00:00:00	DELIVERED	2025-12-03 06:49:42.431		\N	2025-12-03 06:49:20.849	2025-12-03 06:49:44.156	\N
cmipndrie01ftk1pyikkyr3jo	DLV/12/2025/0016	cminwmr27017ik1pyqwc59nok	cmgm48o4n0004k1ymnqg3muxa	2025-12-03 00:00:00	DELIVERED	2025-12-03 06:50:43.455		\N	2025-12-03 06:50:19.91	2025-12-03 06:50:46.336	\N
cmiqs8zjr01n8k1pys99dlr26	DLV/12/2025/0017	cminzorn7018jk1pyjaq7dsza	owner123	2025-12-04 00:00:00	DELIVERED	2025-12-04 01:54:28.015		\N	2025-12-04 01:54:21.304	2025-12-04 01:55:26.484	\N
cmimphrwe015ek1pyj2alx29x	DLV/12/2025/0001	cmilsr4mt013hk1pyaertfv4d	cmgm48o4n0004k1ymnqg3muxa	2025-12-01 00:00:00	DELIVERED	2025-12-06 02:28:45.566		\N	2025-12-01 05:26:07.741	2025-12-06 02:28:48.102	\N
cmigza33k00p5k1pywt98i4kw	DLV/11/2025/0132	cmigr9rns00l2k1pypwmwz7jl	cmgm48o4n0004k1ymnqg3muxa	2025-11-27 00:00:00	DELIVERED	2025-11-27 05:13:42.238		\N	2025-11-27 05:13:28.112	2025-12-06 02:07:13.751	\N
cmiqxegbm01nlk1pym9te7zeq	DLV/12/2025/0018	cmiqrejbl01l6k1pynqi3i4zd	cmgm48o4n0004k1ymnqg3muxa	2025-12-04 00:00:00	DELIVERED	2025-12-04 04:19:04.512		\N	2025-12-04 04:18:34.401	2025-12-04 04:19:11.556	\N
cmiqxse3z01nrk1pyfbaxx6wg	DLV/12/2025/0019	cmiqrcfmr01k6k1py6jg8yjzw	cmgm48o4n0004k1ymnqg3muxa	2025-12-04 00:00:00	DELIVERED	2025-12-04 04:29:50.664		\N	2025-12-04 04:29:24.72	2025-12-04 04:30:04.57	\N
cmiqyp7os01nyk1pygsdpnw9h	DLV/12/2025/0020	cmiqrd4ot01kuk1pykwcv0vv3	cmgm48o4n0004k1ymnqg3muxa	2025-12-04 00:00:00	DELIVERED	2025-12-04 04:55:32.749		\N	2025-12-04 04:54:56.044	2025-12-04 04:55:37.733	\N
cmir0b8ho01o4k1pye9qdcvvh	DLV/12/2025/0021	cmiqrct3o01kck1pynheq0vkm	cmgm48o4n0004k1ymnqg3muxa	2025-12-04 00:00:00	DELIVERED	2025-12-04 05:40:33.893		\N	2025-12-04 05:40:03.132	2025-12-04 05:40:41.484	\N
cmir0ct2v01ock1pyzx3tsddr	DLV/12/2025/0022	cmiqrh6me01mqk1pytgmqiztc	cmgm48o4n0004k1ymnqg3muxa	2025-12-04 00:00:00	DELIVERED	2025-12-04 05:41:36.693		\N	2025-12-04 05:41:16.471	2025-12-04 05:41:41.429	\N
cmito2vyi0001k16o9ougqoqk	DLV/12/2025/0037	cmir7obkd01r2k1pyh6lity9z	owner123	2025-12-06 00:00:00	DELIVERED	2025-12-06 02:28:14.022		\N	2025-12-06 02:20:56.778	2025-12-06 02:28:16.308	\N
cmir0dz5501oik1pyzqqeu5kh	DLV/12/2025/0023	cmiqrbnql01jmk1pyez19prkd	cmgm48o4n0004k1ymnqg3muxa	2025-12-04 00:00:00	DELIVERED	2025-12-04 05:42:34.036		\N	2025-12-04 05:42:10.985	2025-12-04 05:42:38.814	\N
cmir18vxy01ook1pykgf01ywo	DLV/12/2025/0024	cmiqrg0fl01m4k1pyn45qcpd0	cmgm48o4n0004k1ymnqg3muxa	2025-12-04 00:00:00	DELIVERED	2025-12-04 06:06:37.533		\N	2025-12-04 06:06:13.175	2025-12-04 06:06:40.385	\N
cmito3iht0004k16oxhcfek9v	DLV/12/2025/0038	cmis762bx01uqk1pyild9uh31	owner123	2025-12-06 00:00:00	DELIVERED	2025-12-06 02:28:22.732		\N	2025-12-06 02:21:25.985	2025-12-06 02:28:26.231	\N
cmir1a05h01otk1py3o0hfc0i	DLV/12/2025/0025	cmiqrfqpv01lyk1pyo9hqgokz	cmgm48o4n0004k1ymnqg3muxa	2025-12-04 00:00:00	DELIVERED	2025-12-04 06:07:41.07		\N	2025-12-04 06:07:05.285	2025-12-04 06:07:44.334	\N
cmir1chtf01p1k1py0pbpytka	DLV/12/2025/0027	cmiqrga1b01mak1pyeok95gbu	cmgm48o4n0004k1ymnqg3muxa	2025-12-04 00:00:00	DELIVERED	2025-12-04 06:09:23.551		\N	2025-12-04 06:09:01.491	2025-12-04 06:09:26.805	\N
cmiwr3n730062k17nq3gvptqe	DLV/12/2025/0045	cmiwharwf002gk17n90zpxjxq	cmgm48o4n0004k1ymnqg3muxa	2025-12-08 00:00:00	DELIVERED	2025-12-08 06:09:14.569		\N	2025-12-08 06:08:49.455	2025-12-08 06:09:17.172	\N
cmiwjxm3x004pk17nowbcqq1f	DLV/12/2025/0039	cmir6kh8i01psk1pykawx0umw	owner123	2025-12-08 00:00:00	DELIVERED	2025-12-08 02:48:42.451		\N	2025-12-08 02:48:10.797	2025-12-08 02:48:47.977	\N
cmir1bvb901oyk1py414ilsfw	DLV/12/2025/0026	cmiqrgmlq01mkk1pyacwkojce	cmgm48o4n0004k1ymnqg3muxa	2025-12-04 00:00:00	DELIVERED	2025-12-04 08:05:33.25		\N	2025-12-04 06:08:32.325	2025-12-04 08:05:50.754	\N
cmiwk3a84004uk17ng6aa0r8e	DLV/12/2025/0040	cmir6ko1e01q4k1pyc0nwxr61	owner123	2025-12-08 00:00:00	DELIVERED	2025-12-08 02:52:45.319		\N	2025-12-08 02:52:35.332	2025-12-08 02:52:46.827	\N
cmiwr5ort0067k17ndkutvdoi	DLV/12/2025/0046	cmiwi4hx30044k17n8g8qamsp	cmgm48o4n0004k1ymnqg3muxa	2025-12-08 00:00:00	DELIVERED	2025-12-08 06:10:45.863		\N	2025-12-08 06:10:24.809	2025-12-08 06:10:50.226	\N
cmisvx33o01wwk1pyhikuogsf	DLV/12/2025/0030	cmis76g3f01vak1pyhue77jip	owner123	2025-12-05 00:00:00	DELIVERED	2025-12-06 02:26:54.769		\N	2025-12-05 13:12:36.853	2025-12-06 02:26:56.666	\N
cmisvvcp501wrk1pyv7o7x4p5	DLV/12/2025/0029	cmis76ltv01vgk1pymw4trhv1	owner123	2025-12-05 00:00:00	DELIVERED	2025-12-06 02:27:03.62		\N	2025-12-05 13:11:15.978	2025-12-06 02:27:04.896	\N
cmiwqz01n005jk17n342h5xq9	DLV/12/2025/0041	cmiwhbwcu003ck17nk5lazzwv	cmgm48o4n0004k1ymnqg3muxa	2025-12-08 00:00:00	DELIVERED	2025-12-08 06:05:43.038		\N	2025-12-08 06:05:12.826	2025-12-08 06:05:45.987	\N
cmito03up001xk1q3s7uumwy1	DLV/12/2025/0031	cmiqrc6g001jwk1pyjcvu29iy	owner123	2025-12-06 00:00:00	DELIVERED	2025-12-06 02:27:11.494		\N	2025-12-06 02:18:47.042	2025-12-06 02:27:13.865	\N
cmito0iwd0021k1q3d121p9pf	DLV/12/2025/0032	cmiqrf4cx01lmk1pyanl8poos	owner123	2025-12-06 00:00:00	DELIVERED	2025-12-06 02:27:19.975		\N	2025-12-06 02:19:06.542	2025-12-06 02:27:25.914	\N
cmito0t090024k1q3k1nx8t1a	DLV/12/2025/0033	cmiqrfewl01lsk1pylety67xa	owner123	2025-12-06 00:00:00	DELIVERED	2025-12-06 02:27:31.239		\N	2025-12-06 02:19:19.641	2025-12-06 02:27:34.038	\N
cmito15on0027k1q36s6os437	DLV/12/2025/0034	cmir6kktn01pyk1pyee2pn57w	owner123	2025-12-06 00:00:00	DELIVERED	2025-12-06 02:27:50.269		\N	2025-12-06 02:19:36.071	2025-12-06 02:27:52.177	\N
cmiwr09bk005pk17nklw1skm3	DLV/12/2025/0042	cmiwhb26g002mk17n017cnf2r	cmgm48o4n0004k1ymnqg3muxa	2025-12-08 00:00:00	DELIVERED	2025-12-08 06:06:49.772		\N	2025-12-08 06:06:11.504	2025-12-08 06:06:52.37	\N
cmito1hh6002ak1q39tn8b80f	DLV/12/2025/0035	cmis76axy01v0k1pyceyi5mw3	owner123	2025-12-06 00:00:00	DELIVERED	2025-12-06 02:27:58.671		\N	2025-12-06 02:19:51.354	2025-12-06 02:28:00.381	\N
cmiwr6pmu006ck17nsurolqxy	DLV/12/2025/0047	cmiwhn55c003tk17njzkubhgg	cmgm48o4n0004k1ymnqg3muxa	2025-12-08 00:00:00	DELIVERED	2025-12-08 06:11:37.924		\N	2025-12-08 06:11:12.582	2025-12-08 06:11:41.988	\N
cmito1r7o002ek1q3emc9xes5	DLV/12/2025/0036	cmir7og8t01r8k1pyfb4dc9b1	owner123	2025-12-06 00:00:00	DELIVERED	2025-12-06 02:28:06.383		\N	2025-12-06 02:20:03.973	2025-12-06 02:28:08.476	\N
cmiwr0dd6005sk17nv3apmvcw	DLV/12/2025/0043	cmiwhb26g002mk17n017cnf2r	cmgm48o4n0004k1ymnqg3muxa	2025-12-08 00:00:00	DELIVERED	2025-12-08 06:07:09.002		\N	2025-12-08 06:06:16.746	2025-12-08 06:07:10.991	\N
cmiwr27jj005xk17nxgpxmrge	DLV/12/2025/0044	cmiwhbpyc0036k17ncm63vp32	cmgm48o4n0004k1ymnqg3muxa	2025-12-08 00:00:00	DELIVERED	2025-12-08 06:08:09.269		\N	2025-12-08 06:07:42.511	2025-12-08 06:08:12.299	\N
cmiwr81ip006hk17nm3bv1k3i	DLV/12/2025/0048	cmiwiv50j004fk17npp0toy3w	cmgm48o4n0004k1ymnqg3muxa	2025-12-08 00:00:00	DELIVERED	2025-12-08 06:12:40.459		\N	2025-12-08 06:12:14.641	2025-12-08 06:12:42.935	\N
cmiy8u7l7003kk1kvquihm9i7	DLV/12/2025/0060	cmixwn9qo001mk1kv4krvyl7s	cmgm48o4n0004k1ymnqg3muxa	2025-12-09 07:13:06.142	DELIVERED	2025-12-09 07:14:30.75		\N	2025-12-09 07:13:08.587	2025-12-09 07:14:30.75	\N
cmiy8ua0a003pk1kv47lyerbn	DLV/12/2025/0061	cmixw1i96000ck1kvzss8e50k	cmgm48o4n0004k1ymnqg3muxa	2025-12-09 00:00:00	DELIVERED	2025-12-09 07:13:35.525		\N	2025-12-09 07:13:11.722	2025-12-09 07:13:48.758	\N
cmiy8u56a003hk1kv8qw0m7kq	DLV/12/2025/0059	cmixwgpxt0015k1kvvca4cbs9	cmgm48o4n0004k1ymnqg3muxa	2025-12-09 07:13:03.062	DELIVERED	2025-12-09 07:14:37.199		\N	2025-12-09 07:13:05.458	2025-12-09 07:14:37.199	\N
cmiy8u2p9003ek1kvrw6sfiqj	DLV/12/2025/0058	cmixw2v0m000ok1kvl5z8q4ej	cmgm48o4n0004k1ymnqg3muxa	2025-12-09 07:12:59.838	DELIVERED	2025-12-09 07:14:44.35		\N	2025-12-09 07:13:02.253	2025-12-09 07:14:44.35	\N
cmiy8u07i003bk1kvb2bjwz7n	DLV/12/2025/0057	cmixw2107000ik1kvtlc004nv	cmgm48o4n0004k1ymnqg3muxa	2025-12-09 07:12:56.017	DELIVERED	2025-12-09 07:14:54.385		\N	2025-12-09 07:12:59.022	2025-12-09 07:14:54.385	\N
cmiy8tkb70036k1kv0hd7nho4	DLV/12/2025/0056	cmiwhb95t002sk17n97rdcmbt	cmgm48o4n0004k1ymnqg3muxa	2025-12-09 07:12:35.301	DELIVERED	2025-12-09 07:15:10.194		\N	2025-12-09 07:12:38.42	2025-12-09 07:15:10.194	\N
cmiy8th2e0033k1kvg68qv1qn	DLV/12/2025/0055	cmiwh9y39002ak17nvz4bwlkz	cmgm48o4n0004k1ymnqg3muxa	2025-12-09 07:12:31.53	DELIVERED	2025-12-09 07:15:15.797		\N	2025-12-09 07:12:34.215	2025-12-09 07:15:15.797	\N
cmiy8tegx0030k1kv7ghbmlwn	DLV/12/2025/0054	cmitm4p59001bk1q3yvzjyz3n	cmgm48o4n0004k1ymnqg3muxa	2025-12-09 07:12:27.518	DELIVERED	2025-12-09 07:15:29.199		\N	2025-12-09 07:12:30.849	2025-12-09 07:15:29.199	\N
cmiy8tban002tk1kvaevb17vv	DLV/12/2025/0053	cmitm49a1000pk1q3ybh02amb	cmgm48o4n0004k1ymnqg3muxa	2025-12-09 07:12:18.668	DELIVERED	2025-12-09 07:15:37.257		\N	2025-12-09 07:12:26.736	2025-12-09 07:15:37.257	\N
cmiy8t4e1002qk1kv8khu5rew	DLV/12/2025/0052	cmitm5u9l001hk1q3lahysb50	cmgm48o4n0004k1ymnqg3muxa	2025-12-09 07:12:14.874	DELIVERED	2025-12-09 07:15:43.72		\N	2025-12-09 07:12:17.786	2025-12-09 07:15:43.72	\N
cmiy8sqiv002gk1kvd3zb9jfa	DLV/12/2025/0049	cminwm3g20172k1py0gsgt8x4	cmgm48o4n0004k1ymnqg3muxa	2025-12-09 07:11:56.653	DELIVERED	2025-12-09 07:16:04.537		\N	2025-12-09 07:11:59.815	2025-12-09 07:16:04.537	\N
cmiy8syt4002kk1kv3phl3pwk	DLV/12/2025/0050	cmiqretdm01lgk1py0p2phmb7	cmgm48o4n0004k1ymnqg3muxa	2025-12-09 07:12:06.584	DELIVERED	2025-12-09 07:16:15.914		\N	2025-12-09 07:12:10.553	2025-12-09 07:16:15.914	\N
\.


--
-- Data for Name: delivery_items; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.delivery_items (id, "deliveryId", "invoiceItemId", "quantityToDeliver", "quantityDelivered", "quantityReturned", status, notes, "createdAt", "updatedAt") FROM stdin;
cmhvdigwr00awk1fnokaftumh	cmhvdigwn00avk1fnff0j3dc4	cmhvcvvdc009jk1fnlso4pzb2	1	1	0	DELIVERED	\N	2025-11-12 02:20:58.011	2025-11-12 03:36:55.054
cmhvdhkcq00akk1fnv70ca8eh	cmhvdhkcm00ajk1fnn1zlbacg	cmhvcsucx008tk1fnunomtzel	2	2	0	DELIVERED	\N	2025-11-12 02:20:15.818	2025-11-12 03:41:50.643
cmhvdgokn00abk1fnuyaharkw	cmhvdgokk00aak1fnrf44hcia	cmhvcv2o80091k1fnqqooypbv	1	1	0	DELIVERED	\N	2025-11-12 02:19:34.631	2025-11-12 04:07:48.408
cmhsgd8in002ek1fnu0h0ygy7	cmhsgd8ih002dk1fnwovu9dcf	cmhsf8atu001sk1fn2134scwg	15	15	0	DELIVERED	\N	2025-11-10 01:17:34.176	2025-11-10 01:18:00.656
cmhsgd8in002fk1fnsrqcbnst	cmhsgd8ih002dk1fnwovu9dcf	cmhsf8atu001uk1fncjl0g8k0	5	5	0	DELIVERED	\N	2025-11-10 01:17:34.176	2025-11-10 01:18:00.658
cmhsgd8in002gk1fnfvkyj5a9	cmhsgd8ih002dk1fnwovu9dcf	cmhsf8atu001wk1fne7gy0mik	2	2	0	DELIVERED	\N	2025-11-10 01:17:34.176	2025-11-10 01:18:00.659
cmhsgd8in002hk1fnfyu4sh3k	cmhsgd8ih002dk1fnwovu9dcf	cmhsf8atv001yk1fnxe5uselb	2	2	0	DELIVERED	\N	2025-11-10 01:17:34.176	2025-11-10 01:18:00.661
cmhwvhm680078k1gwjn8wt1vc	cmhwvhm640076k1gwzir7plxa	cmhwstbdt004xk1gwhug8to6k	1	1	0	DELIVERED	\N	2025-11-13 03:31:57.44	2025-11-13 03:40:58.971
cmhshnbyd002kk1fn7mqyhjkt	cmhshnbxy002jk1fn65b2zgwx	cmhsf5q0g001ck1fn7z4qzjiu	10	10	0	DELIVERED	\N	2025-11-10 01:53:24.805	2025-11-10 04:40:52.497
cmhshnbyd002lk1fnh7v9gj7j	cmhshnbxy002jk1fn65b2zgwx	cmhsf5q0g001ek1fnx3m6cbot	5	5	0	DELIVERED	\N	2025-11-10 01:53:24.805	2025-11-10 04:40:52.5
cmhtxcovc005mk1fnyooyn1ms	cmhtxcov2005lk1fn03ixwm5p	cmhsf72t6001mk1fnmzk1bwh3	8	8	0	DELIVERED	\N	2025-11-11 02:00:48.361	2025-11-11 02:00:57.544
cmhtz6zmo005tk1fnuzcy8v8t	cmhtz6zm0005sk1fn1ngkahu0	cmhtx17vx005jk1fn20lm1wiw	1	1	0	DELIVERED	\N	2025-11-11 02:52:21.6	2025-11-11 03:03:07.137
cmhtzmcl1005wk1fni479c6t8	cmhtzmckx005vk1fnj6m9asn8	cmhtwltkv004ik1fn0wxxkxvt	1	1	0	DELIVERED	\N	2025-11-11 03:04:18.229	2025-11-11 03:13:43.654
cmhtzz1pj005zk1fn2r8sxwql	cmhtzz1pf005yk1fn0aie5n5u	cmhtwk3tx004ck1fny39adt50	1	1	0	DELIVERED	\N	2025-11-11 03:14:10.663	2025-11-11 03:19:19.026
cmhu09iy00062k1fn65607s7v	cmhu09ixw0061k1fnts7lfpo6	cmhtwnstq004ok1fnztse0z3h	5	5	0	DELIVERED	\N	2025-11-11 03:22:19.561	2025-11-11 03:34:05.258
cmhu0r23g0067k1fn4jfs0jdw	cmhu0r23b0066k1fnbc7yv759	cmhtwp3e0004uk1fn1rpdhiq2	1	1	0	DELIVERED	\N	2025-11-11 03:35:57.532	2025-11-11 03:43:56.931
cmhu12cko006ak1fnpuvonog6	cmhu12ckk0069k1fncaa5ezep	cmhtxnw7r005ok1fn0c0scgan	1	1	0	DELIVERED	\N	2025-11-11 03:44:44.329	2025-11-11 05:15:06.334
cmhu12cko006bk1fnop53ms86	cmhu12ckk0069k1fncaa5ezep	cmhtxnw7s005qk1fngn8tlxva	5	5	0	DELIVERED	\N	2025-11-11 03:44:44.329	2025-11-11 05:15:06.337
cmhvdhcd200ahk1fnlu5zjn69	cmhvdhccz00agk1fnjtpw4c27	cmhvcva4h0097k1fnamh9xncs	2	2	0	DELIVERED	\N	2025-11-12 02:20:05.463	2025-11-12 03:21:29.766
cmhvdhuqe00ank1fnritwrkfe	cmhvdhuqc00amk1fn7l20axe3	cmhvcvh4u009dk1fnzi57vzm0	2	2	0	DELIVERED	\N	2025-11-12 02:20:29.271	2025-11-12 03:34:02.339
cmhvdh4qc00aek1fnrhslmi8l	cmhvdh4q900adk1fnq80ud664	cmhvcr2mr008hk1fn3vfxwur7	1	1	0	DELIVERED	\N	2025-11-12 02:19:55.572	2025-11-12 04:25:55.8
cmhsg88tv002bk1fnp80rb1ia	cmhsg88tp002ak1fnnj6ltha3	\N	5	5	0	DELIVERED	\N	2025-11-10 01:13:41.299	2025-11-10 01:18:36.925
cmhvdi2ks00aqk1fnf6dvqa07	cmhvdi2ko00apk1fniwpgckcw	cmhvcwu1a009vk1fnt4k09be3	5	5	0	DELIVERED	\N	2025-11-12 02:20:39.436	2025-11-12 07:04:05.484
cmhvdiapp00atk1fnc1zej45n	cmhvdiapn00ask1fnl9f2sx6z	cmhvcta78008xk1fn1bpl9g5x	1	1	0	DELIVERED	\N	2025-11-12 02:20:49.982	2025-11-12 07:07:28.001
cmhvdga1100a8k1fnb953y555	cmhvdga0u00a7k1fngm31cdff	cmhvcz37p00a5k1fn4lfp4qep	50	50	0	DELIVERED	\N	2025-11-12 02:19:15.782	2025-11-12 07:22:58.235
cmhwuuq6l006qk1gwlcyf8ncp	cmhwuuq6d006pk1gwnz9foorb	cmhwsws4x0055k1gws1yavalc	1	1	0	DELIVERED	\N	2025-11-13 03:14:09.549	2025-11-13 03:14:31.685
cmhwuwv1d006vk1gw2qdfn0aj	cmhwuwv19006uk1gw41668lac	cmhwsvq04004zk1gwwi8zpo4r	3	3	0	DELIVERED	\N	2025-11-13 03:15:49.153	2025-11-13 03:25:50.455
cmhwuwv1d006wk1gwe2vkleqc	cmhwuwv19006uk1gw41668lac	cmhwsvq040051k1gwdweolb3b	2	2	0	DELIVERED	\N	2025-11-13 03:15:49.153	2025-11-13 03:25:50.456
cmhwuwv1d006xk1gwfmzw34wn	cmhwuwv19006uk1gw41668lac	cmhwsvq040053k1gwpouyo3n0	1	1	0	DELIVERED	\N	2025-11-13 03:15:49.153	2025-11-13 03:25:50.457
cmhwvaisd0072k1gwgrbxqa21	cmhwvais90071k1gwdi8ehg4o	cmhwsy35r0059k1gworo8zz1p	1	1	0	DELIVERED	\N	2025-11-13 03:26:26.462	2025-11-13 03:29:19.205
cmhwvhm680077k1gwx4hlqp5i	cmhwvhm640076k1gwzir7plxa	cmhwstbdt004vk1gwqwy6b6tf	1	1	0	DELIVERED	\N	2025-11-13 03:31:57.44	2025-11-13 03:40:58.97
cmhwwaz6n007dk1gwg6k4ujtx	cmhwwaz6i007ck1gw3dxkjzwc	\N	35	35	0	DELIVERED	\N	2025-11-13 03:54:47.328	2025-11-13 04:54:15.739
cmhwwaz6n007ek1gwdg4hed16	cmhwwaz6i007ck1gw3dxkjzwc	\N	30	30	0	DELIVERED	\N	2025-11-13 03:54:47.328	2025-11-13 04:54:15.741
cmhwwaz6n007fk1gw4ea6fsqr	cmhwwaz6i007ck1gw3dxkjzwc	\N	30	30	0	DELIVERED	\N	2025-11-13 03:54:47.328	2025-11-13 04:54:15.742
cmhwyeivt007ok1gwz0ykocuq	cmhwyeivn007nk1gw4hhrcsdn	cmhwsr5kq004nk1gwf0hmqtv2	2	2	0	DELIVERED	\N	2025-11-13 04:53:32.057	2025-11-13 04:56:19.477
cmhwyeivt007pk1gwkqjxeccm	cmhwyeivn007nk1gw4hhrcsdn	cmhwsr5kq004pk1gwh56ggsfv	1	1	0	DELIVERED	\N	2025-11-13 04:53:32.057	2025-11-13 04:56:19.478
cmhx0dsk2007yk1gwmqfc77es	cmhx0dsjq007xk1gwd6an11ts	cmhwt15v1005fk1gw8a0v49ei	3	3	0	DELIVERED	\N	2025-11-13 05:48:57.17	2025-11-13 06:04:30.531
cmhx0yj0j0083k1gworvoum4t	cmhx0yj0d0082k1gwwzihyqbm	cmhwt1szu005lk1gwl4680dvi	2	2	0	DELIVERED	\N	2025-11-13 06:05:04.58	2025-11-13 06:17:42.837
cmhydd2on00a3k1gw5jbsojhf	cmhydd2o000a2k1gwnpbbyq7j	cmhy7nuoc009jk1gwmvjyexdu	10	10	0	DELIVERED	\N	2025-11-14 04:40:04.824	2025-11-14 05:14:55.511
cmhydd2on00a4k1gwnfn41clk	cmhydd2o000a2k1gwnpbbyq7j	cmhy7nuoc009lk1gw9btkr3xl	1	1	0	DELIVERED	\N	2025-11-14 04:40:04.824	2025-11-14 05:14:55.515
cmhyjjdxp00bhk1gwncr4a9es	cmhyjjdxh00bgk1gw8jpvmxxx	cmhy7naf30093k1gw9y8jat08	15	15	0	DELIVERED	\N	2025-11-14 07:32:57.038	2025-11-14 07:33:14.457
cmhyjjdxq00bik1gw7jqdzjuz	cmhyjjdxh00bgk1gw8jpvmxxx	cmhy7naf30095k1gwxhr7vbc1	5	5	0	DELIVERED	\N	2025-11-14 07:32:57.038	2025-11-14 07:33:14.459
cmhyk23e600bok1gwd17uqpwx	cmhyk23e100bnk1gw9tecq0rl	cmhy7nizg009dk1gw557f351f	1	1	0	DELIVERED	\N	2025-11-14 07:47:29.839	2025-11-14 07:48:01.589
cmhzpou4u00f8k1gwuyrpyzyx	cmhzpou4200f7k1gwh5pralf5	cmhzmwp3o00d9k1gw56ecx1bo	1	1	0	DELIVERED	\N	2025-11-15 03:12:55.182	2025-11-15 03:13:13.142
cmhzr6cj000fdk1gw5yhmtnuw	cmhzr6ciq00fck1gw81xx3v23	cmhzmwann00d3k1gw2e70n9r4	1	1	0	DELIVERED	\N	2025-11-15 03:54:31.788	2025-11-15 03:54:46.583
cmhzr7ih200fik1gw6mtqtohh	cmhzr7igx00fhk1gwr39hlgu7	cmhzmz66w00exk1gw2tlaejm6	1	1	0	DELIVERED	\N	2025-11-15 03:55:26.15	2025-11-15 04:07:47.864
cmhzt1mw500fpk1gw684b6jxm	cmhzt1mvk00fok1gwau47jlbx	cmhzmx2ve00dfk1gwzlqa52z8	1	1	0	DELIVERED	\N	2025-11-15 04:46:51.174	2025-11-15 04:47:10.311
cmhzt2eu900fuk1gw95dbnbur	cmhzt2eu500ftk1gwpfrhh9iz	cmhzmxsfl00drk1gw2so2v0tn	1	1	0	DELIVERED	\N	2025-11-15 04:47:27.394	2025-11-15 04:47:53.108
cmhzt3jjt00fzk1gwwtpx1rxa	cmhzt3jjq00fyk1gwcv8mr4my	cmhzmyykh00ejk1gwyilm9rgr	2	2	0	DELIVERED	\N	2025-11-15 04:48:20.154	2025-11-15 04:48:38.857
cmhzt3jjt00g0k1gw84glbpb8	cmhzt3jjq00fyk1gwcv8mr4my	cmhzmyykh00elk1gw027hjxkm	5	5	0	DELIVERED	\N	2025-11-15 04:48:20.154	2025-11-15 04:48:38.858
cmhzt3jjt00g1k1gwv2k97twe	cmhzt3jjq00fyk1gwcv8mr4my	cmhzmyykh00enk1gwwabq05pq	3	3	0	DELIVERED	\N	2025-11-15 04:48:20.154	2025-11-15 04:48:38.86
cmhztz1ku00ggk1gw25bqx5rg	cmhztz1km00gfk1gwa3eve1dw	cmhzmylx100e9k1gw8x0bjcu6	1	1	0	DELIVERED	\N	2025-11-15 05:12:49.854	2025-11-15 05:18:42.35
cmhztz1ku00ghk1gw7ycnih7w	cmhztz1km00gfk1gwa3eve1dw	cmhzmylx100ebk1gw73usyiwd	1	1	0	DELIVERED	\N	2025-11-15 05:12:49.854	2025-11-15 05:18:42.351
cmhzvhawr00gmk1gwwls7igvf	cmhzvhavv00glk1gwg89ouv4t	cmhzmycc000e3k1gwascn8b4l	5	5	0	DELIVERED	\N	2025-11-15 05:55:01.371	2025-11-15 05:55:13.902
cmhzwspqo00guk1gwa903zwcn	cmhzwspqf00gtk1gwhah0rpal	cmhzmzjdy00f3k1gwihceb8py	1	1	0	DELIVERED	\N	2025-11-15 06:31:53.424	2025-11-15 06:32:09.767
cmhzvnfs400grk1gw1khwdnfo	cmhzvnfs000gqk1gwlvm9x8bj	cmhzmy1ry00dxk1gwzmom8k6d	10	10	0	DELIVERED	\N	2025-11-15 05:59:47.62	2025-11-15 06:39:52.868
cmi12b5dt00hbk1gwctvz3o9l	cmi12b5d700hak1gwlr9e3q59	cmhy7mspy008xk1gwch9d4kdo	1	1	0	DELIVERED	\N	2025-11-16 01:53:57.762	2025-11-16 01:55:18.712
cmi2lk5km00mkk1gwdni9zc94	cmi2lk5ke00mjk1gwz72a1yti	cmi2fypri00i1k1gwkeb144sj	10	10	0	DELIVERED	\N	2025-11-17 03:40:36.791	2025-11-17 03:41:01.171
cmi2lk5kn00mlk1gwgsfva6fo	cmi2lk5ke00mjk1gwz72a1yti	cmi2fypri00i3k1gwx9yciv6k	10	10	0	DELIVERED	\N	2025-11-17 03:40:36.791	2025-11-17 03:41:01.173
cmi2ll1qg00mok1gwu0pb49v4	cmi2ll1qd00mnk1gwrpjuvjt5	cmi2fzbzx00ibk1gwvy6habkr	10	10	0	DELIVERED	\N	2025-11-17 03:41:18.473	2025-11-17 03:41:38.889
cmi2lynt100n1k1gw3v79g5oy	cmi2lynsw00n0k1gw0i5i3bsu	cmi2ihg4f00kvk1gwpik8329b	50	50	0	DELIVERED	\N	2025-11-17 03:51:53.605	2025-11-17 05:27:11.609
cmi2lynt100n2k1gwlphwrf3g	cmi2lynsw00n0k1gw0i5i3bsu	cmi2ihg4f00kxk1gwptoiros9	10	10	0	DELIVERED	\N	2025-11-17 03:51:53.605	2025-11-17 05:27:11.611
cmi2pch2v00nuk1gw499105a6	cmi2pch2b00ntk1gwjc4p3ore	cmi2g8jvj00j5k1gwrlrpvnz9	25	25	0	DELIVERED	\N	2025-11-17 05:26:36.92	2025-11-17 07:12:15.27
cmi2t4o6800ogk1gwgo9jnioe	cmi2t4o6200ofk1gwk9h4di24	cmi2g773o00izk1gw07qz1gyn	2	2	0	DELIVERED	\N	2025-11-17 07:12:31.328	2025-11-17 07:12:52.185
cmi2t5ick00olk1gwx5kj2inl	cmi2t5ich00okk1gwr8km7sel	cmi2iicfm00l5k1gwsstjq7tq	2	2	0	DELIVERED	\N	2025-11-17 07:13:10.437	2025-11-17 07:13:27.964
cmi2t5ick00omk1gwn589yqj1	cmi2t5ich00okk1gwr8km7sel	cmi2iicfm00l7k1gwjb92pzfw	3	3	0	DELIVERED	\N	2025-11-17 07:13:10.437	2025-11-17 07:13:27.966
cmi2t66vg00ork1gw40mxq9yz	cmi2t66v900oqk1gw8sl0jxha	cmi2gedme00jzk1gw8z4wrmto	1	1	0	DELIVERED	\N	2025-11-17 07:13:42.22	2025-11-17 07:13:58.834
cmi2t6xkz00owk1gwybn38oc5	cmi2t6xkw00ovk1gwgkxf3n2i	cmi2gbmqy00jhk1gw5nfiiy9r	11	11	0	DELIVERED	\N	2025-11-17 07:14:16.835	2025-11-17 07:14:46.264
cmi2t84b200p1k1gwkaiyy3v5	cmi2t84b000p0k1gwyoe3y1l9	cmi2gc1is00jnk1gwhezjfwuw	11	11	0	DELIVERED	\N	2025-11-17 07:15:12.207	2025-11-17 07:15:35.371
cmi2u39jh00p8k1gwzoeoqb00	cmi2u39jb00p7k1gwulvmht8j	cmi2iizw300lfk1gw6kk553tv	5	5	0	DELIVERED	\N	2025-11-17 07:39:25.325	2025-11-17 07:39:49.606
cmi2u39jh00p9k1gw7davzafg	cmi2u39jb00p7k1gwulvmht8j	cmi2iizw300lhk1gwb100ie0y	2	2	0	DELIVERED	\N	2025-11-17 07:39:25.325	2025-11-17 07:39:49.607
cmi3we75600s0k1gwzw0v7ef4	cmi3we75100rzk1gw9kotz98g	cmi2gdlgz00jtk1gwxia10la4	1	1	0	DELIVERED	\N	2025-11-18 01:31:40.842	2025-11-18 01:33:02.065
cmi3we1jt00rwk1gw8ssxt4t6	cmi3we1jq00rvk1gwea82jwxg	cmi2u6ype00ppk1gwnkzokp7b	40	40	0	DELIVERED	\N	2025-11-18 01:31:33.594	2025-11-18 01:33:27.344
cmi3we1jt00rxk1gw00rv8sgx	cmi3we1jq00rvk1gwea82jwxg	cmi2u6ype00prk1gw6inv2cct	10	10	0	DELIVERED	\N	2025-11-18 01:31:33.594	2025-11-18 01:33:27.345
cmi3zxgqj0002k1jvjvxyne3w	cmi3zxgpw0001k1jv260zhahe	cmi3wlhei00vzk1gwlc70m980	1	1	0	DELIVERED	\N	2025-11-18 03:10:38.587	2025-11-18 03:15:59.667
cmi3zxgqj0003k1jvbaj9efit	cmi3zxgpw0001k1jv260zhahe	cmi3wlhei00w1k1gwvvwn2bcx	1	1	0	DELIVERED	\N	2025-11-18 03:10:38.587	2025-11-18 03:15:59.668
cmi3zxgqj0004k1jvnw26u9wo	cmi3zxgpw0001k1jv260zhahe	cmi3wlhei00w3k1gw9mwbemlx	1	1	0	DELIVERED	\N	2025-11-18 03:10:38.587	2025-11-18 03:15:59.669
cmi3zxgqj0005k1jvipwmutx0	cmi3zxgpw0001k1jv260zhahe	cmi3wlhei00w5k1gw7fpjxveq	1	1	0	DELIVERED	\N	2025-11-18 03:10:38.587	2025-11-18 03:15:59.67
cmi420exb001bk1jvzfgrwflx	cmi420ex9001ak1jvrinnvp8p	cmi3wki7j00trk1gwr12hnj7n	2	2	0	DELIVERED	\N	2025-11-18 04:08:55.44	2025-11-18 04:13:35.138
cmi4207u40018k1jvxduox7f5	cmi4207u10017k1jvk5ux5mut	cmi3wkc8100tlk1gwq8uzs7by	1	1	0	DELIVERED	\N	2025-11-18 04:08:46.252	2025-11-18 04:14:00.07
cmi41zzp00012k1jvmfuans4h	cmi41zzou0011k1jvm3ve6cq5	cmi3wk6t300tbk1gwhqrokqjw	1	1	0	DELIVERED	\N	2025-11-18 04:08:35.7	2025-11-18 04:14:19.339
cmi41zzp00013k1jv3ohsw70f	cmi41zzou0011k1jvm3ve6cq5	cmi3wk6t300tdk1gwf940yvx3	4	4	0	DELIVERED	\N	2025-11-18 04:08:35.7	2025-11-18 04:14:19.339
cmi427qis001kk1jvhynu1tnq	cmi427qim001jk1jvuioq8ffx	cmi3wksr300u3k1gwietfep46	1	1	0	DELIVERED	\N	2025-11-18 04:14:37.061	2025-11-18 04:14:51.452
cmi427qis001lk1jvcrjheo2x	cmi427qim001jk1jvuioq8ffx	cmi3wksr300u5k1gw0p7mbusw	1	1	0	DELIVERED	\N	2025-11-18 04:14:37.061	2025-11-18 04:14:51.454
cmi428adz001qk1jvdfsla1pp	cmi428adv001pk1jvlj8561tx	cmi3wknpo00txk1gw2v5yuy4g	2	2	0	DELIVERED	\N	2025-11-18 04:15:02.808	2025-11-18 04:16:35.445
cmi42zf68003sk1jvgbfnpnhw	cmi42zf61003rk1jvuu6sp85f	cmi3wkwim00udk1gwz2h5txzw	30	30	0	DELIVERED	\N	2025-11-18 04:36:08.72	2025-11-18 04:46:19.263
cmi428la3001tk1jvktb7jhwb	cmi428l9x001sk1jvyuzood1u	cmi3wl95w00vbk1gwhux9vw5u	4	4	0	DELIVERED	\N	2025-11-18 04:15:16.924	2025-11-18 04:46:43.899
cmi43pald0045k1jvvgfn8fsn	cmi43pal50044k1jvb337973w	cmi3wjyb300t1k1gwjuhv1kf3	3	3	0	DELIVERED	\N	2025-11-18 04:56:15.841	2025-11-18 06:02:34.655
cmi43pald0046k1jvix0irkag	cmi43pal50044k1jvb337973w	cmi3wjyb300t3k1gwq4cpgrnh	2	2	0	DELIVERED	\N	2025-11-18 04:56:15.841	2025-11-18 06:02:34.658
cmi461vie004pk1jvqa5i7rez	cmi461vho004ok1jviiygskiw	cmi3wllwp00whk1gwrhs8e3wu	10	10	0	DELIVERED	\N	2025-11-18 06:02:02.054	2025-11-18 06:09:21.149
cmi46bsrq004yk1jv2vrzkdbs	cmi46bsrm004xk1jv5h69mk9t	cmi3wl5r600uxk1gwie017dcq	2	2	0	DELIVERED	\N	2025-11-18 06:09:45.063	2025-11-18 06:29:10.611
cmi46bsrq004zk1jv76uh1zmn	cmi46bsrm004xk1jv5h69mk9t	cmi3wl5r600uzk1gwtgy1cofg	5	5	0	DELIVERED	\N	2025-11-18 06:09:45.063	2025-11-18 06:29:10.614
cmi46bsrq0050k1jvoj19ter2	cmi46bsrm004xk1jv5h69mk9t	cmi3wl5r600v1k1gwd68h4zam	5	5	0	DELIVERED	\N	2025-11-18 06:09:45.063	2025-11-18 06:29:10.616
cmi47hgm70055k1jvm5zoqluf	cmi47hglz0054k1jvk6lplnm1	cmi3wl02q00ujk1gwl2cpmwcb	3	3	0	DELIVERED	\N	2025-11-18 06:42:08.863	2025-11-18 06:55:20.489
cmi47hgm70056k1jvw90naskp	cmi47hglz0054k1jvk6lplnm1	cmi3wl02q00ulk1gwgokfv37f	3	3	0	DELIVERED	\N	2025-11-18 06:42:08.863	2025-11-18 06:55:20.49
cmi47hgm70057k1jvkzyu0h1d	cmi47hglz0054k1jvk6lplnm1	cmi3wl02q00unk1gwwh97uh24	1	1	0	DELIVERED	\N	2025-11-18 06:42:08.863	2025-11-18 06:55:20.491
cmi47yplo005ck1jvepl19tvk	cmi47yplk005bk1jv6xswh6l8	cmi3wle0500vhk1gwdl2acq6z	1	1	0	DELIVERED	\N	2025-11-18 06:55:33.661	2025-11-18 07:27:32.494
cmi47yplp005dk1jvx95f6242	cmi47yplk005bk1jv6xswh6l8	cmi3wle0500vjk1gwfeq1czcn	1	1	0	DELIVERED	\N	2025-11-18 06:55:33.661	2025-11-18 07:27:32.497
cmi47yplp005ek1jv8c80oe54	cmi47yplk005bk1jv6xswh6l8	cmi3wle0600vlk1gwo7l83fpn	1	1	0	DELIVERED	\N	2025-11-18 06:55:33.661	2025-11-18 07:27:32.498
cmi47yplp005fk1jv35guhjpp	cmi47yplk005bk1jv6xswh6l8	cmi3wle0600vnk1gwme1socrb	1	1	0	DELIVERED	\N	2025-11-18 06:55:33.661	2025-11-18 07:27:32.499
cmi5gfekr00fak1jvlwajfkvt	cmi5gfekg00f9k1jvj56enh87	cmi5cltwn00ark1jv89yet9zm	15	15	0	DELIVERED	\N	2025-11-19 03:40:15.627	2025-11-19 03:53:13.734
cmi5hhx4w00gtk1jvaz64jz4c	cmi5hhx4p00gsk1jvofbl0eho	cmi5ci3cm008xk1jvzk5mgay7	1	1	0	DELIVERED	\N	2025-11-19 04:10:12.608	2025-11-19 04:20:50.761
cmi5hhx4w00guk1jvaevjjft5	cmi5hhx4p00gsk1jvofbl0eho	cmi5ci3cm008zk1jvj965uv59	1	1	0	DELIVERED	\N	2025-11-19 04:10:12.608	2025-11-19 04:20:50.762
cmi5h4onu00g8k1jvis7vm7fs	cmi5h4onp00g7k1jv6pgbko5k	cmi5chxtu008rk1jv3by8ield	2	2	0	DELIVERED	\N	2025-11-19 03:59:55.099	2025-11-19 04:21:20.195
cmi5gx0pv00fik1jvx1f6hou1	cmi5gx0pp00fhk1jvzvjxf6eb	cmi5cizco009jk1jvxlo1umrb	1	1	0	DELIVERED	\N	2025-11-19 03:53:57.475	2025-11-19 04:27:31.353
cmi5gwqcb00ffk1jv66j39dnv	cmi5gwqc800fek1jv7p9uxcx1	cmi5citae009dk1jvk57kczta	1	1	0	DELIVERED	\N	2025-11-19 03:53:44.028	2025-11-19 04:28:11.462
cmi5h59up00gek1jvi9u6hf7g	cmi5h59um00gdk1jv4u6d8bs9	cmi5chsrl008hk1jvgyvpx3h7	3	3	0	DELIVERED	\N	2025-11-19 04:00:22.562	2025-11-19 04:52:44.173
cmi5h59up00gfk1jvyfmbvujf	cmi5h59um00gdk1jv4u6d8bs9	cmi5chsrm008jk1jvzzwn555q	3	3	0	DELIVERED	\N	2025-11-19 04:00:22.562	2025-11-19 04:52:44.176
cmi5h4zeo00gbk1jvjovwjgy2	cmi5h4zeh00gak1jvwsxvmd7s	cmi5chl0j008bk1jvws1kjl4l	1	1	0	DELIVERED	\N	2025-11-19 04:00:09.024	2025-11-19 04:53:12.624
cmi5j21qs00hyk1jvdtlegyr5	cmi5j21qo00hxk1jvrnosfxm9	cmi5ci8tj0097k1jvsftn7wu8	1	1	0	DELIVERED	\N	2025-11-19 04:53:51.316	2025-11-19 04:54:09.343
cmi5ja5zn00i8k1jv8yangji7	cmi5ja5ym00i7k1jv3x0r5t2k	cmi5cjzt900a1k1jvwot3h3yr	11	11	0	DELIVERED	\N	2025-11-19 05:00:10.068	2025-11-19 05:54:08.153
cmi5l7cv400ilk1jvzvhnf698	cmi5l7cuu00ikk1jv1b6lmckz	cmi5ct4fn00dpk1jvjvj3eyc1	5	5	0	DELIVERED	\N	2025-11-19 05:53:58.24	2025-11-19 05:54:37.224
cmi5l7cv400imk1jvrqc4oobk	cmi5l7cuu00ikk1jv1b6lmckz	cmi5ct4fo00drk1jv3g1838i5	5	5	0	DELIVERED	\N	2025-11-19 05:53:58.24	2025-11-19 05:54:37.225
cmi5l7cv400ink1jvyusfe3lg	cmi5l7cuu00ikk1jv1b6lmckz	cmi5ct4fo00dtk1jvai26h9pk	20	20	0	DELIVERED	\N	2025-11-19 05:53:58.24	2025-11-19 05:54:37.228
cmi5l7cv400iok1jvqcdv6el9	cmi5l7cuu00ikk1jv1b6lmckz	cmi5ct4fo00dvk1jvn2kvxh1l	1	1	0	DELIVERED	\N	2025-11-19 05:53:58.24	2025-11-19 05:54:37.233
cmi5l8il500itk1jvfrowbhh9	cmi5l8il000isk1jv68sz5h5y	cmi5cj5qc009pk1jva9q38y1i	1	1	0	DELIVERED	\N	2025-11-19 05:54:52.313	2025-11-19 05:55:06.384
cmi5l96mq00iyk1jvu2yqapyo	cmi5l96mk00ixk1jv0la1a24k	cmi5cmvxp00b7k1jv25pvr1g0	2	2	0	DELIVERED	\N	2025-11-19 05:55:23.474	2025-11-19 05:55:36.316
cmi5l9y3j00j3k1jv3eogml3n	cmi5l9y3g00j2k1jvuuxnemvw	cmi5cm0y500axk1jvy4ku7ppl	20	20	0	DELIVERED	\N	2025-11-19 05:55:59.071	2025-11-19 06:46:41.21
cmi5l9y3j00j4k1jvn8ef6sgb	cmi5l9y3g00j2k1jvuuxnemvw	cmi5cm0y500azk1jvj4fcn2oy	2	2	0	DELIVERED	\N	2025-11-19 05:55:59.071	2025-11-19 06:46:41.212
cmi5n3j7000jjk1jvqlk4014e	cmi5n3j6w00jik1jvvjclllbi	cmi5cqrld00cnk1jvvalf95m9	5	5	0	DELIVERED	\N	2025-11-19 06:46:59.052	2025-11-19 08:36:10.452
cmi5n3j7000jkk1jvyzisjahg	cmi5n3j6w00jik1jvvjclllbi	cmi5cqrld00cpk1jvvnv53dne	25	25	0	DELIVERED	\N	2025-11-19 06:46:59.052	2025-11-19 08:36:10.456
cmi5n3j7000jlk1jv4zzqedtm	cmi5n3j6w00jik1jvvjclllbi	cmi5cqrld00crk1jvi9gzq1xq	10	10	0	DELIVERED	\N	2025-11-19 06:46:59.052	2025-11-19 08:36:10.457
cmi5n3j7000jmk1jveyshowwg	cmi5n3j6w00jik1jvvjclllbi	cmi5cqrle00ctk1jvi7j1gu12	5	5	0	DELIVERED	\N	2025-11-19 06:46:59.052	2025-11-19 08:36:10.459
cmi6vdrfg00p6k1jvdl23w4xm	cmi6vdrfa00p5k1jv0bw4ncem	cmi6rm7px00m8k1jv1hurmlyl	1	1	0	DELIVERED	\N	2025-11-20 03:26:39.388	2025-11-20 03:26:54.279
cmi6vdrfg00p7k1jvsdqjhly6	cmi6vdrfa00p5k1jv0bw4ncem	cmi6rm7px00mak1jv0mnmfjv9	1	1	0	DELIVERED	\N	2025-11-20 03:26:39.388	2025-11-20 03:26:54.281
cmi6vdrfg00p8k1jvs5uocdhi	cmi6vdrfa00p5k1jv0bw4ncem	cmi6rm7px00mck1jvgx6v3uzk	1	1	0	DELIVERED	\N	2025-11-20 03:26:39.388	2025-11-20 03:26:54.283
cmi6vdrfg00p9k1jvotzm4xnm	cmi6vdrfa00p5k1jv0bw4ncem	cmi6rm7px00mek1jvnja2660t	1	1	0	DELIVERED	\N	2025-11-20 03:26:39.388	2025-11-20 03:26:54.284
cmi6vejq200pck1jvigqb1znp	cmi6vejpx00pbk1jvkitr0s9v	cmi6rgger00lgk1jvq4avhjal	10	10	0	DELIVERED	\N	2025-11-20 03:27:16.058	2025-11-20 03:48:39.3
cmi6w5q0b00pok1jvvz10mgvg	cmi6w5q0400pnk1jvms8ov2cr	cmi6rraqz00nuk1jvukkpbk8h	1	1	0	DELIVERED	\N	2025-11-20 03:48:23.916	2025-11-20 03:49:00.933
cmi6wmppp00ptk1jva7dhsx8k	cmi6wmppj00psk1jv1tid4wr7	cmi6riwce00lsk1jvf4xadpq7	1	1	0	DELIVERED	\N	2025-11-20 04:01:36.685	2025-11-20 04:23:59.373
cmi6wmppp00puk1jvqjfbdid7	cmi6wmppj00psk1jv1tid4wr7	cmi6riwce00luk1jvi34jti12	5	5	0	DELIVERED	\N	2025-11-20 04:01:36.685	2025-11-20 04:23:59.376
cmi6xf4ga00q2k1jvql986vg1	cmi6xf4fy00q1k1jv7l3rs035	cmi6rihmt00lmk1jvqx5wqs4v	1	1	0	DELIVERED	\N	2025-11-20 04:23:42.154	2025-11-20 04:25:25.151
cmi6xt2y500q9k1jvxxlxeuuh	cmi6xt2y100q8k1jvqm3am305	cmi6rs6h300o0k1jvu6wduy5f	1	1	0	DELIVERED	\N	2025-11-20 04:34:33.39	2025-11-20 04:34:52.114
cmi6yrsn900qek1jvu17y9yry	cmi6yrsn400qdk1jvnfehc2zj	cmi6rqtrj00nok1jvip3jv1e3	1	1	0	DELIVERED	\N	2025-11-20 05:01:32.997	2025-11-20 05:02:01.457
cmi6yszhn00qjk1jvf20fmaqv	cmi6yszhk00qik1jv771xyph0	cmi6rsxkc00o6k1jvgbiwc2he	2	2	0	DELIVERED	\N	2025-11-20 05:02:28.524	2025-11-20 05:02:42.975
cmi71sbke00r1k1jvqx8yag0j	cmi71sbk700r0k1jvc4o4smgn	cmi6rnb5300mwk1jvp1e8gmfc	1	1	0	DELIVERED	\N	2025-11-20 06:25:56.366	2025-11-20 06:26:15.451
cmi71sbke00r2k1jvk2quzwm9	cmi71sbk700r0k1jvc4o4smgn	cmi6rnb5300myk1jvf0gya7ox	4	4	0	DELIVERED	\N	2025-11-20 06:25:56.366	2025-11-20 06:26:15.452
cmi73pfr300r7k1jvc50pyxcb	cmi73pfqi00r6k1jvjm0wg8oh	cmi6ro7p400n6k1jv14st1mvz	1	1	0	DELIVERED	\N	2025-11-20 07:19:41.055	2025-11-20 07:20:01.557
cmi8azch0014yk1jvn22dd3w5	cmi8azcgu014xk1jvj0ut515k	cmi868rkr00ttk1jvh71yq519	1	1	0	DELIVERED	\N	2025-11-21 03:31:06.852	2025-11-21 03:31:29.893
cmi8azch0014zk1jvv809rr9h	cmi8azcgu014xk1jvj0ut515k	cmi868rkr00tvk1jv9fnxjqjo	2	2	0	DELIVERED	\N	2025-11-21 03:31:06.852	2025-11-21 03:31:29.894
cmi8azch00150k1jv2u3479ls	cmi8azcgu014xk1jvj0ut515k	cmi868rkr00txk1jvjgpu6h7l	2	2	0	DELIVERED	\N	2025-11-21 03:31:06.852	2025-11-21 03:31:29.895
cmi8b0eok015lk1jvkcaf14kk	cmi8b0eoh015kk1jvrrs6kodg	cmi86649r00tdk1jv6zzrge5g	1	1	0	DELIVERED	\N	2025-11-21 03:31:56.372	2025-11-21 03:32:20.985
cmi8b0eok015mk1jv9amfi4qa	cmi8b0eoh015kk1jvrrs6kodg	cmi86649r00tfk1jv3xzw5uy3	1	1	0	DELIVERED	\N	2025-11-21 03:31:56.372	2025-11-21 03:32:20.985
cmi8b1nvm016jk1jvqdym7pkt	cmi8b1nvi016ik1jvdl2cx3jj	cmi866ln300tnk1jveo65psqj	2	2	0	DELIVERED	\N	2025-11-21 03:32:54.947	2025-11-21 03:33:17.307
cmi8d1oar016zk1jvkg7q3ctj	cmi8d1oal016yk1jv2mdng45d	cmi86945600u7k1jvk8sf8kgt	1	1	0	DELIVERED	\N	2025-11-21 04:28:54.723	2025-11-21 04:29:09.549
cmi8d2a8o0174k1jvz246ahre	cmi8d2a8j0173k1jvk0oqpdj7	cmi86hjey00ujk1jvifm9rne6	1	1	0	DELIVERED	\N	2025-11-21 04:29:23.16	2025-11-21 04:29:42.295
cmi8d36gv0179k1jvh0i0ns73	cmi8d36gp0178k1jvflpjxayy	cmi86rkp600vpk1jvsdm3zma5	1	1	0	DELIVERED	\N	2025-11-21 04:30:04.927	2025-11-21 04:30:31.779
cmi8d36gv017ak1jvmxpc60e2	cmi8d36gp0178k1jvflpjxayy	cmi86rkp600vrk1jv0avmqgy5	1	1	0	DELIVERED	\N	2025-11-21 04:30:04.927	2025-11-21 04:30:31.779
cmi8d36gv017bk1jv3w4anper	cmi8d36gp0178k1jvflpjxayy	cmi86rkp600vtk1jvyt861t5s	1	1	0	DELIVERED	\N	2025-11-21 04:30:04.927	2025-11-21 04:30:31.781
cmi8d36gv017ck1jvpty6j2f4	cmi8d36gp0178k1jvflpjxayy	cmi86rkp700vvk1jvqqm8kff2	1	1	0	DELIVERED	\N	2025-11-21 04:30:04.927	2025-11-21 04:30:31.782
cmi8d47yr017fk1jvbb02v0y3	cmi8d47yo017ek1jvh29o4qf7	cmi86qc1n00v9k1jvjxfgqzo7	12	12	0	DELIVERED	\N	2025-11-21 04:30:53.524	2025-11-21 10:56:33.427
cmi8d47yr017gk1jv5zsm8853	cmi8d47yo017ek1jvh29o4qf7	cmi86qc1o00vbk1jvggg5s2ir	2	2	0	DELIVERED	\N	2025-11-21 04:30:53.524	2025-11-21 10:56:33.43
cmi8qwqs6000mk1pym7jwg5ua	cmi8qwqrx000lk1pyoji2gb66	cmi6rwaba00osk1jv22o4ubn3	50	50	0	DELIVERED	\N	2025-11-21 10:56:59.286	2025-11-21 10:57:21.569
cmi9ozw4l002zk1pyq0vfnkl9	cmi9ozw4g002yk1pyx1015u4g	cmi9ov8s8002uk1pyai64v6p1	6	6	0	DELIVERED	\N	2025-11-22 02:51:13.126	2025-11-22 02:51:34.499
cmi9rky8q003fk1pym2js2ofq	cmi9rky8b003ek1pyfoj0smmf	cmi9l773w001lk1pyfy2babcl	3	3	0	DELIVERED	\N	2025-11-22 04:03:34.874	2025-11-22 04:03:51.493
cmi9rky8q003gk1pyekr4ffnh	cmi9rky8b003ek1pyfoj0smmf	cmi9l773w001nk1pyfnr8qvvy	5	5	0	DELIVERED	\N	2025-11-22 04:03:34.874	2025-11-22 04:03:51.495
cmi9rky8q003hk1pynwzqmaiq	cmi9rky8b003ek1pyfoj0smmf	cmi9l773x001pk1pysz01sjjc	30	30	0	DELIVERED	\N	2025-11-22 04:03:34.874	2025-11-22 04:03:51.497
cmi9rky8q003ik1pytdqe08c2	cmi9rky8b003ek1pyfoj0smmf	cmi9l773x001rk1py99lvydp2	10	10	0	DELIVERED	\N	2025-11-22 04:03:34.874	2025-11-22 04:03:51.498
cmi9rky8q003jk1py5dakmz3s	cmi9rky8b003ek1pyfoj0smmf	cmi9l773x001tk1py98ymav6y	5	5	0	DELIVERED	\N	2025-11-22 04:03:34.874	2025-11-22 04:03:51.5
cmi9rlp8e003mk1pyba0vjxs2	cmi9rlp8b003lk1pycx45d600	cmi9lai8m0027k1pyf9c71vrf	5	5	0	DELIVERED	\N	2025-11-22 04:04:09.855	2025-11-22 06:05:16.782
cmick00eq0061k1pygn6wj95w	cmick00e60060k1pyhacjj1rm	cmiazj051004wk1py8kot2bs3	5	5	0	DELIVERED	\N	2025-11-24 02:54:39.122	2025-11-24 02:54:55.654
cmick00eq0062k1pyabpmkr5u	cmick00e60060k1pyhacjj1rm	cmiazj051004yk1pyyb6sr0dh	5	5	0	DELIVERED	\N	2025-11-24 02:54:39.122	2025-11-24 02:54:55.655
cmick0pr20067k1pyja06q2w1	cmick0pqz0066k1pyakvdzoj4	cmiazkgqu005gk1pyv2yeese5	30	30	0	DELIVERED	\N	2025-11-24 02:55:11.967	2025-11-24 02:55:28.896
cmick1vre006ck1pygd951f31	cmick1vra006bk1py52guja2n	cmiaziadb004kk1py7y3q10ig	2	2	0	DELIVERED	\N	2025-11-24 02:56:06.411	2025-11-24 02:56:22.624
cmicnlqlk006hk1py0qeafy5c	cmicnlqkk006gk1pyic4y6s3x	cmi8g5c4m018fk1jvkrk4mo01	1	1	0	DELIVERED	\N	2025-11-24 04:35:31.688	2025-11-24 04:35:51.042
cmicnpb08006mk1py5h50q9am	cmicnpb03006lk1pyypfd6yoc	cmib090kx005wk1py0zdl9w5h	1	1	0	DELIVERED	\N	2025-11-24 04:38:18.104	2025-11-24 04:38:39.433
cmicnqbux006rk1pyid9cjhp2	cmicnqbut006qk1pyc1koftje	cmi8g55ep0189k1jvpr66gkth	3	3	0	DELIVERED	\N	2025-11-24 04:39:05.866	2025-11-24 04:39:27.319
cmicnr7bt006wk1pywspicpus	cmicnr7bp006vk1py7cr09x73	cmi8g5k3g018lk1jvbosd6toh	2	2	0	DELIVERED	\N	2025-11-24 04:39:46.649	2025-11-24 04:40:00.46
cmicslw6p007tk1pys2m23isf	cmicslw6h007sk1pyzr71b8ml	cmiazk4p50056k1py4bz9bek1	50	50	0	DELIVERED	\N	2025-11-24 06:55:37.009	2025-11-24 07:01:08.672
cmicslw6p007uk1pykn2oak9t	cmicslw6h007sk1pyzr71b8ml	cmiazk4p50058k1py8b6yvq46	20	20	0	DELIVERED	\N	2025-11-24 06:55:37.009	2025-11-24 07:01:08.675
cmiea7plu00cgk1pyibu14mz4	cmiea7pl900cfk1pyy4ly74fb	cmidwv9n700abk1py0px970g8	25	25	0	DELIVERED	\N	2025-11-25 07:56:14.562	2025-11-25 07:56:35.197
cmiea8kzl00cjk1pyxnjwjs3v	cmiea8kzi00cik1pyo6vf6rio	cmidwz1pl00b3k1py76dw7whc	5	5	0	DELIVERED	\N	2025-11-25 07:56:55.234	2025-11-25 07:57:06.301
cmiea8kzl00ckk1pyfc47ruv4	cmiea8kzi00cik1pyo6vf6rio	cmidwz1pm00b5k1py58s9fqyn	10	10	0	DELIVERED	\N	2025-11-25 07:56:55.234	2025-11-25 07:57:06.302
cmiea95ge00cnk1py410tk7hy	cmiea95gb00cmk1pyem4iyi63	cmiaziqit004qk1py4jyi0esv	4	4	0	DELIVERED	\N	2025-11-25 07:57:21.759	2025-11-25 07:57:50.512
cmieaa76j00csk1py689j8df1	cmieaa76g00crk1pyf0ptl81y	cmidwug5t00a5k1py9nvo8dd0	10	10	0	DELIVERED	\N	2025-11-25 07:58:10.652	2025-11-25 07:59:02.124
cmieabmb700cxk1pyl0oakvv2	cmieabmb300cwk1pydks3ocgb	cmidww1pf00ahk1py5apfkdpf	1	1	0	DELIVERED	\N	2025-11-25 07:59:16.915	2025-11-25 07:59:40.086
cmieacfjn00d2k1pyi1lkeqz8	cmieacfjj00d1k1pyp8egjm6l	cmidwt0hw009lk1pyieuiy89q	1	1	0	DELIVERED	\N	2025-11-25 07:59:54.803	2025-11-25 08:00:12.727
cmieacfjn00d3k1pykg0dy8yh	cmieacfjj00d1k1pyp8egjm6l	cmidwt0hw009nk1pyise0m17t	1	1	0	DELIVERED	\N	2025-11-25 07:59:54.803	2025-11-25 08:00:12.73
cmieacfjn00d4k1py8wx1inki	cmieacfjj00d1k1pyp8egjm6l	cmidwt0hw009pk1pymiefqlvg	1	1	0	DELIVERED	\N	2025-11-25 07:59:54.803	2025-11-25 08:00:12.733
cmiead7va00d9k1pyslz1scj9	cmiead7v700d8k1pyw18mod5z	cmidwtzih009zk1pyxo3uvlec	5	5	0	DELIVERED	\N	2025-11-25 08:00:31.51	2025-11-25 08:00:51.02
cmieae3un00dek1pysxf5yi52	cmieae3uh00ddk1py7r00nkq9	cmidwwwec00ank1pyzx8f8peo	10	10	0	DELIVERED	\N	2025-11-25 08:01:12.959	2025-11-25 08:01:30.52
cmieaeuh700dhk1pyifiqbsjh	cmieaeuh400dgk1pyy3i8eoki	cmidx09g100bnk1pyusz6arhb	3	3	0	DELIVERED	\N	2025-11-25 08:01:47.467	2025-11-25 08:02:10.25
cmieafnrk00dmk1pyvj474tgc	cmieafnrg00dlk1pyk17w6eek	cmidwzaq000bdk1py1z921shw	1	1	0	DELIVERED	\N	2025-11-25 08:02:25.424	2025-11-25 08:02:52.87
cmieafnrk00dnk1pyd1re987p	cmieafnrg00dlk1pyk17w6eek	cmidwzaq000bfk1pytynopazu	2	2	0	DELIVERED	\N	2025-11-25 08:02:25.424	2025-11-25 08:02:52.871
cmifez5xm00gxk1py8rowsjn6	cmifez5wx00gwk1pyg7kkfvkw	cmifbl5mo00fqk1pyeesdb6of	4	4	0	DELIVERED	\N	2025-11-26 02:57:20.075	2025-11-26 03:01:29.072
cmifez5xm00gyk1py8tki5rhe	cmifez5wx00gwk1pyg7kkfvkw	cmifbl5mo00fsk1pydnfpy6pl	10	10	0	DELIVERED	\N	2025-11-26 02:57:20.075	2025-11-26 03:01:29.077
cmifez5xm00gzk1pyyk6cpf9g	cmifez5wx00gwk1pyg7kkfvkw	cmifbl5mo00fuk1pyvco2jmy1	2	2	0	DELIVERED	\N	2025-11-26 02:57:20.075	2025-11-26 03:01:29.078
cmifl97hq00hsk1pyu5ei1j4l	cmifl97h900hrk1pyu9vpm6pt	cmidwy45s00atk1pyxaegb3pb	1	1	0	DELIVERED	\N	2025-11-26 05:53:06.35	2025-11-26 05:53:54.409
cmifl97hq00htk1pyew6rvppb	cmifl97h900hrk1pyu9vpm6pt	cmidwy45s00avk1py30hc35p7	1	1	0	DELIVERED	\N	2025-11-26 05:53:06.35	2025-11-26 05:53:54.411
cmifl9ghz00hwk1pyrsvfcu1o	cmifl9ghx00hvk1pyuimtuy6y	cmifbhi4600fak1py0zojmgpr	2	2	0	DELIVERED	\N	2025-11-26 05:53:18.024	2025-11-26 05:54:13.984
cmifl9ghz00hxk1pyc6kyznd6	cmifl9ghx00hvk1pyuimtuy6y	cmifbhi4600fck1pya841nem2	3	3	0	DELIVERED	\N	2025-11-26 05:53:18.024	2025-11-26 05:54:13.985
cmifl9pg800i0k1pysrpby09f	cmifl9pg600hzk1pycsb35snm	cmifbm0uo00g4k1pyv85vrtp4	1	1	0	DELIVERED	\N	2025-11-26 05:53:29.625	2025-11-26 05:54:29.705
cmifl9pg800i1k1py840qsqyg	cmifl9pg600hzk1pycsb35snm	cmifbm0uo00g6k1pyn5e3d8ao	4	4	0	DELIVERED	\N	2025-11-26 05:53:29.625	2025-11-26 05:54:29.706
cmifl9pg800i2k1pywl4vpcvn	cmifl9pg600hzk1pycsb35snm	cmifbm0uo00g8k1pyef04qj3w	2	2	0	DELIVERED	\N	2025-11-26 05:53:29.625	2025-11-26 05:54:29.706
cmiflbbph00ibk1py9dgb0k8o	cmiflbbpc00iak1pyxk6b8hzu	cmifbn87700gsk1pylyigtb20	3	3	0	DELIVERED	\N	2025-11-26 05:54:45.126	2025-11-26 05:55:02.168
cmiflc2jb00igk1py2h1zyx1h	cmiflc2j600ifk1pywqwomwlr	cmifbmzqs00gik1pyeafxl0v1	10	10	0	DELIVERED	\N	2025-11-26 05:55:19.896	2025-11-26 05:55:34.971
cmiflc2jb00ihk1pyy1h70p62	cmiflc2j600ifk1pywqwomwlr	cmifbmzqs00gkk1pyvt1s3gce	1	1	0	DELIVERED	\N	2025-11-26 05:55:19.896	2025-11-26 05:55:34.972
cmigs771n00mbk1pydfns5vrh	cmigs771h00mak1pygjb1x9rf	cmigrag7m00lek1py5hqhoyda	3	3	0	DELIVERED	\N	2025-11-27 01:55:15.947	2025-11-27 01:55:36.098
cmigxv2qr00njk1pybshx0c82	cmigxv2qi00nik1py383e9b30	cmifbh2sj00f4k1pyr42ra2x0	1	1	0	DELIVERED	\N	2025-11-27 04:33:48.195	2025-11-27 04:34:02.135
cmigxvxr800nok1pycklszp30	cmigxvxr400nnk1pywstb93zw	cmigr5pje00k8k1pyn7jqja81	2	2	0	DELIVERED	\N	2025-11-27 04:34:28.388	2025-11-27 04:34:41.087
cmigz6p8i00ouk1py58qsupay	cmigz6p8c00otk1py05qxfrbw	cmigr3eyr00jqk1pyyrh82p2v	2	2	0	DELIVERED	\N	2025-11-27 05:10:50.178	2025-11-27 05:11:04.424
cmigz89rm00ozk1py1qtdrqyp	cmigz89ri00oyk1py2bwduqit	cmigr7igs00kkk1pybs5pxc4h	2	2	0	DELIVERED	\N	2025-11-27 05:12:03.442	2025-11-27 05:12:18.22
cmigz89rm00p0k1py526dkktu	cmigz89ri00oyk1py2bwduqit	cmigr7igs00kmk1py9p0ajl5c	1	1	0	DELIVERED	\N	2025-11-27 05:12:03.442	2025-11-27 05:12:18.221
cmigz89rm00p1k1pyvihl6v3x	cmigz89ri00oyk1py2bwduqit	cmigr7igs00kok1pycvescahl	1	1	0	DELIVERED	\N	2025-11-27 05:12:03.442	2025-11-27 05:12:18.222
cmigza33n00p6k1pypgh93aho	cmigza33k00p5k1pywt98i4kw	cmigr9rnz00l4k1py05h81p7b	5	5	0	DELIVERED	\N	2025-11-27 05:13:28.116	2025-11-27 05:13:42.244
cmigza33n00p7k1pylpubrk43	cmigza33k00p5k1pywt98i4kw	cmigr9rnz00l6k1pyyhesw76l	20	20	0	DELIVERED	\N	2025-11-27 05:13:28.116	2025-11-27 05:13:42.245
cmigzb7h700pak1py7xepfmdw	cmigzb7h300p9k1pyjgipy7o4	cmigr4cpn00k2k1pyjxjvviep	1	1	0	DELIVERED	\N	2025-11-27 05:14:20.444	2025-11-27 05:14:38.943
cmigzbx8r00pfk1pynul9xl96	cmigzbx8o00pek1py49ekvs9p	cmigr8ajr00kyk1pykkjmo5hj	1	1	0	DELIVERED	\N	2025-11-27 05:14:53.835	2025-11-27 05:15:17.504
cmigzdfzx00pkk1py5jjl4oy6	cmigzdfzs00pjk1pyp8lqf1m4	cmifbk7rb00fkk1py0dbeksw0	5	5	0	DELIVERED	\N	2025-11-27 05:16:04.797	2025-11-27 05:16:18.969
cmih4113700ptk1pyljvmxi1e	cmih4112c00psk1pyw52rj5a2	cmigr29qo00jkk1pyj0i6l057	2	2	0	DELIVERED	\N	2025-11-27 07:26:23.683	2025-11-27 07:26:39.68
cmih41vbq00pyk1pypyycwl5q	cmih41vbl00pxk1pyicbkuxsn	cmigr400i00jwk1pydu8r6ybl	3	3	0	DELIVERED	\N	2025-11-27 07:27:02.87	2025-11-27 07:27:17.446
cmiihly8t00whk1py697xlc72	cmiihly8p00wgk1py2urpmcvu	cmigxhz5100n0k1pyke6lvnbn	1	1	0	DELIVERED	\N	2025-11-28 06:34:20.957	2025-11-28 06:34:54.429
cmiihk74j00w8k1py3acsw5ok	cmiihk74700w7k1py0dr7rrao	cmigyvzjg00o5k1pyeqp6jpg1	2	2	0	DELIVERED	\N	2025-11-28 06:32:59.155	2025-11-28 06:33:16.155
cmiihkuz800wdk1py1l8tsbok	cmiihkuz500wck1py764r7dd5	cmigyxhc000olk1pyl3sli8nt	10	10	0	DELIVERED	\N	2025-11-28 06:33:30.069	2025-11-28 06:33:50.302
cmiihkuz800wek1py535l1mdd	cmiihkuz500wck1py764r7dd5	cmigyxhc000onk1py02hx4p2j	2	2	0	DELIVERED	\N	2025-11-28 06:33:30.069	2025-11-28 06:33:50.303
cmiihly8t00wik1pyhlrrmufn	cmiihly8p00wgk1py2urpmcvu	cmigxhz5100n2k1pykv57eur2	5	5	0	DELIVERED	\N	2025-11-28 06:34:20.957	2025-11-28 06:34:54.43
cmiihmwpm00wlk1pyu74zphka	cmiihmwpj00wkk1py14c6nopz	cmii65fuu00ruk1pybvntwsx1	1	1	0	DELIVERED	\N	2025-11-28 06:35:05.626	2025-11-28 06:35:19.936
cmiihnlzz00wqk1pycwwlr3lc	cmiihnlzv00wpk1py3gqhr0yz	cmigywkqo00obk1pyu05bz0rl	1	1	0	DELIVERED	\N	2025-11-28 06:35:38.4	2025-11-28 06:36:12.13
cmiihnlzz00wrk1pydfd51w08	cmiihnlzv00wpk1py3gqhr0yz	cmigywkqp00odk1pyou3sy7a3	1	1	0	DELIVERED	\N	2025-11-28 06:35:38.4	2025-11-28 06:36:12.131
cmiihp9ic00wwk1pyt02o2sn3	cmiihp9i800wvk1pyb26fazlj	cmii64yb600rek1pyunu0fl7u	1	1	0	DELIVERED	\N	2025-11-28 06:36:55.525	2025-11-28 06:37:17.851
cmiihp9ic00wxk1py0moe3vls	cmiihp9i800wvk1pyb26fazlj	cmii64yb700rgk1pykv95bphd	1	1	0	DELIVERED	\N	2025-11-28 06:36:55.525	2025-11-28 06:37:17.853
cmijpcy1700zdk1pyjpsp1ayd	cmijpcy0x00zck1py4nuhymf4	cmiif08s600vtk1pynqv4m5d1	10	10	0	DELIVERED	\N	2025-11-29 02:59:03.883	2025-11-29 02:59:30.249
cmiilbvxr00x7k1pyvsps7z79	cmiilbvxk00x6k1pyusr6xru3	cmigxh5sx00muk1pyvqo7u249	1	1	0	DELIVERED	\N	2025-11-28 08:18:29.871	2025-11-29 02:59:41.742
cmijs8bw500zmk1py3dp1nev3	cmijs8bvq00zlk1pyx4y0jazs	cmijm2wct00ysk1pymnhvo5tw	3	3	0	DELIVERED	\N	2025-11-29 04:19:27.413	2025-11-29 04:19:40.984
cmijxozh3010bk1pylzom3wqm	cmijxozgs010ak1py8teh28j0	cmiibh03n00u9k1pykyrui6mf	10	10	0	DELIVERED	\N	2025-11-29 06:52:22.551	2025-11-29 06:52:53.813
cmijxq1cy010gk1py4mgwohhc	cmijxq1ct010fk1pyc462tdvu	cmiiblszw00v4k1py17wyl8lo	3	3	0	DELIVERED	\N	2025-11-29 06:53:11.65	2025-11-29 06:53:29.179
cmijxqq4e010lk1py1vqbrifg	cmijxqq4b010kk1pyzh19mpe4	cmiibm4vd00vak1pybcvh5jb4	1	1	0	DELIVERED	\N	2025-11-29 06:53:43.742	2025-11-29 06:53:59.187
cmijxqq4e010mk1py4f22170n	cmijxqq4b010kk1pyzh19mpe4	cmiibm4vd00vck1pyldpz81ri	1	1	0	DELIVERED	\N	2025-11-29 06:53:43.742	2025-11-29 06:53:59.188
cmijxrdyc010rk1pyiodcdwt3	cmijxrdy7010qk1py8yq8n3mx	cmiibnv0k00vpk1pyj4vd9wtz	2	2	0	DELIVERED	\N	2025-11-29 06:54:14.628	2025-11-29 06:54:30.813
cmijxs1w1010wk1py20fw61l3	cmijxs1vy010vk1pyj5vtis8z	cmijm14g100xwk1pykfjeqf4o	2	2	0	DELIVERED	\N	2025-11-29 06:54:45.65	2025-11-29 06:54:59.093
cmijxs1w1010xk1py2aro197r	cmijxs1vy010vk1pyj5vtis8z	cmijm14g100xyk1pyphbj3293	2	2	0	DELIVERED	\N	2025-11-29 06:54:45.65	2025-11-29 06:54:59.094
cmijxsruq0112k1pyssrv5e0q	cmijxsruj0111k1pyj315d8u9	cmijm1p4500y6k1py4lqu52il	5	5	0	DELIVERED	\N	2025-11-29 06:55:19.298	2025-11-29 06:55:32.322
cmijxtdt50117k1pyvnpq7xkp	cmijxtdt20116k1pycmpuwtyy	cmijm3aty00yyk1pycol4og8s	5	5	0	DELIVERED	\N	2025-11-29 06:55:47.753	2025-11-29 06:56:03.632
cmijxtdt50118k1pyys13ezwk	cmijxtdt20116k1pycmpuwtyy	cmijm3aty00z0k1pypighsz00	2	2	0	DELIVERED	\N	2025-11-29 06:55:47.753	2025-11-29 06:56:03.633
cmijxtdt50119k1pyz183h5s2	cmijxtdt20116k1pycmpuwtyy	cmijm3aty00z2k1pyw69030tk	1	1	0	DELIVERED	\N	2025-11-29 06:55:47.753	2025-11-29 06:56:03.634
cmijxu2vf011ek1pyh55jre8p	cmijxu2vc011dk1pyzcsupbyq	cmijm2nc400yik1py136uj3kl	5	5	0	DELIVERED	\N	2025-11-29 06:56:20.235	2025-11-29 06:56:49.922
cmijxu2vf011fk1pyotbp6zys	cmijxu2vc011dk1pyzcsupbyq	cmijm2nc400ykk1py8dehqz2h	10	10	0	DELIVERED	\N	2025-11-29 06:56:20.235	2025-11-29 06:56:49.923
cmik0uiyv011mk1py4hm7g3bh	cmik0uiyo011lk1pylx3gysjn	cmijm2a3m00yck1pyeof7p2tr	5	5	0	DELIVERED	\N	2025-11-29 08:20:39.944	2025-11-29 08:20:54.575
cmimpi69d015ik1py5fq4ua0a	cmimpi69a015hk1pyss1vqe05	cmilsr4mv013jk1py4by3x8vi	30	30	0	DELIVERED	\N	2025-12-01 05:26:26.354	2025-12-01 05:26:53.674
cmimpjde6015nk1py3ewwzflk	cmimpjde3015mk1py7vv6m06r	cmilsqvsl0135k1pyrofw5cdl	10	10	0	DELIVERED	\N	2025-12-01 05:27:22.255	2025-12-01 05:27:40.409
cmimpjde6015ok1pyoxipwp33	cmimpjde3015mk1py7vv6m06r	cmilsqvsl0137k1py35pe590l	5	5	0	DELIVERED	\N	2025-12-01 05:27:22.255	2025-12-01 05:27:40.41
cmimpjde6015pk1py09p8uthw	cmimpjde3015mk1py7vv6m06r	cmilsqvsl0139k1pysyja1yos	2	2	0	DELIVERED	\N	2025-12-01 05:27:22.255	2025-12-01 05:27:40.411
cmimpkb2x015sk1pyr66xvvr8	cmimpkb2u015rk1pyfjpzkq8d	cmimhkd4t014qk1pywx4go4oc	5	5	0	DELIVERED	\N	2025-12-01 05:28:05.913	2025-12-01 05:28:25.03
cmimplex1015xk1pyvwg2700l	cmimplewx015wk1py5iwcmzql	cmilsrisb013vk1pyip6qbw11	5	5	0	DELIVERED	\N	2025-12-01 05:28:57.541	2025-12-01 05:29:16.334
cmimplex1015yk1pyq1wbhqe7	cmimplewx015wk1py5iwcmzql	cmilsrisc013xk1pymb51at9a	10	10	0	DELIVERED	\N	2025-12-01 05:28:57.541	2025-12-01 05:29:16.335
cmimpmcuw0163k1pylzkezzn9	cmimpmcuq0162k1pypov073ij	cmilsqggv012pk1pyv5clmige	20	20	0	DELIVERED	\N	2025-12-01 05:29:41.528	2025-12-01 05:30:14.529
cmimu2ot4016ck1py4vltl92n	cmimu2osi016bk1py31nqilie	cmilsr9f9013pk1pyn6kanfee	10	10	0	DELIVERED	\N	2025-12-01 07:34:21.976	2025-12-01 07:34:40.426
cmimu3q1h016jk1pyfsmt0e4g	cmimu3q1e016ik1pyz8ptjgt6	cmimdhd9v014dk1py2c0yf89q	1	1	0	DELIVERED	\N	2025-12-01 07:35:10.23	2025-12-01 07:35:42.55
cmimu3q1h016kk1pygrpcf6d9	cmimu3q1e016ik1pyz8ptjgt6	cmimdhd9w014fk1py2vtdd8sr	20	20	0	DELIVERED	\N	2025-12-01 07:35:10.23	2025-12-01 07:35:42.551
cmio8i4r901afk1py0enk050s	cmio8i4qk01aek1py76t6c9t3	cmilsqpvg012vk1pyfedjrfhs	20	20	0	DELIVERED	\N	2025-12-02 07:06:03.285	2025-12-02 07:06:38.04
cmio8i4r901agk1pyxd2jybuz	cmio8i4qk01aek1py76t6c9t3	cmilsqpvh012xk1pygiug3z4j	20	20	0	DELIVERED	\N	2025-12-02 07:06:03.285	2025-12-02 07:06:38.041
cmio8jkvb01ajk1pyptv6uelp	cmio8jkv701aik1py6s8nna46	cminzunwu0190k1pym41wu0iu	10	10	0	DELIVERED	\N	2025-12-02 07:07:10.824	2025-12-02 07:07:40.036
cmio8kmuj01aok1pyfzo9gmcf	cmio8kmug01ank1pyjfvftki3	cminwmww7017uk1pya48nfdi2	1	1	0	DELIVERED	\N	2025-12-02 07:08:00.044	2025-12-02 07:08:21.117
cmipfx4xw01f1k1pybyvward3	cmipfx4x901f0k1py5jppoyjs	cmipc20uf01ewk1pyh7p32pta	1	1	0	DELIVERED	\N	2025-12-03 03:21:26.852	2025-12-03 03:22:03.687
cmipgnuob01f6k1py7g3nlbj6	cmipgnuo501f5k1py2ucr4k0z	cmipbvuj701dzk1pyn757tdo0	5	5	0	DELIVERED	\N	2025-12-03 03:42:13.26	2025-12-03 03:46:26.808
cmipgnuoc01f7k1pydag1cavu	cmipgnuo501f5k1py2ucr4k0z	cmipbvuj701e1k1pyswrih7gf	10	10	0	DELIVERED	\N	2025-12-03 03:42:13.26	2025-12-03 03:46:26.81
cmipgnuoc01f8k1pyan0q8wtr	cmipgnuo501f5k1py2ucr4k0z	cmipbvuj701e3k1pyle85yb1q	10	10	0	DELIVERED	\N	2025-12-03 03:42:13.26	2025-12-03 03:46:26.811
cmipnbci001flk1pyztos6p3l	cmipnbchk01fkk1pyycl0akbh	cmipbzfdz01ejk1pyp5vhhqjf	60	60	0	DELIVERED	\N	2025-12-03 06:48:27.144	2025-12-03 06:48:51.252
cmipnbci001fmk1py5ieexam8	cmipnbchk01fkk1pyycl0akbh	cmipbzfe001elk1pyq0qn7zaj	2	2	0	DELIVERED	\N	2025-12-03 06:48:27.144	2025-12-03 06:48:51.254
cmipnchxx01fpk1py1zgjyn6s	cmipnchxs01fok1pycwp6rdkc	cminwmcw3017ek1pyuwi5q1d0	1	1	0	DELIVERED	\N	2025-12-03 06:49:20.854	2025-12-03 06:49:42.437
cmipndrij01fuk1pyf3coa41d	cmipndrie01ftk1pyikkyr3jo	cminwmr29017kk1pygpvez6pf	5	5	0	DELIVERED	\N	2025-12-03 06:50:19.915	2025-12-03 06:50:43.462
cmipndrij01fvk1pyvhj261bz	cmipndrie01ftk1pyikkyr3jo	cminwmr29017mk1pyz2b1ogxp	10	10	0	DELIVERED	\N	2025-12-03 06:50:19.915	2025-12-03 06:50:43.463
cmiqs8zjx01n9k1py6ydew3dz	cmiqs8zjr01n8k1pys99dlr26	cminzornc018lk1pyku2twhk8	1	1	0	DELIVERED	\N	2025-12-04 01:54:21.309	2025-12-04 01:54:28.024
cmiqxegc201nmk1pyaj8kjltu	cmiqxegbm01nlk1pym9te7zeq	cmiqrejbp01l8k1pyacr628xu	5	5	0	DELIVERED	\N	2025-12-04 04:18:34.419	2025-12-04 04:19:04.528
cmiqxegc201nnk1pyecmi4gak	cmiqxegbm01nlk1pym9te7zeq	cmiqrejbp01lak1pywhf50xpk	5	5	0	DELIVERED	\N	2025-12-04 04:18:34.419	2025-12-04 04:19:04.529
cmiqxse4501nsk1py1f6uwgbq	cmiqxse3z01nrk1pyfbaxx6wg	cmiqrcfn201k8k1pyvn7jccpj	3	3	0	DELIVERED	\N	2025-12-04 04:29:24.725	2025-12-04 04:29:50.671
cmiqyp7ox01nzk1py4o5624ex	cmiqyp7os01nyk1pygsdpnw9h	cmiqrd4ow01kwk1pylabx5ahw	15	15	0	DELIVERED	\N	2025-12-04 04:54:56.049	2025-12-04 04:55:32.76
cmiqyp7ox01o0k1py0y12v0bs	cmiqyp7os01nyk1pygsdpnw9h	cmiqrd4ow01kyk1pyshu56upk	5	5	0	DELIVERED	\N	2025-12-04 04:54:56.049	2025-12-04 04:55:32.761
cmir0b8hz01o5k1py6jihkm1t	cmir0b8ho01o4k1pye9qdcvvh	cmiqrct3r01kek1pyp0qyik8m	2	2	0	DELIVERED	\N	2025-12-04 05:40:03.144	2025-12-04 05:40:33.902
cmir0b8hz01o6k1pyzcuy2g5h	cmir0b8ho01o4k1pye9qdcvvh	cmiqrct3r01kgk1py0tyk79or	2	2	0	DELIVERED	\N	2025-12-04 05:40:03.144	2025-12-04 05:40:33.904
cmir0b8i001o7k1py6qy4vjqw	cmir0b8ho01o4k1pye9qdcvvh	cmiqrct3r01kik1pytnj2yhvq	2	2	0	DELIVERED	\N	2025-12-04 05:40:03.144	2025-12-04 05:40:33.904
cmir0b8i001o8k1pyd854qwbr	cmir0b8ho01o4k1pye9qdcvvh	cmiqrct3r01kkk1py4wd8h6je	4	4	0	DELIVERED	\N	2025-12-04 05:40:03.144	2025-12-04 05:40:33.906
cmir0ct2y01odk1py6kaj9vm4	cmir0ct2v01ock1pyzx3tsddr	cmiqrh6mg01msk1pytnz66tg1	10	10	0	DELIVERED	\N	2025-12-04 05:41:16.475	2025-12-04 05:41:36.701
cmimphrwy015fk1py54wij2br	cmimphrwe015ek1pyj2alx29x	cmilsr4mv013jk1py4by3x8vi	30	30	0	DELIVERED	\N	2025-12-01 05:26:07.762	2025-12-06 02:28:45.574
cmir0ct2y01oek1pylzyhvj7b	cmir0ct2v01ock1pyzx3tsddr	cmiqrh6mg01muk1pyaxca4qs6	10	10	0	DELIVERED	\N	2025-12-04 05:41:16.475	2025-12-04 05:41:36.702
cmir0ct2y01ofk1pywqkq0lg5	cmir0ct2v01ock1pyzx3tsddr	cmiqrh6mg01mwk1py5yt9g14n	40	40	0	DELIVERED	\N	2025-12-04 05:41:16.475	2025-12-04 05:41:36.705
cmir0ct2y01ogk1py208kvnpb	cmir0ct2v01ock1pyzx3tsddr	cmiqrh6mg01myk1pyva0i084s	5	5	0	DELIVERED	\N	2025-12-04 05:41:16.475	2025-12-04 05:41:36.706
cmir0dz5701ojk1pym66w4kd4	cmir0dz5501oik1pyzqqeu5kh	cmiqrbnqs01jok1py6bbuzyjq	1	1	0	DELIVERED	\N	2025-12-04 05:42:10.988	2025-12-04 05:42:34.043
cmir0dz5701okk1pyv77rixuh	cmir0dz5501oik1pyzqqeu5kh	cmiqrbnqs01jqk1pyd9f0251b	1	1	0	DELIVERED	\N	2025-12-04 05:42:10.988	2025-12-04 05:42:34.044
cmir18vy401opk1pydzhouiwc	cmir18vxy01ook1pykgf01ywo	cmiqrg0fn01m6k1pygxvrd6c3	1	1	0	DELIVERED	\N	2025-12-04 06:06:13.181	2025-12-04 06:06:37.541
cmir1a05l01ouk1py1msr71kk	cmir1a05h01otk1py3o0hfc0i	cmiqrfqpw01m0k1pymsm46xj1	1	1	0	DELIVERED	\N	2025-12-04 06:07:05.289	2025-12-04 06:07:41.076
cmir1chuc01p2k1pyb0gnacm8	cmir1chtf01p1k1py0pbpytka	cmiqrga1e01mck1pypsdvw9cq	5	5	0	DELIVERED	\N	2025-12-04 06:09:01.524	2025-12-04 06:09:23.559
cmir1chuc01p3k1py1cuogk2m	cmir1chtf01p1k1py0pbpytka	cmiqrga1e01mek1pycad0bah9	2	2	0	DELIVERED	\N	2025-12-04 06:09:01.524	2025-12-04 06:09:23.56
cmir1bvbd01ozk1pyfsyhkhrc	cmir1bvb901oyk1py414ilsfw	cmiqrgmlr01mmk1py5vljwpxg	3	3	0	DELIVERED	\N	2025-12-04 06:08:32.329	2025-12-04 08:05:33.264
cmisvx34601wxk1pyark7vkdc	cmisvx33o01wwk1pyhikuogsf	cmis76g3h01vck1pyaf9oxzmq	20	20	0	DELIVERED	\N	2025-12-05 13:12:36.87	2025-12-06 02:26:54.781
cmisvvcpa01wsk1pyl3fni5jh	cmisvvcp501wrk1pyv7o7x4p5	cmis76ltx01vik1py02s1omr0	2	2	0	DELIVERED	\N	2025-12-05 13:11:15.983	2025-12-06 02:27:03.673
cmito03uw001yk1q3vdulfy07	cmito03up001xk1q3s7uumwy1	cmiqrc6g201jyk1py7fnp5lw1	2	2	0	DELIVERED	\N	2025-12-06 02:18:47.049	2025-12-06 02:27:11.568
cmito03uw001zk1q3dhxrm7w0	cmito03up001xk1q3s7uumwy1	cmiqrc6g201k0k1pyk7x4bb47	20	20	0	DELIVERED	\N	2025-12-06 02:18:47.049	2025-12-06 02:27:11.569
cmito0ix80022k1q3kqi1xmzh	cmito0iwd0021k1q3d121p9pf	cmiqrf4cy01lok1pyjguo7bp6	5	5	0	DELIVERED	\N	2025-12-06 02:19:06.573	2025-12-06 02:27:19.982
cmito0t0c0025k1q3fw23w1ta	cmito0t090024k1q3k1nx8t1a	cmiqrfewn01luk1pyk6nq66xq	2	2	0	DELIVERED	\N	2025-12-06 02:19:19.644	2025-12-06 02:27:31.878
cmito15oq0028k1q3y4w5es7g	cmito15on0027k1q36s6os437	cmir6kktp01q0k1pyrn57yzvh	2	2	0	DELIVERED	\N	2025-12-06 02:19:36.074	2025-12-06 02:27:50.37
cmito1hh9002bk1q3gngid28r	cmito1hh6002ak1q39tn8b80f	cmis76ay101v2k1pygbjvimga	3	3	0	DELIVERED	\N	2025-12-06 02:19:51.358	2025-12-06 02:27:58.677
cmito1hh9002ck1q31kcgb6h8	cmito1hh6002ak1q39tn8b80f	cmis76ay101v4k1pysznano1t	5	5	0	DELIVERED	\N	2025-12-06 02:19:51.358	2025-12-06 02:27:58.677
cmito1r7s002fk1q3azkduh5k	cmito1r7o002ek1q3emc9xes5	cmir7og8v01rak1py8i4fabex	1	1	0	DELIVERED	\N	2025-12-06 02:20:03.977	2025-12-06 02:28:06.388
cmito1r7s002gk1q3c8jhl728	cmito1r7o002ek1q3emc9xes5	cmir7og8v01rck1pyzlo141o0	2	2	0	DELIVERED	\N	2025-12-06 02:20:03.977	2025-12-06 02:28:06.389
cmito2vys0002k16owt1k8fpj	cmito2vyi0001k16o9ougqoqk	cmir7obkg01r4k1pyx1pw0d2y	10	10	0	DELIVERED	\N	2025-12-06 02:20:56.788	2025-12-06 02:28:14.07
cmito3ik80005k16ol93w0m1j	cmito3iht0004k16oxhcfek9v	cmis762c201usk1pyyme63fnh	10	10	0	DELIVERED	\N	2025-12-06 02:21:26.072	2025-12-06 02:28:22.739
cmito3ik80006k16o760huqn2	cmito3iht0004k16oxhcfek9v	cmis762c201uuk1pynol5fq02	5	5	0	DELIVERED	\N	2025-12-06 02:21:26.072	2025-12-06 02:28:22.766
cmiwjxm43004qk17n2mtvtx7d	cmiwjxm3x004pk17nowbcqq1f	cmir6kh8n01puk1py2qu1fs7z	3	3	0	DELIVERED	\N	2025-12-08 02:48:10.803	2025-12-08 02:48:42.463
cmiwk3a8l004vk17n6qr8kvk2	cmiwk3a84004uk17ng6aa0r8e	cmir6ko1f01q6k1pyu2j2hvvv	2	2	0	DELIVERED	\N	2025-12-08 02:52:35.349	2025-12-08 02:52:45.353
cmiwqz02u005kk17nyckg98er	cmiwqz01n005jk17n342h5xq9	cmiwhbwcw003ek17n26vjbz0p	5	5	0	DELIVERED	\N	2025-12-08 06:05:12.87	2025-12-08 06:05:43.073
cmiwqz02u005lk17n1l1jkcqm	cmiwqz01n005jk17n342h5xq9	cmiwhbwcw003gk17nog3etww4	10	10	0	DELIVERED	\N	2025-12-08 06:05:12.87	2025-12-08 06:05:43.074
cmiwr09bp005qk17nafyg7e1f	cmiwr09bk005pk17nklw1skm3	cmiwhb26i002ok17nw1kudauk	2	2	0	DELIVERED	\N	2025-12-08 06:06:11.509	2025-12-08 06:06:49.777
cmiwr0dda005tk17nkbkhwqxs	cmiwr0dd6005sk17nv3apmvcw	cmiwhb26i002ok17nw1kudauk	2	2	0	DELIVERED	\N	2025-12-08 06:06:16.751	2025-12-08 06:07:09.068
cmiwr27jn005yk17no0bfyz4t	cmiwr27jj005xk17nxgpxmrge	cmiwhbpye0038k17n6j3uhycn	10	10	0	DELIVERED	\N	2025-12-08 06:07:42.515	2025-12-08 06:08:09.276
cmiwr3n7d0063k17nc0ohtxmi	cmiwr3n730062k17nq3gvptqe	cmiwharwh002ik17n4fwfzdc6	2	2	0	DELIVERED	\N	2025-12-08 06:08:49.465	2025-12-08 06:09:14.666
cmiwr5orx0068k17nqcyd6tpj	cmiwr5ort0067k17ndkutvdoi	cmiwi4hx60046k17ns2zdikn1	27	27	0	DELIVERED	\N	2025-12-08 06:10:24.813	2025-12-08 06:10:45.87
cmiwr6pmx006dk17na0z64aaw	cmiwr6pmu006ck17nsurolqxy	cmiwhn55f003vk17nbckmho83	10	10	0	DELIVERED	\N	2025-12-08 06:11:12.586	2025-12-08 06:11:37.967
cmiwr81is006ik17njjec5vlp	cmiwr81ip006hk17nm3bv1k3i	cmiwiv50m004hk17n645qu8g7	3	3	0	DELIVERED	\N	2025-12-08 06:12:14.644	2025-12-08 06:12:40.474
cmiy8tbar002uk1kvgwz2vso7	cmiy8tban002tk1kvaevb17vv	cmitm49bm000rk1q31qqn1eqj	30	30	0	DELIVERED	\N	2025-12-09 07:12:26.739	2025-12-09 07:15:37.262
cmiy8tbar002vk1kvpumdcooe	cmiy8tban002tk1kvaevb17vv	cmitm49bm000tk1q3me8864u8	7	7	0	DELIVERED	\N	2025-12-09 07:12:26.739	2025-12-09 07:15:37.263
cmiy8tbar002wk1kvc0lhqqch	cmiy8tban002tk1kvaevb17vv	cmitm49bm000vk1q36vxx52q3	1	1	0	DELIVERED	\N	2025-12-09 07:12:26.739	2025-12-09 07:15:37.264
cmiy8t4e5002rk1kvostubzi1	cmiy8t4e1002qk1kv8khu5rew	cmitm5u9o001jk1q3n8v43crw	10	10	0	DELIVERED	\N	2025-12-09 07:12:17.789	2025-12-09 07:15:43.727
cmiy8sqjh002hk1kvpnn3vgt1	cmiy8sqiv002gk1kvd3zb9jfa	cminwm3g70174k1py2ntbq863	1	1	0	DELIVERED	\N	2025-12-09 07:11:59.837	2025-12-09 07:16:04.543
cmiy8sqjh002ik1kvqe48dsxa	cmiy8sqiv002gk1kvd3zb9jfa	cminwm3g70176k1pyzsawpcv9	1	1	0	DELIVERED	\N	2025-12-09 07:11:59.837	2025-12-09 07:16:04.543
cmiy8sytj002lk1kv0eleb6n9	cmiy8syt4002kk1kv3phl3pwk	cmiqretdo01lik1pya2io54g4	1	1	0	DELIVERED	\N	2025-12-09 07:12:10.567	2025-12-09 07:16:15.922
cmiy8ua0d003qk1kvmgalrvpj	cmiy8ua0a003pk1kv47lyerbn	cmixw1ihg000ek1kv448mr1ta	15	15	0	DELIVERED	\N	2025-12-09 07:13:11.725	2025-12-09 07:13:35.54
cmiy8u7la003lk1kvotn49jnn	cmiy8u7l7003kk1kvquihm9i7	cmixwn9w5001ok1kvcrb9rdv1	1	1	0	DELIVERED	\N	2025-12-09 07:13:08.591	2025-12-09 07:14:30.757
cmiy8u7la003mk1kvtzwnxtxn	cmiy8u7l7003kk1kvquihm9i7	cmixwn9w5001qk1kvk1gkgn7t	1	1	0	DELIVERED	\N	2025-12-09 07:13:08.591	2025-12-09 07:14:30.758
cmiy8u7la003nk1kvo43tt482	cmiy8u7l7003kk1kvquihm9i7	cmixwn9w5001sk1kvnm3tubpx	2	2	0	DELIVERED	\N	2025-12-09 07:13:08.591	2025-12-09 07:14:30.759
cmiy8th2h0034k1kvy1v7ix69	cmiy8th2e0033k1kvg68qv1qn	cmiwh9y3d002ck17nq14n4a0s	2	2	0	DELIVERED	\N	2025-12-09 07:12:34.217	2025-12-09 07:15:15.802
cmiy8teh00031k1kv08fd33ej	cmiy8tegx0030k1kv7ghbmlwn	cmitm4p5b001dk1q3y226y0fb	30	30	0	DELIVERED	\N	2025-12-09 07:12:30.852	2025-12-09 07:15:29.205
cmiy8tbar002xk1kvl03d25uh	cmiy8tban002tk1kvaevb17vv	cmitm49bm000xk1q3nipkkkqp	20	20	0	DELIVERED	\N	2025-12-09 07:12:26.739	2025-12-09 07:15:37.264
cmiy8tbar002yk1kvihd2r1sc	cmiy8tban002tk1kvaevb17vv	cmitm49bm000zk1q3emz437ne	5	5	0	DELIVERED	\N	2025-12-09 07:12:26.739	2025-12-09 07:15:37.265
cmiy8u56c003ik1kvq7j5f0ed	cmiy8u56a003hk1kv8qw0m7kq	cmixwgq3d0017k1kvy2vnpyft	8	8	0	DELIVERED	\N	2025-12-09 07:13:05.461	2025-12-09 07:14:37.208
cmiy8u2pk003fk1kvz4zrbdvh	cmiy8u2p9003ek1kvrw6sfiqj	cmixw2v6c000qk1kvtv5wkzxa	10	10	0	DELIVERED	\N	2025-12-09 07:13:02.264	2025-12-09 07:14:44.356
cmiy8u07l003ck1kv5051n817	cmiy8u07i003bk1kvb2bjwz7n	cmixw2109000kk1kvq8l5jkvh	1	1	0	DELIVERED	\N	2025-12-09 07:12:59.026	2025-12-09 07:14:54.389
cmiy8tkbc0037k1kv7oz4g3aq	cmiy8tkb70036k1kv0hd7nho4	cmiwhb95v002uk17nm44cgork	5	5	0	DELIVERED	\N	2025-12-09 07:12:38.425	2025-12-09 07:15:10.213
cmiy8tkbc0038k1kv4c4lfv4l	cmiy8tkb70036k1kv0hd7nho4	cmiwhb95v002wk17nfx67rom6	2	2	0	DELIVERED	\N	2025-12-09 07:12:38.425	2025-12-09 07:15:10.214
cmiy8tkbc0039k1kvd1pd1ruf	cmiy8tkb70036k1kv0hd7nho4	cmiwhb95w002yk17nnwd99812	1	1	0	DELIVERED	\N	2025-12-09 07:12:38.425	2025-12-09 07:15:10.215
\.


--
-- Data for Name: delivery_notes; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.delivery_notes (id, code, "deliveryDate", "driverName", "vehicleNumber", notes, "createdAt", "updatedAt", "customerId", "warehouseUserId", "deliveryAddress", "deliveryCity", "deliveryPostalCode", "invoiceId") FROM stdin;
\.


--
-- Data for Name: expense_items; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.expense_items (id, description, quantity, price, discount, "discountType", "totalPrice", "createdAt", "updatedAt", "expenseId") FROM stdin;
\.


--
-- Data for Name: expenses; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.expenses (id, code, "expenseDate", "dueDate", status, subtotal, tax, "taxPercentage", discount, "discountType", "shippingCost", "totalAmount", notes, "createdBy", "updatedBy", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: field_visits; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.field_visits (id, "customerId", "storeId", "storeName", "storeAddress", "visitDate", "checkInTime", "checkOutTime", latitude, longitude, photos, notes, "visitPurpose", result, "createdAt", "updatedAt", "salesId") FROM stdin;
cmgyksc1q0022k1ymjd76i02h	cmgyksc1c0020k1ymn45qadk5	\N	\N	\N	2025-10-20 03:28:11.772	2025-10-20 03:28:11.772	\N	-7.0542733	112.7855517	{}	\N	newcustomer	\N	2025-10-20 03:28:11.774	2025-10-20 03:28:11.774	cmgm46vmj0001k1ymlswtaj4j
cmhsj4jpz002ok1fnl7a1crmr	cmhsj4jpn002mk1fnymp3ht0n	\N	\N	\N	2025-11-10 02:34:47.637	2025-11-10 02:34:47.637	\N	-7.0015565	112.7739121	{/uploads/field-visit-1762742082935-37f5ne22ded.jpg}	\N	sales	\N	2025-11-10 02:34:47.639	2025-11-10 02:34:47.639	cmgm46vmj0001k1ymlswtaj4j
cmhsjanix002tk1fn4mhuvnc6	cmhsjanit002rk1fn8oeko17g	\N	\N	\N	2025-11-10 02:39:32.504	2025-11-10 02:39:32.504	\N	-7.0015846	112.7738444	{/uploads/field-visit-1762742369446-1gmyr922krx.jpg}	\N	sales	\N	2025-11-10 02:39:32.505	2025-11-10 02:39:32.505	cmgm46vmj0001k1ymlswtaj4j
cmhsjdj20002yk1fnyi1f0pvz	cmhsjdj1x002wk1fno0kch49x	\N	\N	\N	2025-11-10 02:41:46.68	2025-11-10 02:41:46.68	\N	-7.0015542	112.7738104	{/uploads/field-visit-1762742501499-3if0l9rrkdm.jpg}	\N	sales	\N	2025-11-10 02:41:46.68	2025-11-10 02:41:46.68	cmgm46vmj0001k1ymlswtaj4j
cmhsjgej40033k1fnycsrh59d	cmhsjgej00031k1fncbl6u7vv	\N	\N	\N	2025-11-10 02:44:00.784	2025-11-10 02:44:00.784	\N	-7.0015616	112.7738892	{/uploads/field-visit-1762742637787-jpwe05tgpw.jpg}	\N	sales	\N	2025-11-10 02:44:00.785	2025-11-10 02:44:00.785	cmgm46vmj0001k1ymlswtaj4j
cmhsjxi9v003ak1fnl8awiuqz	cmhsjxi9s0038k1fnhou7h10q	\N	\N	\N	2025-11-10 02:57:18.787	2025-11-10 02:57:18.787	\N	-6.9795169	112.7987752	{}	\N	sales	\N	2025-11-10 02:57:18.788	2025-11-10 02:57:18.788	cmgm46vmj0001k1ymlswtaj4j
cmhu12e6r006ek1fn87auzmsn	cmhu12e6n006ck1fnkk9njl21	\N	\N	\N	2025-11-11 03:44:46.417	2025-11-11 03:44:46.417	\N	-7.0349331	112.7934867	{}	\N	sales	\N	2025-11-11 03:44:46.419	2025-11-11 03:44:46.419	cmgm46vmj0001k1ymlswtaj4j
cmhu2f76l006jk1fnunuddmoq	cmhu2f766006hk1fnkwem8k4k	\N	\N	\N	2025-11-11 04:22:43.484	2025-11-11 04:22:43.484	\N	-7.0110721	112.8330868	{/uploads/field-visit-1762834958449-jhvanaq52sm.jpg}	\N	sales	\N	2025-11-11 04:22:43.485	2025-11-11 04:22:43.485	cmgm46vmj0001k1ymlswtaj4j
cmhu2u2xc006ok1fnl0iat111	cmhu2u2x8006mk1fn8k4upko7	\N	\N	\N	2025-11-11 04:34:17.807	2025-11-11 04:34:17.807	\N	-7.0110731	112.8334617	{/uploads/field-visit-1762835600351-tfm7h7k24c.jpg}	\N	sales	\N	2025-11-11 04:34:17.808	2025-11-11 04:34:17.808	cmgm46vmj0001k1ymlswtaj4j
cmhu37cg2006tk1fn8rk1khq5	cmhu37cfy006rk1fnifvb37z2	\N	\N	\N	2025-11-11 04:44:36.674	2025-11-11 04:44:36.674	\N	-7.0110545	112.8334786	{/uploads/field-visit-1762836269679-leh2z6u5mns.jpg}	\N	sales	\N	2025-11-11 04:44:36.675	2025-11-11 04:44:36.675	cmgm46vmj0001k1ymlswtaj4j
cmhvhfqov000ck1gw1tojhbqu	cmhvhfqoq000ak1gwma9ononx	\N	\N	\N	2025-11-12 04:10:49.182	2025-11-12 04:10:49.182	\N	-7.103093	112.940626	{}	\N	sales	\N	2025-11-12 04:10:49.183	2025-11-12 04:10:49.183	cmgm46vmj0001k1ymlswtaj4j
cmhvhq0um000pk1gwklbc6dm9	cmhvhq0ui000nk1gwzyyjdetc	\N	\N	\N	2025-11-12 04:18:48.91	2025-11-12 04:18:48.91	\N	-7.1030071	112.9405569	{/uploads/field-visit-1762921118830-wi7tc0vqe4.jpg}	\N	sales	\N	2025-11-12 04:18:48.911	2025-11-12 04:18:48.911	cmgm46vmj0001k1ymlswtaj4j
cmhvi51y4001jk1gw37uq45x0	cmhvi51xz001hk1gwmkz9cst5	\N	\N	\N	2025-11-12 04:30:30.171	2025-11-12 04:30:30.171	\N	-7.1104442	112.959174	{/uploads/field-visit-1762921827905-m7kttn1jv5m.jpg}	\N	sales	\N	2025-11-12 04:30:30.172	2025-11-12 04:30:30.172	cmgm46vmj0001k1ymlswtaj4j
cmhvirvmy001sk1gwktdrd6sy	cmhvirvmu001qk1gw95jo61fz	\N	\N	\N	2025-11-12 04:48:15.081	2025-11-12 04:48:15.081	\N	-7.1108791	112.9597303	{/uploads/field-visit-1762922891425-w4hv7wrn83i.jpg}	\N	sales	\N	2025-11-12 04:48:15.082	2025-11-12 04:48:15.082	cmgm46vmj0001k1ymlswtaj4j
cmhvkz33i001zk1gwesxyz3ws	cmhvkz334001xk1gw188smdl8	\N	\N	\N	2025-11-12 05:49:50.572	2025-11-12 05:49:50.572	\N	-7.1052248	112.9401434	{/uploads/field-visit-1762926582904-cztf1ufby4o.jpg}	\N	sales	\N	2025-11-12 05:49:50.574	2025-11-12 05:49:50.574	cmgm46vmj0001k1ymlswtaj4j
cmhvr28p40028k1gwl4ma50fp	cmhvr28ol0026k1gwesxujj4b	\N	\N	\N	2025-11-12 08:40:15.493	2025-11-12 08:40:15.493	\N	-7.0818843	112.8647292	{/uploads/field-visit-1762936811628-yi3egqu8bu.jpg}	\N	sales	\N	2025-11-12 08:40:15.495	2025-11-12 08:40:15.495	cmgm46vmj0001k1ymlswtaj4j
cmhwu311w006ak1gwcz8ug077	cmhwu311q0068k1gwrlt9hw8k	\N	\N	\N	2025-11-13 02:52:37.267	2025-11-13 02:52:37.267	\N	-7.0827836	112.8690859	{/uploads/field-visit-1763002352535-cufn6s6htdj.jpg}	\N	sales	\N	2025-11-13 02:52:37.268	2025-11-13 02:52:37.268	cmgm46vmj0001k1ymlswtaj4j
cmhyaao9r009sk1gwtlcp7r4b	cmhyaao9b009qk1gw0d1hilp6	\N	\N	\N	2025-11-14 03:14:13.981	2025-11-14 03:14:13.981	\N	-6.9846633	112.8470795	{/uploads/field-visit-1763090049172-frdphlfo8su.jpg}	\N	sales	\N	2025-11-14 03:14:13.983	2025-11-14 03:14:13.983	cmgm46vmj0001k1ymlswtaj4j
cmhydun8q00a7k1gwuj77594q	cmhydun8c00a5k1gwtns9h2zl	\N	\N	\N	2025-11-14 04:53:44.61	2025-11-14 04:53:44.61	\N	-6.9424033	112.839072	{/uploads/field-visit-1763096020453-h6rfxc582i6.jpg}	\N	sales	\N	2025-11-14 04:53:44.619	2025-11-14 04:53:44.619	cmgm46vmj0001k1ymlswtaj4j
cmhydvsae00aak1gwtgevuuua	cmhydvsac00a8k1gwimjuq7we	\N	\N	\N	2025-11-14 04:54:37.813	2025-11-14 04:54:37.813	\N	-6.9424033	112.839072	{/uploads/field-visit-1763096074008-u338cvxslso.jpg}	\N	sales	\N	2025-11-14 04:54:37.814	2025-11-14 04:54:37.814	cmgm46vmj0001k1ymlswtaj4j
cmhyf12jc00adk1gwx6aaq93r	cmhyf12j700abk1gwhuck5fzk	\N	\N	\N	2025-11-14 05:26:43.99	2025-11-14 05:26:43.99	\N	-6.9390892	112.839371	{/uploads/field-visit-1763098000859-ujerj5br4cc.jpg}	\N	sales	\N	2025-11-14 05:26:43.992	2025-11-14 05:26:43.992	cmgm46vmj0001k1ymlswtaj4j
cmi2jxqmq00lok1gw1896uafh	cmi2jxqm900lmk1gw6s5vfz8i	\N	\N	\N	2025-11-17 02:55:11.375	2025-11-17 02:55:11.375	\N	-7.128625	113.0621467	{/uploads/field-visit-1763348104307-65tv7uo5kp3.jpg}	\N	sales	\N	2025-11-17 02:55:11.377	2025-11-17 02:55:11.377	cmgm46vmj0001k1ymlswtaj4j
cmi2lda5300mfk1gwl8hak3a6	cmi2lda4z00mdk1gw035lmsz5	\N	\N	\N	2025-11-17 03:35:16.119	2025-11-17 03:35:16.119	\N	-7.1289869	113.0620059	{/uploads/field-visit-1763350506863-icvbmkcoo3.jpg}	\N	sales	\N	2025-11-17 03:35:16.12	2025-11-17 03:35:16.12	cmgm46vmj0001k1ymlswtaj4j
cmi2lpdwz00mrk1gw8p88o3cz	cmi2lpdww00mpk1gwrb2hud6j	\N	\N	\N	2025-11-17 03:44:40.883	2025-11-17 03:44:40.883	\N	-7.1286811	113.062356	{/uploads/field-visit-1763351022707-rorn01ted8.jpg}	\N	sales	\N	2025-11-17 03:44:40.884	2025-11-17 03:44:40.884	cmgm46vmj0001k1ymlswtaj4j
cmi2ly6gh00myk1gwl3qhqn48	cmi2ly6gd00mwk1gwgmgio0q5	\N	\N	\N	2025-11-17 03:51:31.12	2025-11-17 03:51:31.12	\N	-7.1284163	113.0625774	{/uploads/field-visit-1763351478633-gnnbhp0uz2.jpg}	\N	sales	\N	2025-11-17 03:51:31.122	2025-11-17 03:51:31.122	cmgm46vmj0001k1ymlswtaj4j
cmi2m442c00n7k1gwu7dvo02f	cmi2m442700n5k1gwthlz1tdl	\N	\N	\N	2025-11-17 03:56:07.955	2025-11-17 03:56:07.955	\N	-7.1284799	113.0620219	{/uploads/field-visit-1763351759250-xwxi1y3dba.jpg}	\N	sales	\N	2025-11-17 03:56:07.956	2025-11-17 03:56:07.956	cmgm46vmj0001k1ymlswtaj4j
cmi2m966x00nek1gwavj6chd0	cmi2m966s00nck1gwn2skrdap	\N	\N	\N	2025-11-17 04:00:03.992	2025-11-17 04:00:03.992	\N	-7.1284799	113.0620219	{/uploads/field-visit-1763351997812-zx4si49mz0o.jpg}	\N	sales	\N	2025-11-17 04:00:03.993	2025-11-17 04:00:03.993	cmgm46vmj0001k1ymlswtaj4j
cmi2nqmg800npk1gwdcw7ykcp	cmi2nqmg100nnk1gwbse8ty8c	\N	\N	\N	2025-11-17 04:41:37.83	2025-11-17 04:41:37.83	\N	-7.129042	113.0629609	{/uploads/field-visit-1763354481495-3p345h1chqa.jpg}	\N	sales	\N	2025-11-17 04:41:37.832	2025-11-17 04:41:37.832	cmgm46vmj0001k1ymlswtaj4j
cmi2rdhae00nzk1gw4la9j41i	cmi2rdha000nxk1gwj5qc0pw4	\N	\N	\N	2025-11-17 06:23:23.077	2025-11-17 06:23:23.077	\N	-7.1245977	112.9709584	{/uploads/field-visit-1763360577330-hrc59bqcxy4.jpg}	\N	sales	\N	2025-11-17 06:23:23.079	2025-11-17 06:23:23.079	cmgm46vmj0001k1ymlswtaj4j
cmi3zypi00008k1jv6brg1xfc	cmi3zyphv0006k1jvu8flu15k	\N	\N	\N	2025-11-18 03:11:36.599	2025-11-18 03:11:36.599	\N	-7.1008212	112.8286618	{/uploads/field-visit-1763435491934-vyqjxe9gy8i.jpg}	\N	sales	\N	2025-11-18 03:11:36.6	2025-11-18 03:11:36.6	cmgm46vmj0001k1ymlswtaj4j
cmi40il94000hk1jvz0o61vx1	cmi40il90000fk1jv6bq1ox9o	\N	\N	\N	2025-11-18 03:27:04.216	2025-11-18 03:27:04.216	\N	-7.1021033	112.8303617	{/uploads/field-visit-1763436417598-9h02oy19e1.jpg}	\N	sales	\N	2025-11-18 03:27:04.217	2025-11-18 03:27:04.217	cmgm46vmj0001k1ymlswtaj4j
cmi40rprw000mk1jvnbgdj5ms	cmi40rprs000kk1jvbszv78qx	\N	\N	\N	2025-11-18 03:34:09.979	2025-11-18 03:34:09.979	\N	-7.1022063	112.8304719	{/uploads/field-visit-1763436844962-otkirpgrz4.jpg}	\N	sales	\N	2025-11-18 03:34:09.98	2025-11-18 03:34:09.98	cmgm46vmj0001k1ymlswtaj4j
cmi414x6f000tk1jvnan4icls	cmi414x6b000rk1jvty17rx9g	\N	\N	\N	2025-11-18 03:44:26.102	2025-11-18 03:44:26.102	\N	-7.1020409	112.8303817	{/uploads/field-visit-1763437463095-y6bhsk4kqzm.jpg}	\N	sales	\N	2025-11-18 03:44:26.103	2025-11-18 03:44:26.103	cmgm46vmj0001k1ymlswtaj4j
cmi4ai38y005ik1jv4xtbg1sr	cmi4ai38p005gk1jv2q5ytnir	\N	\N	\N	2025-11-18 08:06:37.041	2025-11-18 08:06:37.041	\N	-7.0818693	112.8647738	{/uploads/field-visit-1763453193121-bsheoxfddn.jpg}	\N	sales	\N	2025-11-18 08:06:37.042	2025-11-18 08:06:37.042	cmgm46vmj0001k1ymlswtaj4j
cmi5h13sc00flk1jv8i6ti6e5	cmi5h13s800fjk1jv4p57s3cx	\N	\N	\N	2025-11-19 03:57:08.075	2025-11-19 03:57:08.075	\N	-6.8946608	112.9073961	{/uploads/field-visit-1763524624454-2fdtgxeejsr.jpg}	\N	sales	\N	2025-11-19 03:57:08.076	2025-11-19 03:57:08.076	cmgm46vmj0001k1ymlswtaj4j
cmi5he7da00gmk1jv2u5uounu	cmi5he7d700gkk1jv5f1o11w4	\N	\N	\N	2025-11-19 04:07:19.245	2025-11-19 04:07:19.245	\N	-6.8947386	112.9078197	{/uploads/field-visit-1763525231028-geq4bm6dou8.jpg}	\N	sales	\N	2025-11-19 04:07:19.246	2025-11-19 04:07:19.246	cmgm46vmj0001k1ymlswtaj4j
cmi5hpmsm00gxk1jvqm7vxqgp	cmi5hpmsh00gvk1jvlzsh5w9h	\N	\N	\N	2025-11-19 04:16:12.453	2025-11-19 04:16:12.453	\N	-6.8948079	112.9080093	{/uploads/field-visit-1763525757739-n1mdmwjqfgd.jpg}	\N	sales	\N	2025-11-19 04:16:12.455	2025-11-19 04:16:12.455	cmgm46vmj0001k1ymlswtaj4j
cmi5i10oj00h6k1jv5kljcgjo	cmi5i10oe00h4k1jv3ecd7x3i	\N	\N	\N	2025-11-19 04:25:03.667	2025-11-19 04:25:03.667	\N	-6.8952897	112.9078832	{/uploads/field-visit-1763526262230-l8wwqw4hf3d.jpg}	\N	sales	\N	2025-11-19 04:25:03.668	2025-11-19 04:25:03.668	cmgm46vmj0001k1ymlswtaj4j
cmi5ic7l700hhk1jvfgsgcfb0	cmi5ic7l400hfk1jvotfwegmd	\N	\N	\N	2025-11-19 04:33:45.835	2025-11-19 04:33:45.835	\N	-6.8951732	112.9079027	{/uploads/field-visit-1763526820389-17nfgmce5k.jpg}	\N	sales	\N	2025-11-19 04:33:45.836	2025-11-19 04:33:45.836	cmgm46vmj0001k1ymlswtaj4j
cmi5j8xxl00i3k1jvr7bdg31e	cmi5j8xxg00i1k1jvc44inanm	\N	\N	\N	2025-11-19 04:59:12.968	2025-11-19 04:59:12.968	\N	-6.8948025	112.9076938	{/uploads/field-visit-1763528348608-qsxtyryjnz.jpg}	\N	sales	\N	2025-11-19 04:59:12.969	2025-11-19 04:59:12.969	cmgm46vmj0001k1ymlswtaj4j
cmi6ubu8a00oxk1jvx9daqv1z	cmi6ubu7v00ovk1jv06kydk10	\N	\N	\N	2025-11-20 02:57:10.088	2025-11-20 02:57:10.088	\N	-7.013946	112.7603081	{/uploads/field-visit-1763607426223-ptxjof1mvcj.jpg}	\N	sales	\N	2025-11-20 02:57:10.09	2025-11-20 02:57:10.09	cmgm46vmj0001k1ymlswtaj4j
cmi6vnxmx00pfk1jvq8gxu5gd	cmi6vnxmt00pdk1jv5y2zyj0m	\N	\N	\N	2025-11-20 03:34:33.993	2025-11-20 03:34:33.993	\N	-7.0021329	112.7734864	{/uploads/field-visit-1763609669799-a6haixt4li.jpg}	\N	sales	\N	2025-11-20 03:34:33.994	2025-11-20 03:34:33.994	cmgm46vmj0001k1ymlswtaj4j
cmi6wmqf500pxk1jvx6q4gqc7	cmi6wmqf200pvk1jvnykdvkfn	\N	\N	\N	2025-11-20 04:01:37.601	2025-11-20 04:01:37.601	\N	-7.0322532	112.7516283	{/uploads/field-visit-1763611293356-e365o1y339.jpg}	\N	sales	\N	2025-11-20 04:01:37.602	2025-11-20 04:01:37.602	cmgm46vmj0001k1ymlswtaj4j
cmi71hfjd00qwk1jvhfti2ee8	cmi71hfj800quk1jv7bv1fhyz	\N	\N	\N	2025-11-20 06:17:28.296	2025-11-20 06:17:28.296	\N	-7.0808861	112.7512783	{/uploads/field-visit-1763619444344-hg8kz5rix1r.jpg}	\N	sales	\N	2025-11-20 06:17:28.298	2025-11-20 06:17:28.298	cmgm46vmj0001k1ymlswtaj4j
cmi8bz95g016sk1jvt81ief3q	cmi8bz95a016qk1jvtwm9o9f4	\N	\N	\N	2025-11-21 03:59:02.163	2025-11-21 03:59:02.163	\N	-7.166035	112.721405	{/uploads/field-visit-1763697533638-3r3dzlkc99x.jpg}	\N	sales	\N	2025-11-21 03:59:02.165	2025-11-21 03:59:02.165	cmgm46vmj0001k1ymlswtaj4j
cmi8fbsl4017lk1jvyt4qx1u7	cmi8fbskw017jk1jvbc31ui5y	\N	\N	\N	2025-11-21 05:32:46.071	2025-11-21 05:32:46.071	\N	-7.1658259	112.7209104	{/uploads/field-visit-1763703161031-qgs2oq8aea.jpg}	\N	sales	\N	2025-11-21 05:32:46.072	2025-11-21 05:32:46.072	cmgm46vmj0001k1ymlswtaj4j
cmi9qoxmq0038k1pytfy2mf24	cmi9qoxmm0036k1pybz363mpq	\N	\N	\N	2025-11-22 03:38:41.089	2025-11-22 03:38:41.089	\N	-7.0898763	112.8886623	{/uploads/field-visit-1763782705238-wy4zxjisnda.jpg}	\N	sales	\N	2025-11-22 03:38:41.09	2025-11-22 03:38:41.09	cmgm46vmj0001k1ymlswtaj4j
cmii9iiz600tck1py2ec7pxeo	cmii9iiz100tak1pyhzwun16x	\N	\N	\N	2025-11-28 02:47:44.274	2025-11-28 02:47:44.274	\N	-7.1106295	112.9595183	{/uploads/field-visit-1764298057417-y3pivgppyv.jpg}	\N	sales	\N	2025-11-28 02:47:44.275	2025-11-28 02:47:44.275	cmgm46vmj0001k1ymlswtaj4j
cmilsf9zw012jk1pyrq3jof2c	cmilsf9zi012hk1pyyxszpkld	\N	\N	\N	2025-11-30 14:00:23.898	2025-11-30 14:00:23.898	\N	-7.0362638	112.7320069	{/uploads/field-visit-1764511220494-q0amyi0vjlh.jpg}	\N	newcustomer	\N	2025-11-30 14:00:23.9	2025-11-30 14:00:23.9	cmgm46vmj0001k1ymlswtaj4j
cmimmruz3014vk1py6lkhyavp	cmimmruyq014tk1py36y6jmtq	\N	\N	\N	2025-12-01 04:09:59.437	2025-12-01 04:09:59.437	\N	-7.0348967	112.7319233	{/uploads/field-visit-1764562195347-mfkutu52l2p.jpg}	\N	newcustomer	\N	2025-12-01 04:09:59.439	2025-12-01 04:09:59.439	cmgm46vmj0001k1ymlswtaj4j
cmimmuzb40152k1py2or335u2	cmimmuzaz0150k1pykpromgum	\N	\N	\N	2025-12-01 04:12:25.022	2025-12-01 04:12:25.022	\N	-7.0348967	112.7319233	{/uploads/field-visit-1764562342408-a9zbwcjau6a.jpg}	\N	sales	\N	2025-12-01 04:12:25.024	2025-12-01 04:12:25.024	cmgm46vmj0001k1ymlswtaj4j
cmio0chh70195k1pyr9hmqvdt	cmio0chh10193k1pyocznh0lh	\N	\N	\N	2025-12-02 03:17:42.906	2025-12-02 03:17:42.906	\N	-7.0948047	112.7104996	{/uploads/field-visit-1764645457056-8tv0rgjmeuq.jpg}	\N	newcustomer	\N	2025-12-02 03:17:42.907	2025-12-02 03:17:42.907	cmgm46vmj0001k1ymlswtaj4j
cmio0dfxr0198k1pywmfvg0ke	cmio0dfxp0196k1pycjneytk6	\N	\N	\N	2025-12-02 03:18:27.567	2025-12-02 03:18:27.567	\N	-7.0948047	112.7104996	{/uploads/field-visit-1764645504219-scwoxc2ynj.jpg}	\N	newcustomer	\N	2025-12-02 03:18:27.568	2025-12-02 03:18:27.568	cmgm46vmj0001k1ymlswtaj4j
cmio1b0qq019hk1pyng750wjx	cmio1b0ql019fk1pylggmwx9z	\N	\N	\N	2025-12-02 03:44:34.177	2025-12-02 03:44:34.177	\N	-7.081092	112.7138088	{/uploads/field-visit-1764647068258-l1t1l20dw9f.jpg}	\N	newcustomer	\N	2025-12-02 03:44:34.179	2025-12-02 03:44:34.179	cmgm46vmj0001k1ymlswtaj4j
cmio1fxuu019kk1pylvltmb9c	cmio1fxur019ik1pycnxtr0po	\N	\N	\N	2025-12-02 03:48:23.717	2025-12-02 03:48:23.717	\N	-7.0812793	112.7138427	{/uploads/field-visit-1764647300109-f37k2gwy8n9.jpg}	\N	newcustomer	\N	2025-12-02 03:48:23.718	2025-12-02 03:48:23.718	cmgm46vmj0001k1ymlswtaj4j
\.


--
-- Data for Name: invoice_items; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.invoice_items (id, quantity, price, "totalPrice", "finalPrice", "createdAt", "updatedAt", "invoiceId", "productId", discount, "discountType") FROM stdin;
cmhwsr5kq004nk1gwf0hmqtv2	2	171000	340000	170000	2025-11-13 02:15:23.643	2025-11-13 02:15:23.643	cmhwsr5ko004lk1gw9d2z8dr5	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmhsf5q0g001ck1fn7z4qzjiu	10	205000	2050000	205000	2025-11-10 00:43:43.983	2025-11-10 00:43:43.983	cmhsf5q0a001ak1fnj6ugdj7o	cmgn5psn6000jk1ym0nm9ul1z	0	AMOUNT
cmhsf5q0g001ek1fnx3m6cbot	5	220000	1090000	218000	2025-11-10 00:43:43.983	2025-11-10 00:43:43.983	cmhsf5q0a001ak1fnj6ugdj7o	cmgn5k1ih000dk1ymqh1dgf3w	2000	AMOUNT
cmhsf72t6001mk1fnmzk1bwh3	8	220000	1736000	217000	2025-11-10 00:44:47.226	2025-11-10 00:44:47.226	cmhsf72t1001kk1fnc9rhr8ar	cmgn5k1ih000dk1ymqh1dgf3w	3000	AMOUNT
cmhsf8atu001sk1fn2134scwg	15	171000	2505000	167000	2025-11-10 00:45:44.275	2025-11-10 00:45:44.275	cmhsf8ats001qk1fnfwj4olh0	cmgn5lj74000fk1ymc1j8l0b1	4000	AMOUNT
cmhsf8atu001uk1fncjl0g8k0	5	220000	1090000	218000	2025-11-10 00:45:44.275	2025-11-10 00:45:44.275	cmhsf8ats001qk1fnfwj4olh0	cmgn5k1ih000dk1ymqh1dgf3w	2000	AMOUNT
cmhsf8atu001wk1fne7gy0mik	2	346000	692000	346000	2025-11-10 00:45:44.275	2025-11-10 00:45:44.275	cmhsf8ats001qk1fnfwj4olh0	cmgn5qru0000lk1ymo5dieyhf	0	AMOUNT
cmhsf8atv001yk1fnxe5uselb	2	205000	410000	205000	2025-11-10 00:45:44.275	2025-11-10 00:45:44.275	cmhsf8ats001qk1fnfwj4olh0	cmgn5psn6000jk1ym0nm9ul1z	0	AMOUNT
cmhwsr5kq004pk1gwh56ggsfv	1	220000	220000	220000	2025-11-13 02:15:23.643	2025-11-13 02:15:23.643	cmhwsr5ko004lk1gw9d2z8dr5	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmhtwk3tx004ck1fny39adt50	1	220000	220000	220000	2025-11-11 01:38:34.726	2025-11-11 01:38:34.726	cmhtwk3tt004ak1fnqk91qtji	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmhtwltkv004ik1fn0wxxkxvt	1	171000	170000	170000	2025-11-11 01:39:54.751	2025-11-11 01:39:54.751	cmhtwltkp004gk1fnvro6r5to	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmhtwnstq004ok1fnztse0z3h	5	205000	1025000	205000	2025-11-11 01:41:27.086	2025-11-11 01:41:27.086	cmhtwnsto004mk1fn4f8bsuvo	cmgn5psn6000jk1ym0nm9ul1z	0	AMOUNT
cmhtwp3e0004uk1fn1rpdhiq2	1	171000	170000	170000	2025-11-11 01:42:27.432	2025-11-11 01:42:27.432	cmhtwp3dx004sk1fnus2vadag	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmhtx17vx005jk1fn20lm1wiw	1	171000	170000	170000	2025-11-11 01:51:53.134	2025-11-11 01:51:53.134	cmhtwqenc0058k1fnjebrvpra	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmhtxnw7r005ok1fn0c0scgan	1	346000	346000	346000	2025-11-11 02:09:31.096	2025-11-11 02:09:31.096	cmhtwq4yk004yk1fnwmuskmrl	cmgn5qru0000lk1ymo5dieyhf	0	AMOUNT
cmhtxnw7s005qk1fngn8tlxva	5	205000	1025000	205000	2025-11-11 02:09:31.096	2025-11-11 02:09:31.096	cmhtwq4yk004yk1fnwmuskmrl	cmgn5psn6000jk1ym0nm9ul1z	0	AMOUNT
cmhvcr2mr008hk1fn3vfxwur7	1	171000	170000	170000	2025-11-12 01:59:39.796	2025-11-12 01:59:39.796	cmhvcr2mo008fk1fncy8fxg1f	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmhvcsucx008tk1fnunomtzel	2	220000	440000	220000	2025-11-12 02:01:02.386	2025-11-12 02:01:02.386	cmhvcsucv008rk1fn3mry6w71	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmhvcta78008xk1fn1bpl9g5x	1	205000	205000	205000	2025-11-12 02:01:22.916	2025-11-12 02:01:22.916	cmhvcrzrn008lk1fn3441kra5	cmgn5psn6000jk1ym0nm9ul1z	0	AMOUNT
cmhvcv2o80091k1fnqqooypbv	1	171000	170000	170000	2025-11-12 02:02:46.473	2025-11-12 02:02:46.473	cmhvcv2o6008zk1fncsbu0a9n	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmhvcva4h0097k1fnamh9xncs	2	171000	340000	170000	2025-11-12 02:02:56.129	2025-11-12 02:02:56.129	cmhvcva4f0095k1fn9uitgwir	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmhvcvh4u009dk1fnzi57vzm0	2	220000	440000	220000	2025-11-12 02:03:05.215	2025-11-12 02:03:05.215	cmhvcvh4s009bk1fnf4964vel	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmhvcvvdc009jk1fnlso4pzb2	1	220000	220000	220000	2025-11-12 02:03:23.664	2025-11-12 02:03:23.664	cmhvcvvd8009hk1fn19ty3jmg	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmhvcwu1a009vk1fnt4k09be3	5	171000	840000	168000	2025-11-12 02:04:08.591	2025-11-12 02:04:08.591	cmhvcwu19009tk1fnybvxva81	cmgn5lj74000fk1ymc1j8l0b1	3000	AMOUNT
cmhvcz37p00a5k1fn4lfp4qep	50	171000	8250000	165000	2025-11-12 02:05:53.797	2025-11-12 02:05:53.797	cmhvcwmcp009nk1fn27x3wpsw	cmgn5lj74000fk1ymc1j8l0b1	6000	AMOUNT
cmhwstbdt004vk1gwqwy6b6tf	1	350000	346000	346000	2025-11-13 02:17:04.482	2025-11-13 02:17:04.482	cmhwspwjd004bk1gwo2u0vj6x	cmgn5qru0000lk1ymo5dieyhf	4000	AMOUNT
cmhwstbdt004xk1gwhug8to6k	1	171000	170000	170000	2025-11-13 02:17:04.482	2025-11-13 02:17:04.482	cmhwspwjd004bk1gwo2u0vj6x	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmhwsvq04004zk1gwwi8zpo4r	3	171000	510000	170000	2025-11-13 02:18:56.741	2025-11-13 02:18:56.741	cmhwskfbh003rk1gw2yd6wqeq	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmhwsvq040051k1gwdweolb3b	2	220000	440000	220000	2025-11-13 02:18:56.741	2025-11-13 02:18:56.741	cmhwskfbh003rk1gw2yd6wqeq	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmhwsvq040053k1gwpouyo3n0	1	350000	346000	346000	2025-11-13 02:18:56.741	2025-11-13 02:18:56.741	cmhwskfbh003rk1gw2yd6wqeq	cmgn5qru0000lk1ymo5dieyhf	4000	AMOUNT
cmhwsws4x0055k1gws1yavalc	1	207000	205000	205000	2025-11-13 02:19:46.161	2025-11-13 02:19:46.161	cmhwslkl70045k1gwprd9dkox	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmhwsy35r0059k1gworo8zz1p	1	350000	346000	346000	2025-11-13 02:20:47.103	2025-11-13 02:20:47.103	cmhwsy35o0057k1gwzt8qrbmy	cmgn5qru0000lk1ymo5dieyhf	4000	AMOUNT
cmhwt15v1005fk1gw8a0v49ei	3	171000	507000	169000	2025-11-13 02:23:10.574	2025-11-13 02:23:10.574	cmhwt15uz005dk1gwyliso9mc	cmgn5lj74000fk1ymc1j8l0b1	2000	AMOUNT
cmhwt1szu005lk1gwl4680dvi	2	220000	440000	220000	2025-11-13 02:23:40.554	2025-11-13 02:23:40.554	cmhwt1szs005jk1gw1xt4m1s4	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmhwxtqhh007hk1gwb1y9cy57	35	350000	12040000	344000	2025-11-13 04:37:22.132	2025-11-13 04:37:22.132	cmhwt5nvr005vk1gw80v0gi19	cmgn5qru0000lk1ymo5dieyhf	6000	AMOUNT
cmhwxtqhh007jk1gwtg51nsr5	30	171000	5010000	167000	2025-11-13 04:37:22.132	2025-11-13 04:37:22.132	cmhwt5nvr005vk1gw80v0gi19	cmgn5lj74000fk1ymc1j8l0b1	4000	AMOUNT
cmhwxtqhh007lk1gwx65sh1sg	30	220000	6510000	217000	2025-11-13 04:37:22.132	2025-11-13 04:37:22.132	cmhwt5nvr005vk1gw80v0gi19	cmgn5k1ih000dk1ymqh1dgf3w	3000	AMOUNT
cmhy7mspy008xk1gwch9d4kdo	1	207000	205000	205000	2025-11-14 01:59:40.774	2025-11-14 01:59:40.774	cmhy7mspv008vk1gw7vs40ojl	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmhy7naf30093k1gw9y8jat08	15	171000	2520000	168000	2025-11-14 02:00:03.711	2025-11-14 02:00:03.711	cmhy7naev0091k1gw4gfc3lje	cmgn5lj74000fk1ymc1j8l0b1	3000	AMOUNT
cmhy7naf30095k1gwxhr7vbc1	5	207000	1025000	205000	2025-11-14 02:00:03.711	2025-11-14 02:00:03.711	cmhy7naev0091k1gw4gfc3lje	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmhy7nizg009dk1gw557f351f	1	207000	205000	205000	2025-11-14 02:00:14.812	2025-11-14 02:00:14.812	cmhy7nizd009bk1gwgw7hhcoi	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmhy7nuoc009jk1gwmvjyexdu	10	220000	2200000	220000	2025-11-14 02:00:29.965	2025-11-14 02:00:29.965	cmhy7nuoa009hk1gwzkeg810a	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmhy7nuoc009lk1gw9btkr3xl	1	207000	205000	205000	2025-11-14 02:00:29.965	2025-11-14 02:00:29.965	cmhy7nuoa009hk1gwzkeg810a	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmhzmwann00d3k1gw2e70n9r4	1	350000	350000	350000	2025-11-15 01:54:44.339	2025-11-15 01:54:44.339	cmhzmwani00d1k1gw0sjx787z	cmgn5qru0000lk1ymo5dieyhf	0	AMOUNT
cmhzmwp3o00d9k1gw56ecx1bo	1	207000	205000	205000	2025-11-15 01:55:03.061	2025-11-15 01:55:03.061	cmhzmwp3m00d7k1gw1t1gjbbk	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmhzmx2ve00dfk1gwzlqa52z8	1	350000	348000	348000	2025-11-15 01:55:20.906	2025-11-15 01:55:20.906	cmhzmx2vb00ddk1gwmxprnjj0	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmhzmxsfl00drk1gw2so2v0tn	1	207000	205000	205000	2025-11-15 01:55:54.034	2025-11-15 01:55:54.034	cmhzmxsfj00dpk1gwij6eqgt5	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmhzmy1ry00dxk1gwzmom8k6d	10	350000	3460000	346000	2025-11-15 01:56:06.143	2025-11-15 01:56:06.143	cmhzmy1rw00dvk1gw6wp9pvnm	cmgn5qru0000lk1ymo5dieyhf	4000	AMOUNT
cmhzmycc000e3k1gwascn8b4l	5	171000	850000	170000	2025-11-15 01:56:19.824	2025-11-15 01:56:19.824	cmhzmycbx00e1k1gwm59pgpok	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmhzmylx100e9k1gw8x0bjcu6	1	207000	205000	205000	2025-11-15 01:56:32.245	2025-11-15 01:56:32.245	cmhzmylwy00e7k1gwlhn36ym3	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmhzmylx100ebk1gw73usyiwd	1	171000	170000	170000	2025-11-15 01:56:32.245	2025-11-15 01:56:32.245	cmhzmylwy00e7k1gwlhn36ym3	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmhzmyykh00ejk1gwyilm9rgr	2	350000	696000	348000	2025-11-15 01:56:48.641	2025-11-15 01:56:48.641	cmhzmyykf00ehk1gwct7x591v	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmhzmyykh00elk1gw027hjxkm	5	171000	850000	170000	2025-11-15 01:56:48.641	2025-11-15 01:56:48.641	cmhzmyykf00ehk1gwct7x591v	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmhzmyykh00enk1gwwabq05pq	3	220000	660000	220000	2025-11-15 01:56:48.641	2025-11-15 01:56:48.641	cmhzmyykf00ehk1gwct7x591v	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmhzmz66w00exk1gw2tlaejm6	1	220000	220000	220000	2025-11-15 01:56:58.52	2025-11-15 01:56:58.52	cmhzmz66u00evk1gw5wrotryk	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmhzmzjdy00f3k1gwihceb8py	1	171000	170000	170000	2025-11-15 01:57:15.623	2025-11-15 01:57:15.623	cmhzmzjdx00f1k1gw3kuec1cv	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmi2ft67v00hhk1gwwt6dd0ti	10	350000	3460000	346000	2025-11-17 00:59:39.835	2025-11-17 00:59:39.835	cmi2ft67f00hfk1gw8uw0xdfk	cmgn5qru0000lk1ymo5dieyhf	4000	AMOUNT
cmi2ft67v00hjk1gwhus84ye0	40	207000	8120000	203000	2025-11-17 00:59:39.835	2025-11-17 00:59:39.835	cmi2ft67f00hfk1gw8uw0xdfk	cmgn5psn6000jk1ym0nm9ul1z	4000	AMOUNT
cmi2fue1600hrk1gwq231tyzl	1	171000	170000	170000	2025-11-17 01:00:36.618	2025-11-17 01:00:36.618	cmi2fue1300hpk1gw4xasz560	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmi2fypri00i1k1gwkeb144sj	10	350000	3460000	346000	2025-11-17 01:03:58.446	2025-11-17 01:03:58.446	cmi2fyprd00hzk1gw2xuty0hw	cmgn5qru0000lk1ymo5dieyhf	4000	AMOUNT
cmi2fypri00i3k1gwx9yciv6k	10	207000	2050000	205000	2025-11-17 01:03:58.446	2025-11-17 01:03:58.446	cmi2fyprd00hzk1gw2xuty0hw	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi2fzbzx00ibk1gwvy6habkr	10	350000	3460000	346000	2025-11-17 01:04:27.262	2025-11-17 01:04:27.262	cmi2fzbzu00i9k1gwi02k6qn5	cmgn5qru0000lk1ymo5dieyhf	4000	AMOUNT
cmi2g773o00izk1gw07qz1gyn	2	220000	438000	219000	2025-11-17 01:10:34.164	2025-11-17 01:10:34.164	cmi2g773l00ixk1gw77fl31jh	cmgn5k1ih000dk1ymqh1dgf3w	1000	AMOUNT
cmi2g8jvj00j5k1gwrlrpvnz9	25	350000	8600000	344000	2025-11-17 01:11:37.376	2025-11-17 01:11:37.376	cmi2g8jvh00j3k1gw3mem5fjv	cmgn5qru0000lk1ymo5dieyhf	6000	AMOUNT
cmi2gbmqy00jhk1gw5nfiiy9r	11	171000	1859000	169000	2025-11-17 01:14:01.067	2025-11-17 01:14:01.067	cmi2gbmqv00jfk1gw79apjnig	cmgn5lj74000fk1ymc1j8l0b1	2000	AMOUNT
cmi2gc1is00jnk1gwhezjfwuw	11	350000	3817000	347000	2025-11-17 01:14:20.213	2025-11-17 01:14:20.213	cmi2gc1iq00jlk1gwn2kbgkxw	cmgn5qru0000lk1ymo5dieyhf	3000	AMOUNT
cmi2gdlgz00jtk1gwxia10la4	1	207000	205000	205000	2025-11-17 01:15:32.723	2025-11-17 01:15:32.723	cmi2gdlgx00jrk1gwku1eqxdu	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi2gedme00jzk1gw8z4wrmto	1	171000	170000	170000	2025-11-17 01:16:09.206	2025-11-17 01:16:09.206	cmi2gedmb00jxk1gwm1fhyota	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmi2ihg4f00kvk1gwpik8329b	50	207000	10150000	203000	2025-11-17 02:14:31.647	2025-11-17 02:14:31.647	cmi2ihg4a00ktk1gwhrdco0np	cmgn5psn6000jk1ym0nm9ul1z	4000	AMOUNT
cmi2ihg4f00kxk1gwptoiros9	10	350000	3450000	345000	2025-11-17 02:14:31.647	2025-11-17 02:14:31.647	cmi2ihg4a00ktk1gwhrdco0np	cmgn5qru0000lk1ymo5dieyhf	5000	AMOUNT
cmi2iicfm00l5k1gwsstjq7tq	2	350000	690000	345000	2025-11-17 02:15:13.523	2025-11-17 02:15:13.523	cmi2iicfk00l3k1gwfrwpoqv4	cmgn5qru0000lk1ymo5dieyhf	5000	AMOUNT
cmi2iicfm00l7k1gwjb92pzfw	3	207000	609000	203000	2025-11-17 02:15:13.523	2025-11-17 02:15:13.523	cmi2iicfk00l3k1gwfrwpoqv4	cmgn5psn6000jk1ym0nm9ul1z	4000	AMOUNT
cmi2iizw300lfk1gw6kk553tv	5	171000	840000	168000	2025-11-17 02:15:43.923	2025-11-17 02:15:43.923	cmi2iizw100ldk1gw6qf5j469	cmgn5lj74000fk1ymc1j8l0b1	3000	AMOUNT
cmi2iizw300lhk1gwb100ie0y	2	350000	691000	345500	2025-11-17 02:15:43.923	2025-11-17 02:15:43.923	cmi2iizw100ldk1gw6qf5j469	cmgn5qru0000lk1ymo5dieyhf	4500	AMOUNT
cmi2u6ype00ppk1gwnkzokp7b	40	207000	8120000	203000	2025-11-17 07:42:17.906	2025-11-17 07:42:17.906	cmi2u6ypa00pnk1gwjlzsyr4r	cmgn5psn6000jk1ym0nm9ul1z	4000	AMOUNT
cmi2u6ype00prk1gw6inv2cct	10	350000	3460000	346000	2025-11-17 07:42:17.906	2025-11-17 07:42:17.906	cmi2u6ypa00pnk1gwjlzsyr4r	cmgn5qru0000lk1ymo5dieyhf	4000	AMOUNT
cmi3wjyb300t1k1gwjuhv1kf3	3	350000	1044000	348000	2025-11-18 01:36:09.327	2025-11-18 01:36:09.327	cmi3wjyaz00szk1gw4tkz91q2	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmi3wjyb300t3k1gwq4cpgrnh	2	207000	414000	207000	2025-11-18 01:36:09.327	2025-11-18 01:36:09.327	cmi3wjyaz00szk1gw4tkz91q2	cmgn5psn6000jk1ym0nm9ul1z	0	AMOUNT
cmi3wk6t300tbk1gwhqrokqjw	1	350000	348000	348000	2025-11-18 01:36:20.343	2025-11-18 01:36:20.343	cmi3wk6t100t9k1gwhq4h1cj1	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmi3wk6t300tdk1gwf940yvx3	4	207000	820000	205000	2025-11-18 01:36:20.343	2025-11-18 01:36:20.343	cmi3wk6t100t9k1gwhq4h1cj1	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi3wkc8100tlk1gwq8uzs7by	1	207000	205000	205000	2025-11-18 01:36:27.362	2025-11-18 01:36:27.362	cmi3wkc8000tjk1gwn0uslp5r	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi3wki7j00trk1gwr12hnj7n	2	171000	340000	170000	2025-11-18 01:36:35.119	2025-11-18 01:36:35.119	cmi3wki7g00tpk1gwli7nvxig	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmi3wknpo00txk1gw2v5yuy4g	2	350000	696000	348000	2025-11-18 01:36:42.252	2025-11-18 01:36:42.252	cmi3wknpl00tvk1gwy7s3v4nu	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmi3wksr300u3k1gwietfep46	1	350000	348000	348000	2025-11-18 01:36:48.783	2025-11-18 01:36:48.783	cmi3wksr100u1k1gwcsebjdow	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmi3wksr300u5k1gw0p7mbusw	1	207000	205000	205000	2025-11-18 01:36:48.783	2025-11-18 01:36:48.783	cmi3wksr100u1k1gwcsebjdow	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi3wkwim00udk1gwz2h5txzw	30	171000	5070000	169000	2025-11-18 01:36:53.662	2025-11-18 01:36:53.662	cmi3wkwil00ubk1gwdfriv8pz	cmgn5lj74000fk1ymc1j8l0b1	2000	AMOUNT
cmi3wl02q00ujk1gwl2cpmwcb	3	207000	615000	205000	2025-11-18 01:36:58.275	2025-11-18 01:36:58.275	cmi3wl02o00uhk1gwmkoj3f4k	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi3wl02q00ulk1gwgokfv37f	3	171000	510000	170000	2025-11-18 01:36:58.275	2025-11-18 01:36:58.275	cmi3wl02o00uhk1gwmkoj3f4k	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmi3wl02q00unk1gwwh97uh24	1	220000	220000	220000	2025-11-18 01:36:58.275	2025-11-18 01:36:58.275	cmi3wl02o00uhk1gwmkoj3f4k	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmi3wl5r600uxk1gwie017dcq	2	350000	692000	346000	2025-11-18 01:37:05.635	2025-11-18 01:37:05.635	cmi3wl5r400uvk1gwsu4q2i4a	cmgn5qru0000lk1ymo5dieyhf	4000	AMOUNT
cmi3wl5r600uzk1gwtgy1cofg	5	171000	840000	168000	2025-11-18 01:37:05.635	2025-11-18 01:37:05.635	cmi3wl5r400uvk1gwsu4q2i4a	cmgn5lj74000fk1ymc1j8l0b1	3000	AMOUNT
cmi3wl5r600v1k1gwd68h4zam	5	220000	1095000	219000	2025-11-18 01:37:05.635	2025-11-18 01:37:05.635	cmi3wl5r400uvk1gwsu4q2i4a	cmgn5k1ih000dk1ymqh1dgf3w	1000	AMOUNT
cmi3wl95w00vbk1gwhux9vw5u	4	350000	1384000	346000	2025-11-18 01:37:10.052	2025-11-18 01:37:10.052	cmi3wl95t00v9k1gwbez7lz8r	cmgn5qru0000lk1ymo5dieyhf	4000	AMOUNT
cmi3wle0500vhk1gwdl2acq6z	1	350000	348000	348000	2025-11-18 01:37:16.326	2025-11-18 01:37:16.326	cmi3wle0400vfk1gwyudx90ib	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmi3wle0500vjk1gwfeq1czcn	1	207000	205000	205000	2025-11-18 01:37:16.326	2025-11-18 01:37:16.326	cmi3wle0400vfk1gwyudx90ib	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi3wle0600vlk1gwo7l83fpn	1	171000	170000	170000	2025-11-18 01:37:16.326	2025-11-18 01:37:16.326	cmi3wle0400vfk1gwyudx90ib	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmi3wle0600vnk1gwme1socrb	1	220000	220000	220000	2025-11-18 01:37:16.326	2025-11-18 01:37:16.326	cmi3wle0400vfk1gwyudx90ib	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmi3wlhei00vzk1gwlc70m980	1	350000	348000	348000	2025-11-18 01:37:20.731	2025-11-18 01:37:20.731	cmi3wlheg00vxk1gwc006rc39	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmi3wlhei00w1k1gwvvwn2bcx	1	207000	205000	205000	2025-11-18 01:37:20.731	2025-11-18 01:37:20.731	cmi3wlheg00vxk1gwc006rc39	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi3wlhei00w3k1gw9mwbemlx	1	171000	170000	170000	2025-11-18 01:37:20.731	2025-11-18 01:37:20.731	cmi3wlheg00vxk1gwc006rc39	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmi3wlhei00w5k1gw7fpjxveq	1	220000	220000	220000	2025-11-18 01:37:20.731	2025-11-18 01:37:20.731	cmi3wlheg00vxk1gwc006rc39	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmi3wllwp00whk1gwrhs8e3wu	10	350000	3450000	345000	2025-11-18 01:37:26.569	2025-11-18 01:37:26.569	cmi3wllwn00wfk1gwqv6rbvz7	cmgn5qru0000lk1ymo5dieyhf	5000	AMOUNT
cmi5chl0j008bk1jvws1kjl4l	1	350000	348000	348000	2025-11-19 01:49:58.819	2025-11-19 01:49:58.819	cmi5chl0f0089k1jviagoikdt	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmi5chsrl008hk1jvgyvpx3h7	3	350000	1044000	348000	2025-11-19 01:50:08.866	2025-11-19 01:50:08.866	cmi5chsri008fk1jv9t6i6dq3	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmi5chsrm008jk1jvzzwn555q	3	220000	660000	220000	2025-11-19 01:50:08.866	2025-11-19 01:50:08.866	cmi5chsri008fk1jv9t6i6dq3	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmi5chxtu008rk1jv3by8ield	2	207000	410000	205000	2025-11-19 01:50:15.426	2025-11-19 01:50:15.426	cmi5chxts008pk1jvvjt1r5l9	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi5ci3cm008xk1jvzk5mgay7	1	350000	348000	348000	2025-11-19 01:50:22.583	2025-11-19 01:50:22.583	cmi5ci3ck008vk1jvwfq9wy06	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmi5ci3cm008zk1jvj965uv59	1	220000	220000	220000	2025-11-19 01:50:22.583	2025-11-19 01:50:22.583	cmi5ci3ck008vk1jvwfq9wy06	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmi5ci8tj0097k1jvsftn7wu8	1	207000	205000	205000	2025-11-19 01:50:29.672	2025-11-19 01:50:29.672	cmi5ci8th0095k1jv9i0dh39x	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi5citae009dk1jvk57kczta	1	220000	220000	220000	2025-11-19 01:50:56.198	2025-11-19 01:50:56.198	cmi5citac009bk1jvudykwjxo	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmi5cizco009jk1jvxlo1umrb	1	207000	205000	205000	2025-11-19 01:51:04.057	2025-11-19 01:51:04.057	cmi5cizcn009hk1jvl2p4rt9n	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi5cj5qc009pk1jva9q38y1i	1	207000	205000	205000	2025-11-19 01:51:12.324	2025-11-19 01:51:12.324	cmi5cj5qa009nk1jvj1k5z92v	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi5cjcms009vk1jvrycmtupf	2	207000	412000	206000	2025-11-19 01:51:21.268	2025-11-19 01:51:21.268	cmi5cjcmq009tk1jvafuieyhy	cmgn5psn6000jk1ym0nm9ul1z	1000	AMOUNT
cmi5cjzt900a1k1jvwot3h3yr	11	171000	1859000	169000	2025-11-19 01:51:51.31	2025-11-19 01:51:51.31	cmi5cjzt7009zk1jvuru6onwr	cmgn5lj74000fk1ymc1j8l0b1	2000	AMOUNT
cmi5cltwn00ark1jv89yet9zm	15	220000	3270000	218000	2025-11-19 01:53:16.967	2025-11-19 01:53:16.967	cmi5cltwl00apk1jvrdp9zunt	cmgn5k1ih000dk1ymqh1dgf3w	2000	AMOUNT
cmi5cm0y500axk1jvy4ku7ppl	20	220000	4360000	218000	2025-11-19 01:53:26.093	2025-11-19 01:53:26.093	cmi5cm0y300avk1jv5d6gvnmc	cmgn5k1ih000dk1ymqh1dgf3w	2000	AMOUNT
cmi5cm0y500azk1jvj4fcn2oy	2	207000	410000	205000	2025-11-19 01:53:26.093	2025-11-19 01:53:26.093	cmi5cm0y300avk1jv5d6gvnmc	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi5cmvxp00b7k1jv25pvr1g0	2	171000	340000	170000	2025-11-19 01:54:06.253	2025-11-19 01:54:06.253	cmi5cmvxn00b5k1jvbr1za6o0	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmi5cqrld00cnk1jvvalf95m9	5	350000	1730000	346000	2025-11-19 01:57:07.25	2025-11-19 01:57:07.25	cmi5cqrla00clk1jvc9tv977z	cmgn5qru0000lk1ymo5dieyhf	4000	AMOUNT
cmi5cqrld00cpk1jvvnv53dne	25	207000	5100000	204000	2025-11-19 01:57:07.25	2025-11-19 01:57:07.25	cmi5cqrla00clk1jvc9tv977z	cmgn5psn6000jk1ym0nm9ul1z	3000	AMOUNT
cmi5cqrld00crk1jvi9gzq1xq	10	171000	1690000	169000	2025-11-19 01:57:07.25	2025-11-19 01:57:07.25	cmi5cqrla00clk1jvc9tv977z	cmgn5lj74000fk1ymc1j8l0b1	2000	AMOUNT
cmi5cqrle00ctk1jvi7j1gu12	5	125000	620000	124000	2025-11-19 01:57:07.25	2025-11-19 01:57:07.25	cmi5cqrla00clk1jvc9tv977z	cmgn5ikqi000bk1ymn8dmgore	1000	AMOUNT
cmi5ct4fn00dpk1jvjvj3eyc1	5	350000	1730000	346000	2025-11-19 01:58:57.204	2025-11-19 01:58:57.204	cmi5ct4fl00dnk1jvynevbf1m	cmgn5qru0000lk1ymo5dieyhf	4000	AMOUNT
cmi5ct4fo00drk1jv3g1838i5	5	171000	845000	169000	2025-11-19 01:58:57.204	2025-11-19 01:58:57.204	cmi5ct4fl00dnk1jvynevbf1m	cmgn5lj74000fk1ymc1j8l0b1	2000	AMOUNT
cmi5ct4fo00dtk1jvai26h9pk	20	207000	4080000	204000	2025-11-19 01:58:57.204	2025-11-19 01:58:57.204	cmi5ct4fl00dnk1jvynevbf1m	cmgn5psn6000jk1ym0nm9ul1z	3000	AMOUNT
cmi5ct4fo00dvk1jvn2kvxh1l	1	125000	124000	124000	2025-11-19 01:58:57.204	2025-11-19 01:58:57.204	cmi5ct4fl00dnk1jvynevbf1m	cmgn5ikqi000bk1ymn8dmgore	1000	AMOUNT
cmi654dtt00jwk1jv43t6j81b	5	205000	1025000	205000	2025-11-19 15:11:31.84	2025-11-19 15:11:31.84	cmhrnrq1w000fk1fnfu0dm1g4	cmgn5psn6000jk1ym0nm9ul1z	0	AMOUNT
cmi6rgger00lgk1jvq4avhjal	10	207000	2050000	205000	2025-11-20 01:36:46.611	2025-11-20 01:36:46.611	cmi6rggen00lek1jvbggbaodt	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi6rihmt00lmk1jvqx5wqs4v	1	207000	205000	205000	2025-11-20 01:38:21.509	2025-11-20 01:38:21.509	cmi6rihmr00lkk1jvyp7ou4td	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi6riwce00lsk1jvf4xadpq7	1	350000	348000	348000	2025-11-20 01:38:40.574	2025-11-20 01:38:40.574	cmi6riwca00lqk1jvwapta0t7	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmi6riwce00luk1jvi34jti12	5	207000	1025000	205000	2025-11-20 01:38:40.574	2025-11-20 01:38:40.574	cmi6riwca00lqk1jvwapta0t7	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi6rk1oh00m2k1jv1gmzrd7o	15	207000	3075000	205000	2025-11-20 01:39:34.145	2025-11-20 01:39:34.145	cmi6rk1of00m0k1jvv8t2x1w7	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi6rm7px00m8k1jv1hurmlyl	1	350000	348000	348000	2025-11-20 01:41:15.285	2025-11-20 01:41:15.285	cmi6rm7ps00m6k1jv0u3u4qo4	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmi6rm7px00mak1jv0mnmfjv9	1	207000	205000	205000	2025-11-20 01:41:15.285	2025-11-20 01:41:15.285	cmi6rm7ps00m6k1jv0u3u4qo4	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi6rm7px00mck1jvgx6v3uzk	1	171000	170000	170000	2025-11-20 01:41:15.285	2025-11-20 01:41:15.285	cmi6rm7ps00m6k1jv0u3u4qo4	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmi6rm7px00mek1jvnja2660t	1	220000	220000	220000	2025-11-20 01:41:15.285	2025-11-20 01:41:15.285	cmi6rm7ps00m6k1jv0u3u4qo4	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmi6rnb5300mwk1jvp1e8gmfc	1	350000	348000	348000	2025-11-20 01:42:06.376	2025-11-20 01:42:06.376	cmi6rnb5000muk1jvg2aq9uc0	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmi6rnb5300myk1jvf0gya7ox	4	207000	820000	205000	2025-11-20 01:42:06.376	2025-11-20 01:42:06.376	cmi6rnb5000muk1jvg2aq9uc0	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi6ro7p400n6k1jv14st1mvz	1	350000	346000	346000	2025-11-20 01:42:48.569	2025-11-20 01:42:48.569	cmi6ro7p300n4k1jvesuqurbf	cmgn5qru0000lk1ymo5dieyhf	4000	AMOUNT
cmi6rp87100nck1jvo2y20x3e	1	207000	205000	205000	2025-11-20 01:43:35.869	2025-11-20 01:43:35.869	cmi6rp86z00nak1jvlk2gk0tw	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi6rpk4900nik1jv1gpj3wp4	1	350000	347000	347000	2025-11-20 01:43:51.322	2025-11-20 01:43:51.322	cmi6rpk4800ngk1jvv5jfag4w	cmgn5qru0000lk1ymo5dieyhf	3000	AMOUNT
cmi6rqtrj00nok1jvip3jv1e3	1	207000	205000	205000	2025-11-20 01:44:50.479	2025-11-20 01:44:50.479	cmi6rqtrg00nmk1jv6s3v8yqm	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi6rraqz00nuk1jvukkpbk8h	1	207000	205000	205000	2025-11-20 01:45:12.492	2025-11-20 01:45:12.492	cmi6rraqy00nsk1jvrgydte7b	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi6rs6h300o0k1jvu6wduy5f	1	350000	348000	348000	2025-11-20 01:45:53.607	2025-11-20 01:45:53.607	cmi6rs6h000nyk1jvsln4h8rt	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmi6rsxkc00o6k1jvgbiwc2he	2	207000	410000	205000	2025-11-20 01:46:28.717	2025-11-20 01:46:28.717	cmi6rsxka00o4k1jvotasd9gn	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi6rufht00ock1jv6wc2rgvf	2	207000	410000	205000	2025-11-20 01:47:38.61	2025-11-20 01:47:38.61	cmi6rufhs00oak1jv5kry8h1r	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi6rvle000oik1jvtohb5w89	5	350000	1730000	346000	2025-11-20 01:48:32.904	2025-11-20 01:48:32.904	cmi6rvldy00ogk1jvomf90efp	cmgn5qru0000lk1ymo5dieyhf	4000	AMOUNT
cmi6rvle000okk1jvlcrglb3r	15	207000	3067500	204500	2025-11-20 01:48:32.904	2025-11-20 01:48:32.904	cmi6rvldy00ogk1jvomf90efp	cmgn5psn6000jk1ym0nm9ul1z	2500	AMOUNT
cmi6rwaba00osk1jv22o4ubn3	50	350000	17200000	344000	2025-11-20 01:49:05.207	2025-11-20 01:49:05.207	cmi6rwab900oqk1jv0tvjgte0	cmgn5qru0000lk1ymo5dieyhf	6000	AMOUNT
cmi86649r00tdk1jv6zzrge5g	1	207000	205000	205000	2025-11-21 01:16:24.735	2025-11-21 01:16:24.735	cmi86649l00tbk1jv29wa7kcb	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi86649r00tfk1jv3xzw5uy3	1	171000	170000	170000	2025-11-21 01:16:24.735	2025-11-21 01:16:24.735	cmi86649l00tbk1jv29wa7kcb	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmi866ln300tnk1jveo65psqj	2	171000	340000	170000	2025-11-21 01:16:47.247	2025-11-21 01:16:47.247	cmi866ln000tlk1jve3uh3uic	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmi868rkr00ttk1jvh71yq519	1	350000	348000	348000	2025-11-21 01:18:28.251	2025-11-21 01:18:28.251	cmi868rkp00trk1jvpnr3fwkt	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmi868rkr00tvk1jv9fnxjqjo	2	171000	340000	170000	2025-11-21 01:18:28.251	2025-11-21 01:18:28.251	cmi868rkp00trk1jvpnr3fwkt	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmi868rkr00txk1jvjgpu6h7l	2	207000	410000	205000	2025-11-21 01:18:28.251	2025-11-21 01:18:28.251	cmi868rkp00trk1jvpnr3fwkt	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi86945600u7k1jvk8sf8kgt	1	171000	170000	170000	2025-11-21 01:18:44.539	2025-11-21 01:18:44.539	cmi86945500u5k1jv48vtx6bt	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmi86hjey00ujk1jvifm9rne6	1	171000	170000	170000	2025-11-21 01:25:17.578	2025-11-21 01:25:17.578	cmi86hjev00uhk1jveq9iv66v	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmi86qc1n00v9k1jvjxfgqzo7	12	350000	4152000	346000	2025-11-21 01:32:07.932	2025-11-21 01:32:07.932	cmi86qc1k00v7k1jvt6ytz3c4	cmgn5qru0000lk1ymo5dieyhf	4000	AMOUNT
cmi86qc1o00vbk1jvggg5s2ir	2	207000	410000	205000	2025-11-21 01:32:07.932	2025-11-21 01:32:07.932	cmi86qc1k00v7k1jvt6ytz3c4	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi86rkp600vpk1jvsdm3zma5	1	350000	348000	348000	2025-11-21 01:33:05.803	2025-11-21 01:33:05.803	cmi86rkp500vnk1jvrjhs03bk	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmi86rkp600vrk1jv0avmqgy5	1	207000	205000	205000	2025-11-21 01:33:05.803	2025-11-21 01:33:05.803	cmi86rkp500vnk1jvrjhs03bk	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi86rkp600vtk1jvyt861t5s	1	171000	170000	170000	2025-11-21 01:33:05.803	2025-11-21 01:33:05.803	cmi86rkp500vnk1jvrjhs03bk	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmi86rkp700vvk1jvqqm8kff2	1	220000	220000	220000	2025-11-21 01:33:05.803	2025-11-21 01:33:05.803	cmi86rkp500vnk1jvrjhs03bk	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmi87ejuo00wdk1jvuqh2x9md	10	207000	2040000	204000	2025-11-21 01:50:57.793	2025-11-21 01:50:57.793	cmi87e2dq00w7k1jvshbwo0j2	cmgn5psn6000jk1ym0nm9ul1z	3000	AMOUNT
cmi8g55ep0189k1jvpr66gkth	3	207000	615000	205000	2025-11-21 05:55:35.713	2025-11-21 05:55:35.713	cmi8g55em0187k1jvficbnp9a	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi8g5c4m018fk1jvkrk4mo01	1	171000	170000	170000	2025-11-21 05:55:44.423	2025-11-21 05:55:44.423	cmi8g5c4i018dk1jv11wr22b6	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmi8g5k3g018lk1jvbosd6toh	2	350000	696000	348000	2025-11-21 05:55:54.749	2025-11-21 05:55:54.749	cmi8g5k3e018jk1jv4jisozsb	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmi9l6gws001dk1pyjb4bec3u	60	207000	12180000	203000	2025-11-22 01:04:21.532	2025-11-22 01:04:21.532	cmi9l6gwo001bk1py7uajebq2	cmgn5psn6000jk1ym0nm9ul1z	4000	AMOUNT
cmi9l773w001lk1pyfy2babcl	3	350000	1035000	345000	2025-11-22 01:04:55.484	2025-11-22 01:04:55.484	cmi9l773u001jk1pyni2tzrtf	cmgn5qru0000lk1ymo5dieyhf	5000	AMOUNT
cmi9l773w001nk1pyfnr8qvvy	5	207000	1015000	203000	2025-11-22 01:04:55.484	2025-11-22 01:04:55.484	cmi9l773u001jk1pyni2tzrtf	cmgn5psn6000jk1ym0nm9ul1z	4000	AMOUNT
cmi9l773x001pk1pysz01sjjc	30	171000	5040000	168000	2025-11-22 01:04:55.484	2025-11-22 01:04:55.484	cmi9l773u001jk1pyni2tzrtf	cmgn5lj74000fk1ymc1j8l0b1	3000	AMOUNT
cmi9l773x001rk1py99lvydp2	10	220000	2160000	216000	2025-11-22 01:04:55.484	2025-11-22 01:04:55.484	cmi9l773u001jk1pyni2tzrtf	cmgn5k1ih000dk1ymqh1dgf3w	4000	AMOUNT
cmi9l773x001tk1py98ymav6y	5	125000	620000	124000	2025-11-22 01:04:55.484	2025-11-22 01:04:55.484	cmi9l773u001jk1pyni2tzrtf	cmgn5ikqi000bk1ymn8dmgore	1000	AMOUNT
cmi9lai8m0027k1pyf9c71vrf	5	220000	1095000	219000	2025-11-22 01:07:29.879	2025-11-22 01:07:29.879	cmi9lai8i0025k1pyeruyqe7z	cmgn5k1ih000dk1ymqh1dgf3w	1000	AMOUNT
cmi9ov8s8002uk1pyai64v6p1	6	350000	2070000	345000	2025-11-22 02:47:36.248	2025-11-22 02:47:36.248	cmi9ov8s3002sk1pyqv1qu38h	cmgn5qru0000lk1ymo5dieyhf	5000	AMOUNT
cmiaziadb004kk1py7y3q10ig	2	171000	340000	170000	2025-11-23 00:33:13.727	2025-11-23 00:33:13.727	cmiaziad6004ik1pyw3e35wfp	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmiaziqit004qk1py4jyi0esv	4	171000	680000	170000	2025-11-23 00:33:34.662	2025-11-23 00:33:34.662	cmiaziqis004ok1pyzu894yyj	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmiazj051004wk1py8kot2bs3	5	207000	1025000	205000	2025-11-23 00:33:47.125	2025-11-23 00:33:47.125	cmiazj04z004uk1pynbuhm7ck	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmiazj051004yk1pyyb6sr0dh	5	220000	1100000	220000	2025-11-23 00:33:47.125	2025-11-23 00:33:47.125	cmiazj04z004uk1pynbuhm7ck	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmiazk4p50056k1py4bz9bek1	50	207000	10100000	202000	2025-11-23 00:34:39.689	2025-11-23 00:34:39.689	cmiazk4p00054k1pyv8aaooyn	cmgn5psn6000jk1ym0nm9ul1z	5000	AMOUNT
cmiazk4p50058k1py8b6yvq46	20	171000	3360000	168000	2025-11-23 00:34:39.689	2025-11-23 00:34:39.689	cmiazk4p00054k1pyv8aaooyn	cmgn5lj74000fk1ymc1j8l0b1	3000	AMOUNT
cmiazkgqu005gk1pyv2yeese5	30	171000	5040000	168000	2025-11-23 00:34:55.303	2025-11-23 00:34:55.303	cmiazkgqs005ek1pyilc95571	cmgn5lj74000fk1ymc1j8l0b1	3000	AMOUNT
cmib090kx005wk1py0zdl9w5h	1	207000	205000	205000	2025-11-23 00:54:00.753	2025-11-23 00:54:00.753	cmib090ks005uk1pylhm5po2n	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmidwt0hw009lk1pyieuiy89q	1	171000	170000	170000	2025-11-25 01:40:53.828	2025-11-25 01:40:53.828	cmidwt0hs009jk1pyky9k6yd4	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmidwt0hw009nk1pyise0m17t	1	220000	220000	220000	2025-11-25 01:40:53.828	2025-11-25 01:40:53.828	cmidwt0hs009jk1pyky9k6yd4	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmidwt0hw009pk1pymiefqlvg	1	125000	125000	125000	2025-11-25 01:40:53.828	2025-11-25 01:40:53.828	cmidwt0hs009jk1pyky9k6yd4	cmgn5ikqi000bk1ymn8dmgore	0	AMOUNT
cmidwtzih009zk1pyxo3uvlec	5	171000	850000	170000	2025-11-25 01:41:39.21	2025-11-25 01:41:39.21	cmidwtzif009xk1pyntze15s2	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmidwug5t00a5k1py9nvo8dd0	10	171000	1690000	169000	2025-11-25 01:42:00.786	2025-11-25 01:42:00.786	cmidwug5q00a3k1py8tylyy8t	cmgn5lj74000fk1ymc1j8l0b1	2000	AMOUNT
cmidwv9n700abk1py0px970g8	25	220000	5450000	218000	2025-11-25 01:42:38.995	2025-11-25 01:42:38.995	cmidwv9n500a9k1pyqc76on6r	cmgn5k1ih000dk1ymqh1dgf3w	2000	AMOUNT
cmidww1pf00ahk1py5apfkdpf	1	207000	205000	205000	2025-11-25 01:43:15.364	2025-11-25 01:43:15.364	cmidww1pb00afk1pyslsil3lk	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmidwwwec00ank1pyzx8f8peo	10	171000	1680000	168000	2025-11-25 01:43:55.14	2025-11-25 01:43:55.14	cmidwwwea00alk1pykha830x4	cmgn5lj74000fk1ymc1j8l0b1	3000	AMOUNT
cmidwy45s00atk1pyxaegb3pb	1	207000	205000	205000	2025-11-25 01:44:51.856	2025-11-25 01:44:51.856	cmidwy45q00ark1pya816gzu8	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmidwy45s00avk1py30hc35p7	1	125000	125000	125000	2025-11-25 01:44:51.856	2025-11-25 01:44:51.856	cmidwy45q00ark1pya816gzu8	cmgn5ikqi000bk1ymn8dmgore	0	AMOUNT
cmidwz1pl00b3k1py76dw7whc	5	350000	1730000	346000	2025-11-25 01:45:35.338	2025-11-25 01:45:35.338	cmidwz1pi00b1k1pymv3zoy9s	cmgn5qru0000lk1ymo5dieyhf	4000	AMOUNT
cmidwz1pm00b5k1py58s9fqyn	10	171000	1690000	169000	2025-11-25 01:45:35.338	2025-11-25 01:45:35.338	cmidwz1pi00b1k1pymv3zoy9s	cmgn5lj74000fk1ymc1j8l0b1	2000	AMOUNT
cmidwzaq000bdk1py1z921shw	1	350000	348000	348000	2025-11-25 01:45:47.016	2025-11-25 01:45:47.016	cmidwzapy00bbk1pyhhj3tu1v	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmidwzaq000bfk1pytynopazu	2	171000	340000	170000	2025-11-25 01:45:47.016	2025-11-25 01:45:47.016	cmidwzapy00bbk1pyhhj3tu1v	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmidx09g100bnk1pyusz6arhb	3	350000	1041000	347000	2025-11-25 01:46:32.017	2025-11-25 01:46:32.017	cmidx09fy00blk1pyfne6jjjb	cmgn5qru0000lk1ymo5dieyhf	3000	AMOUNT
cmifbh2sj00f4k1pyr42ra2x0	1	207000	205000	205000	2025-11-26 01:19:17.347	2025-11-26 01:19:17.347	cmifbh2se00f2k1pyltc43ied	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmifbhi4600fak1py0zojmgpr	2	171000	340000	170000	2025-11-26 01:19:37.206	2025-11-26 01:19:37.206	cmifbhi4300f8k1pyrd3wdb76	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmifbhi4600fck1pya841nem2	3	220000	660000	220000	2025-11-26 01:19:37.206	2025-11-26 01:19:37.206	cmifbhi4300f8k1pyrd3wdb76	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmifbk7rb00fkk1py0dbeksw0	5	207000	1025000	205000	2025-11-26 01:21:43.752	2025-11-26 01:21:43.752	cmifbk7ra00fik1py1p5dfrem	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmifbl5mo00fqk1pyeesdb6of	4	350000	1384000	346000	2025-11-26 01:22:27.648	2025-11-26 01:22:27.648	cmifbl5mk00fok1pynn6nuw66	cmgn5qru0000lk1ymo5dieyhf	4000	AMOUNT
cmifbl5mo00fsk1pydnfpy6pl	10	171000	1690000	169000	2025-11-26 01:22:27.648	2025-11-26 01:22:27.648	cmifbl5mk00fok1pynn6nuw66	cmgn5lj74000fk1ymc1j8l0b1	2000	AMOUNT
cmifbl5mo00fuk1pyvco2jmy1	2	125000	248000	124000	2025-11-26 01:22:27.648	2025-11-26 01:22:27.648	cmifbl5mk00fok1pynn6nuw66	cmgn5ikqi000bk1ymn8dmgore	1000	AMOUNT
cmifbm0uo00g4k1pyv85vrtp4	1	350000	348000	348000	2025-11-26 01:23:08.112	2025-11-26 01:23:08.112	cmifbm0ul00g2k1pyal0oc9yd	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmifbm0uo00g6k1pyn5e3d8ao	4	207000	820000	205000	2025-11-26 01:23:08.112	2025-11-26 01:23:08.112	cmifbm0ul00g2k1pyal0oc9yd	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmifbm0uo00g8k1pyef04qj3w	2	220000	440000	220000	2025-11-26 01:23:08.112	2025-11-26 01:23:08.112	cmifbm0ul00g2k1pyal0oc9yd	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmifbmzqs00gik1pyeafxl0v1	10	207000	2070000	207000	2025-11-26 01:23:53.332	2025-11-26 01:23:53.332	cmifbmzqo00ggk1py62v91vwb	cmgn5psn6000jk1ym0nm9ul1z	0	AMOUNT
cmifbmzqs00gkk1pyvt1s3gce	1	350000	347000	347000	2025-11-26 01:23:53.332	2025-11-26 01:23:53.332	cmifbmzqo00ggk1py62v91vwb	cmgn5qru0000lk1ymo5dieyhf	3000	AMOUNT
cmifbn87700gsk1pylyigtb20	3	350000	1039500	346500	2025-11-26 01:24:04.291	2025-11-26 01:24:04.291	cmifbn87500gqk1pyon6jmoiz	cmgn5qru0000lk1ymo5dieyhf	3500	AMOUNT
cmigr29qo00jkk1pyj0i6l057	2	350000	696000	348000	2025-11-27 01:23:26.544	2025-11-27 01:23:26.544	cmigr29qk00jik1pysqbaeg8o	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmigr3eyr00jqk1pyyrh82p2v	2	171000	340000	170000	2025-11-27 01:24:19.971	2025-11-27 01:24:19.971	cmigr3eyp00jok1pyppplu8jp	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmigr400i00jwk1pydu8r6ybl	3	171000	510000	170000	2025-11-27 01:24:47.251	2025-11-27 01:24:47.251	cmigr400h00juk1py2xn2lge9	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmigr4cpn00k2k1pyjxjvviep	1	171000	170000	170000	2025-11-27 01:25:03.708	2025-11-27 01:25:03.708	cmigr4cpm00k0k1py7vxssieu	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmigr5pje00k8k1pyn7jqja81	2	220000	440000	220000	2025-11-27 01:26:06.987	2025-11-27 01:26:06.987	cmigr5pjd00k6k1pyuat2t197	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmigr7igs00kkk1pybs5pxc4h	2	207000	410000	205000	2025-11-27 01:27:31.132	2025-11-27 01:27:31.132	cmigr7igp00kik1pydbzxd4xh	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmigr7igs00kmk1py9p0ajl5c	1	171000	170000	170000	2025-11-27 01:27:31.132	2025-11-27 01:27:31.132	cmigr7igp00kik1pydbzxd4xh	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmigr7igs00kok1pycvescahl	1	220000	220000	220000	2025-11-27 01:27:31.132	2025-11-27 01:27:31.132	cmigr7igp00kik1pydbzxd4xh	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmigr8ajr00kyk1pykkjmo5hj	1	171000	170000	170000	2025-11-27 01:28:07.527	2025-11-27 01:28:07.527	cmigr8ajm00kwk1pysc57fa53	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmigr9rnz00l4k1py05h81p7b	5	207000	1035000	207000	2025-11-27 01:29:16.367	2025-11-27 01:29:16.367	cmigr9rns00l2k1pypwmwz7jl	cmgn5psn6000jk1ym0nm9ul1z	0	AMOUNT
cmigr9rnz00l6k1pyyhesw76l	20	171000	3360000	168000	2025-11-27 01:29:16.367	2025-11-27 01:29:16.367	cmigr9rns00l2k1pypwmwz7jl	cmgn5lj74000fk1ymc1j8l0b1	3000	AMOUNT
cmigrag7m00lek1py5hqhoyda	3	207000	615000	205000	2025-11-27 01:29:48.178	2025-11-27 01:29:48.178	cmigrag7j00lck1py49k17etf	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmigxh5sx00muk1pyvqo7u249	1	207000	205000	205000	2025-11-27 04:22:58.977	2025-11-27 04:22:58.977	cmigxh5sr00msk1pyf00u9g1w	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmigxhz5100n0k1pyke6lvnbn	1	350000	348000	348000	2025-11-27 04:23:36.997	2025-11-27 04:23:36.997	cmigxhz4z00myk1py01p01m1f	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmigxhz5100n2k1pykv57eur2	5	207000	1025000	205000	2025-11-27 04:23:36.997	2025-11-27 04:23:36.997	cmigxhz4z00myk1py01p01m1f	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmigyvzjg00o5k1pyeqp6jpg1	2	350000	696000	348000	2025-11-27 05:02:30.316	2025-11-27 05:02:30.316	cmigyvzjc00o3k1pytkoso6ar	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmigywkqo00obk1pyu05bz0rl	1	171000	170000	170000	2025-11-27 05:02:57.793	2025-11-27 05:02:57.793	cmigywkqn00o9k1pyvmrd82yr	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmigywkqp00odk1pyou3sy7a3	1	207000	205000	205000	2025-11-27 05:02:57.793	2025-11-27 05:02:57.793	cmigywkqn00o9k1pyvmrd82yr	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmigyxhc000olk1pyl3sli8nt	10	220000	2200000	220000	2025-11-27 05:03:40.032	2025-11-27 05:03:40.032	cmigyxhby00ojk1pyh2e0j2da	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmigyxhc000onk1py02hx4p2j	2	350000	696000	348000	2025-11-27 05:03:40.032	2025-11-27 05:03:40.032	cmigyxhby00ojk1pyh2e0j2da	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmii64yb600rek1pyunu0fl7u	1	207000	205000	205000	2025-11-28 01:13:12.114	2025-11-28 01:13:12.114	cmii64yb100rck1pys55xvnkq	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmii64yb700rgk1pykv95bphd	1	125000	125000	125000	2025-11-28 01:13:12.114	2025-11-28 01:13:12.114	cmii64yb100rck1pys55xvnkq	cmgn5ikqi000bk1ymn8dmgore	0	AMOUNT
cmii6582700rok1pyrfiksg1g	5	171000	850000	170000	2025-11-28 01:13:24.752	2025-11-28 01:13:24.752	cmii6582600rmk1pyf1tixoh2	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmii65fuu00ruk1pybvntwsx1	1	207000	205000	205000	2025-11-28 01:13:34.855	2025-11-28 01:13:34.855	cmii65fut00rsk1pyvz1ehqqn	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmiibh03n00u9k1pykyrui6mf	10	171000	1700000	170000	2025-11-28 03:42:32.388	2025-11-28 03:42:32.388	cmiibh03l00u7k1pygl9v59si	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmiiblszw00v4k1py17wyl8lo	3	171000	510000	170000	2025-11-28 03:46:16.46	2025-11-28 03:46:16.46	cmiiblszu00v2k1py6m9o4uma	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmiibm4vd00vak1pybcvh5jb4	1	350000	348000	348000	2025-11-28 03:46:31.849	2025-11-28 03:46:31.849	cmiibm4vb00v8k1pysv367p89	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmiibm4vd00vck1pyldpz81ri	1	207000	205000	205000	2025-11-28 03:46:31.849	2025-11-28 03:46:31.849	cmiibm4vb00v8k1pysv367p89	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmiibnv0k00vpk1pyj4vd9wtz	2	207000	410000	205000	2025-11-28 03:47:52.388	2025-11-28 03:47:52.388	cmiibnv0h00vnk1py9pa4xapw	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmiif08s600vtk1pynqv4m5d1	10	350000	3460000	346000	2025-11-28 05:21:28.949	2025-11-28 05:21:28.949	cmiibgo1m00tzk1pyb3rie6b5	cmgn5qru0000lk1ymo5dieyhf	4000	AMOUNT
cmijm14g100xwk1pykfjeqf4o	2	207000	410000	205000	2025-11-29 01:25:53.472	2025-11-29 01:25:53.472	cmijm14fv00xuk1pypgydhvv8	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmijm14g100xyk1pyphbj3293	2	171000	340000	170000	2025-11-29 01:25:53.472	2025-11-29 01:25:53.472	cmijm14fv00xuk1pypgydhvv8	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmijm1p4500y6k1py4lqu52il	5	171000	850000	170000	2025-11-29 01:26:20.261	2025-11-29 01:26:20.261	cmijm1p4300y4k1py9q5tki0w	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmijm2a3m00yck1pyeof7p2tr	5	207000	1025000	205000	2025-11-29 01:26:47.458	2025-11-29 01:26:47.458	cmijm2a3k00yak1py8ebwd3k9	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmijm2nc400yik1py136uj3kl	5	350000	1730000	346000	2025-11-29 01:27:04.612	2025-11-29 01:27:04.612	cmijm2nc200ygk1py4adog8fk	cmgn5qru0000lk1ymo5dieyhf	4000	AMOUNT
cmijm2nc400ykk1py8dehqz2h	10	207000	2050000	205000	2025-11-29 01:27:04.612	2025-11-29 01:27:04.612	cmijm2nc200ygk1py4adog8fk	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmijm2wct00ysk1pymnhvo5tw	3	125000	375000	125000	2025-11-29 01:27:16.302	2025-11-29 01:27:16.302	cmijm2wcr00yqk1py4a51fqky	cmgn5ikqi000bk1ymn8dmgore	0	AMOUNT
cmijm3aty00yyk1pycol4og8s	5	350000	1740000	348000	2025-11-29 01:27:35.062	2025-11-29 01:27:35.062	cmijm3atw00ywk1py30hqm8jd	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmijm3aty00z0k1pypighsz00	2	171000	340000	170000	2025-11-29 01:27:35.062	2025-11-29 01:27:35.062	cmijm3atw00ywk1py30hqm8jd	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmijm3aty00z2k1pyw69030tk	1	207000	205000	205000	2025-11-29 01:27:35.062	2025-11-29 01:27:35.062	cmijm3atw00ywk1py30hqm8jd	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmilsqggv012pk1pyv5clmige	20	207000	4080000	204000	2025-11-30 14:09:05.503	2025-11-30 14:09:05.503	cmilsqggp012nk1py6i1x65b3	cmgn5psn6000jk1ym0nm9ul1z	3000	AMOUNT
cmilsqpvg012vk1pyfedjrfhs	20	207000	4080000	204000	2025-11-30 14:09:17.692	2025-11-30 14:09:17.692	cmilsqpvc012tk1py24v7rlbc	cmgn5psn6000jk1ym0nm9ul1z	3000	AMOUNT
cmilsqpvh012xk1pygiug3z4j	20	171000	3360000	168000	2025-11-30 14:09:17.692	2025-11-30 14:09:17.692	cmilsqpvc012tk1py24v7rlbc	cmgn5lj74000fk1ymc1j8l0b1	3000	AMOUNT
cmilsqvsl0135k1pyrofw5cdl	10	171000	1700000	170000	2025-11-30 14:09:25.365	2025-11-30 14:09:25.365	cmilsqvsj0133k1py5nb0ywev	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmilsqvsl0137k1py35pe590l	5	220000	1100000	220000	2025-11-30 14:09:25.365	2025-11-30 14:09:25.365	cmilsqvsj0133k1py5nb0ywev	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmilsqvsl0139k1pysyja1yos	2	125000	248000	124000	2025-11-30 14:09:25.365	2025-11-30 14:09:25.365	cmilsqvsj0133k1py5nb0ywev	cmgn5ikqi000bk1ymn8dmgore	1000	AMOUNT
cmilsr4mv013jk1py4by3x8vi	30	207000	6060000	202000	2025-11-30 14:09:36.823	2025-11-30 14:09:36.823	cmilsr4mt013hk1pyaertfv4d	cmgn5psn6000jk1ym0nm9ul1z	5000	AMOUNT
cmilsr9f9013pk1pyn6kanfee	10	171000	1700000	170000	2025-11-30 14:09:43.029	2025-11-30 14:09:43.029	cmilsr9f7013nk1pyv1plgncl	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmilsrisb013vk1pyip6qbw11	5	171000	840000	168000	2025-11-30 14:09:55.164	2025-11-30 14:09:55.164	cmilsris9013tk1pyzzyfhbap	cmgn5lj74000fk1ymc1j8l0b1	3000	AMOUNT
cmilsrisc013xk1pymb51at9a	10	207000	2040000	204000	2025-11-30 14:09:55.164	2025-11-30 14:09:55.164	cmilsris9013tk1pyzzyfhbap	cmgn5psn6000jk1ym0nm9ul1z	3000	AMOUNT
cmimdhd9v014dk1py2c0yf89q	1	207000	203000	203000	2025-11-30 23:49:53.395	2025-11-30 23:49:53.395	cmimdhd9s014bk1pyxs64d6d8	cmgn5psn6000jk1ym0nm9ul1z	4000	AMOUNT
cmimdhd9w014fk1py2vtdd8sr	20	171000	3360000	168000	2025-11-30 23:49:53.395	2025-11-30 23:49:53.395	cmimdhd9s014bk1pyxs64d6d8	cmgn5lj74000fk1ymc1j8l0b1	3000	AMOUNT
cmimhkd4t014qk1pywx4go4oc	5	350000	1740000	348000	2025-12-01 01:44:11.646	2025-12-01 01:44:11.646	cmimhkd4o014ok1pyrcopajyb	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cminwm3g70174k1py2ntbq863	1	207000	205000	205000	2025-12-02 01:33:12.823	2025-12-02 01:33:12.823	cminwm3g20172k1py0gsgt8x4	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cminwm3g70176k1pyzsawpcv9	1	171000	170000	170000	2025-12-02 01:33:12.823	2025-12-02 01:33:12.823	cminwm3g20172k1py0gsgt8x4	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cminwmcw3017ek1pyuwi5q1d0	1	207000	205000	205000	2025-12-02 01:33:25.059	2025-12-02 01:33:25.059	cminwmcw0017ck1pys0jkm0li	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cminwmr29017kk1pygpvez6pf	5	350000	1735000	347000	2025-12-02 01:33:43.426	2025-12-02 01:33:43.426	cminwmr27017ik1pyqwc59nok	cmgn5qru0000lk1ymo5dieyhf	3000	AMOUNT
cminwmr29017mk1pyz2b1ogxp	10	207000	2040000	204000	2025-12-02 01:33:43.426	2025-12-02 01:33:43.426	cminwmr27017ik1pyqwc59nok	cmgn5psn6000jk1ym0nm9ul1z	3000	AMOUNT
cminwmww7017uk1pya48nfdi2	1	350000	347000	347000	2025-12-02 01:33:50.984	2025-12-02 01:33:50.984	cminwmww6017sk1py5gqknjwr	cmgn5qru0000lk1ymo5dieyhf	3000	AMOUNT
cminzornc018lk1pyku2twhk8	1	350000	346000	346000	2025-12-02 02:59:16.344	2025-12-02 02:59:16.344	cminzorn7018jk1pyjaq7dsza	cmgn5qru0000lk1ymo5dieyhf	4000	AMOUNT
cminzunwu0190k1pym41wu0iu	10	171000	1690000	169000	2025-12-02 03:03:51.438	2025-12-02 03:03:51.438	cminzunws018yk1pywqfks3j6	cmgn5lj74000fk1ymc1j8l0b1	2000	AMOUNT
cmipbvuj701dzk1pyn757tdo0	5	350000	1730000	346000	2025-12-03 01:28:28.243	2025-12-03 01:28:28.243	cmipbvuiy01dxk1pyvv69v01h	cmgn5qru0000lk1ymo5dieyhf	4000	AMOUNT
cmipbvuj701e1k1pyswrih7gf	10	207000	2040000	204000	2025-12-03 01:28:28.243	2025-12-03 01:28:28.243	cmipbvuiy01dxk1pyvv69v01h	cmgn5psn6000jk1ym0nm9ul1z	3000	AMOUNT
cmipbvuj701e3k1pyle85yb1q	10	171000	1680000	168000	2025-12-03 01:28:28.243	2025-12-03 01:28:28.243	cmipbvuiy01dxk1pyvv69v01h	cmgn5lj74000fk1ymc1j8l0b1	3000	AMOUNT
cmipbzfdz01ejk1pyp5vhhqjf	60	171000	10200000	170000	2025-12-03 01:31:15.24	2025-12-03 01:31:15.24	cmipbzfdx01ehk1pymzcx244s	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmipbzfe001elk1pyq0qn7zaj	2	350000	696000	348000	2025-12-03 01:31:15.24	2025-12-03 01:31:15.24	cmipbzfdx01ehk1pymzcx244s	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmipc20uf01ewk1pyh7p32pta	1	171000	170000	170000	2025-12-03 01:33:16.36	2025-12-03 01:33:16.36	cmipc20ud01euk1pylhnag4om	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmiqrbnqs01jok1py6bbuzyjq	1	350000	348000	348000	2025-12-04 01:28:26.356	2025-12-04 01:28:26.356	cmiqrbnql01jmk1pyez19prkd	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmiqrbnqs01jqk1pyd9f0251b	1	220000	220000	220000	2025-12-04 01:28:26.356	2025-12-04 01:28:26.356	cmiqrbnql01jmk1pyez19prkd	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmiqrc6g201jyk1py7fnp5lw1	2	350000	696000	348000	2025-12-04 01:28:50.594	2025-12-04 01:28:50.594	cmiqrc6g001jwk1pyjcvu29iy	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmiqrc6g201k0k1pyk7x4bb47	20	207000	4060000	203000	2025-12-04 01:28:50.594	2025-12-04 01:28:50.594	cmiqrc6g001jwk1pyjcvu29iy	cmgn5psn6000jk1ym0nm9ul1z	4000	AMOUNT
cmiqrcfn201k8k1pyvn7jccpj	3	350000	1044000	348000	2025-12-04 01:29:02.51	2025-12-04 01:29:02.51	cmiqrcfmr01k6k1py6jg8yjzw	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmiqrct3r01kek1pyp0qyik8m	2	350000	696000	348000	2025-12-04 01:29:19.959	2025-12-04 01:29:19.959	cmiqrct3o01kck1pynheq0vkm	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmiqrct3r01kgk1py0tyk79or	2	207000	410000	205000	2025-12-04 01:29:19.959	2025-12-04 01:29:19.959	cmiqrct3o01kck1pynheq0vkm	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmiqrct3r01kik1pytnj2yhvq	2	171000	340000	170000	2025-12-04 01:29:19.959	2025-12-04 01:29:19.959	cmiqrct3o01kck1pynheq0vkm	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmiqrct3r01kkk1py4wd8h6je	4	220000	880000	220000	2025-12-04 01:29:19.959	2025-12-04 01:29:19.959	cmiqrct3o01kck1pynheq0vkm	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmiqrd4ow01kwk1pylabx5ahw	15	207000	3045000	203000	2025-12-04 01:29:34.976	2025-12-04 01:29:34.976	cmiqrd4ot01kuk1pykwcv0vv3	cmgn5psn6000jk1ym0nm9ul1z	4000	AMOUNT
cmiqrd4ow01kyk1pyshu56upk	5	171000	850000	170000	2025-12-04 01:29:34.976	2025-12-04 01:29:34.976	cmiqrd4ot01kuk1pykwcv0vv3	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmiqrejbp01l8k1pyacr628xu	5	171000	850000	170000	2025-12-04 01:30:40.597	2025-12-04 01:30:40.597	cmiqrejbl01l6k1pynqi3i4zd	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmiqrejbp01lak1pywhf50xpk	5	207000	1020000	204000	2025-12-04 01:30:40.597	2025-12-04 01:30:40.597	cmiqrejbl01l6k1pynqi3i4zd	cmgn5psn6000jk1ym0nm9ul1z	3000	AMOUNT
cmiqretdo01lik1pya2io54g4	1	350000	348000	348000	2025-12-04 01:30:53.628	2025-12-04 01:30:53.628	cmiqretdm01lgk1py0p2phmb7	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmiqrf4cy01lok1pyjguo7bp6	5	207000	1025000	205000	2025-12-04 01:31:07.859	2025-12-04 01:31:07.859	cmiqrf4cx01lmk1pyanl8poos	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmiqrfewn01luk1pyk6nq66xq	2	207000	410000	205000	2025-12-04 01:31:21.527	2025-12-04 01:31:21.527	cmiqrfewl01lsk1pylety67xa	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmiqrfqpw01m0k1pymsm46xj1	1	207000	205000	205000	2025-12-04 01:31:36.837	2025-12-04 01:31:36.837	cmiqrfqpv01lyk1pyo9hqgokz	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmiqrg0fn01m6k1pygxvrd6c3	1	207000	205000	205000	2025-12-04 01:31:49.428	2025-12-04 01:31:49.428	cmiqrg0fl01m4k1pyn45qcpd0	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmiqrga1e01mck1pypsdvw9cq	5	207000	1025000	205000	2025-12-04 01:32:01.874	2025-12-04 01:32:01.874	cmiqrga1b01mak1pyeok95gbu	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmiqrga1e01mek1pycad0bah9	2	220000	440000	220000	2025-12-04 01:32:01.874	2025-12-04 01:32:01.874	cmiqrga1b01mak1pyeok95gbu	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmiqrgmlr01mmk1py5vljwpxg	3	171000	510000	170000	2025-12-04 01:32:18.16	2025-12-04 01:32:18.16	cmiqrgmlq01mkk1pyacwkojce	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmiqrh6mg01msk1pytnz66tg1	10	350000	3450000	345000	2025-12-04 01:32:44.104	2025-12-04 01:32:44.104	cmiqrh6me01mqk1pytgmqiztc	cmgn5qru0000lk1ymo5dieyhf	5000	AMOUNT
cmiqrh6mg01muk1pyaxca4qs6	10	207000	2070000	207000	2025-12-04 01:32:44.104	2025-12-04 01:32:44.104	cmiqrh6me01mqk1pytgmqiztc	cmgn5psn6000jk1ym0nm9ul1z	0	AMOUNT
cmiqrh6mg01mwk1py5yt9g14n	40	171000	6720000	168000	2025-12-04 01:32:44.104	2025-12-04 01:32:44.104	cmiqrh6me01mqk1pytgmqiztc	cmgn5lj74000fk1ymc1j8l0b1	3000	AMOUNT
cmiqrh6mg01myk1pyva0i084s	5	220000	1080000	216000	2025-12-04 01:32:44.104	2025-12-04 01:32:44.104	cmiqrh6me01mqk1pytgmqiztc	cmgn5k1ih000dk1ymqh1dgf3w	4000	AMOUNT
cmir6kh8n01puk1py2qu1fs7z	3	210000	618000	206000	2025-12-04 08:35:12.071	2025-12-04 08:35:12.071	cmir6kh8i01psk1pykawx0umw	cmgn5psn6000jk1ym0nm9ul1z	4000	AMOUNT
cmir6kktp01q0k1pyrn57yzvh	2	223000	440000	220000	2025-12-04 08:35:16.717	2025-12-04 08:35:16.717	cmir6kktn01pyk1pyee2pn57w	cmgn5k1ih000dk1ymqh1dgf3w	3000	AMOUNT
cmir6ko1f01q6k1pyu2j2hvvv	2	210000	410000	205000	2025-12-04 08:35:20.884	2025-12-04 08:35:20.884	cmir6ko1e01q4k1pyc0nwxr61	cmgn5psn6000jk1ym0nm9ul1z	5000	AMOUNT
cmir7obkg01r4k1pyx1pw0d2y	10	210000	2050000	205000	2025-12-04 09:06:10.96	2025-12-04 09:06:10.96	cmir7obkd01r2k1pyh6lity9z	cmgn5psn6000jk1ym0nm9ul1z	5000	AMOUNT
cmir7og8v01rak1py8i4fabex	1	125000	124000	124000	2025-12-04 09:06:17.024	2025-12-04 09:06:17.024	cmir7og8t01r8k1pyfb4dc9b1	cmgn5ikqi000bk1ymn8dmgore	1000	AMOUNT
cmir7og8v01rck1pyzlo141o0	2	223000	440000	220000	2025-12-04 09:06:17.024	2025-12-04 09:06:17.024	cmir7og8t01r8k1pyfb4dc9b1	cmgn5k1ih000dk1ymqh1dgf3w	3000	AMOUNT
cmir7okjs01rkk1pyr5jbkaxx	1	223000	220000	220000	2025-12-04 09:06:22.601	2025-12-04 09:06:22.601	cmir7okjq01rik1pyh49pplsm	cmgn5k1ih000dk1ymqh1dgf3w	3000	AMOUNT
cmis762c201usk1pyyme63fnh	10	210000	2050000	205000	2025-12-05 01:39:45.362	2025-12-05 01:39:45.362	cmis762bx01uqk1pyild9uh31	cmgn5psn6000jk1ym0nm9ul1z	5000	AMOUNT
cmis762c201uuk1pynol5fq02	5	175000	850000	170000	2025-12-05 01:39:45.362	2025-12-05 01:39:45.362	cmis762bx01uqk1pyild9uh31	cmgn5lj74000fk1ymc1j8l0b1	5000	AMOUNT
cmis76ay101v2k1pygbjvimga	3	353000	1041000	347000	2025-12-05 01:39:56.521	2025-12-05 01:39:56.521	cmis76axy01v0k1pyceyi5mw3	cmgn5qru0000lk1ymo5dieyhf	6000	AMOUNT
cmis76ay101v4k1pysznano1t	5	210000	1025000	205000	2025-12-05 01:39:56.521	2025-12-05 01:39:56.521	cmis76axy01v0k1pyceyi5mw3	cmgn5psn6000jk1ym0nm9ul1z	5000	AMOUNT
cmis76g3h01vck1pyaf9oxzmq	20	210000	4080000	204000	2025-12-05 01:40:03.198	2025-12-05 01:40:03.198	cmis76g3f01vak1pyhue77jip	cmgn5psn6000jk1ym0nm9ul1z	6000	AMOUNT
cmis76ltx01vik1py02s1omr0	2	223000	440000	220000	2025-12-05 01:40:10.629	2025-12-05 01:40:10.629	cmis76ltv01vgk1pymw4trhv1	cmgn5k1ih000dk1ymqh1dgf3w	3000	AMOUNT
cmitm2umo000jk1q34vd0qwr8	50	210000	10150000	203000	2025-12-06 01:24:55.824	2025-12-06 01:24:55.824	cmitm2umj000hk1q3t6fyvmf3	cmgn5psn6000jk1ym0nm9ul1z	7000	AMOUNT
cmitm49bm000rk1q31qqn1eqj	30	175000	5040000	168000	2025-12-06 01:26:01.522	2025-12-06 01:26:01.522	cmitm49a1000pk1q3ybh02amb	cmgn5lj74000fk1ymc1j8l0b1	7000	AMOUNT
cmitm49bm000tk1q3me8864u8	7	125000	868000	124000	2025-12-06 01:26:01.522	2025-12-06 01:26:01.522	cmitm49a1000pk1q3ybh02amb	cmgn5ikqi000bk1ymn8dmgore	1000	AMOUNT
cmitm49bm000vk1q36vxx52q3	1	353000	346000	346000	2025-12-06 01:26:01.522	2025-12-06 01:26:01.522	cmitm49a1000pk1q3ybh02amb	cmgn5qru0000lk1ymo5dieyhf	7000	AMOUNT
cmitm49bm000xk1q3nipkkkqp	20	210000	4060000	203000	2025-12-06 01:26:01.522	2025-12-06 01:26:01.522	cmitm49a1000pk1q3ybh02amb	cmgn5psn6000jk1ym0nm9ul1z	7000	AMOUNT
cmitm49bm000zk1q3emz437ne	5	223000	1090000	218000	2025-12-06 01:26:01.522	2025-12-06 01:26:01.522	cmitm49a1000pk1q3ybh02amb	cmgn5k1ih000dk1ymqh1dgf3w	5000	AMOUNT
cmitm4p5b001dk1q3y226y0fb	30	175000	5040000	168000	2025-12-06 01:26:22.032	2025-12-06 01:26:22.032	cmitm4p59001bk1q3yvzjyz3n	cmgn5lj74000fk1ymc1j8l0b1	7000	AMOUNT
cmitm5u9o001jk1q3n8v43crw	10	353000	3470000	347000	2025-12-06 01:27:15.325	2025-12-06 01:27:15.325	cmitm5u9l001hk1q3lahysb50	cmgn5qru0000lk1ymo5dieyhf	6000	AMOUNT
cmiwh9y3d002ck17nq14n4a0s	2	210000	410000	205000	2025-12-08 01:33:47.353	2025-12-08 01:33:47.353	cmiwh9y39002ak17nvz4bwlkz	cmgn5psn6000jk1ym0nm9ul1z	5000	AMOUNT
cmiwharwh002ik17n4fwfzdc6	2	175000	340000	170000	2025-12-08 01:34:25.985	2025-12-08 01:34:25.985	cmiwharwf002gk17n90zpxjxq	cmgn5lj74000fk1ymc1j8l0b1	5000	AMOUNT
cmiwhb26i002ok17nw1kudauk	2	353000	696000	348000	2025-12-08 01:34:39.307	2025-12-08 01:34:39.307	cmiwhb26g002mk17n017cnf2r	cmgn5qru0000lk1ymo5dieyhf	5000	AMOUNT
cmiwhb95v002uk17nm44cgork	5	353000	1740000	348000	2025-12-08 01:34:48.356	2025-12-08 01:34:48.356	cmiwhb95t002sk17n97rdcmbt	cmgn5qru0000lk1ymo5dieyhf	5000	AMOUNT
cmiwhb95v002wk17nfx67rom6	2	210000	410000	205000	2025-12-08 01:34:48.356	2025-12-08 01:34:48.356	cmiwhb95t002sk17n97rdcmbt	cmgn5psn6000jk1ym0nm9ul1z	5000	AMOUNT
cmiwhb95w002yk17nnwd99812	1	223000	220000	220000	2025-12-08 01:34:48.356	2025-12-08 01:34:48.356	cmiwhb95t002sk17n97rdcmbt	cmgn5k1ih000dk1ymqh1dgf3w	3000	AMOUNT
cmiwhbpye0038k17n6j3uhycn	10	175000	1700000	170000	2025-12-08 01:35:10.118	2025-12-08 01:35:10.118	cmiwhbpyc0036k17ncm63vp32	cmgn5lj74000fk1ymc1j8l0b1	5000	AMOUNT
cmiwhbwcw003ek17n26vjbz0p	5	353000	1730000	346000	2025-12-08 01:35:18.416	2025-12-08 01:35:18.416	cmiwhbwcu003ck17nk5lazzwv	cmgn5qru0000lk1ymo5dieyhf	7000	AMOUNT
cmiwhbwcw003gk17nog3etww4	10	175000	1700000	170000	2025-12-08 01:35:18.416	2025-12-08 01:35:18.416	cmiwhbwcu003ck17nk5lazzwv	cmgn5lj74000fk1ymc1j8l0b1	5000	AMOUNT
cmiwhn55f003vk17nbckmho83	10	353000	3460000	346000	2025-12-08 01:44:03.028	2025-12-08 01:44:03.028	cmiwhn55c003tk17njzkubhgg	cmgn5qru0000lk1ymo5dieyhf	7000	AMOUNT
cmiwi4hx60046k17ns2zdikn1	27	210000	5467500	202500	2025-12-08 01:57:32.73	2025-12-08 01:57:32.73	cmiwi4hx30044k17n8g8qamsp	cmgn5psn6000jk1ym0nm9ul1z	7500	AMOUNT
cmiwiv50m004hk17n645qu8g7	3	353000	1041000	347000	2025-12-08 02:18:15.718	2025-12-08 02:18:15.718	cmiwiv50j004fk17npp0toy3w	cmgn5qru0000lk1ymo5dieyhf	6000	AMOUNT
cmixw1ihg000ek1kv448mr1ta	15	175000	2550000	170000	2025-12-09 01:14:54.292	2025-12-09 01:14:54.292	cmixw1i96000ck1kvzss8e50k	cmgn5lj74000fk1ymc1j8l0b1	5000	AMOUNT
cmixw2109000kk1kvq8l5jkvh	1	175000	175000	175000	2025-12-09 01:15:18.297	2025-12-09 01:15:18.297	cmixw2107000ik1kvtlc004nv	cmgn5lj74000fk1ymc1j8l0b1	0	AMOUNT
cmixw2v6c000qk1kvtv5wkzxa	10	223000	2200000	220000	2025-12-09 01:15:57.396	2025-12-09 01:15:57.396	cmixw2v0m000ok1kvl5z8q4ej	cmgn5k1ih000dk1ymqh1dgf3w	3000	AMOUNT
cmixwgq3d0017k1kvy2vnpyft	8	223000	1760000	220000	2025-12-09 01:26:43.993	2025-12-09 01:26:43.993	cmixwgpxt0015k1kvvca4cbs9	cmgn5k1ih000dk1ymqh1dgf3w	3000	AMOUNT
cmixwn9w5001ok1kvcrb9rdv1	1	175000	173000	173000	2025-12-09 01:31:49.589	2025-12-09 01:31:49.589	cmixwn9qo001mk1kv4krvyl7s	cmgn5lj74000fk1ymc1j8l0b1	2000	AMOUNT
cmixwn9w5001qk1kvk1gkgn7t	1	353000	348000	348000	2025-12-09 01:31:49.589	2025-12-09 01:31:49.589	cmixwn9qo001mk1kv4krvyl7s	cmgn5qru0000lk1ymo5dieyhf	5000	AMOUNT
cmixwn9w5001sk1kvnm3tubpx	2	223000	440000	220000	2025-12-09 01:31:49.589	2025-12-09 01:31:49.589	cmixwn9qo001mk1kv4krvyl7s	cmgn5k1ih000dk1ymqh1dgf3w	3000	AMOUNT
cmizg1bdp0003k1a6veuge3yn	40	210000	8200000	205000	2025-12-10 03:22:23.582	2025-12-10 03:22:23.582	cmizg1bdh0001k1a6fhpm4w15	cmgn5psn6000jk1ym0nm9ul1z	5000	AMOUNT
cmizg1g180009k1a6k2tgvp7v	100	210000	20400000	204000	2025-12-10 03:22:29.613	2025-12-10 03:22:29.613	cmizg1g170007k1a6nqqd9xm7	cmgn5psn6000jk1ym0nm9ul1z	6000	AMOUNT
cmizg1j4r000fk1a6dznq6wvk	1	210000	207000	207000	2025-12-10 03:22:33.627	2025-12-10 03:22:33.627	cmizg1j4p000dk1a661y352qi	cmgn5psn6000jk1ym0nm9ul1z	3000	AMOUNT
cmizg1j4r000hk1a6au2j9hdc	2	175000	350000	175000	2025-12-10 03:22:33.627	2025-12-10 03:22:33.627	cmizg1j4p000dk1a661y352qi	cmgn5lj74000fk1ymc1j8l0b1	0	AMOUNT
cmizg1mqa000pk1a6y0x8ol90	20	175000	3440000	172000	2025-12-10 03:22:38.29	2025-12-10 03:22:38.29	cmizg1mq8000nk1a6c66o8neg	cmgn5lj74000fk1ymc1j8l0b1	3000	AMOUNT
\.


--
-- Data for Name: invoices; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.invoices (id, code, "invoiceDate", "dueDate", status, subtotal, tax, "totalAmount", "paidAmount", "remainingAmount", notes, "customerId", discount, "discountType", "actualDiscount", "paymentStatus", "updatedBy", "purchaseOrderId", "shippingCost", "taxPercentage", type, "statusPreparation", "useDeliveryNote", "allowRedelivery", "createdAt", "updatedAt", "createdBy", "cancelReason", "canceledAt", "canceledBy", "isCanceled", "taxAmount") FROM stdin;
cmhsf72t1001kk1fnc9rhr8ar	INV/11/2025/0004	2025-11-10 00:00:00	\N	COMPLETED	1736000	0	1736000	0	1736000	\N	cust_1762689812440	0	AMOUNT	0	PAID	\N	cmhrp4aid000vk1fn2dbzqxjk	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-10 00:44:47.221	2025-11-11 05:26:03.621	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmhvcv2o6008zk1fncsbu0a9n	INV/11/2025/0015	2025-11-12 00:00:00	2025-11-12 00:00:00	COMPLETED	170000	0	170000	0	170000	\N	cmhu2u2x8006mk1fn8k4upko7	0	AMOUNT	0	PAID	\N	cmhvcpiej0081k1fn9aibt4x2	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-12 02:02:46.47	2025-11-12 13:42:37.531	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmhvcwmcp009nk1fn27x3wpsw	INV/11/2025/0019	2025-11-12 00:00:00	2025-11-19 00:00:00	COMPLETED	8250000	0	8250000	0	8250000	\N	cust_1762860381887	0	AMOUNT	0	PAID	cmgm4ago20006k1ymx544a6mu	cmhvcoo7k007pk1fn1xan2dbf	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-12 02:03:58.634	2025-11-27 09:37:25.701	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmhtwq4yk004yk1fnwmuskmrl	INV/11/2025/0010	2025-11-11 00:00:00	2025-11-18 00:00:00	COMPLETED	1371000	0	1371000	0	1371000	\N	cust_1762752872515	0	AMOUNT	0	PAID	cmgm4ago20006k1ymx544a6mu	cmhtwi4ri003pk1fn31dt3qiu	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-11 01:43:16.124	2025-11-27 14:42:06.682	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmhtwqenc0058k1fnjebrvpra	INV/11/2025/0011	2025-11-11 00:00:00	2025-11-11 00:00:00	COMPLETED	170000	0	170000	0	170000	\N	cmhsj4jpn002mk1fnymp3ht0n	0	AMOUNT	0	PAID	cmgm4ago20006k1ymx544a6mu	cmhtwhxmj003mk1fnhg87258r	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-11 01:43:28.681	2025-11-12 01:55:54.208	cmgm4ago20006k1ymx544a6mu	salH INPUT	2025-11-11 01:48:21.436	cmgm4ago20006k1ymx544a6mu	t	11
cmhsf5q0a001ak1fnj6ugdj7o	INV/11/2025/0003	2025-11-10 00:00:00	\N	COMPLETED	3140000	0	3140000	0	3140000	\N	cust_1762689962733	0	AMOUNT	0	PAID	\N	cmhrp4ycw000yk1fnv1twa3ty	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-10 00:43:43.977	2025-11-10 07:08:53.025	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmhvcrzrn008lk1fn3441kra5	INV/11/2025/0013	2025-11-12 00:00:00	2025-11-12 00:00:00	COMPLETED	205000	0	205000	0	205000	\N	cmhu12e6n006ck1fnkk9njl21	0	AMOUNT	0	PAID	cmgm4ago20006k1ymx544a6mu	cmhvcpqwv0087k1fnq13tabwj	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-12 02:00:22.739	2025-11-12 13:43:38.267	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmhvcr2mo008fk1fncy8fxg1f	INV/11/2025/0012	2025-11-12 00:00:00	\N	COMPLETED	170000	0	170000	0	170000	\N	cust_1762832094531	0	AMOUNT	0	PAID	\N	cmhvcpx31008ck1fn563jiljn	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-12 01:59:39.792	2025-11-12 13:41:18.817	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmhvcvh4s009bk1fnf4964vel	INV/11/2025/0017	2025-11-12 00:00:00	\N	COMPLETED	440000	0	440000	0	440000	\N	cust_1762836527433	0	AMOUNT	0	PAID	\N	cmhvcp72v007vk1fne9h5gvvv	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-12 02:03:05.212	2025-11-12 13:39:56.409	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmhtwltkp004gk1fnvro6r5to	INV/11/2025/0007	2025-11-11 00:00:00	2025-11-11 00:00:00	COMPLETED	170000	0	170000	0	170000	\N	cmhsjdj1x002wk1fno0kch49x	0	AMOUNT	0	PAID	\N	cmhtwihes003zk1fnpnerahfo	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-11 01:39:54.745	2025-11-12 13:37:50.437	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmhvcvvd8009hk1fn19ty3jmg	INV/11/2025/0018	2025-11-12 00:00:00	\N	COMPLETED	220000	0	220000	0	220000	\N	cust_1762836726631	0	AMOUNT	0	PAID	\N	cmhvcozzp007sk1fn1h3bhoym	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-12 02:03:23.661	2025-11-12 13:43:07.181	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmhtwnsto004mk1fn4f8bsuvo	INV/11/2025/0008	2025-11-11 00:00:00	2025-11-11 00:00:00	COMPLETED	1025000	0	1025000	0	1025000	\N	cmhsjgej00031k1fncbl6u7vv	0	AMOUNT	0	PAID	\N	cmhtwieg1003wk1fnqmjry7sf	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-11 01:41:27.085	2025-11-12 13:37:22.588	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmhvcva4f0095k1fn9uitgwir	INV/11/2025/0016	2025-11-12 00:00:00	2025-11-12 00:00:00	COMPLETED	340000	0	340000	0	340000	\N	cmhu37cfy006rk1fnifvb37z2	0	AMOUNT	0	PAID	\N	cmhvcpcus007yk1fnuj8uhwcj	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-12 02:02:56.127	2025-11-12 13:38:47.794	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmhvcwu19009tk1fnybvxva81	INV/11/2025/0020	2025-11-12 00:00:00	\N	COMPLETED	840000	0	840000	0	840000	\N	cust_1762860491015	0	AMOUNT	0	PAID	\N	cmhvcn9i5007lk1fnbvddb73a	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-12 02:04:08.589	2025-11-12 13:42:09.134	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmhtwk3tt004ak1fnqk91qtji	INV/11/2025/0006	2025-11-11 00:00:00	2025-11-11 00:00:00	COMPLETED	220000	0	220000	0	220000	\N	cmhsjanit002rk1fn8oeko17g	0	AMOUNT	0	PAID	\N	cmhtwijyb0042k1fnit5qtg8k	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-11 01:38:34.72	2025-11-12 13:37:08.654	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmhtwp3dx004sk1fnus2vadag	INV/11/2025/0009	2025-11-11 00:00:00	2025-11-11 00:00:00	COMPLETED	170000	0	170000	0	170000	\N	cmhsjxi9s0038k1fnhou7h10q	0	AMOUNT	0	PAID	\N	cmhtwiakn003tk1fnl7npxach	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-11 01:42:27.429	2025-11-12 13:37:37.019	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmhvcsucv008rk1fn3mry6w71	INV/11/2025/0014	2025-11-12 00:00:00	2025-11-12 00:00:00	COMPLETED	440000	0	440000	0	440000	\N	cmhu2f766006hk1fnkwem8k4k	0	AMOUNT	0	PAID	\N	cmhvcpmgv0084k1fnwsowsr07	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-12 02:01:02.383	2025-11-12 13:40:44.865	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmhwspwjd004bk1gwo2u0vj6x	INV/11/2025/0023	2025-11-13 00:00:00	2025-11-13 00:00:00	COMPLETED	516000	0	516000	0	516000	\N	cmhvi51xz001hk1gwmkz9cst5	0	AMOUNT	0	PAID	cmgm4ago20006k1ymx544a6mu	cmhwsjd55003fk1gwkssuma1b	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-13 02:14:25.273	2025-11-18 01:11:46.162	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmhwsr5ko004lk1gw9d2z8dr5	INV/11/2025/0024	2025-11-13 00:00:00	2025-11-13 00:00:00	COMPLETED	560000	0	560000	0	560000	\N	cmhvirvmu001qk1gw95jo61fz	0	AMOUNT	0	PAID	\N	cmhwsj5u4003bk1gwovez10qd	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-13 02:15:23.64	2025-11-18 01:11:54.793	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmhwslkl70045k1gwprd9dkox	INV/11/2025/0022	2025-11-13 00:00:00	2025-11-13 00:00:00	COMPLETED	205000	0	205000	0	205000	\N	cmhvhq0ui000nk1gwzyyjdetc	0	AMOUNT	0	PAID	cmgm4ago20006k1ymx544a6mu	cmhwsjjdr003jk1gwy93dqjm5	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-13 02:11:03.163	2025-11-15 13:39:37.751	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmhrnrq1w000fk1fnfu0dm1g4	INV/11/2025/0002	2025-11-09 00:00:00	2025-11-16 00:00:00	PAID	1025000	0	1025000	0	1025000	\N	cust_1762672626675	0	AMOUNT	0	PAID	owner123	cmhrnlt7k0007k1fnvhrqo3zv	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-09 11:57:01.219	2025-11-25 02:34:28.905	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmhsf8ats001qk1fnfwj4olh0	INV/11/2025/0005	2025-11-10 00:00:00	2025-11-16 00:00:00	COMPLETED	4697000	0	4697000	0	4697000	\N	cust_1762673013241	0	AMOUNT	0	PAID	\N	cmhrnl4rk0001k1fn75lk30r5	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-10 00:45:44.272	2025-11-18 01:09:51.35	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmhwt1szs005jk1gw1xt4m1s4	INV/11/2025/0027	2025-11-13 00:00:00	\N	COMPLETED	440000	0	440000	0	440000	\N	cust_1762989975381	0	AMOUNT	0	PAID	\N	cmhwsdtg9002qk1gwq8brei5g	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-13 02:23:40.553	2025-11-18 01:12:22.329	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi2fzbzu00i9k1gwi02k6qn5	INV/11/2025/0048	2025-11-17 00:00:00	2025-11-20 00:00:00	COMPLETED	3460000	0	3460000	0	3460000	\N	cust_1762938011992	0	AMOUNT	0	PAID	\N	cmhwsg5g3002wk1gwqnjyhlze	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-17 01:04:27.258	2025-11-27 14:42:00.331	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmhy7nuoa009hk1gwzkeg810a	INV/11/2025/0033	2025-11-14 00:00:00	\N	COMPLETED	2405000	0	2405000	0	2405000	\N	cust_1763012109530	0	AMOUNT	0	PAID	\N	cmhy7jvmc008fk1gwt0l62nqv	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-14 02:00:29.962	2025-11-18 01:12:17.191	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmhwskfbh003rk1gw2yd6wqeq	INV/11/2025/0021	2025-11-13 00:00:00	2025-11-13 00:00:00	COMPLETED	1296000	0	1296000	0	1296000	\N	cmhvhfqoq000ak1gwma9ononx	0	AMOUNT	0	PAID	cmgm4ago20006k1ymx544a6mu	cmhwsjpb4003mk1gwp3er8enh	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-13 02:10:09.676	2025-11-15 01:53:26.969	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmhy7naev0091k1gw4gfc3lje	INV/11/2025/0031	2025-11-14 00:00:00	2025-11-20 00:00:00	COMPLETED	3545000	0	3545000	0	3545000	\N	cust_1763049720888	0	AMOUNT	0	PAID	\N	cmhy7l2bd008mk1gwzkmuutbq	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-14 02:00:03.704	2025-11-27 09:49:50.97	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmhy7nizd009bk1gwgw7hhcoi	INV/11/2025/0032	2025-11-14 00:00:00	\N	COMPLETED	205000	0	205000	0	205000	\N	cmgu7pbqz001qk1ym8dmixp2s	0	AMOUNT	0	PAID	\N	cmhy7k6ul008jk1gw56b7asnt	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-14 02:00:14.809	2025-11-18 01:12:10.442	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi2fue1300hpk1gw4xasz560	INV/11/2025/0046	2025-11-17 00:00:00	2025-11-11 00:00:00	CANCELLED	170000	0	170000	-170000	340000	\N	cmhsj4jpn002mk1fnymp3ht0n	0	AMOUNT	0	UNPAID	\N	cmhtwz25h005gk1fnl1759uo2	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-17 01:00:36.615	2025-11-29 04:25:44.192	cmgm4ago20006k1ymx544a6mu	salah cetak inv	2025-11-29 04:25:44.191	owner123	t	11
cmhwt5nvr005vk1gw80v0gi19	INV/11/2025/0029	2025-11-13 00:00:00	\N	COMPLETED	23560000	0	23560000	0	23560000	\N	cmhvr28ol0026k1gwesxujj4b	0	AMOUNT	0	PAID	cmgm4ago20006k1ymx544a6mu	cmhwsig160033k1gw2v8856gx	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-13 02:26:40.551	2025-11-18 04:08:55.779	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmhzmycbx00e1k1gwm59pgpok	INV/11/2025/0040	2025-11-15 00:00:00	\N	COMPLETED	850000	0	850000	0	850000	\N	cust_1763109695712	0	AMOUNT	0	PAID	\N	cmhzmqgye00cfk1gwfaze4es8	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-15 01:56:19.821	2025-11-18 01:11:15.565	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmhzmwp3m00d7k1gw1t1gjbbk	INV/11/2025/0035	2025-11-15 00:00:00	\N	COMPLETED	205000	0	205000	0	205000	\N	cmhu12e6n006ck1fnkk9njl21	0	AMOUNT	0	PAID	\N	cmhyj10q600b4k1gwn9cv1u3t	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-15 01:55:03.058	2025-11-18 01:11:36.928	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi2fyprd00hzk1gw2xuty0hw	INV/11/2025/0047	2025-11-17 00:00:00	2025-11-20 00:00:00	COMPLETED	5510000	0	5510000	0	5510000	\N	cust_1762937850281	0	AMOUNT	0	PAID	\N	cmhwsgh92002zk1gwnf3dg9gt	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-17 01:03:58.441	2025-11-29 08:13:45.649	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmhzmyykf00ehk1gwct7x591v	INV/11/2025/0042	2025-11-15 00:00:00	2025-11-15 00:00:00	COMPLETED	2206000	0	2206000	0	2206000	\N	cmhyf12j700abk1gwhuck5fzk	0	AMOUNT	0	PAID	\N	cmhzmr90r00cmk1gw6fimyoae	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-15 01:56:48.639	2025-11-18 01:11:20.998	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmhwsy35o0057k1gwzt8qrbmy	INV/11/2025/0025	2025-11-13 00:00:00	2025-11-13 00:00:00	COMPLETED	346000	0	346000	0	346000	\N	cmhvkz334001xk1gw188smdl8	0	AMOUNT	0	PAID	\N	cmhwsitt80038k1gwht3u21be	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-13 02:20:47.1	2025-11-15 13:40:12.539	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmhzmxsfj00dpk1gwij6eqgt5	INV/11/2025/0038	2025-11-15 00:00:00	\N	COMPLETED	205000	0	205000	0	205000	\N	cmhydun8c00a5k1gwtns9h2zl	0	AMOUNT	0	PAID	\N	cmhyjsybl00bkk1gwg52jvoae	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-15 01:55:54.032	2025-11-18 01:11:05.203	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmhzmwani00d1k1gw0sjx787z	INV/11/2025/0034	2025-11-15 00:00:00	\N	COMPLETED	350000	0	350000	0	350000	\N	cmhyaao9b009qk1gw0d1hilp6	0	AMOUNT	0	PAID	\N	cmhyj04fu00b1k1gw8cvgpwpt	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-15 01:54:44.334	2025-11-18 01:10:44.852	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmhzmzjdx00f1k1gw3kuec1cv	INV/11/2025/0044	2025-11-15 00:00:00	\N	COMPLETED	170000	0	170000	0	170000	\N	cust_1762832094531	0	AMOUNT	0	PAID	\N	cmhzmrpsm00cuk1gwh4bbihen	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-15 01:57:15.621	2025-11-18 01:10:25.539	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi2ft67f00hfk1gw8uw0xdfk	INV/11/2025/0045	2025-11-17 00:00:00	2025-11-22 00:00:00	CANCELLED	11580000	0	11580000	0	11580000	\N	cust_1763101694839	0	AMOUNT	0	UNPAID	\N	cmhzmrxti00cxk1gwrhi26pfy	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-17 00:59:39.817	2025-11-17 01:02:06.632	cmgm4ago20006k1ymx544a6mu	Batal kirim	2025-11-17 01:02:06.631	cmgm4ago20006k1ymx544a6mu	t	11
cmhwt15uz005dk1gwyliso9mc	INV/11/2025/0026	2025-11-13 00:00:00	\N	COMPLETED	507000	0	507000	0	507000	\N	cust_1762989875348	0	AMOUNT	0	PAID	\N	cmhwse623002tk1gwi3h0wdzt	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-13 02:23:10.571	2025-11-18 01:12:03.216	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmhzmz66u00evk1gw5wrotryk	INV/11/2025/0043	2025-11-15 00:00:00	2025-11-15 00:00:00	COMPLETED	220000	0	220000	0	220000	\N	cust_1763092447751	0	AMOUNT	0	PAID	\N	cmhzmrhjx00crk1gw0vxssa0w	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-15 01:56:58.519	2025-11-18 01:10:51.696	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmhzmx2vb00ddk1gwmxprnjj0	INV/11/2025/0036	2025-11-15 00:00:00	\N	COMPLETED	348000	0	348000	0	348000	\N	cust_1763099605957	0	AMOUNT	0	PAID	\N	cmhyj19rk00b7k1gwv7vmu87b	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-15 01:55:20.903	2025-11-18 01:10:58.238	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmhzmylwy00e7k1gwlhn36ym3	INV/11/2025/0041	2025-11-15 00:00:00	\N	COMPLETED	375000	0	375000	0	375000	\N	cust_1763109530730	0	AMOUNT	0	PAID	\N	cmhzmqt2000cik1gweabdpk3w	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-15 01:56:32.243	2025-11-18 01:11:28.793	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmhzmy1rw00dvk1gw6wp9pvnm	INV/11/2025/0039	2025-11-15 00:00:00	\N	COMPLETED	3460000	0	3460000	0	3460000	\N	cust_1763109833288	0	AMOUNT	0	PAID	\N	cmhzmq7qo00cck1gw23m8il9p	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-15 01:56:06.14	2025-11-18 01:10:09.341	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi2g8jvh00j3k1gw3mem5fjv	INV/11/2025/0050	2025-11-17 00:00:00	\N	COMPLETED	8600000	0	8600000	0	8600000	\N	cmhvr28ol0026k1gwesxujj4b	0	AMOUNT	0	PAID	\N	cmi2g2e0l00irk1gwru4l0x2c	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-17 01:11:37.373	2025-11-18 00:59:49.984	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi2ihg4a00ktk1gwhrdco0np	INV/11/2025/0055	2025-11-17 00:00:00	\N	COMPLETED	13600000	0	13600000	0	13600000	\N	cust_1763182645805	0	AMOUNT	0	PAID	\N	cmi2ih7pt00kpk1gwwep8wbgh	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-17 02:14:31.642	2025-11-18 01:00:10.757	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi2iizw100ldk1gw6qf5j469	INV/11/2025/0057	2025-11-17 00:00:00	\N	COMPLETED	1531000	0	1531000	0	1531000	\N	cust_1763344681096	0	AMOUNT	0	PAID	\N	cmi2id24t00kbk1gwr76amj4z	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-17 02:15:43.921	2025-11-18 00:58:15.665	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmhy7mspv008vk1gw7vs40ojl	INV/11/2025/0030	2025-11-14 00:00:00	\N	COMPLETED	205000	0	205000	0	205000	\N	cust_1763021860610	0	AMOUNT	0	PAID	\N	cmhy7l8pr008qk1gwvg5qmnaj	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-14 01:59:40.771	2025-11-18 01:00:24.513	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi3wlheg00vxk1gwc006rc39	INV/11/2025/0070	2025-11-18 00:00:00	2025-11-24 00:00:00	DELIVERED	943000	0	943000	0	943000	\N	cust_1763367090674	0	AMOUNT	0	UNPAID	\N	cmi3vzxb500qqk1gwz7nxbwfi	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-18 01:37:20.729	2025-11-18 03:15:59.656	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi2gbmqv00jfk1gw79apjnig	INV/11/2025/0051	2025-11-17 00:00:00	\N	COMPLETED	1859000	0	1859000	0	1859000	\N	cust_1763182676715	0	AMOUNT	0	PAID	\N	cmi2g2a8h00iok1gwikxq1gbz	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-17 01:14:01.063	2025-11-18 00:58:44.745	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi2gedmb00jxk1gwm1fhyota	INV/11/2025/0054	2025-11-17 00:00:00	\N	COMPLETED	170000	0	170000	0	170000	\N	cust_1763192959484	0	AMOUNT	0	PAID	\N	cmi2g1zea00ifk1gwn8ztrt3w	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-17 01:16:09.204	2025-11-18 00:59:03.559	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi2iicfk00l3k1gwfrwpoqv4	INV/11/2025/0056	2025-11-17 00:00:00	\N	COMPLETED	1299000	0	1299000	0	1299000	\N	cust_1763344426578	0	AMOUNT	0	PAID	\N	cmi2id7ae00kfk1gwxw0tbvw9	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-17 02:15:13.52	2025-11-18 00:59:21.615	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi2g773l00ixk1gw77fl31jh	INV/11/2025/0049	2025-11-17 00:00:00	\N	COMPLETED	438000	0	438000	0	438000	\N	cust_1763179433192	0	AMOUNT	0	PAID	\N	cmi2g2hdx00iuk1gwy0vyk3c8	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-17 01:10:34.161	2025-11-18 00:59:35.318	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi2u6ypa00pnk1gwjlzsyr4r	INV/11/2025/0058	2025-11-17 00:00:00	2025-11-24 00:00:00	COMPLETED	11580000	0	11580000	0	11580000	\N	cust_1763101694839	0	AMOUNT	0	PAID	\N	cmi2u6p0y00pjk1gw5gjozwsf	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-17 07:42:17.902	2025-11-27 09:56:09.434	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi3wknpl00tvk1gwy7s3v4nu	INV/11/2025/0063	2025-11-18 00:00:00	\N	COMPLETED	696000	0	696000	0	696000	\N	cust_1763351911048	0	AMOUNT	0	PAID	\N	cmi3wgg5b00sgk1gw3bcw0mma	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-18 01:36:42.249	2025-11-18 14:23:25.251	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi3wl5r400uvk1gwsu4q2i4a	INV/11/2025/0067	2025-11-18 00:00:00	\N	COMPLETED	2627000	0	2627000	0	2627000	\N	cust_1762689962733	0	AMOUNT	0	PAID	\N	cmi3w1ucz00r5k1gwqnzk8t9u	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-18 01:37:05.633	2025-11-18 14:21:49.51	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi3wksr100u1k1gwcsebjdow	INV/11/2025/0064	2025-11-18 00:00:00	\N	COMPLETED	553000	0	553000	0	553000	\N	cmi2m966s00nck1gwn2skrdap	0	AMOUNT	0	PAID	\N	cmi3wg14o00sck1gw5rhyafcb	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-18 01:36:48.782	2025-11-18 14:22:58.401	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi3wk6t100t9k1gwhq4h1cj1	INV/11/2025/0060	2025-11-18 00:00:00	\N	COMPLETED	1168000	0	1168000	0	1168000	\N	cmi2lpdww00mpk1gwrb2hud6j	0	AMOUNT	0	PAID	\N	cmi3whxb500srk1gw93omeuup	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-18 01:36:20.341	2025-11-18 14:20:59.512	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi2gc1iq00jlk1gwn2kbgkxw	INV/11/2025/0052	2025-11-17 00:00:00	2025-11-17 00:00:00	COMPLETED	3817000	0	3817000	0	3817000	\N	cust_1763183092518	0	AMOUNT	0	PAID	\N	cmi2g279g00ilk1gw3fzmyaig	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-17 01:14:20.211	2025-11-27 09:49:42.29	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi3wjyaz00szk1gw4tkz91q2	INV/11/2025/0059	2025-11-18 00:00:00	\N	COMPLETED	1458000	0	1458000	0	1458000	\N	cmi2lda4z00mdk1gw035lmsz5	0	AMOUNT	0	PAID	\N	cmi3wiain00svk1gwft2037lx	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-18 01:36:09.323	2025-11-18 14:19:15.388	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi3wle0400vfk1gwyudx90ib	INV/11/2025/0069	2025-11-18 00:00:00	2025-11-24 00:00:00	DELIVERED	943000	0	943000	0	943000	\N	cust_1763366756508	0	AMOUNT	0	UNPAID	\N	cmi3w0hff00qwk1gw1l7jl06j	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-18 01:37:16.324	2025-11-18 07:27:32.475	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi3wki7g00tpk1gwli7nvxig	INV/11/2025/0062	2025-11-18 00:00:00	\N	COMPLETED	340000	0	340000	0	340000	\N	cmi2m442700n5k1gwthlz1tdl	0	AMOUNT	0	PAID	\N	cmi3wgpp900sjk1gwefzeop1t	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-18 01:36:35.117	2025-11-18 14:18:15.705	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi3wkwil00ubk1gwdfriv8pz	INV/11/2025/0065	2025-11-18 00:00:00	\N	COMPLETED	5070000	0	5070000	0	5070000	\N	cmi2nqmg100nnk1gwbse8ty8c	0	AMOUNT	0	PAID	\N	cmi3wfchw00s7k1gwgslj9auw	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-18 01:36:53.661	2025-11-18 14:20:18.34	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi3wllwn00wfk1gwqv6rbvz7	INV/11/2025/0071	2025-11-18 00:00:00	\N	COMPLETED	3450000	0	3450000	0	3450000	\N	cust_1763182645805	0	AMOUNT	0	PAID	\N	cmi3vzmk500qnk1gw2x2v3pp8	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-18 01:37:26.567	2025-11-18 14:17:58.608	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi3wl95t00v9k1gwbez7lz8r	INV/11/2025/0068	2025-11-18 00:00:00	\N	COMPLETED	1384000	0	1384000	0	1384000	\N	cust_1763366192079	0	AMOUNT	0	PAID	\N	cmi3w14l000r2k1gw5k634m9a	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-18 01:37:10.049	2025-11-18 14:18:40.018	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi3wkc8000tjk1gwn0uslp5r	INV/11/2025/0061	2025-11-18 00:00:00	\N	COMPLETED	205000	0	205000	0	205000	\N	cmi2ly6gd00mwk1gwgmgio0q5	0	AMOUNT	0	PAID	\N	cmi3wh9cq00smk1gwdjnyp7pp	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-18 01:36:27.36	2025-11-18 14:22:38.87	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi3wl02o00uhk1gwmkoj3f4k	INV/11/2025/0066	2025-11-18 00:00:00	\N	COMPLETED	1345000	0	1345000	0	1345000	\N	cust_1763362071389	0	AMOUNT	0	PAID	\N	cmi3wf4yn00s2k1gw7torf6j0	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-18 01:36:58.273	2025-11-18 14:16:45.169	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi2gdlgx00jrk1gwku1eqxdu	INV/11/2025/0053	2025-11-17 00:00:00	\N	COMPLETED	205000	0	205000	0	205000	\N	cust_1763021860610	0	AMOUNT	0	PAID	\N	cmi2g23hw00iik1gwjb3hp9v2	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-17 01:15:32.721	2025-11-18 01:49:34.882	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi5cjzt7009zk1jvuru6onwr	INV/11/2025/0081	2025-11-19 00:00:00	\N	COMPLETED	1859000	0	1859000	0	1859000	\N	cust_1763441735813	0	AMOUNT	0	PAID	\N	cmi5cac3b0076k1jvkpslri72	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-19 01:51:51.308	2025-11-19 14:59:09.218	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi5cqrla00clk1jvc9tv977z	INV/11/2025/0086	2025-11-19 00:00:00	\N	COMPLETED	9140000	0	9140000	0	9140000	\N	cust_1763441953009	0	AMOUNT	0	PAID	\N	cmi5c3euv006fk1jvek6zdjzd	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-19 01:57:07.246	2025-11-19 14:57:26.242	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi5ci8th0095k1jv9i0dh39x	INV/11/2025/0076	2025-11-19 00:00:00	\N	COMPLETED	205000	0	205000	0	205000	\N	cmi414x6b000rk1jvty17rx9g	0	AMOUNT	0	PAID	\N	cmi5cf1y6007pk1jv6leke697	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-19 01:50:29.67	2025-11-19 14:59:21.236	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi5citac009bk1jvudykwjxo	INV/11/2025/0077	2025-11-19 00:00:00	\N	COMPLETED	220000	0	220000	0	220000	\N	cust_1763437649404	0	AMOUNT	0	PAID	\N	cmi5cch0s007mk1jvqk4wa8lh	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-19 01:50:56.196	2025-11-19 14:59:49.079	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi5cmvxn00b5k1jvbr1za6o0	INV/11/2025/0084	2025-11-19 00:00:00	\N	COMPLETED	340000	0	340000	0	340000	\N	cmi4ai38p005gk1jv2q5ytnir	0	AMOUNT	0	PAID	\N	cmi5c2910005sk1jvcr49g7w8	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-19 01:54:06.252	2025-11-19 14:58:45.118	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi5cltwl00apk1jvrdp9zunt	INV/11/2025/0082	2025-11-19 00:00:00	\N	COMPLETED	3270000	0	3270000	0	3270000	\N	cust_1763442103013	0	AMOUNT	0	PAID	\N	cmi5c6p3n006zk1jvwx6x09dn	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-19 01:53:16.965	2025-11-19 15:00:26.474	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi5cizcn009hk1jvl2p4rt9n	INV/11/2025/0078	2025-11-19 00:00:00	\N	COMPLETED	205000	0	205000	0	205000	\N	cust_1763437927018	0	AMOUNT	0	PAID	\N	cmi5cc93m007jk1jvosifdo3o	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-19 01:51:04.055	2025-11-19 14:59:56.005	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi6ro7p300n4k1jvesuqurbf	INV/11/2025/0094	2025-11-20 00:00:00	2025-11-26 00:00:00	COMPLETED	346000	0	346000	0	346000	\N	cust_1762672626675	0	AMOUNT	0	PAID	\N	cmi6retb800kak1jvnd5j4ur4	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-20 01:42:48.567	2025-11-27 09:56:02.071	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi5cj5qa009nk1jvj1k5z92v	INV/11/2025/0079	2025-11-19 00:00:00	\N	COMPLETED	205000	0	205000	0	205000	\N	cust_1763441569977	0	AMOUNT	0	PAID	\N	cmi5cbt8z007gk1jvkhay5w5q	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-19 01:51:12.323	2025-11-19 14:58:54.393	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi5chl0f0089k1jviagoikdt	INV/11/2025/0072	2025-11-19 00:00:00	\N	COMPLETED	348000	0	348000	0	348000	\N	cmi3zyphv0006k1jvu8flu15k	0	AMOUNT	0	PAID	\N	cmi5ch1560086k1jvf7yre2ls	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-19 01:49:58.814	2025-11-19 14:59:32.938	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi5chxts008pk1jvvjt1r5l9	INV/11/2025/0074	2025-11-19 00:00:00	\N	COMPLETED	410000	0	410000	0	410000	\N	cmi40il90000fk1jv6bq1ox9o	0	AMOUNT	0	PAID	\N	cmi5cgpmx007zk1jvp6c63jw9	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-19 01:50:15.425	2025-11-19 15:00:01.738	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi6rp86z00nak1jvlk2gk0tw	INV/11/2025/0095	2025-11-20 00:00:00	\N	CANCELLED	205000	0	205000	0	205000	\N	cust_1763109530730	0	AMOUNT	0	UNPAID	\N	cmi6rewis00kdk1jv3ikdqxns	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-20 01:43:35.867	2025-11-21 01:55:51.397	cmgm4ago20006k1ymx544a6mu	Tokonya tersebut tutup	2025-11-21 01:55:51.395	owner123	t	11
cmi5ct4fl00dnk1jvynevbf1m	INV/11/2025/0087	2025-11-19 00:00:00	2025-11-25 00:00:00	COMPLETED	6779000	0	6779000	0	6779000	\N	cust_1763442529223	0	AMOUNT	0	PAID	\N	cmi5c3qyt006lk1jvxfwk56pp	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-19 01:58:57.202	2025-11-27 09:43:28.188	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi6rihmr00lkk1jvyp7ou4td	INV/11/2025/0089	2025-11-20 00:00:00	\N	COMPLETED	205000	0	205000	0	205000	\N	cmi5hpmsh00gvk1jvlzsh5w9h	0	AMOUNT	0	PAID	\N	cmi6rfswn00l5k1jvd40bs3ep	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-20 01:38:21.507	2025-11-21 09:45:09.142	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi6riwca00lqk1jvwapta0t7	INV/11/2025/0090	2025-11-20 00:00:00	\N	COMPLETED	1373000	0	1373000	0	1373000	\N	cmi5he7d700gkk1jv5f1o11w4	0	AMOUNT	0	PAID	\N	cmi6rfqez00l1k1jv9rxdxfl6	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-20 01:38:40.57	2025-11-25 02:36:23.679	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi5ci3ck008vk1jvwfq9wy06	INV/11/2025/0075	2025-11-19 00:00:00	\N	COMPLETED	568000	0	568000	0	568000	\N	cmi40rprs000kk1jvbszv78qx	0	AMOUNT	0	PAID	\N	cmi5cgino007vk1jvt134j8ho	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-19 01:50:22.58	2025-11-19 15:00:16.059	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi5chsri008fk1jv9t6i6dq3	INV/11/2025/0073	2025-11-19 00:00:00	\N	COMPLETED	1704000	0	1704000	0	1704000	\N	cust_1763436097732	0	AMOUNT	0	PAID	\N	cmi5cgvoc0082k1jvi09dudh6	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-19 01:50:08.862	2025-11-19 14:59:41.569	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi5cm0y300avk1jv5d6gvnmc	INV/11/2025/0083	2025-11-19 00:00:00	2025-11-25 00:00:00	COMPLETED	4770000	0	4770000	0	4770000	\N	cust_1762673013241	0	AMOUNT	0	PAID	\N	cmi5c6f9q006vk1jvtn07194p	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-19 01:53:26.091	2025-11-28 00:08:31.652	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi6rggen00lek1jvbggbaodt	INV/11/2025/0088	2025-11-20 00:00:00	2025-11-26 00:00:00	COMPLETED	2050000	0	2050000	0	2050000	\N	cmi5h13s800fjk1jv4p57s3cx	0	AMOUNT	0	PAID	\N	cmi6rfymj00lbk1jvaqse5n5r	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-20 01:36:46.607	2025-11-27 09:56:16.536	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi6rk1of00m0k1jvv8t2x1w7	INV/11/2025/0091	2025-11-20 00:00:00	2025-11-19 00:00:00	CANCELLED	3075000	0	3075000	0	3075000	\N	cmi5ic7l400hfk1jvotfwegmd	0	AMOUNT	0	UNPAID	\N	cmi6rfn4d00kyk1jvm9put1xn	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-20 01:39:34.143	2025-11-21 01:49:43.543	cmgm4ago20006k1ymx544a6mu	salah paham dikira refill	2025-11-21 01:49:43.542	owner123	t	11
cmi5cjcmq009tk1jvafuieyhy	INV/11/2025/0080	2025-11-19 00:00:00	\N	CANCELLED	412000	0	412000	0	412000	\N	cust_1763441657194	0	AMOUNT	0	UNPAID	\N	cmi5cbd3g007dk1jvy45qzv5e	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-19 01:51:21.267	2025-11-21 01:57:11.057	cmgm4ago20006k1ymx544a6mu	Toko Tutup	2025-11-21 01:57:11.056	owner123	t	11
cmi6rm7ps00m6k1jv0u3u4qo4	INV/11/2025/0092	2025-11-20 00:00:00	2025-11-26 00:00:00	DELIVERED	943000	0	943000	0	943000	\N	cust_1763534385913	0	AMOUNT	0	UNPAID	\N	cmi6relgl00k0k1jvc0s3dani	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-20 01:41:15.28	2025-11-20 03:26:54.269	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi866ln000tlk1jve3uh3uic	INV/11/2025/0105	2025-11-21 00:00:00	\N	COMPLETED	340000	0	340000	0	340000	\N	cmi6ubu7v00ovk1jv06kydk10	0	AMOUNT	0	PAID	\N	cmi8658ks00t4k1jvjc2w9yy0	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-21 01:16:47.245	2025-11-21 09:43:38.536	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi868rkp00trk1jvpnr3fwkt	INV/11/2025/0106	2025-11-21 00:00:00	\N	COMPLETED	1098000	0	1098000	0	1098000	\N	cmi6vnxmt00pdk1jv5y2zyj0m	0	AMOUNT	0	PAID	\N	cmi86522w00szk1jvdd3htnt5	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-21 01:18:28.25	2025-11-21 09:44:07.852	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi86rkp500vnk1jvrjhs03bk	INV/11/2025/0110	2025-11-21 00:00:00	\N	DELIVERED	943000	0	943000	0	943000	\N	cust_1763618986348	0	AMOUNT	0	UNPAID	\N	cmi86qqan00vhk1jvdh9xlgye	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-21 01:33:05.801	2025-11-21 04:30:31.773	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi9l6gwo001bk1py7uajebq2	INV/11/2025/0116	2025-11-22 00:00:00	2025-11-14 00:00:00	CANCELLED	12180000	0	12180000	0	12180000	\N	cmhwu311q0068k1gwrlt9hw8k	0	AMOUNT	0	UNPAID	\N	cmi9l65ql0018k1pynt1d4rn8	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-22 01:04:21.528	2025-11-22 01:04:39.742	cmgm4ago20006k1ymx544a6mu	Tidak jadi	2025-11-22 01:04:39.741	cmgm4ago20006k1ymx544a6mu	t	11
cmi9l773u001jk1pyni2tzrtf	INV/11/2025/0117	2025-11-22 00:00:00	2025-11-28 00:00:00	COMPLETED	9870000	0	9870000	0	9870000	\N	cust_1762860381887	0	AMOUNT	0	PAID	\N	cmi9l3l2l000vk1pyawfme4qi	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-22 01:04:55.482	2025-12-04 02:29:07.859	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi86qc1k00v7k1jvt6ytz3c4	INV/11/2025/0109	2025-11-21 00:00:00	2025-11-28 00:00:00	COMPLETED	4562000	0	4562000	0	4562000	\N	cmh1nhjy70002k179evyb80ix	0	AMOUNT	0	PAID	\N	cmi86jm2800unk1jvwthfw65o	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-21 01:32:07.928	2025-11-28 08:06:55.944	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi8g5c4i018dk1jv11wr22b6	INV/11/2025/0114	2025-11-21 00:00:00	\N	COMPLETED	170000	0	170000	0	170000	\N	cmi8bz95a016qk1jvtwm9o9f4	0	AMOUNT	0	PAID	\N	cmi8g41sw017yk1jv2brqrjx2	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-21 05:55:44.418	2025-11-25 02:35:55.515	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi8g55em0187k1jvficbnp9a	INV/11/2025/0113	2025-11-21 00:00:00	\N	COMPLETED	615000	0	615000	0	615000	\N	cmi8fbskw017jk1jvbc31ui5y	0	AMOUNT	0	PAID	\N	cmi8g3o8r017sk1jvwg2r805g	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-21 05:55:35.71	2025-11-25 02:35:46.702	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi6rsxka00o4k1jvotasd9gn	INV/11/2025/0100	2025-11-20 00:00:00	\N	CANCELLED	410000	0	410000	0	410000	\N	cust_1763527614684	0	AMOUNT	0	UNPAID	\N	cmi6rfevo00ksk1jvsavwg9vr	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-20 01:46:28.715	2025-11-21 01:55:13.045	cmgm4ago20006k1ymx544a6mu	kenak cetak 2	2025-11-21 01:55:13.045	owner123	t	11
cmi6rufhs00oak1jv5kry8h1r	INV/11/2025/0101	2025-11-20 00:00:00	\N	CANCELLED	410000	0	410000	0	410000	\N	cust_1763527567103	0	AMOUNT	0	UNPAID	\N	cmi6rfire00kvk1jv7co9o3e8	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-20 01:47:38.608	2025-11-21 01:56:12.51	cmgm4ago20006k1ymx544a6mu	alasannya ialah Manten	2025-11-21 01:56:12.51	owner123	t	11
cmi87e2dq00w7k1jvshbwo0j2	INV/11/2025/0111	2025-11-21 00:00:00	\N	CANCELLED	2040000	0	2040000	0	2040000	\N	cmhydvsac00a8k1gwimjuq7we	0	AMOUNT	0	UNPAID	owner123	cmhyj6g7t00bak1gw2nvjtzk4	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-21 01:50:35.151	2025-11-21 01:54:41.541	owner123	karena tidak refill	2025-11-21 01:54:41.54	owner123	t	11
cmi6rpk4800ngk1jvv5jfag4w	INV/11/2025/0096	2025-11-20 00:00:00	\N	CANCELLED	347000	0	347000	0	347000	\N	cust_1763529037947	0	AMOUNT	0	UNPAID	\N	cmi6reze700kgk1jvchl0fj8c	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-20 01:43:51.32	2025-11-21 01:56:36.007	cmgm4ago20006k1ymx544a6mu	Karena toko Tutup	2025-11-21 01:56:36.006	owner123	t	11
cmi6rvldy00ogk1jvomf90efp	INV/11/2025/0102	2025-11-20 00:00:00	\N	CANCELLED	4797500	0	4797500	0	4797500	\N	cust_1763441953009	0	AMOUNT	0	UNPAID	\N	cmi5c9yr60072k1jv78vc1bn0	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-20 01:48:32.902	2025-11-21 01:57:32.274	cmgm4ago20006k1ymx544a6mu	kenak input 2 kali	2025-11-21 01:57:32.273	owner123	t	11
cmi6rs6h000nyk1jvsln4h8rt	INV/11/2025/0099	2025-11-20 00:00:00	\N	COMPLETED	348000	0	348000	0	348000	\N	cust_1763527671422	0	AMOUNT	0	PAID	\N	cmi6rfc4w00kpk1jvtchpl2j5	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-20 01:45:53.604	2025-11-21 09:44:58.983	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi6rnb5000muk1jvg2aq9uc0	INV/11/2025/0093	2025-11-20 00:00:00	\N	COMPLETED	1168000	0	1168000	0	1168000	\N	cust_1762860491015	0	AMOUNT	0	PAID	\N	cmi6repp900k6k1jvb9r8aj4v	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-20 01:42:06.373	2025-11-21 09:44:19.52	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi86649l00tbk1jv29wa7kcb	INV/11/2025/0104	2025-11-21 00:00:00	\N	COMPLETED	375000	0	375000	0	375000	\N	cust_1763607542504	0	AMOUNT	0	PAID	\N	cmi865tvh00t7k1jvoj52b974	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-21 01:16:24.728	2025-11-21 09:43:52.492	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi9lai8i0025k1pyeruyqe7z	INV/11/2025/0118	2025-11-22 00:00:00	\N	COMPLETED	1095000	0	1095000	0	1095000	\N	cust_1763769911585	0	AMOUNT	0	PAID	\N	cmi9l3fs3000sk1pya15e6dip	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-22 01:07:29.874	2025-11-25 02:34:39.843	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi86945500u5k1jv48vtx6bt	INV/11/2025/0107	2025-11-21 00:00:00	\N	COMPLETED	170000	0	170000	0	170000	\N	cmi6wmqf200pvk1jvnykdvkfn	0	AMOUNT	0	PAID	\N	cmi864xck00swk1jvrg0pake3	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-21 01:18:44.537	2025-11-21 09:43:23.537	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi86hjev00uhk1jveq9iv66v	INV/11/2025/0108	2025-11-21 00:00:00	\N	COMPLETED	170000	0	170000	0	170000	\N	cmi71hfj800quk1jv7bv1fhyz	0	AMOUNT	0	PAID	\N	cmi864my300stk1jvssr4ht5g	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-21 01:25:17.575	2025-11-21 09:42:25.604	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi6rqtrg00nmk1jv6s3v8yqm	INV/11/2025/0097	2025-11-20 00:00:00	\N	COMPLETED	205000	0	205000	0	205000	\N	cust_1763528952261	0	AMOUNT	0	PAID	\N	cmi6rf3o700kjk1jvgdewgptb	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-20 01:44:50.477	2025-11-21 09:44:32.458	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi8g5k3e018jk1jv4jisozsb	INV/11/2025/0115	2025-11-21 00:00:00	\N	COMPLETED	696000	0	696000	0	696000	\N	cust_1763698701239	0	AMOUNT	0	PAID	\N	cmi8g3vx1017vk1jvt57xrm1x	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-21 05:55:54.747	2025-11-25 02:35:42.85	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi6rraqy00nsk1jvrgydte7b	INV/11/2025/0098	2025-11-20 00:00:00	\N	COMPLETED	205000	0	205000	0	205000	\N	cmi5j8xxg00i1k1jvc44inanm	0	AMOUNT	0	PAID	\N	cmi6rf7wt00kmk1jvgtio2m5b	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-20 01:45:12.49	2025-11-25 02:36:14.54	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmidwwwea00alk1pykha830x4	INV/11/2025/0131	2025-11-25 00:00:00	2025-12-01 00:00:00	COMPLETED	1680000	0	1680000	0	1680000	\N	cust_1763344681096	0	AMOUNT	0	PAID	\N	cmidwry9v008zk1pyurbyt1vk	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-25 01:43:55.138	2025-11-29 08:30:21.78	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmifbmzqo00ggk1py62v91vwb	INV/11/2025/0141	2025-11-26 00:00:00	2025-12-02 00:00:00	COMPLETED	2417000	0	2417000	0	2417000	\N	cust_1763183092518	0	AMOUNT	0	PAID	\N	cmifbgcvo00eek1py9helegse	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-26 01:23:53.329	2025-12-02 11:37:45.683	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi9ov8s3002sk1pyqv1qu38h	INV/11/2025/0119	2025-11-22 00:00:00	\N	COMPLETED	2070000	0	2070000	0	2070000	\N	cust_1763344681096	0	AMOUNT	0	PAID	\N	cmi9ouy67002pk1pygkikyslj	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-22 02:47:36.243	2025-11-28 08:24:41.467	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmidwug5q00a3k1py8tylyy8t	INV/11/2025/0128	2025-11-25 00:00:00	\N	COMPLETED	1690000	0	1690000	0	1690000	\N	cust_1763182676715	0	AMOUNT	0	PAID	\N	cmidwsoha0098k1pynkle1551	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-25 01:42:00.783	2025-11-26 02:20:31.505	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmiazk4p00054k1pyv8aaooyn	INV/11/2025/0123	2025-11-23 00:00:00	\N	COMPLETED	13460000	0	13460000	0	13460000	\N	cmhvr28ol0026k1gwesxujj4b	0	AMOUNT	0	PAID	\N	cmiazgmah0044k1pygs8iho41	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-23 00:34:39.685	2025-11-25 02:35:38.52	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmidwv9n500a9k1pyqc76on6r	INV/11/2025/0129	2025-11-25 00:00:00	2025-12-01 00:00:00	COMPLETED	5450000	0	5450000	0	5450000	\N	cust_1763049720888	0	AMOUNT	0	PAID	\N	cmidws4b30095k1pyhenbg8xb	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-25 01:42:38.993	2025-12-04 08:43:44.793	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmidww1pb00afk1pyslsil3lk	INV/11/2025/0130	2025-11-25 00:00:00	\N	COMPLETED	205000	0	205000	0	205000	\N	cust_1763965122758	0	AMOUNT	0	PAID	\N	cmidws1gb0092k1pyjzuqaeib	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-25 01:43:15.36	2025-11-26 02:20:39.161	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmidwt0hs009jk1pyky9k6yd4	INV/11/2025/0126	2025-11-25 00:00:00	\N	COMPLETED	515000	0	515000	0	515000	\N	cust_1763021860610	0	AMOUNT	0	PAID	\N	cmidwsv5v009ek1pydcpw03bq	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-25 01:40:53.823	2025-11-26 02:20:45.284	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmifbk7ra00fik1py1p5dfrem	INV/11/2025/0138	2025-11-26 00:00:00	\N	COMPLETED	1025000	0	1025000	0	1025000	\N	cmi8fbskw017jk1jvbc31ui5y	0	AMOUNT	0	PAID	\N	cmifbgpe400esk1pyuy9z0j8q	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-26 01:21:43.75	2025-11-28 08:19:53.077	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmifbl5mk00fok1pynn6nuw66	INV/11/2025/0139	2025-11-26 00:00:00	2025-11-25 00:00:00	COMPLETED	3322000	0	3322000	0	3322000	\N	cust_1762689962733	0	AMOUNT	0	PAID	\N	cmifbgmb000enk1pygnlcxrsw	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-26 01:22:27.644	2025-11-27 01:32:50.86	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmidwy45q00ark1pya816gzu8	INV/11/2025/0132	2025-11-25 00:00:00	\N	COMPLETED	330000	0	330000	0	330000	\N	cust_1763961924325	0	AMOUNT	0	PAID	\N	cmidwrud2008vk1pyqfrcpadm	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-25 01:44:51.854	2025-11-27 01:32:41.093	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmifbh2se00f2k1pyltc43ied	INV/11/2025/0136	2025-11-26 00:00:00	\N	COMPLETED	205000	0	205000	0	205000	\N	cust_1764044641988	0	AMOUNT	0	PAID	\N	cmifbguzj00ezk1pyzssoti2j	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-26 01:19:17.342	2025-11-28 00:00:50.799	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmi6rwab900oqk1jv0tvjgte0	INV/11/2025/0103	2025-11-20 00:00:00	\N	COMPLETED	17200000	0	17200000	0	17200000	\N	cmhvr28ol0026k1gwesxujj4b	0	AMOUNT	0	PAID	\N	cmi6rfvez00l8k1jvbf6utee3	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-20 01:49:05.205	2025-11-25 02:33:18.108	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmib090ks005uk1pylhm5po2n	INV/11/2025/0125	2025-11-23 00:00:00	\N	COMPLETED	205000	0	205000	0	205000	\N	cust_1763793695417	0	AMOUNT	0	PAID	\N	cmiazej21003yk1pymnrmmmlb	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-23 00:54:00.748	2025-11-25 02:35:51.588	owner123	\N	\N	\N	f	11
cmiazj04z004uk1pynbuhm7ck	INV/11/2025/0122	2025-11-23 00:00:00	\N	COMPLETED	2125000	0	2125000	0	2125000	\N	cmi9qoxmm0036k1pybz363mpq	0	AMOUNT	0	PAID	\N	cmiazh02a0048k1py1kwzh51v	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-23 00:33:47.123	2025-11-25 02:35:23.108	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmidwtzif009xk1pyntze15s2	INV/11/2025/0127	2025-11-25 00:00:00	\N	COMPLETED	850000	0	850000	0	850000	\N	cust_1762989875348	0	AMOUNT	0	PAID	\N	cmidwsrtn009bk1pybr5kcmq5	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-25 01:41:39.207	2025-11-26 02:20:51.853	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmiazkgqs005ek1pyilc95571	INV/11/2025/0124	2025-11-23 00:00:00	\N	COMPLETED	5040000	0	5040000	0	5040000	\N	cust_1763793628378	0	AMOUNT	0	PAID	\N	cmiazez0c0041k1py5udoyhn1	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-23 00:34:55.3	2025-11-25 02:35:31.307	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmifbhi4300f8k1pyrd3wdb76	INV/11/2025/0137	2025-11-26 00:00:00	\N	COMPLETED	1000000	0	1000000	0	1000000	\N	cust_1764044751457	0	AMOUNT	0	PAID	\N	cmifbgs1o00evk1py0rwlmtbi	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-26 01:19:37.203	2025-11-27 01:32:37.189	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmiaziad6004ik1pyw3e35wfp	INV/11/2025/0120	2025-11-23 00:00:00	\N	COMPLETED	340000	0	340000	0	340000	\N	cmi4ai38p005gk1jv2q5ytnir	0	AMOUNT	0	PAID	\N	cmiazhht6004fk1py11edeyyo	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-23 00:33:13.721	2025-11-25 02:35:59.56	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmidwz1pi00b1k1pymv3zoy9s	INV/11/2025/0133	2025-11-25 00:00:00	2025-12-01 00:00:00	COMPLETED	3420000	0	3420000	0	3420000	\N	cust_1762938011992	0	AMOUNT	0	PAID	\N	cmidwrp8f008rk1pyiv1bdu4p	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-25 01:45:35.335	2025-12-04 02:34:44.354	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmifbm0ul00g2k1pyal0oc9yd	INV/11/2025/0140	2025-11-26 00:00:00	\N	COMPLETED	1608000	0	1608000	0	1608000	\N	cust_1763179433192	0	AMOUNT	0	PAID	\N	cmifbgjb700eik1pyb42jy5aw	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-26 01:23:08.109	2025-11-27 01:32:30.469	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmifbn87500gqk1pyon6jmoiz	INV/11/2025/0142	2025-11-26 00:00:00	\N	COMPLETED	1039500	0	1039500	0	1039500	\N	cust_1764081503007	0	AMOUNT	0	PAID	\N	cmifbg95h00ebk1py25gcekru	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-26 01:24:04.289	2025-11-27 01:32:20.786	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmidwzapy00bbk1pyhhj3tu1v	INV/11/2025/0134	2025-11-25 00:00:00	\N	COMPLETED	688000	0	688000	0	688000	\N	cust_1762989975381	0	AMOUNT	0	PAID	\N	cmidwrkpf008nk1pynstnefcq	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-25 01:45:47.014	2025-11-26 02:20:16.657	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmiaziqis004ok1pyzu894yyj	INV/11/2025/0121	2025-11-23 00:00:00	\N	COMPLETED	680000	0	680000	0	680000	\N	cust_1763781483915	0	AMOUNT	0	PAID	\N	cmiazh8vs004ck1pyyrhwdsbo	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-23 00:33:34.66	2025-11-26 02:19:42.802	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmidx09fy00blk1pyfne6jjjb	INV/11/2025/0135	2025-11-25 00:00:00	\N	COMPLETED	1041000	0	1041000	0	1041000	\N	cust_1763968392044	0	AMOUNT	0	PAID	\N	cmidwrg0f008kk1py9mwp1ljj	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-25 01:46:32.014	2025-11-26 02:20:25.037	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmigr4cpm00k0k1py7vxssieu	INV/11/2025/0146	2025-11-27 00:00:00	\N	COMPLETED	170000	0	170000	0	170000	\N	cust_1764129384015	0	AMOUNT	0	PAID	\N	cmigr1xct00j6k1pyubsjkhsh	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-27 01:25:03.706	2025-11-28 00:00:07.503	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmigr5pjd00k6k1pyuat2t197	INV/11/2025/0147	2025-11-27 00:00:00	\N	COMPLETED	440000	0	440000	0	440000	\N	cust_1764129564216	0	AMOUNT	0	PAID	\N	cmigr1v0q00j3k1py182b24ew	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-27 01:26:06.985	2025-11-28 00:01:01.63	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmigrag7j00lck1py49k17etf	INV/11/2025/0152	2025-11-27 00:00:00	\N	COMPLETED	615000	0	615000	0	615000	\N	cust_1764151368622	0	AMOUNT	0	PAID	\N	cmigr1hq200ilk1py9mcbs6fd	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-27 01:29:48.176	2025-11-27 09:45:22.28	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmigr7igp00kik1pydbzxd4xh	INV/11/2025/0149	2025-11-27 00:00:00	\N	COMPLETED	800000	0	800000	0	800000	\N	cust_1763441569977	0	AMOUNT	0	PAID	\N	cmigr1pen00ivk1pyvhxw53g1	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-27 01:27:31.129	2025-11-28 00:00:20.435	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmigr3eyp00jok1pyppplu8jp	INV/11/2025/0144	2025-11-27 00:00:00	\N	COMPLETED	340000	0	340000	0	340000	\N	cmhsjxi9s0038k1fnhou7h10q	0	AMOUNT	0	PAID	\N	cmigr22dn00jck1pybnbbu8on	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-27 01:24:19.969	2025-11-28 00:01:11.399	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmigr400h00juk1py2xn2lge9	INV/11/2025/0145	2025-11-27 00:00:00	\N	COMPLETED	510000	0	510000	0	510000	\N	cust_1764129180028	0	AMOUNT	0	PAID	\N	cmigr207j00j9k1pyiyi95zd9	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-27 01:24:47.249	2025-11-27 23:59:52.93	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmigr9rns00l2k1pypwmwz7jl	INV/11/2025/0151	2025-11-27 00:00:00	2025-12-03 00:00:00	COMPLETED	4395000	0	4395000	0	4395000	\N	cust_1762673013241	0	AMOUNT	0	PAID	\N	cmigr1ko100iok1py7v2uwnsq	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-27 01:29:16.36	2025-12-06 02:07:28.585	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmigr29qk00jik1pysqbaeg8o	INV/11/2025/0143	2025-11-27 00:00:00	\N	COMPLETED	696000	0	696000	0	696000	\N	cust_1764129077576	0	AMOUNT	0	PAID	\N	cmigr24is00jfk1pyyhaqcu1x	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-27 01:23:26.54	2025-11-28 00:00:35.234	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmii64yb100rck1pys55xvnkq	INV/11/2025/0158	2025-11-28 00:00:00	\N	COMPLETED	330000	0	330000	0	330000	\N	cust_1763961924325	0	AMOUNT	0	PAID	\N	cmii64ql300r8k1py5fxn3xza	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-28 01:13:12.108	2025-11-28 08:11:33.817	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmii6582600rmk1pyf1tixoh2	INV/11/2025/0159	2025-11-28 00:00:00	\N	CANCELLED	850000	0	850000	0	850000	\N	cust_1764235090804	0	AMOUNT	0	UNPAID	\N	cmii64lft00r5k1py3o20zg6z	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-28 01:13:24.75	2025-11-29 04:24:48.768	cmgm4ago20006k1ymx544a6mu	cust tidak diketahui	2025-11-29 04:24:48.767	owner123	t	11
cmigyvzjc00o3k1pytkoso6ar	INV/11/2025/0155	2025-11-27 00:00:00	\N	COMPLETED	696000	0	696000	0	696000	\N	cust_1764217706183	0	AMOUNT	0	PAID	\N	cmigyvrig00o0k1pyuhs5ycz2	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-27 05:02:30.313	2025-11-28 08:12:05.054	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmigxhz4z00myk1py01p01m1f	INV/11/2025/0154	2025-11-27 00:00:00	2025-12-04 00:00:00	DELIVERED	1373000	0	1373000	0	1373000	\N	cmi5i10oe00h4k1jv3ecd7x3i	0	AMOUNT	0	UNPAID	\N	cmigxguy100mlk1pyoc2gunpz	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-27 04:23:36.995	2025-11-28 06:34:54.424	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmigyxhby00ojk1pyh2e0j2da	INV/11/2025/0157	2025-11-27 00:00:00	2025-12-04 00:00:00	COMPLETED	2896000	0	2896000	0	2896000	\N	cmgu92zye001zk1ym0kwqyhaz	0	AMOUNT	0	PAID	\N	cmigyvgnz00nsk1py2kgr7zek	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-27 05:03:40.03	2025-12-08 02:44:25.95	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmigr8ajm00kwk1pysc57fa53	INV/11/2025/0150	2025-11-27 00:00:00	\N	COMPLETED	170000	0	170000	0	170000	\N	cust_1764133897660	0	AMOUNT	0	PAID	\N	cmigr1n3600isk1pynuoc5av8	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-27 01:28:07.523	2025-11-28 00:01:22.641	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmigxh5sr00msk1pyf00u9g1w	INV/11/2025/0153	2025-11-27 00:00:00	\N	COMPLETED	205000	0	205000	0	205000	\N	cust_1763965122758	0	AMOUNT	0	PAID	\N	cmigxgzny00mpk1pyg4rufpuq	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-27 04:22:58.97	2025-11-29 02:59:41.738	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmigywkqn00o9k1pyvmrd82yr	INV/11/2025/0156	2025-11-27 00:00:00	\N	COMPLETED	375000	0	375000	0	375000	\N	cust_1764217787974	0	AMOUNT	0	PAID	\N	cmigyvol100nwk1pywpe0xbpt	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-27 05:02:57.791	2025-11-28 08:12:27.015	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmiibgo1m00tzk1pyb3rie6b5	INV/11/2025/0161	2025-11-28 00:00:00	\N	COMPLETED	3460000	0	3460000	0	3460000	\N	cmii9iiz100tak1pyhzwun16x	0	AMOUNT	0	PAID	owner123	cmiibgasc00twk1py382n614v	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-28 03:42:16.762	2025-11-29 08:22:21.362	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmiibm4vb00v8k1pysv367p89	INV/11/2025/0165	2025-11-28 00:00:00	\N	COMPLETED	553000	0	553000	0	553000	\N	cmi2m966s00nck1gwn2skrdap	0	AMOUNT	0	PAID	\N	cmiible7b00uvk1pyzkvzc4mx	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-28 03:46:31.847	2025-11-29 08:19:10.73	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmiiblszu00v2k1py6m9o4uma	INV/11/2025/0164	2025-11-28 00:00:00	\N	COMPLETED	510000	0	510000	0	510000	\N	cmi2m442700n5k1gwthlz1tdl	0	AMOUNT	0	PAID	\N	cmiiblhpj00uzk1pyo46ywfr0	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-28 03:46:16.458	2025-11-29 08:18:49.559	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmiibh03l00u7k1pygl9v59si	INV/11/2025/0162	2025-11-28 00:00:00	\N	COMPLETED	1700000	0	1700000	0	1700000	\N	cmi2jxqm900lmk1gw6s5vfz8i	0	AMOUNT	0	PAID	\N	cmiibg7s600ttk1py17c7tfaa	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-28 03:42:32.385	2025-11-29 08:18:08.359	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmii65fut00rsk1pyvz1ehqqn	INV/11/2025/0160	2025-11-28 00:00:00	\N	COMPLETED	205000	0	205000	0	205000	\N	cust_1764237442003	0	AMOUNT	0	PAID	\N	cmii64gn900r2k1pyjoonzbuz	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-28 01:13:34.853	2025-11-28 08:10:59.503	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmijm14fv00xuk1pypgydhvv8	INV/11/2025/0167	2025-11-29 00:00:00	\N	COMPLETED	750000	0	750000	0	750000	\N	cust_1764308884283	0	AMOUNT	0	PAID	\N	cmijm0scx00xqk1py1w52d4c9	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-29 01:25:53.466	2025-11-29 08:19:30.661	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmijm1p4300y4k1py9q5tki0w	INV/11/2025/0168	2025-11-29 00:00:00	\N	COMPLETED	850000	0	850000	0	850000	\N	cmhyaao9b009qk1gw0d1hilp6	0	AMOUNT	0	PAID	\N	cmijm0mf300xnk1pyyecgsjlq	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-29 01:26:20.259	2025-11-29 08:20:00.88	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmimhkd4o014ok1pyrcopajyb	INV/12/2025/0001	2025-12-01 00:00:00	\N	COMPLETED	1740000	0	1740000	0	1740000	\N	cmilsf9zi012hk1pyyxszpkld	0	AMOUNT	0	PAID	\N	cmimhk50t014lk1py12buec0f	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-01 01:44:11.64	2025-12-02 02:00:39.367	owner123	\N	\N	\N	f	11
cmijm2a3k00yak1py8ebwd3k9	INV/11/2025/0169	2025-11-29 00:00:00	\N	COMPLETED	1025000	0	1025000	0	1025000	\N	cust_1764309118200	0	AMOUNT	0	PAID	\N	cmijm0g4c00xkk1pyxhaeylze	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-29 01:26:47.456	2025-11-29 08:21:25.099	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cminwm3g20172k1py0gsgt8x4	INV/12/2025/0002	2025-12-02 00:00:00	\N	DELIVERED	375000	0	375000	0	375000	\N	cmimmuzaz0150k1pykpromgum	0	AMOUNT	0	UNPAID	\N	cmimuywb3016mk1pyft7lvhqd	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-02 01:33:12.817	2025-12-09 07:16:04.538	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmijm3atw00ywk1py30hqm8jd	INV/11/2025/0172	2025-11-29 00:00:00	\N	COMPLETED	2285000	0	2285000	0	2285000	\N	cmi2lda4z00mdk1gw035lmsz5	0	AMOUNT	0	PAID	\N	cmiibg34j00tok1py59joogr3	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-29 01:27:35.06	2025-11-29 08:15:52.162	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmiibnv0h00vnk1py9pa4xapw	INV/11/2025/0166	2025-11-28 00:00:00	\N	COMPLETED	410000	0	410000	0	410000	\N	cmi2lpdww00mpk1gwrb2hud6j	0	AMOUNT	0	PAID	\N	cmiibnqnw00vkk1py0e64ymoy	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-28 03:47:52.386	2025-11-29 08:18:34.27	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cminzunws018yk1pywqfks3j6	INV/12/2025/0007	2025-12-02 00:00:00	\N	COMPLETED	1690000	0	1690000	0	1690000	\N	cust_1764570749307	0	AMOUNT	0	PAID	\N	cminzub84018vk1py8fc8wop7	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-02 03:03:51.437	2025-12-02 11:38:20.841	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmilsqvsj0133k1py5nb0ywev	INV/11/2025/0175	2025-11-30 00:00:00	2025-12-06 00:00:00	COMPLETED	3048000	0	3048000	0	3048000	\N	cust_1764391889985	0	AMOUNT	0	PAID	\N	cmillued60126k1pyig13affj	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-30 14:09:25.364	2025-12-08 02:45:09.652	owner123	\N	\N	\N	f	11
cmilsr9f7013nk1pyv1plgncl	INV/11/2025/0177	2025-11-30 00:00:00	\N	COMPLETED	1700000	0	1700000	-1700000	3400000	\N	cust_1763182676715	0	AMOUNT	0	PAID	\N	cmilltope0120k1pyxgfrdevl	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-30 14:09:43.027	2025-12-04 01:57:28.822	owner123	\N	\N	\N	f	11
cmilsqggp012nk1py6i1x65b3	INV/11/2025/0173	2025-11-30 00:00:00	2025-12-06 00:00:00	COMPLETED	4080000	0	4080000	0	4080000	\N	cust_1763442529223	0	AMOUNT	0	PAID	\N	cmilm7w27012fk1pyntckt06l	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-30 14:09:05.496	2025-12-10 06:25:59.372	owner123	\N	\N	\N	f	11
cmilsris9013tk1pyzzyfhbap	INV/11/2025/0178	2025-11-30 00:00:00	\N	COMPLETED	2880000	0	2880000	0	2880000	\N	cust_1762689962733	0	AMOUNT	0	PAID	\N	cmilltkc3011wk1pysrkftvnc	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-30 14:09:55.161	2025-12-02 02:01:05.263	owner123	\N	\N	\N	f	11
cmilsr4mt013hk1pyaertfv4d	INV/11/2025/0176	2025-11-30 00:00:00	\N	COMPLETED	6060000	0	6060000	0	6060000	\N	cmhvr28ol0026k1gwesxujj4b	0	AMOUNT	0	PAID	\N	cmillu89p0123k1pyifpryj36	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-30 14:09:36.821	2025-12-06 02:28:45.567	owner123	\N	\N	\N	f	11
cminzorn7018jk1pyjaq7dsza	INV/12/2025/0006	2025-12-02 00:00:00	\N	COMPLETED	346000	0	346000	0	346000	\N	cust_1764642621507	0	AMOUNT	0	PAID	\N	cminzocae018gk1pyanz2qfm2	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-02 02:59:16.339	2025-12-04 01:55:36.167	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmijm2nc200ygk1py4adog8fk	INV/11/2025/0170	2025-11-29 00:00:00	2025-12-05 00:00:00	COMPLETED	3780000	0	3780000	0	3780000	\N	cmh1nhjy70002k179evyb80ix	0	AMOUNT	0	PAID	\N	cmijm09kw00xgk1py2t4zdoyd	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-29 01:27:04.61	2025-12-08 02:44:15.549	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmijm2wcr00yqk1py4a51fqky	INV/11/2025/0171	2025-11-29 00:00:00	\N	COMPLETED	375000	0	375000	0	375000	\N	cust_1762689812440	0	AMOUNT	0	PAID	\N	cmijm00ck00xdk1pyz44gxw2u	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-29 01:27:16.3	2025-12-02 02:05:05.443	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmimdhd9s014bk1pyxs64d6d8	INV/11/2025/0179	2025-11-30 00:00:00	2025-12-08 00:00:00	COMPLETED	3563000	0	3563000	3563000	0	\N	cust_1762689812440	0	AMOUNT	0	PAID	\N	cmimdgwpe0147k1py8i8gen72	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-30 23:49:53.391	2025-12-08 01:32:26.653	owner123	\N	\N	\N	f	11
cmilsqpvc012tk1py24v7rlbc	INV/11/2025/0174	2025-11-30 00:00:00	2025-12-13 00:00:00	DELIVERED	7440000	0	7440000	0	7440000	\N	cust_1762937850281	0	AMOUNT	0	UNPAID	\N	cmilm7e3a012bk1pyn1u2exwa	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-11-30 14:09:17.689	2025-12-02 07:06:38.028	owner123	\N	\N	\N	f	11
cmipbzfdx01ehk1pymzcx244s	INV/12/2025/0009	2025-12-03 00:00:00	2025-12-08 00:00:00	DELIVERED	10896000	0	10896000	0	10896000	\N	cmimmruyq014tk1py36y6jmtq	0	AMOUNT	0	UNPAID	\N	cmipbtf6j01dok1pyolinv09i	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-03 01:31:15.237	2025-12-03 06:48:51.238	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmipc20ud01euk1pylhnag4om	INV/12/2025/0010	2025-12-03 00:00:00	\N	COMPLETED	170000	0	170000	0	170000	\N	cmhsjxi9s0038k1fnhou7h10q	0	AMOUNT	0	PAID	\N	cmipc0pds01erk1pyh0zok3g0	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-03 01:33:16.357	2025-12-04 01:44:35.468	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmipbvuiy01dxk1pyvv69v01h	INV/12/2025/0008	2025-12-03 00:00:00	2025-12-10 00:00:00	DELIVERED	5450000	0	5450000	0	5450000	\N	cust_1763183092518	0	AMOUNT	0	UNPAID	\N	cmipbu1ia01dsk1pyy7nak5nq	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-03 01:28:28.233	2025-12-03 03:46:26.797	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cminwmr27017ik1pyqwc59nok	INV/12/2025/0004	2025-12-02 00:00:00	\N	COMPLETED	3775000	0	3775000	0	3775000	\N	cmgyksc1c0020k1ymn45qadk5	0	AMOUNT	0	PAID	\N	cminwjuz3016vk1pyeh4kfv1n	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-02 01:33:43.424	2025-12-04 01:52:56.609	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cminwmww6017sk1py5gqknjwr	INV/12/2025/0005	2025-12-02 00:00:00	\N	COMPLETED	347000	0	347000	0	347000	\N	cust_1763182676715	0	AMOUNT	0	PAID	\N	cminwk4in016zk1pybs5wpacz	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-02 01:33:50.982	2025-12-04 01:43:21.871	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmis76g3f01vak1pyhue77jip	INV/12/2025/0033	2025-12-05 00:00:00	\N	COMPLETED	4080000	0	4080000	0	4080000	\N	cust_1763012109530	0	AMOUNT	0	PAID	\N	cmis74sph01uak1py1j1i69ak	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-05 01:40:03.195	2025-12-06 02:26:54.77	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmiqrbnql01jmk1pyez19prkd	INV/12/2025/0011	2025-12-04 00:00:00	\N	COMPLETED	568000	0	568000	0	568000	\N	cust_1764643957942	0	AMOUNT	0	PAID	\N	cmiqr79px01i1k1pyas7y003w	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-04 01:28:26.347	2025-12-04 08:59:25.137	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmir6kktn01pyk1pyee2pn57w	INV/12/2025/0026	2025-12-04 00:00:00	\N	COMPLETED	440000	0	440000	0	440000	\N	cmhu2f766006hk1fnkwem8k4k	0	AMOUNT	0	PAID	\N	cmir6k3r401pmk1pympetofoz	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-04 08:35:16.715	2025-12-06 02:27:50.27	owner123	\N	\N	\N	f	11
cmis76axy01v0k1pyceyi5mw3	INV/12/2025/0032	2025-12-05 00:00:00	\N	COMPLETED	2066000	0	2066000	0	2066000	\N	cust_1763344426578	0	AMOUNT	0	PAID	\N	cmis74nrc01u6k1pyyxjvnstw	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-05 01:39:56.518	2025-12-06 02:27:58.672	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmiqretdm01lgk1py0p2phmb7	INV/12/2025/0017	2025-12-04 00:00:00	\N	DELIVERED	348000	0	348000	0	348000	\N	cmi5hpmsh00gvk1jvlzsh5w9h	0	AMOUNT	0	UNPAID	\N	cmiqr8qhh01iqk1pyafwqb33h	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-04 01:30:53.626	2025-12-09 07:16:15.915	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmiqrd4ot01kuk1pykwcv0vv3	INV/12/2025/0015	2025-12-04 00:00:00	\N	COMPLETED	3895000	0	3895000	0	3895000	\N	cmio1b0ql019fk1pylggmwx9z	0	AMOUNT	0	PAID	\N	cmiqr876701iik1pyfcqpdtc5	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-04 01:29:34.973	2025-12-04 08:55:59.634	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmiqrct3o01kck1pynheq0vkm	INV/12/2025/0014	2025-12-04 00:00:00	\N	COMPLETED	2326000	0	2326000	0	2326000	\N	cmio1fxur019ik1pycnxtr0po	0	AMOUNT	0	PAID	\N	cmiqr7yfx01ick1pye1auhzpy	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-04 01:29:19.956	2025-12-04 09:00:24.73	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cminwmcw0017ck1pys0jkm0li	INV/12/2025/0003	2025-12-02 00:00:00	\N	COMPLETED	205000	0	205000	0	205000	\N	cmhydun8c00a5k1gwtns9h2zl	0	AMOUNT	0	PAID	\N	cmimuz1q1016qk1pyz9sa5iul	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-02 01:33:25.057	2025-12-04 01:42:54.896	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmir7okjq01rik1pyh49pplsm	INV/12/2025/0030	2025-12-04 00:00:00	\N	SENT	220000	0	220000	0	220000	\N	cust_1764837952697	0	AMOUNT	0	UNPAID	\N	cmir7nrwk01qvk1pyp8f7mjng	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-04 09:06:22.599	2025-12-09 07:17:07.048	owner123	\N	\N	\N	f	11
cmiqrg0fl01m4k1pyn45qcpd0	INV/12/2025/0021	2025-12-04 00:00:00	\N	COMPLETED	205000	0	205000	0	205000	\N	cust_1764741168967	0	AMOUNT	0	PAID	\N	cmiqr9ow801j2k1py78lkn8bi	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-04 01:31:49.426	2025-12-04 09:01:33.216	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmis762bx01uqk1pyild9uh31	INV/12/2025/0031	2025-12-05 00:00:00	2025-12-12 00:00:00	DELIVERED	2900000	0	2900000	0	2900000	\N	cust_1763049720888	0	AMOUNT	0	UNPAID	\N	cmir7o0lg01qyk1pyq5v1k01l	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-05 01:39:45.357	2025-12-06 02:28:22.733	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmiqrfqpv01lyk1pyo9hqgokz	INV/12/2025/0020	2025-12-04 00:00:00	\N	COMPLETED	205000	0	205000	0	205000	\N	cust_1764737504464	0	AMOUNT	0	PAID	\N	cmiqr9ifq01izk1pyzia61ai1	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-04 01:31:36.835	2025-12-04 09:01:44.185	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmiqrh6me01mqk1pytgmqiztc	INV/12/2025/0024	2025-12-04 00:00:00	2025-12-11 00:00:00	DELIVERED	13320000	0	13320000	0	13320000	\N	cust_1762860381887	0	AMOUNT	0	UNPAID	\N	cmiqrao5t01jgk1pyidim9m1r	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-04 01:32:44.103	2025-12-04 05:41:36.695	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmiqrc6g001jwk1pyjcvu29iy	INV/12/2025/0012	2025-12-04 00:00:00	\N	COMPLETED	4756000	0	4756000	0	4756000	\N	cmio0chh10193k1pyocznh0lh	0	AMOUNT	0	PAID	\N	cmiqr7irs01i5k1pye6h9m0q0	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-04 01:28:50.592	2025-12-06 02:27:11.495	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmir6ko1e01q4k1pyc0nwxr61	INV/12/2025/0027	2025-12-04 00:00:00	\N	COMPLETED	410000	0	410000	0	410000	\N	cmhu2u2x8006mk1fn8k4upko7	0	AMOUNT	0	PAID	\N	cmir6k9lw01ppk1pycq0x2jhv	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-04 08:35:20.882	2025-12-08 02:53:36.155	owner123	\N	\N	\N	f	11
cmir7og8t01r8k1pyfb4dc9b1	INV/12/2025/0029	2025-12-04 00:00:00	\N	COMPLETED	564000	0	564000	0	564000	\N	cust_1763021860610	0	AMOUNT	0	PAID	\N	cmir7no6t01qrk1pykpkfgefx	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-04 09:06:17.021	2025-12-06 02:28:06.384	owner123	\N	\N	\N	f	11
cmiqrga1b01mak1pyeok95gbu	INV/12/2025/0022	2025-12-04 00:00:00	\N	COMPLETED	1465000	0	1465000	0	1465000	\N	cust_1764773961406	0	AMOUNT	0	PAID	\N	cmiqra16b01j5k1py23z852um	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-04 01:32:01.871	2025-12-04 08:59:03.854	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmiqrgmlq01mkk1pyacwkojce	INV/12/2025/0023	2025-12-04 00:00:00	\N	COMPLETED	510000	0	510000	0	510000	\N	cust_1764774091112	0	AMOUNT	0	PAID	\N	cmiqrafqu01jdk1pyrqp7gn3k	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-04 01:32:18.158	2025-12-04 09:02:13.493	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmiqrcfmr01k6k1py6jg8yjzw	INV/12/2025/0013	2025-12-04 00:00:00	\N	COMPLETED	1044000	0	1044000	0	1044000	\N	cmio0dfxp0196k1pycjneytk6	0	AMOUNT	0	PAID	\N	cmiqr7r7k01i9k1pytmaq5f00	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-04 01:29:02.499	2025-12-04 09:00:43.631	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmir6kh8i01psk1pykawx0umw	INV/12/2025/0025	2025-12-04 00:00:00	\N	COMPLETED	618000	0	618000	0	618000	\N	cust_1763344681096	0	AMOUNT	0	PAID	\N	cmir6j9of01pjk1pybe8j54om	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-04 08:35:12.066	2025-12-08 02:49:28.356	owner123	\N	\N	\N	f	11
cmir7obkd01r2k1pyh6lity9z	INV/12/2025/0028	2025-12-04 00:00:00	2025-12-12 00:00:00	DELIVERED	2050000	0	2050000	0	2050000	\N	cust_1762672626675	0	AMOUNT	0	UNPAID	\N	cmir7njn601qok1pyx6r81jty	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-04 09:06:10.957	2025-12-06 02:28:14.024	owner123	\N	\N	\N	f	11
cmiqrfewl01lsk1pylety67xa	INV/12/2025/0019	2025-12-04 00:00:00	\N	COMPLETED	410000	0	410000	0	410000	\N	cust_1763527567103	0	AMOUNT	0	PAID	\N	cmiqr9bwj01iwk1pynukei8kj	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-04 01:31:21.525	2025-12-06 02:27:31.24	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmiqrf4cx01lmk1pyanl8poos	INV/12/2025/0018	2025-12-04 00:00:00	\N	COMPLETED	1025000	0	1025000	0	1025000	\N	cust_1763527614684	0	AMOUNT	0	PAID	\N	cmiqr91lh01itk1pyvak7cvjd	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-04 01:31:07.857	2025-12-06 02:27:19.976	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmiqrejbl01l6k1pynqi3i4zd	INV/12/2025/0016	2025-12-04 00:00:00	\N	COMPLETED	1870000	0	1870000	0	1870000	\N	cmi3zyphv0006k1jvu8flu15k	0	AMOUNT	0	PAID	\N	cmiqr8fu101imk1py8gg2n74u	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-04 01:30:40.594	2025-12-08 01:51:43.793	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmitm5u9l001hk1q3lahysb50	INV/12/2025/0038	2025-12-06 00:00:00	2025-12-13 00:00:00	DELIVERED	3470000	0	3470000	0	3470000	\N	cust_1762673013241	0	AMOUNT	0	UNPAID	\N	cmitm1ytl0008k1q3577dydvl	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-06 01:27:15.321	2025-12-09 07:15:43.721	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmitm2umj000hk1q3t6fyvmf3	INV/12/2025/0035	2025-12-06 00:00:00	2025-12-11 00:00:00	CANCELLED	10150000	0	10150000	0	10150000	\N	cust_1763101694839	0	AMOUNT	0	UNPAID	\N	cmitm2ncs000ek1q33ybr7o6i	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-06 01:24:55.727	2025-12-06 01:25:50.934	cmgm4ago20006k1ymx544a6mu	kliru input	2025-12-06 01:25:50.934	cmgm4ago20006k1ymx544a6mu	t	11
cmiwhb26g002mk17n017cnf2r	INV/12/2025/0041	2025-12-08 00:00:00	\N	DELIVERED	696000	0	696000	0	696000	\N	cust_1764993847026	0	AMOUNT	0	UNPAID	\N	cmiwh5kha001pk17noul5wuvq	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-08 01:34:39.304	2025-12-08 06:07:09.003	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmizg1g170007k1a6nqqd9xm7	INV/12/2025/0054	2025-12-10 00:00:00	2025-12-20 00:00:00	SENT	20400000	0	20400000	0	20400000	\N	cust_1762937850281	0	AMOUNT	0	UNPAID	\N	cmizc8emb0008k1n2rk7s6ukv	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-10 03:22:29.611	2025-12-10 03:22:29.672	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmis76ltv01vgk1pymw4trhv1	INV/12/2025/0034	2025-12-05 00:00:00	\N	COMPLETED	440000	0	440000	0	440000	\N	cust_1764839938365	0	AMOUNT	0	PAID	\N	cmis74x3y01udk1pyu2bo17lw	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-05 01:40:10.627	2025-12-06 02:27:03.621	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmizg1bdh0001k1a6fhpm4w15	INV/12/2025/0053	2025-12-10 00:00:00	2025-12-16 00:00:00	SENT	8200000	0	8200000	0	8200000	\N	cust_1763101694839	0	AMOUNT	0	UNPAID	\N	cmizc8q2o000bk1n2q63iitq8	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-10 03:22:23.574	2025-12-10 03:22:23.713	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmiwhbpyc0036k17ncm63vp32	INV/12/2025/0043	2025-12-08 00:00:00	2025-12-13 00:00:00	DELIVERED	1700000	0	1700000	0	1700000	\N	cust_1764391889985	0	AMOUNT	0	UNPAID	\N	cmiwh6hck001xk17nqq9czqsv	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-08 01:35:10.116	2025-12-08 06:08:09.269	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmiwhb95t002sk17n97rdcmbt	INV/12/2025/0042	2025-12-08 00:00:00	\N	DELIVERED	2370000	0	2370000	0	2370000	\N	cmi2lda4z00mdk1gw035lmsz5	0	AMOUNT	0	UNPAID	\N	cmiwh67f9001sk17n2hpbmmam	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-08 01:34:48.353	2025-12-09 07:15:10.195	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmiwharwf002gk17n90zpxjxq	INV/12/2025/0040	2025-12-08 00:00:00	\N	DELIVERED	340000	0	340000	0	340000	\N	cmhvhfqoq000ak1gwma9ononx	0	AMOUNT	0	UNPAID	\N	cmiwh57tl001mk17nmk91xl07	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-08 01:34:25.984	2025-12-08 06:09:14.57	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmiwh9y39002ak17nvz4bwlkz	INV/12/2025/0039	2025-12-08 00:00:00	\N	COMPLETED	410000	0	410000	410000	0	\N	cust_1764997946234	0	AMOUNT	0	PAID	\N	cmiwh4cst001jk17ntiyt1ffr	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-08 01:33:47.349	2025-12-09 07:15:15.798	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmiwhbwcu003ck17nk5lazzwv	INV/12/2025/0044	2025-12-08 00:00:00	\N	DELIVERED	3430000	0	3430000	0	3430000	\N	cust_1762689962733	0	AMOUNT	0	UNPAID	\N	cmiwh77ip0020k17n5emf6lue	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-08 01:35:18.414	2025-12-08 06:05:43.04	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmitm4p59001bk1q3yvzjyz3n	INV/12/2025/0037	2025-12-06 00:00:00	\N	COMPLETED	5040000	0	5040000	5040000	0	\N	cmhvr28ol0026k1gwesxujj4b	0	AMOUNT	0	PAID	\N	cmitm24pa000bk1q3sh4r14k7	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-06 01:26:22.03	2025-12-09 07:15:29.2	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmiwi4hx30044k17n8g8qamsp	INV/12/2025/0046	2025-12-08 00:00:00	\N	DELIVERED	5467500	0	5467500	0	5467500	\N	cmii9iiz100tak1pyhzwun16x	0	AMOUNT	0	UNPAID	\N	cmiwi3x7e0041k17nl3c98lbf	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-08 01:57:32.728	2025-12-08 06:10:45.864	owner123	\N	\N	\N	f	11
cmiwhn55c003tk17njzkubhgg	INV/12/2025/0045	2025-12-08 00:00:00	\N	DELIVERED	3460000	0	3460000	0	3460000	\N	cmii9iiz100tak1pyhzwun16x	0	AMOUNT	0	UNPAID	\N	cmiwhmq2h003qk17nl9lp9l9p	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-08 01:44:03.024	2025-12-08 06:11:37.925	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmiwiv50j004fk17npp0toy3w	INV/12/2025/0047	2025-12-08 00:00:00	\N	DELIVERED	1041000	0	1041000	0	1041000	\N	cust_1763366192079	0	AMOUNT	0	UNPAID	\N	cmiwiuw24004ck17njhh9ywwh	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-08 02:18:15.715	2025-12-08 06:12:40.46	owner123	\N	\N	\N	f	11
cmitm49a1000pk1q3ybh02amb	INV/12/2025/0036	2025-12-06 00:00:00	\N	COMPLETED	11404000	0	11404000	11404000	0	\N	cust_1764947859430	0	AMOUNT	0	PAID	\N	cmitm1rtt0001k1q3qncafarf	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-06 01:26:01.465	2025-12-09 07:15:37.258	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmixw1i96000ck1kvzss8e50k	INV/12/2025/0048	2025-12-09 00:00:00	2025-12-15 00:00:00	DELIVERED	2550000	0	2550000	0	2550000	\N	cust_1763442529223	0	AMOUNT	0	UNPAID	\N	cmixw0vpz0009k1kvb35ep677	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-09 01:14:53.993	2025-12-09 07:13:35.526	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmixwn9qo001mk1kv4krvyl7s	INV/12/2025/0052	2025-12-09 00:00:00	\N	DELIVERED	961000	0	961000	0	961000	\N	cust_1763441569977	0	AMOUNT	0	UNPAID	\N	cmixwmxxp001hk1kvl9jpk9jg	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-09 01:31:49.392	2025-12-09 07:14:30.751	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmixwgpxt0015k1kvvca4cbs9	INV/12/2025/0051	2025-12-09 00:00:00	\N	DELIVERED	1760000	0	1760000	0	1760000	\N	cust_1765243547698	0	AMOUNT	0	UNPAID	\N	cmixwgdd10012k1kvqq7iu2o4	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-09 01:26:43.793	2025-12-09 07:14:37.2	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmixw2v0m000ok1kvl5z8q4ej	INV/12/2025/0050	2025-12-09 00:00:00	2025-12-15 00:00:00	DELIVERED	2200000	0	2200000	0	2200000	\N	cmi5h13s800fjk1jv4p57s3cx	0	AMOUNT	0	UNPAID	\N	cmixvzkyr0001k1kv3m92mdw8	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-09 01:15:57.191	2025-12-09 07:14:44.351	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmixw2107000ik1kvtlc004nv	INV/12/2025/0049	2025-12-09 00:00:00	\N	DELIVERED	175000	0	175000	0	175000	\N	cmhsjxi9s0038k1fnhou7h10q	0	AMOUNT	0	UNPAID	\N	cmixw0hde0006k1kv7ep8h450	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-09 01:15:18.295	2025-12-09 07:14:54.385	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmizg1j4p000dk1a661y352qi	INV/12/2025/0055	2025-12-10 00:00:00	\N	SENT	557000	0	557000	0	557000	\N	cust_1765256190249	0	AMOUNT	0	UNPAID	\N	cmizbrcip0004k1n2kiaovh3z	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-10 03:22:33.625	2025-12-10 03:22:33.686	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
cmizg1mq8000nk1a6c66o8neg	INV/12/2025/0056	2025-12-10 00:00:00	2025-12-16 00:00:00	SENT	3440000	0	3440000	0	3440000	\N	cmgu92zye001zk1ym0kwqyhaz	0	AMOUNT	0	UNPAID	\N	cmizbqwb40001k1n232n64gzf	0	11	PRODUCT	WAITING_PREPARATION	f	f	2025-12-10 03:22:38.289	2025-12-10 03:22:38.342	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	f	11
\.


--
-- Data for Name: management_stock_items; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.management_stock_items (id, quantity, "managementStockId", "productId", "stockOpnamesId", notes) FROM stdin;
cmiovydhu01d8k1pyxo2h8ph6	15	cmiovydhr01d6k1pyvcwrztqw	cmgn5qru0000lk1ymo5dieyhf	\N	\N
cmiow0wlh01dek1pyavxhut7w	93	cmiow0wld01dck1pyj7xhy3zl	cmgn5psn6000jk1ym0nm9ul1z	\N	\N
cmiow23ic01dkk1py02r5vw14	9	cmiow23ia01dik1pyu2ibhvfc	cmgn5lj74000fk1ymc1j8l0b1	\N	\N
cmipvlraf01gpk1pypk46e6jo	12	cmipvlrab01gnk1pyqp4w61ze	cmgn5lj74000fk1ymc1j8l0b1	\N	\N
cmipvpgjr01h1k1py1ybjnjqy	1	cmipvpgjo01gzk1pyrela2140	cmgn5k1ih000dk1ymqh1dgf3w	\N	\N
cmipvslr601h7k1pybz67ton5	37	cmipvslr201h5k1py6hugw21h	cmgn5psn6000jk1ym0nm9ul1z	\N	\N
cmipvwgzl01hdk1py8lby7zmg	26	cmipvwgzh01hbk1pybswlnj7m	cmgn5psn6000jk1ym0nm9ul1z	\N	\N
cmipvy7m801hjk1pyr54vvue1	2	cmipvy7m301hhk1pyq0wqcc81	cmgn5lj74000fk1ymc1j8l0b1	\N	\N
cmird53ea01s4k1pyxynchgt8	5	cmird53e801s2k1pyi3b5rk3g	cmgn5k1ih000dk1ymqh1dgf3w	\N	\N
cmird6t0901sak1pyxvd6nkv0	1	cmird6t0201s8k1pydx5uc4wd	cmgn5ikqi000bk1ymn8dmgore	\N	\N
cmird91sw01sgk1py5jpeuu22	1	cmird91su01sek1py2q5jx969	cmgn5ikqi000bk1ymn8dmgore	\N	\N
cmird9uel01skk1pymew6om2z	3	cmird2ziz01rwk1pyvhwsssv8	cmgn5qru0000lk1ymo5dieyhf	\N	\N
cmirdcgyr01swk1pyp9vwnghs	52	cmirdcgym01suk1py8nmhpmwn	cmgn5lj74000fk1ymc1j8l0b1	\N	\N
cmirdeadd01t2k1pyd6p8dls6	1	cmirdeadb01t0k1pysjgg60vo	cmgn5lj74000fk1ymc1j8l0b1	\N	\N
cmirdftsh01t8k1pysjjxqtwe	1	cmirdftse01t6k1pyqhahkbke	cmgn5ikqi000bk1ymn8dmgore	\N	\N
cmirdj9iv01tkk1py9tf1cmv7	8	cmirdavq901sok1py6ef1o3id	cmgn5ikqi000bk1ymn8dmgore	\N	\N
cmirdldfl01tqk1py8h5nf9b4	8	cmirdldfj01tok1pynd9xk7g6	cmgn5ikqi000bk1ymn8dmgore	\N	\N
cmirdnr7801twk1py19pbtogn	85	cmirdnr7401tuk1pyuk7ctfqt	cmgn5psn6000jk1ym0nm9ul1z	\N	\N
cmiskpytb01vwk1pyvhm3kucz	2	cmiskpysq01vuk1pye72y0gsu	cmgn5qru0000lk1ymo5dieyhf	\N	\N
cmisks2vm01w2k1py89ho6l5g	93	cmisks2vh01w0k1py0b2qaoli	cmgn5psn6000jk1ym0nm9ul1z	\N	\N
cmisktqyv01w8k1pylazsi4rx	51	cmisktqys01w6k1py9xblscvd	cmgn5lj74000fk1ymc1j8l0b1	\N	\N
cmiskuz2u01wek1py0w1u55kn	5	cmiskuz2r01wck1pyc3tijyxz	cmgn5k1ih000dk1ymqh1dgf3w	\N	\N
cmiskw72v01wkk1py90w5toxq	1	cmiskw72s01wik1pyed9znq9w	cmgn5ikqi000bk1ymn8dmgore	\N	\N
cmiwgnms70003k17n5x60n7mu	90	cmiwgnmrg0001k17npebd86eo	cmgn5lj74000fk1ymc1j8l0b1	\N	\N
cmiwgp0zh0009k17nqy20zqzg	1	cmiwgp0zf0007k17n0721y99w	cmgn5psn6000jk1ym0nm9ul1z	\N	\N
cmiwgrmo1000lk17ndsysyvg9	90	cmiwgrmny000jk17no8bcarpa	cmgn5psn6000jk1ym0nm9ul1z	\N	\N
cmiwgsvzx000rk17nqdoxop4o	7	cmiwgsvzv000pk17nntrbensg	cmgn5qru0000lk1ymo5dieyhf	\N	\N
cmiwgvt5p0013k17nhwojx78s	7	cmiwgvt5m0011k17n7w23lp4w	cmgn5qru0000lk1ymo5dieyhf	\N	\N
cmixwf9mc000wk1kvjw91a30d	3	cmixwf935000uk1kvailg17bk	cmgn5k1ih000dk1ymqh1dgf3w	\N	\N
cmiyci0na0040k1kv7fq6ltbo	1	cmiyci0n4003yk1kvkvr3b431	cmgn5lj74000fk1ymc1j8l0b1	\N	\N
cmiyck1550046k1kvfse4w9hm	2	cmiyck1520044k1kv8m0xk3y8	cmgn5k1ih000dk1ymqh1dgf3w	\N	\N
cmigrocwy00lik1pyh9peac7q	6	cmi42o04v001xk1jvuz9f6ygd	cmgn5qru0000lk1ymo5dieyhf	\N	\N
cmigrocx600lmk1py7gf8t0gh	23	cmi42o04v001xk1jvuz9f6ygd	cmgn5ikqi000bk1ymn8dmgore	\N	\N
cmigrocx900lqk1py86xqwlr5	43	cmi42o04v001xk1jvuz9f6ygd	cmgn5psn6000jk1ym0nm9ul1z	\N	\N
cmigrocxc00luk1py8jbtiq83	40	cmi42o04v001xk1jvuz9f6ygd	cmgn5k1ih000dk1ymqh1dgf3w	\N	\N
cmigrq0ey00lyk1pyjvf1mg0v	6	cmi89ttlq00xfk1jv9gtutxlj	cmgn5ikqi000bk1ymn8dmgore	\N	\N
cmigrq0f100m2k1py4l9iqr6f	39	cmi89ttlq00xfk1jv9gtutxlj	cmgn5k1ih000dk1ymqh1dgf3w	\N	\N
cmigrq0f400m6k1pydrei2y60	298	cmi89ttlq00xfk1jv9gtutxlj	cmgn5lj74000fk1ymc1j8l0b1	\N	\N
\.


--
-- Data for Name: management_stocks; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.management_stocks (id, "managementDate", notes, "producedById", status, "stockOpnameId", code) FROM stdin;
cmiovydhr01d6k1pyvcwrztqw	2025-12-02 00:00:00	\N	warehouse123	OUT	\N	SMN/12/2025/0001
cmiow0wld01dck1pyj7xhy3zl	2025-12-02 00:00:00	\N	warehouse123	OUT	\N	SMN/12/2025/0002
cmiow23ia01dik1pyu2ibhvfc	2025-12-02 00:00:00	\N	warehouse123	IN	\N	SMN/12/2025/0003
cmipvlrab01gnk1pyqp4w61ze	2025-12-03 00:00:00	\N	warehouse123	OUT	\N	SMN/12/2025/0004
cmipvpgjo01gzk1pyrela2140	2025-12-03 00:00:00	\N	warehouse123	IN	\N	SMN/12/2025/0006
cmipvslr201h5k1py6hugw21h	2025-12-03 00:00:00	\N	warehouse123	OUT	\N	SMN/12/2025/0007
cmipvwgzh01hbk1pybswlnj7m	2025-12-03 00:00:00	\N	warehouse123	IN	\N	SMN/12/2025/0008
cmipvy7m301hhk1pyq0wqcc81	2025-12-03 00:00:00	\N	warehouse123	IN	\N	SMN/12/2025/0009
cmird53e801s2k1pyi3b5rk3g	2025-12-04 00:00:00	\N	warehouse123	IN	\N	SMN/12/2025/0011
cmird6t0201s8k1pydx5uc4wd	2025-12-04 00:00:00	\N	warehouse123	IN	\N	SMN/12/2025/0012
cmird91su01sek1py2q5jx969	2025-12-04 00:00:00	\N	warehouse123	IN	\N	SMN/12/2025/0013
cmird2ziz01rwk1pyvhwsssv8	2025-12-04 00:00:00	\N	warehouse123	IN	\N	SMN/12/2025/0010
cmirdcgym01suk1py8nmhpmwn	2025-12-04 00:00:00	\N	warehouse123	IN	\N	SMN/12/2025/0015
cmirdeadb01t0k1pysjgg60vo	2025-12-04 00:00:00	\N	warehouse123	IN	\N	SMN/12/2025/0016
cmirdftse01t6k1pyqhahkbke	2025-12-04 00:00:00	\N	warehouse123	OUT	\N	SMN/12/2025/0017
cmirdavq901sok1py6ef1o3id	2025-12-04 00:00:00	\N	warehouse123	IN	\N	SMN/12/2025/0014
cmirdldfj01tok1pynd9xk7g6	2025-12-04 00:00:00	\N	warehouse123	OUT	\N	SMN/12/2025/0018
cmirdnr7401tuk1pyuk7ctfqt	2025-12-04 00:00:00	\N	warehouse123	IN	\N	SMN/12/2025/0019
cmiskpysq01vuk1pye72y0gsu	2025-12-05 00:00:00	\N	warehouse123	OUT	\N	SMN/12/2025/0020
cmisks2vh01w0k1py0b2qaoli	2025-12-05 00:00:00	\N	warehouse123	OUT	\N	SMN/12/2025/0021
cmisktqys01w6k1py9xblscvd	2025-12-05 00:00:00	\N	warehouse123	OUT	\N	SMN/12/2025/0022
cmiskuz2r01wck1pyc3tijyxz	2025-12-05 00:00:00	\N	warehouse123	OUT	\N	SMN/12/2025/0023
cmiskw72s01wik1pyed9znq9w	2025-12-05 00:00:00	\N	warehouse123	OUT	\N	SMN/12/2025/0024
cmiwgnmrg0001k17npebd86eo	2025-12-08 00:00:00	\N	warehouse123	IN	\N	SMN/12/2025/0025
cmiwgp0zf0007k17n0721y99w	2025-12-08 00:00:00	\N	warehouse123	OUT	\N	SMN/12/2025/0026
cmiwgrmny000jk17no8bcarpa	2025-12-08 00:00:00	\N	warehouse123	OUT	\N	SMN/12/2025/0027
cmiwgsvzv000pk17nntrbensg	2025-12-08 00:00:00	\N	warehouse123	IN	\N	SMN/12/2025/0028
cmiwgvt5m0011k17n7w23lp4w	2025-12-08 00:00:00	\N	warehouse123	OUT	\N	SMN/12/2025/0029
cmixwf935000uk1kvailg17bk	2025-12-09 00:00:00	\N	warehouse123	IN	\N	SMN/12/2025/0030
cmiyci0n4003yk1kvkvr3b431	2025-12-09 00:00:00	\N	warehouse123	OUT	\N	SMN/12/2025/0031
cmiyck1520044k1kv8m0xk3y8	2025-12-09 00:00:00	\N	warehouse123	OUT	\N	SMN/12/2025/0032
cmi42o04v001xk1jvuz9f6ygd	2025-11-20 00:00:00	\N	cmgm49o7d0005k1ym45qi2n13	IN	\N	SMN/11/2025/0001
cmi89ttlq00xfk1jv9gtutxlj	2025-11-21 00:00:00	Update stock 21 November 	cmgm49o7d0005k1ym45qi2n13	IN	\N	SMN/11/2025/0002
\.


--
-- Data for Name: notifications; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.notifications (id, title, message, type, "isGlobal", "isRead", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: order_items; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.order_items (id, quantity, price, "totalPrice", "createdAt", "updatedAt", "orderId", "productId", discount, "discountType") FROM stdin;
cmhrdrrch003uk179lumbptuj	5	205000	1025000	2025-11-09 07:17:06.736	2025-11-09 07:17:06.736	ord_1762672626711	cmgn5psn6000jk1ym0nm9ul1z	0	AMOUNT
cmhre01ky003wk179feejsdsa	15	171000	2565000	2025-11-09 07:23:33.25	2025-11-09 07:23:33.25	ord_1762673013245	cmgn5lj74000fk1ymc1j8l0b1	4000	AMOUNT
cmhre01l2003yk179qojgqwvl	5	220000	1100000	2025-11-09 07:23:33.254	2025-11-09 07:23:33.254	ord_1762673013245	cmgn5k1ih000dk1ymqh1dgf3w	2000	AMOUNT
cmhre01l40040k179wb1ye2gh	2	346000	692000	2025-11-09 07:23:33.257	2025-11-09 07:23:33.257	ord_1762673013245	cmgn5qru0000lk1ymo5dieyhf	0	AMOUNT
cmhre01l70042k1794t6korfn	2	205000	410000	2025-11-09 07:23:33.26	2025-11-09 07:23:33.26	ord_1762673013245	cmgn5psn6000jk1ym0nm9ul1z	0	AMOUNT
cmhro03xj000pk1fnyxklc4ew	10	220000	2200000	2025-11-09 12:03:32.455	2025-11-09 12:03:32.455	ord_1762689812447	cmgn5k1ih000dk1ymqh1dgf3w	2000	AMOUNT
cmhro3bwj000rk1fnpf7rbwcn	10	205000	2050000	2025-11-09 12:06:02.756	2025-11-09 12:06:02.756	ord_1762689962744	cmgn5psn6000jk1ym0nm9ul1z	0	AMOUNT
cmhro3bwp000tk1fnw7m2kqoe	5	220000	1100000	2025-11-09 12:06:02.761	2025-11-09 12:06:02.761	ord_1762689962744	cmgn5k1ih000dk1ymqh1dgf3w	2000	AMOUNT
cmhsjc51f002vk1fn25ynsfaw	1	220000	220000	2025-11-10 02:40:41.86	2025-11-10 02:40:41.86	ord_1762742441856	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmhsjfcnf0030k1fn2kaq5ugx	1	171000	171000	2025-11-10 02:43:11.692	2025-11-10 02:43:11.692	ord_1762742591687	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmhsjhfzo0035k1fn78yz7zpm	5	205000	1025000	2025-11-10 02:44:49.332	2025-11-10 02:44:49.332	ord_1762742689327	cmgn5psn6000jk1ym0nm9ul1z	0	AMOUNT
cmhsjkagy0037k1fnce4s58s6	1	171000	171000	2025-11-10 02:47:02.146	2025-11-10 02:47:02.146	ord_1762742297758	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmhsjyn15003ck1fnwilgun5z	1	171000	171000	2025-11-10 02:58:11.61	2025-11-10 02:58:11.61	ord_1762743491602	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmhspjpeo003gk1fnjl5el14y	1	346000	346000	2025-11-10 05:34:32.544	2025-11-10 05:34:32.544	ord_1762752872532	cmgn5qru0000lk1ymo5dieyhf	0	AMOUNT
cmhspjpev003ik1fnqg1ff7gg	5	205000	1025000	2025-11-10 05:34:32.551	2025-11-10 05:34:32.551	ord_1762752872532	cmgn5psn6000jk1ym0nm9ul1z	0	AMOUNT
cmhsw72a3003kk1fnw7nxnq41	1	171000	171000	2025-11-10 08:40:40.011	2025-11-10 08:40:40.011	ord_1762764039981	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmhu0ppht0064k1fn3qcsyfsg	1	171000	171000	2025-11-11 03:34:54.545	2025-11-11 03:34:54.545	ord_1762832094539	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmhu13sxw006gk1fn0teo6ldd	1	205000	205000	2025-11-11 03:45:52.197	2025-11-11 03:45:52.197	ord_1762832752191	cmgn5psn6000jk1ym0nm9ul1z	0	AMOUNT
cmhu2g2l3006lk1fngzmo5a9i	2	220000	440000	2025-11-11 04:23:24.183	2025-11-11 04:23:24.183	ord_1762835004173	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmhu2v36x006qk1fnrxsizxzp	1	171000	171000	2025-11-11 04:35:04.81	2025-11-11 04:35:04.81	ord_1762835704801	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmhu38fh2006vk1fn2idgnc7p	2	171000	342000	2025-11-11 04:45:27.255	2025-11-11 04:45:27.255	ord_1762836327249	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmhu3cpxt006xk1fnkspokp28	2	220000	440000	2025-11-11 04:48:47.442	2025-11-11 04:48:47.442	ord_1762836527436	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmhu3gzn1006zk1fnae51dro8	1	220000	220000	2025-11-11 04:52:06.638	2025-11-11 04:52:06.638	ord_1762836726634	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmhuhk06z007hk1fnroka1tw8	50	171000	8550000	2025-11-11 11:26:21.947	2025-11-11 11:26:21.947	ord_1762860381924	cmgn5lj74000fk1ymc1j8l0b1	6000	AMOUNT
cmhuhmccw007jk1fnowfsmnd1	5	171000	855000	2025-11-11 11:28:11.024	2025-11-11 11:28:11.024	ord_1762860491018	cmgn5lj74000fk1ymc1j8l0b1	3000	AMOUNT
cmhvhjykv000ik1gw7g671q3h	3	171000	513000	2025-11-12 04:14:06.031	2025-11-12 04:14:06.031	ord_1762920708189	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmhvhjykx000kk1gwkeaz70a9	2	220000	440000	2025-11-12 04:14:06.034	2025-11-12 04:14:06.034	ord_1762920708189	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmhvhjyl0000mk1gw3bggg3pb	1	346000	346000	2025-11-12 04:14:06.037	2025-11-12 04:14:06.037	ord_1762920708189	cmgn5qru0000lk1ymo5dieyhf	0	AMOUNT
cmhvhrs8e000rk1gw4kc79kij	1	205000	205000	2025-11-12 04:20:11.055	2025-11-12 04:20:11.055	ord_1762921211049	cmgn5psn6000jk1ym0nm9ul1z	0	AMOUNT
cmhvi6oyo001nk1gwfdwd2v1u	1	346000	346000	2025-11-12 04:31:46.656	2025-11-12 04:31:46.656	ord_1762921906642	cmgn5qru0000lk1ymo5dieyhf	0	AMOUNT
cmhvi6oyt001pk1gwvj95kqui	1	171000	171000	2025-11-12 04:31:46.662	2025-11-12 04:31:46.662	ord_1762921906642	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmhviup6m001uk1gwd4xons59	2	171000	342000	2025-11-12 04:50:26.687	2025-11-12 04:50:26.687	ord_1762923026680	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmhviup6q001wk1gwos0j9vvj	1	220000	220000	2025-11-12 04:50:26.69	2025-11-12 04:50:26.69	ord_1762923026680	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmhvkzzt60021k1gwegtolzgb	1	346000	346000	2025-11-12 05:50:32.971	2025-11-12 05:50:32.971	ord_1762926632962	cmgn5qru0000lk1ymo5dieyhf	0	AMOUNT
cmhvr5ybk002ak1gwwx105q4l	50	346000	17300000	2025-11-12 08:43:08.672	2025-11-12 08:43:08.672	ord_1762936988662	cmgn5qru0000lk1ymo5dieyhf	500	AMOUNT
cmhvr5ybo002ck1gwvuomwqbc	30	171000	5130000	2025-11-12 08:43:08.676	2025-11-12 08:43:08.676	ord_1762936988662	cmgn5lj74000fk1ymc1j8l0b1	4000	AMOUNT
cmhvr5ybq002ek1gwt2mdlvy0	30	220000	6600000	2025-11-12 08:43:08.678	2025-11-12 08:43:08.678	ord_1762936988662	cmgn5k1ih000dk1ymqh1dgf3w	3000	AMOUNT
cmhvrof5j002gk1gw2pj52m6v	10	350000	3500000	2025-11-12 08:57:30.295	2025-11-12 08:57:30.295	ord_1762937850287	cmgn5qru0000lk1ymo5dieyhf	4000	AMOUNT
cmhvrof5n002ik1gwz9aox30l	10	207000	2070000	2025-11-12 08:57:30.3	2025-11-12 08:57:30.3	ord_1762937850287	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmhvrrvxi002kk1gw0mb1icq3	10	350000	3500000	2025-11-12 09:00:12.006	2025-11-12 09:00:12.006	ord_1762938011998	cmgn5qru0000lk1ymo5dieyhf	4000	AMOUNT
cmhwmnhzp002mk1gwb9i1644z	3	171000	513000	2025-11-12 23:24:35.413	2025-11-12 23:24:35.413	ord_1762989875390	cmgn5lj74000fk1ymc1j8l0b1	2000	AMOUNT
cmhwmpn51002ok1gwismy5t31	2	220000	440000	2025-11-12 23:26:15.397	2025-11-12 23:26:15.397	ord_1762989975392	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmhwu42xd006ck1gwu86e0p60	60	207000	12420000	2025-11-13 02:53:26.353	2025-11-13 02:53:26.353	ord_1763002406343	cmgn5psn6000jk1ym0nm9ul1z	4000	AMOUNT
cmhwzw1yr007tk1gw7o8xhfy6	10	220000	2200000	2025-11-13 05:35:09.555	2025-11-13 05:35:09.555	ord_1763012109542	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmhwzw1yw007vk1gwy87cywvh	1	207000	207000	2025-11-13 05:35:09.561	2025-11-13 05:35:09.561	ord_1763012109542	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmhx5p1ys0087k1gwvly8p5mi	1	207000	207000	2025-11-13 08:17:40.66	2025-11-13 08:17:40.66	ord_1763021860640	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmhxma74d0089k1gwhup7abe6	15	171000	2565000	2025-11-13 16:02:00.973	2025-11-13 16:02:00.973	ord_1763049720939	cmgn5lj74000fk1ymc1j8l0b1	3000	AMOUNT
cmhxma74o008bk1gwl9yftlo6	5	207000	1035000	2025-11-13 16:02:00.985	2025-11-13 16:02:00.985	ord_1763049720939	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmhxmfswr008dk1gwwv157wy9	1	207000	207000	2025-11-13 16:06:22.491	2025-11-13 16:06:22.491	ord_1763049982487	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmhyacjec009uk1gw1qcozw87	1	350000	350000	2025-11-14 03:15:40.98	2025-11-14 03:15:40.98	ord_1763090140961	cmgn5qru0000lk1ymo5dieyhf	0	AMOUNT
cmhyae74t009wk1gwp7p4g15m	1	207000	207000	2025-11-14 03:16:58.398	2025-11-14 03:16:58.398	ord_1763090218392	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmhyaf8uv009yk1gwtjp6h1sf	1	171000	171000	2025-11-14 03:17:47.287	2025-11-14 03:17:47.287	ord_1763090267281	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmhybpzbt00a0k1gw2xylqewh	1	220000	220000	2025-11-14 03:54:07.769	2025-11-14 03:54:07.769	ord_1763092447759	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmhyf3bnl00afk1gw32s4mwq7	2	350000	700000	2025-11-14 05:28:29.121	2025-11-14 05:28:29.121	ord_1763098109110	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmhyf3bnr00ahk1gwvflf3ya2	5	171000	855000	2025-11-14 05:28:29.128	2025-11-14 05:28:29.128	ord_1763098109110	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmhyf3bnw00ajk1gwgm1appgb	3	220000	660000	2025-11-14 05:28:29.133	2025-11-14 05:28:29.133	ord_1763098109110	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmhyfwike00alk1gwk3u9i12x	1	207000	207000	2025-11-14 05:51:11.102	2025-11-14 05:51:11.102	ord_1763099471083	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmhyfxdyn00ank1gw50sekrbc	10	207000	2070000	2025-11-14 05:51:51.792	2025-11-14 05:51:51.792	ord_1763099511786	cmgn5psn6000jk1ym0nm9ul1z	3000	AMOUNT
cmhyfzemo00apk1gwjsd5pxqg	1	350000	350000	2025-11-14 05:53:25.969	2025-11-14 05:53:25.969	ord_1763099605961	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmhyh86fa00ark1gwy0eu110k	10	350000	3500000	2025-11-14 06:28:14.854	2025-11-14 06:28:14.854	ord_1763101694845	cmgn5qru0000lk1ymo5dieyhf	4000	AMOUNT
cmhyh86fe00atk1gwktzf7jcn	40	207000	8280000	2025-11-14 06:28:14.859	2025-11-14 06:28:14.859	ord_1763101694845	cmgn5psn6000jk1ym0nm9ul1z	4000	AMOUNT
cmhylw4og00bsk1gw40utfljt	1	207000	207000	2025-11-14 08:38:50.8	2025-11-14 08:38:50.8	ord_1763109530777	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmhylw4os00buk1gws93jq2kd	1	171000	171000	2025-11-14 08:38:50.812	2025-11-14 08:38:50.812	ord_1763109530777	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmhylznxi00bwk1gwnmsnbj69	5	171000	855000	2025-11-14 08:41:35.719	2025-11-14 08:41:35.719	ord_1763109695714	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmhym2m3a00byk1gwvmvrcuhf	10	350000	3500000	2025-11-14 08:43:53.303	2025-11-14 08:43:53.303	ord_1763109833295	cmgn5qru0000lk1ymo5dieyhf	4000	AMOUNT
cmhzridq400fkk1gwtrgv190x	2	220000	440000	2025-11-15 04:03:53.213	2025-11-15 04:03:53.213	ord_1763179433205	cmgn5k1ih000dk1ymqh1dgf3w	1000	AMOUNT
cmhztf8lh00g5k1gweuh8miy8	50	207000	10350000	2025-11-15 04:57:25.829	2025-11-15 04:57:25.829	ord_1763182645816	cmgn5psn6000jk1ym0nm9ul1z	4000	AMOUNT
cmhztf8lm00g7k1gwy0wzls30	10	350000	3500000	2025-11-15 04:57:25.835	2025-11-15 04:57:25.835	ord_1763182645816	cmgn5qru0000lk1ymo5dieyhf	5000	AMOUNT
cmhztfqz900g9k1gwjy36si86	25	350000	8750000	2025-11-15 04:57:49.653	2025-11-15 04:57:49.653	ord_1763182669648	cmgn5qru0000lk1ymo5dieyhf	6000	AMOUNT
cmhztfwfm00gbk1gwh85wevxh	11	171000	1881000	2025-11-15 04:57:56.723	2025-11-15 04:57:56.723	ord_1763182676719	cmgn5lj74000fk1ymc1j8l0b1	2000	AMOUNT
cmhztot9v00gdk1gwy8m3g5cb	11	350000	3850000	2025-11-15 05:04:52.531	2025-11-15 05:04:52.531	ord_1763183092524	cmgn5qru0000lk1ymo5dieyhf	3000	AMOUNT
cmhzzi6m200h0k1gw4vcc2czg	1	207000	207000	2025-11-15 07:47:40.922	2025-11-15 07:47:40.922	ord_1763192860900	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmhzzkao800h2k1gw1v9qc3c5	1	171000	171000	2025-11-15 07:49:19.497	2025-11-15 07:49:19.497	ord_1763192959491	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmi2hqrfi00k3k1gwj2bu49ee	2	350000	700000	2025-11-17 01:53:46.591	2025-11-17 01:53:46.591	ord_1763344426584	cmgn5qru0000lk1ymo5dieyhf	5000	AMOUNT
cmi2hqrfo00k5k1gwl8n58bdl	3	207000	621000	2025-11-17 01:53:46.596	2025-11-17 01:53:46.596	ord_1763344426584	cmgn5psn6000jk1ym0nm9ul1z	4000	AMOUNT
cmi2hw7tl00k7k1gwz45vw2sr	5	171000	855000	2025-11-17 01:58:01.114	2025-11-17 01:58:01.114	ord_1763344681101	cmgn5lj74000fk1ymc1j8l0b1	3000	AMOUNT
cmi2hw7tt00k9k1gwohc9u5j2	2	350000	700000	2025-11-17 01:58:01.121	2025-11-17 01:58:01.121	ord_1763344681101	cmgn5qru0000lk1ymo5dieyhf	4500	AMOUNT
cmi2k44ky00lqk1gwobnym37b	10	171000	1710000	2025-11-17 03:00:09.394	2025-11-17 03:00:09.394	ord_1763348409336	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmi2lr29500mtk1gweqjhaa7e	1	350000	350000	2025-11-17 03:45:59.082	2025-11-17 03:45:59.082	ord_1763351159074	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmi2lr29c00mvk1gwv2zqlzog	4	207000	828000	2025-11-17 03:45:59.089	2025-11-17 03:45:59.089	ord_1763351159074	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi2m011s00n4k1gw5aik2l8r	1	207000	207000	2025-11-17 03:52:57.424	2025-11-17 03:52:57.424	ord_1763351577418	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi2m5zzz00n9k1gwuaozda4s	2	171000	342000	2025-11-17 03:57:36	2025-11-17 03:57:36	ord_1763351855993	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmi2m76hq00nbk1gwg6gali6i	2	350000	700000	2025-11-17 03:58:31.07	2025-11-17 03:58:31.07	ord_1763351911051	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmi2mahy500ngk1gwioy542t4	1	350000	350000	2025-11-17 04:01:05.885	2025-11-17 04:01:05.885	ord_1763352065878	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmi2mahyc00nik1gwzupf0w0c	1	207000	207000	2025-11-17 04:01:05.893	2025-11-17 04:01:05.893	ord_1763352065878	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi2myr4900nkk1gwemky841j	3	350000	1050000	2025-11-17 04:19:57.513	2025-11-17 04:19:57.513	ord_1763350546868	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmi2myr4e00nmk1gwn81qq60l	2	207000	414000	2025-11-17 04:19:57.518	2025-11-17 04:19:57.518	ord_1763350546868	cmgn5psn6000jk1ym0nm9ul1z	0	AMOUNT
cmi2nryqz00nrk1gw809nx12g	30	171000	5130000	2025-11-17 04:42:40.427	2025-11-17 04:42:40.427	ord_1763354560420	cmgn5lj74000fk1ymc1j8l0b1	2000	AMOUNT
cmi2s8y9d00o1k1gwlql4ftb5	3	207000	621000	2025-11-17 06:47:51.41	2025-11-17 06:47:51.41	ord_1763362071401	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi2s8y9k00o3k1gwjpmrl0o6	3	171000	513000	2025-11-17 06:47:51.417	2025-11-17 06:47:51.417	ord_1763362071401	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmi2s8y9n00o5k1gwfy9iyqz8	1	220000	220000	2025-11-17 06:47:51.42	2025-11-17 06:47:51.42	ord_1763362071401	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmi2sf19k00o7k1gwml73lseb	2	350000	700000	2025-11-17 06:52:35.24	2025-11-17 06:52:35.24	ord_1763362355232	cmgn5qru0000lk1ymo5dieyhf	4000	AMOUNT
cmi2sf19p00o9k1gwfguocf4r	5	171000	855000	2025-11-17 06:52:35.246	2025-11-17 06:52:35.246	ord_1763362355232	cmgn5lj74000fk1ymc1j8l0b1	3000	AMOUNT
cmi2sf19s00obk1gwzdbz825j	5	220000	1100000	2025-11-17 06:52:35.248	2025-11-17 06:52:35.248	ord_1763362355232	cmgn5k1ih000dk1ymqh1dgf3w	1000	AMOUNT
cmi2tpkxl00p3k1gwbc3csyci	40	207000	8280000	2025-11-17 07:28:46.905	2025-11-17 07:28:46.905	ord_1763364526896	cmgn5psn6000jk1ym0nm9ul1z	4000	AMOUNT
cmi2tpkxs00p5k1gw5mtedbb8	10	350000	3500000	2025-11-17 07:28:46.912	2025-11-17 07:28:46.912	ord_1763364526896	cmgn5qru0000lk1ymo5dieyhf	4000	AMOUNT
cmi2up9ss00pxk1gwy322q8do	4	350000	1400000	2025-11-17 07:56:32.092	2025-11-17 07:56:32.092	ord_1763366192084	cmgn5qru0000lk1ymo5dieyhf	4000	AMOUNT
cmi2v1db800q5k1gwjwai1co8	1	350000	350000	2025-11-17 08:05:56.517	2025-11-17 08:05:56.517	ord_1763366756512	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmi2v1dbd00q7k1gwyuqijrj0	1	207000	207000	2025-11-17 08:05:56.522	2025-11-17 08:05:56.522	ord_1763366756512	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi2v1dbk00q9k1gwts32f4dp	1	171000	171000	2025-11-17 08:05:56.528	2025-11-17 08:05:56.528	ord_1763366756512	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmi2v1dbn00qbk1gwab7i0wjl	1	220000	220000	2025-11-17 08:05:56.531	2025-11-17 08:05:56.531	ord_1763366756512	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmi2v8j5s00qdk1gwqbz70xmq	1	350000	350000	2025-11-17 08:11:30.688	2025-11-17 08:11:30.688	ord_1763367090680	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmi2v8j5w00qfk1gwrhlrejdm	1	207000	207000	2025-11-17 08:11:30.692	2025-11-17 08:11:30.692	ord_1763367090680	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi2v8j5z00qhk1gwiznxoi3c	1	171000	171000	2025-11-17 08:11:30.695	2025-11-17 08:11:30.695	ord_1763367090680	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmi2v8j6400qjk1gwt6prfkby	1	220000	220000	2025-11-17 08:11:30.701	2025-11-17 08:11:30.701	ord_1763367090680	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmi2w4py500qlk1gwnginaeg1	10	350000	3500000	2025-11-17 08:36:32.477	2025-11-17 08:36:32.477	ord_1763368592467	cmgn5qru0000lk1ymo5dieyhf	5000	AMOUNT
cmi3zzc8s000ak1jv6zdniqe1	1	350000	350000	2025-11-18 03:12:06.076	2025-11-18 03:12:06.076	ord_1763435526068	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmi40blch000ck1jvg6yd2o3e	3	350000	1050000	2025-11-18 03:21:37.745	2025-11-18 03:21:37.745	ord_1763436097738	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmi40blcn000ek1jvn802caex	3	220000	660000	2025-11-18 03:21:37.751	2025-11-18 03:21:37.751	ord_1763436097738	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmi40j99s000jk1jvx9uq5u4z	2	207000	414000	2025-11-18 03:27:35.345	2025-11-18 03:27:35.345	ord_1763436455339	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi40szw6000ok1jv4g2hzay3	1	350000	350000	2025-11-18 03:35:09.751	2025-11-18 03:35:09.751	ord_1763436909743	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmi40szwb000qk1jvzl05lxsv	1	220000	220000	2025-11-18 03:35:09.755	2025-11-18 03:35:09.755	ord_1763436909743	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmi415l81000vk1jv9ddcctjz	1	207000	207000	2025-11-18 03:44:57.266	2025-11-18 03:44:57.266	ord_1763437497260	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi418ume000xk1jvadmw6klx	1	220000	220000	2025-11-18 03:47:29.414	2025-11-18 03:47:29.414	ord_1763437649408	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmi41estx000zk1jv3fbvxg5o	1	207000	207000	2025-11-18 03:52:07.03	2025-11-18 03:52:07.03	ord_1763437927024	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi43kvre003yk1jvcj96i7h6	1	207000	207000	2025-11-18 04:52:49.994	2025-11-18 04:52:49.994	ord_1763441569985	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi43mr1v0040k1jvs2uwxics	2	207000	414000	2025-11-18 04:54:17.204	2025-11-18 04:54:17.204	ord_1763441657198	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi43ofpq0042k1jvjkp23a53	11	171000	1881000	2025-11-18 04:55:35.822	2025-11-18 04:55:35.822	ord_1763441735817	cmgn5lj74000fk1ymc1j8l0b1	2000	AMOUNT
cmi43t3b00048k1jv37hjd0t8	5	350000	1750000	2025-11-18 04:59:13.02	2025-11-18 04:59:13.02	ord_1763441953014	cmgn5qru0000lk1ymo5dieyhf	4000	AMOUNT
cmi43t3b3004ak1jv595eiph8	15	207000	3105000	2025-11-18 04:59:13.023	2025-11-18 04:59:13.023	ord_1763441953014	cmgn5psn6000jk1ym0nm9ul1z	2500	AMOUNT
cmi43wb1p004ck1jvfe18hdjb	15	220000	3300000	2025-11-18 05:01:43.022	2025-11-18 05:01:43.022	ord_1763442103017	cmgn5k1ih000dk1ymqh1dgf3w	2000	AMOUNT
cmi440r2v004ek1jvmtxms41i	20	220000	4400000	2025-11-18 05:05:10.424	2025-11-18 05:05:10.424	ord_1763442310417	cmgn5k1ih000dk1ymqh1dgf3w	2000	AMOUNT
cmi440r31004gk1jv8atw4rwq	2	207000	414000	2025-11-18 05:05:10.429	2025-11-18 05:05:10.429	ord_1763442310417	cmgn5psn6000jk1ym0nm9ul1z	2500	AMOUNT
cmi445fwv004ik1jvyirnx5u6	5	350000	1750000	2025-11-18 05:08:49.231	2025-11-18 05:08:49.231	ord_1763442529228	cmgn5qru0000lk1ymo5dieyhf	4000	AMOUNT
cmi445fwz004kk1jvroc3j7vr	5	171000	855000	2025-11-18 05:08:49.236	2025-11-18 05:08:49.236	ord_1763442529228	cmgn5lj74000fk1ymc1j8l0b1	2000	AMOUNT
cmi445fx2004mk1jvji4nacqf	20	207000	4140000	2025-11-18 05:08:49.238	2025-11-18 05:08:49.238	ord_1763442529228	cmgn5psn6000jk1ym0nm9ul1z	3000	AMOUNT
cmi4ajlqc005kk1jvyq5eox5a	2	171000	342000	2025-11-18 08:07:47.652	2025-11-18 08:07:47.652	ord_1763453267639	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmi5ak2jc005mk1jvvwx5z8k5	5	350000	1750000	2025-11-19 00:55:55.608	2025-11-19 00:55:55.608	ord_1763513755586	cmgn5qru0000lk1ymo5dieyhf	4000	AMOUNT
cmi5ak2jh005ok1jv3zjjfbf7	25	207000	5175000	2025-11-19 00:55:55.614	2025-11-19 00:55:55.614	ord_1763513755586	cmgn5psn6000jk1ym0nm9ul1z	3000	AMOUNT
cmi5ak2jk005qk1jvnrf60h9u	10	171000	1710000	2025-11-19 00:55:55.616	2025-11-19 00:55:55.616	ord_1763513755586	cmgn5lj74000fk1ymc1j8l0b1	2000	AMOUNT
cmi5h89ya00ghk1jv4f87jkvj	10	207000	2070000	2025-11-19 04:02:42.659	2025-11-19 04:02:42.659	ord_1763524962651	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi5h93tt00gjk1jv8z2bvvd5	50	350000	17500000	2025-11-19 04:03:21.378	2025-11-19 04:03:21.378	ord_1763525001373	cmgn5qru0000lk1ymo5dieyhf	6000	AMOUNT
cmi5hf1jz00gok1jvrpcgebq0	1	350000	350000	2025-11-19 04:07:58.368	2025-11-19 04:07:58.368	ord_1763525278351	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmi5hf1k500gqk1jveatywl4u	5	207000	1035000	2025-11-19 04:07:58.373	2025-11-19 04:07:58.373	ord_1763525278351	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi5hqams00gzk1jvjdsqtd15	1	207000	207000	2025-11-19 04:16:43.349	2025-11-19 04:16:43.349	ord_1763525803341	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi5i4dkk00hak1jv4rk4llqu	10	207000	2070000	2025-11-19 04:27:40.34	2025-11-19 04:27:40.34	ord_1763526460332	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi5i4dkr00hck1jv9eevxeca	1	350000	350000	2025-11-19 04:27:40.348	2025-11-19 04:27:40.348	ord_1763526460332	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmi5is3kb00hlk1jvl3ch268j	2	207000	414000	2025-11-19 04:46:07.115	2025-11-19 04:46:07.115	ord_1763527567109	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi5it4a000hnk1jvwyoaf4zm	2	207000	414000	2025-11-19 04:46:54.696	2025-11-19 04:46:54.696	ord_1763527614689	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi5iuc1y00hpk1jvtu291xsv	1	350000	350000	2025-11-19 04:47:51.43	2025-11-19 04:47:51.43	ord_1763527671425	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmi5j9ngt00i5k1jvfg719o53	1	207000	207000	2025-11-19 04:59:46.061	2025-11-19 04:59:46.061	ord_1763528386052	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi5ja6us00iak1jv7bm6dmp6	15	207000	3105000	2025-11-19 05:00:11.188	2025-11-19 05:00:11.188	ord_1763526997344	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi5jlscw00ick1jv5hm0tc9r	1	207000	207000	2025-11-19 05:09:12.273	2025-11-19 05:09:12.273	ord_1763528952266	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi5jnmh200iek1jvnyrsvkg7	1	350000	350000	2025-11-19 05:10:37.959	2025-11-19 05:10:37.959	ord_1763529037952	cmgn5qru0000lk1ymo5dieyhf	3000	AMOUNT
cmi5kjws500igk1jvhckjvw48	1	207000	207000	2025-11-19 05:35:44.309	2025-11-19 05:35:44.309	ord_1763530544301	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi5kyb1i00iik1jvunz0pewc	1	350000	350000	2025-11-19 05:46:55.975	2025-11-19 05:46:55.975	ord_1763531215957	cmgn5qru0000lk1ymo5dieyhf	4000	AMOUNT
cmi5lqvh900j6k1jv2ccqbdtz	1	350000	350000	2025-11-19 06:09:08.83	2025-11-19 06:09:08.83	ord_1763532548821	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmi5lqvhj00j8k1jvyznxuv1s	4	207000	828000	2025-11-19 06:09:08.839	2025-11-19 06:09:08.839	ord_1763532548821	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi5mu90100jak1jvrftfouj9	1	350000	350000	2025-11-19 06:39:45.937	2025-11-19 06:39:45.937	ord_1763534385929	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmi5mu90800jck1jvy0sfw42w	1	207000	207000	2025-11-19 06:39:45.945	2025-11-19 06:39:45.945	ord_1763534385929	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi5mu90c00jek1jv8qmalpa9	1	171000	171000	2025-11-19 06:39:45.949	2025-11-19 06:39:45.949	ord_1763534385929	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmi5mu90i00jgk1jvw5o9nicr	1	220000	220000	2025-11-19 06:39:45.954	2025-11-19 06:39:45.954	ord_1763534385929	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmi6ucou600ozk1jvoygp0vr0	2	171000	342000	2025-11-20 02:57:49.759	2025-11-20 02:57:49.759	ord_1763607469749	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmi6ue8z400p1k1jvsvoz21yc	1	207000	207000	2025-11-20 02:59:02.512	2025-11-20 02:59:02.512	ord_1763607542508	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi6ue8z900p3k1jvxrrzve5w	1	171000	171000	2025-11-20 02:59:02.517	2025-11-20 02:59:02.517	ord_1763607542508	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmi6vp9fb00phk1jvlinv6i9t	1	350000	350000	2025-11-20 03:35:35.927	2025-11-20 03:35:35.927	ord_1763609735921	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmi6vp9fg00pjk1jvphqrwhjj	2	171000	342000	2025-11-20 03:35:35.933	2025-11-20 03:35:35.933	ord_1763609735921	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmi6vp9fi00plk1jvght4d9nj	2	207000	414000	2025-11-20 03:35:35.935	2025-11-20 03:35:35.935	ord_1763609735921	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi6wnfun00pzk1jvyv1g5wv6	1	171000	171000	2025-11-20 04:02:10.56	2025-11-20 04:02:10.56	ord_1763611330553	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmi717j4x00qnk1jvaq3i50ky	1	350000	350000	2025-11-20 06:09:46.401	2025-11-20 06:09:46.401	ord_1763618986382	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmi717j5500qpk1jvnldkucrk	1	207000	207000	2025-11-20 06:09:46.409	2025-11-20 06:09:46.409	ord_1763618986382	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi717j5800qrk1jvsgi8ey8s	1	171000	171000	2025-11-20 06:09:46.413	2025-11-20 06:09:46.413	ord_1763618986382	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmi717j5f00qtk1jvjvne7o2m	1	220000	220000	2025-11-20 06:09:46.419	2025-11-20 06:09:46.419	ord_1763618986382	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmi71i19l00qyk1jv9xym9pv9	1	171000	171000	2025-11-20 06:17:56.458	2025-11-20 06:17:56.458	ord_1763619476451	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmi81xtti00spk1jvfhwrqfn5	12	350000	4200000	2025-11-20 23:17:59.478	2025-11-20 23:17:59.478	ord_1763680679443	cmgn5qru0000lk1ymo5dieyhf	4000	AMOUNT
cmi81xttr00srk1jvevo2ovt3	2	207000	414000	2025-11-20 23:17:59.487	2025-11-20 23:17:59.487	ord_1763680679443	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi8c050h016uk1jvpyx5kedx	1	171000	171000	2025-11-21 03:59:43.458	2025-11-21 03:59:43.458	ord_1763697583452	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmi8co3i9016wk1jv4uhcoh55	2	350000	700000	2025-11-21 04:18:21.25	2025-11-21 04:18:21.25	ord_1763698701243	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmi8ey58h017ik1jv9id9ft2h	30	207000	6210000	2025-11-21 05:22:09.282	2025-11-21 05:22:09.282	ord_1763702529262	cmgn5psn6000jk1ym0nm9ul1z	4500	AMOUNT
cmi8fedjc017nk1jvyf2lvq36	3	207000	621000	2025-11-21 05:34:46.537	2025-11-21 05:34:46.537	ord_1763703286528	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi8paaso000bk1pyu3w7q520	3	350000	1050000	2025-11-21 10:11:32.52	2025-11-21 10:11:32.52	ord_1763715834694	cmgn5qru0000lk1ymo5dieyhf	5000	AMOUNT
cmi8paast000dk1pyypusbi5s	5	207000	1035000	2025-11-21 10:11:32.526	2025-11-21 10:11:32.526	ord_1763715834694	cmgn5psn6000jk1ym0nm9ul1z	4000	AMOUNT
cmi8paasy000fk1pynp0f9ili	30	171000	5130000	2025-11-21 10:11:32.531	2025-11-21 10:11:32.531	ord_1763715834694	cmgn5lj74000fk1ymc1j8l0b1	3000	AMOUNT
cmi8paat3000hk1pyqwowrofe	10	220000	2200000	2025-11-21 10:11:32.535	2025-11-21 10:11:32.535	ord_1763715834694	cmgn5k1ih000dk1ymqh1dgf3w	4000	AMOUNT
cmi8paat6000jk1pywngra5fu	5	125000	625000	2025-11-21 10:11:32.539	2025-11-21 10:11:32.539	ord_1763715834694	cmgn5ikqi000bk1ymn8dmgore	1000	AMOUNT
cmi9j2dsi000qk1pyhwshey6u	5	220000	1100000	2025-11-22 00:05:11.634	2025-11-22 00:05:11.634	ord_1763769911619	cmgn5k1ih000dk1ymqh1dgf3w	1000	AMOUNT
cmi9ot313002bk1pyf8oxwca7	6	350000	2100000	2025-11-22 02:45:55.479	2025-11-22 02:45:55.479	ord_1763779555457	cmgn5qru0000lk1ymo5dieyhf	5000	AMOUNT
cmi9px8750033k1pyfg9kb1vy	2	171000	342000	2025-11-22 03:17:08.417	2025-11-22 03:17:08.417	ord_1763781428411	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmi9pyf0z0035k1pyyca4ytu2	4	171000	684000	2025-11-22 03:18:03.923	2025-11-22 03:18:03.923	ord_1763781483919	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmi9qq60b003ak1pyyx8htnyq	5	207000	1035000	2025-11-22 03:39:38.603	2025-11-22 03:39:38.603	ord_1763782778595	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmi9qq60e003ck1pya3imstag	5	220000	1100000	2025-11-22 03:39:38.607	2025-11-22 03:39:38.607	ord_1763782778595	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmi9vgsew003ok1pyv45a02b6	50	207000	10350000	2025-11-22 05:52:19.16	2025-11-22 05:52:19.16	ord_1763790739120	cmgn5psn6000jk1ym0nm9ul1z	5000	AMOUNT
cmi9vgsf4003qk1pyo8hbw392	20	171000	3420000	2025-11-22 05:52:19.168	2025-11-22 05:52:19.168	ord_1763790739120	cmgn5lj74000fk1ymc1j8l0b1	3000	AMOUNT
cmi9x6prd003uk1pygzwqca5i	30	171000	5130000	2025-11-22 06:40:28.394	2025-11-22 06:40:28.394	ord_1763793628387	cmgn5lj74000fk1ymc1j8l0b1	3000	AMOUNT
cmi9x85hc003wk1pywkce7zsd	1	207000	207000	2025-11-22 06:41:35.424	2025-11-22 06:41:35.424	ord_1763793695420	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmicpdvrb0070k1pyk1mwa5ik	1	207000	207000	2025-11-24 05:25:24.359	2025-11-24 05:25:24.359	ord_1763961924347	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmicpdvrj0072k1pydbn3yjrh	1	125000	125000	2025-11-24 05:25:24.367	2025-11-24 05:25:24.367	ord_1763961924347	cmgn5ikqi000bk1ymn8dmgore	0	AMOUNT
cmicpg9s10074k1py1ka4akoo	1	171000	171000	2025-11-24 05:27:15.842	2025-11-24 05:27:15.842	ord_1763962035823	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmicpg9s50076k1pyq5hmuxy4	1	220000	220000	2025-11-24 05:27:15.845	2025-11-24 05:27:15.845	ord_1763962035823	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmicpg9s70078k1pyfhw3sc6o	1	125000	125000	2025-11-24 05:27:15.847	2025-11-24 05:27:15.847	ord_1763962035823	cmgn5ikqi000bk1ymn8dmgore	0	AMOUNT
cmicr0fxs007ak1py4momfhxz	5	171000	855000	2025-11-24 06:10:56.56	2025-11-24 06:10:56.56	ord_1763964656550	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmicr1x47007ck1py9vtbp9q0	10	171000	1710000	2025-11-24 06:12:05.479	2025-11-24 06:12:05.479	ord_1763964725470	cmgn5lj74000fk1ymc1j8l0b1	2000	AMOUNT
cmicr3w0r007ek1pygspyzka6	2	171000	342000	2025-11-24 06:13:37.372	2025-11-24 06:13:37.372	ord_1763964817365	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmicr6et2007gk1pyyp73emzj	25	220000	5500000	2025-11-24 06:15:35.031	2025-11-24 06:15:35.031	ord_1763964935025	cmgn5k1ih000dk1ymqh1dgf3w	2000	AMOUNT
cmicrafo0007ik1py3cb1qxg1	1	207000	207000	2025-11-24 06:18:42.768	2025-11-24 06:18:42.768	ord_1763965122763	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmicsq8kg007wk1pydai9t77d	10	171000	1710000	2025-11-24 06:58:59.68	2025-11-24 06:58:59.68	ord_1763967023043	cmgn5lj74000fk1ymc1j8l0b1	3000	AMOUNT
cmicstpt40084k1pye5mmavs4	5	350000	1750000	2025-11-24 07:01:41.992	2025-11-24 07:01:41.992	ord_1763967635334	cmgn5qru0000lk1ymo5dieyhf	4000	AMOUNT
cmicstpt60086k1pyrtyhncc8	10	171000	1710000	2025-11-24 07:01:41.995	2025-11-24 07:01:41.995	ord_1763967635334	cmgn5lj74000fk1ymc1j8l0b1	2000	AMOUNT
cmicsz2fp0088k1pyklkgto8m	1	350000	350000	2025-11-24 07:05:51.638	2025-11-24 07:05:51.638	ord_1763967951631	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmicsz2ft008ak1pymps9cg1x	2	171000	342000	2025-11-24 07:05:51.641	2025-11-24 07:05:51.641	ord_1763967951631	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmict8i9n008ck1pyf8tl3b8p	3	350000	1050000	2025-11-24 07:13:12.06	2025-11-24 07:13:12.06	ord_1763968392052	cmgn5qru0000lk1ymo5dieyhf	3000	AMOUNT
cmie2mt5c00brk1py83hybbno	1	207000	207000	2025-11-25 04:24:02.064	2025-11-25 04:24:02.064	ord_1764044642038	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmie2p5kd00btk1py3c8d7edm	2	171000	342000	2025-11-25 04:25:51.469	2025-11-25 04:25:51.469	ord_1764044751462	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmie2p5kk00bvk1py3oq5nc7h	3	220000	660000	2025-11-25 04:25:51.476	2025-11-25 04:25:51.476	ord_1764044751462	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmie2q9sv00bxk1py256wy93q	5	207000	1035000	2025-11-25 04:26:43.616	2025-11-25 04:26:43.616	ord_1764044803612	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmie2wdxg00c5k1pyof610er6	1	350000	350000	2025-11-25 04:31:28.9	2025-11-25 04:31:28.9	ord_1764045088893	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmie2wdxj00c7k1py4g9p7686	4	207000	828000	2025-11-25 04:31:28.904	2025-11-25 04:31:28.904	ord_1764045088893	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmie2wdxm00c9k1pyn6w1bs60	2	220000	440000	2025-11-25 04:31:28.907	2025-11-25 04:31:28.907	ord_1764045088893	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmie322i500cbk1pyt2y46jrw	10	207000	2070000	2025-11-25 04:35:54.03	2025-11-25 04:35:54.03	ord_1764045354023	cmgn5psn6000jk1ym0nm9ul1z	0	AMOUNT
cmie322i800cdk1pyitlz886m	1	350000	350000	2025-11-25 04:35:54.033	2025-11-25 04:35:54.033	ord_1764045354023	cmgn5qru0000lk1ymo5dieyhf	3000	AMOUNT
cmieokv8x00e3k1py3xwohvwp	3	350000	1050000	2025-11-25 14:38:23.025	2025-11-25 14:38:23.025	ord_1764081503016	cmgn5qru0000lk1ymo5dieyhf	3500	AMOUNT
cmif89v2i00e5k1pyk9hkzaf2	4	350000	1400000	2025-11-25 23:49:41.897	2025-11-25 23:49:41.897	ord_1764044988987	cmgn5qru0000lk1ymo5dieyhf	4000	AMOUNT
cmif89v2r00e7k1py7d71qria	10	171000	1710000	2025-11-25 23:49:41.907	2025-11-25 23:49:41.907	ord_1764044988987	cmgn5lj74000fk1ymc1j8l0b1	2000	AMOUNT
cmif89v2t00e9k1py1ow794g5	2	125000	250000	2025-11-25 23:49:41.909	2025-11-25 23:49:41.909	ord_1764044988987	cmgn5ikqi000bk1ymn8dmgore	1000	AMOUNT
cmifgwk1600h3k1pyilh4tcvl	2	350000	700000	2025-11-26 03:51:17.611	2025-11-26 03:51:17.611	ord_1764129077596	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmifgxemz00h5k1pym1yn4sfb	2	171000	342000	2025-11-26 03:51:57.275	2025-11-26 03:51:57.275	ord_1764129117268	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmifgyr2d00h7k1py0l075nul	3	171000	513000	2025-11-26 03:53:00.038	2025-11-26 03:53:00.038	ord_1764129180031	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmifh34gm00h9k1pynpinsrlv	1	171000	171000	2025-11-26 03:56:24.023	2025-11-26 03:56:24.023	ord_1764129384018	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmifh6zia00hbk1py3wad5g1n	2	220000	440000	2025-11-26 03:59:24.226	2025-11-26 03:59:24.226	ord_1764129564220	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmifj7v4600hdk1pygbpf4z4z	10	350000	3500000	2025-11-26 04:56:04.422	2025-11-26 04:56:04.422	ord_1764132964397	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmifjq9d600hfk1pywve8s25l	2	207000	414000	2025-11-26 05:10:22.698	2025-11-26 05:10:22.698	ord_1764133822692	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmifjq9d900hhk1py8put8qz7	1	171000	171000	2025-11-26 05:10:22.701	2025-11-26 05:10:22.701	ord_1764133822692	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmifjq9da00hjk1pyug5m89ut	1	220000	220000	2025-11-26 05:10:22.703	2025-11-26 05:10:22.703	ord_1764133822692	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmifjrv7q00hlk1pyaz87b9pl	1	171000	171000	2025-11-26 05:11:37.67	2025-11-26 05:11:37.67	ord_1764133897664	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmifjunml00hnk1pyktta1bvd	5	207000	1035000	2025-11-26 05:13:47.805	2025-11-26 05:13:47.805	ord_1764134027799	cmgn5psn6000jk1ym0nm9ul1z	0	AMOUNT
cmifjunmo00hpk1py1ksfbjlr	20	171000	3420000	2025-11-26 05:13:47.809	2025-11-26 05:13:47.809	ord_1764134027799	cmgn5lj74000fk1ymc1j8l0b1	3000	AMOUNT
cmifu6bx800ijk1py8fxz8udi	3	207000	621000	2025-11-26 10:02:48.667	2025-11-26 10:02:48.667	ord_1764151368651	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmigwbq2x00mfk1pyb9n1aohp	1	207000	207000	2025-11-27 03:50:45.705	2025-11-27 03:50:45.705	ord_1764215445681	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmigwdfq400mhk1pyh3e5rz0v	1	350000	350000	2025-11-27 03:52:05.596	2025-11-27 03:52:05.596	ord_1764215525593	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmigwdfq800mjk1py4hip0jut	5	207000	1035000	2025-11-27 03:52:05.6	2025-11-27 03:52:05.6	ord_1764215525593	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmigxo6af00n8k1pyt1i0v9qe	2	350000	700000	2025-11-27 04:28:26.2	2025-11-27 04:28:26.2	ord_1764217706193	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmigxpxe600nak1py4b6i40m3	1	171000	171000	2025-11-27 04:29:47.982	2025-11-27 04:29:47.982	ord_1764217787977	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmigxpxe900nck1py67kkhqt6	1	207000	207000	2025-11-27 04:29:47.986	2025-11-27 04:29:47.986	ord_1764217787977	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmigxqyj300nek1pye7b8fc1f	10	220000	2200000	2025-11-27 04:30:36.111	2025-11-27 04:30:36.111	ord_1764217836107	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmigxqyj500ngk1pya84mosg7	2	350000	700000	2025-11-27 04:30:36.113	2025-11-27 04:30:36.113	ord_1764217836107	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmigzz8jw00pok1pylgjexzqs	1	207000	207000	2025-11-27 05:33:01.58	2025-11-27 05:33:01.58	ord_1764221581568	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmigzz8k400pqk1pynajfdviv	1	125000	125000	2025-11-27 05:33:01.588	2025-11-27 05:33:01.588	ord_1764221581568	cmgn5ikqi000bk1ymn8dmgore	0	AMOUNT
cmih80sck00qek1pyy2f1qbld	5	171000	855000	2025-11-27 09:18:10.82	2025-11-27 09:18:10.82	ord_1764235090812	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmih9f6ji00quk1py013oks9f	1	207000	207000	2025-11-27 09:57:22.014	2025-11-27 09:57:22.014	ord_1764237442007	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmii9jcjy00tek1pybddjelfy	20	350000	7000000	2025-11-28 02:48:22.606	2025-11-28 02:48:22.606	ord_1764298102598	cmgn5qru0000lk1ymo5dieyhf	4000	AMOUNT
cmiiavlml00tgk1py1arc2w5t	10	171000	1710000	2025-11-28 03:25:53.852	2025-11-28 03:25:53.852	ord_1764300353830	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmiib3iqp00tik1pyp9det51v	5	350000	1750000	2025-11-28 03:32:03.361	2025-11-28 03:32:03.361	ord_1764300723352	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmiib3iqz00tkk1pyr9jfb7lv	2	171000	342000	2025-11-28 03:32:03.372	2025-11-28 03:32:03.372	ord_1764300723352	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmiib3ir400tmk1py9vsgw4w4	1	207000	207000	2025-11-28 03:32:03.376	2025-11-28 03:32:03.376	ord_1764300723352	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmiibgw4p00u5k1pyvrk0skps	3	171000	513000	2025-11-28 03:42:27.241	2025-11-28 03:42:27.241	ord_1764301347234	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmiibjtvp00urk1pykaggn980	1	350000	350000	2025-11-28 03:44:44.293	2025-11-28 03:44:44.293	ord_1764301484285	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmiibjtvt00utk1py32obzwtl	1	207000	207000	2025-11-28 03:44:44.297	2025-11-28 03:44:44.297	ord_1764301484285	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmiibmd7v00vik1pyy8d2bysy	2	207000	414000	2025-11-28 03:46:42.668	2025-11-28 03:46:42.668	ord_1764301602663	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmiifyfrb00vvk1pydrv90iun	2	207000	414000	2025-11-28 05:48:04.295	2025-11-28 05:48:04.295	ord_1764308884288	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmiifyfrf00vxk1pypxw7cjic	2	171000	342000	2025-11-28 05:48:04.299	2025-11-28 05:48:04.299	ord_1764308884288	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmiig1atw00vzk1py6u0y4t7k	5	171000	855000	2025-11-28 05:50:17.877	2025-11-28 05:50:17.877	ord_1764309017870	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmiig3g8w00w1k1pywa8xaxqc	5	207000	1035000	2025-11-28 05:51:58.208	2025-11-28 05:51:58.208	ord_1764309118204	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmiig53rm00w3k1py0srvq0vw	5	350000	1750000	2025-11-28 05:53:15.347	2025-11-28 05:53:15.347	ord_1764309195340	cmgn5qru0000lk1ymo5dieyhf	4000	AMOUNT
cmiig53ru00w5k1pyak4mkeyt	10	207000	2070000	2025-11-28 05:53:15.354	2025-11-28 05:53:15.354	ord_1764309195340	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmiii0zad00x1k1pyqk1siz5l	3	125000	375000	2025-11-28 06:46:02.149	2025-11-28 06:46:02.149	ord_1764312362130	cmgn5ikqi000bk1ymn8dmgore	0	AMOUNT
cmijo54u700zak1py4jw3skuu	20	207000	4140000	2025-11-29 02:24:59.839	2025-11-29 02:24:59.839	ord_1764383099813	cmgn5psn6000jk1ym0nm9ul1z	3000	AMOUNT
cmijprbcb00zhk1pyowm0xhl7	20	207000	4140000	2025-11-29 03:10:14.315	2025-11-29 03:10:14.315	ord_1764385814308	cmgn5psn6000jk1ym0nm9ul1z	3000	AMOUNT
cmijprbcf00zjk1pyi1kcbyb9	20	171000	3420000	2025-11-29 03:10:14.319	2025-11-29 03:10:14.319	ord_1764385814308	cmgn5lj74000fk1ymc1j8l0b1	3000	AMOUNT
cmijtdjd90102k1pykj4tfb1w	10	171000	1710000	2025-11-29 04:51:29.997	2025-11-29 04:51:29.997	ord_1764391889991	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmijtdjdd0104k1py2a0fkkei	5	220000	1100000	2025-11-29 04:51:30.001	2025-11-29 04:51:30.001	ord_1764391889991	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmijtdjdf0106k1py44o2pcms	2	125000	250000	2025-11-29 04:51:30.003	2025-11-29 04:51:30.003	ord_1764391889991	cmgn5ikqi000bk1ymn8dmgore	1000	AMOUNT
cmijvpiwn0108k1pyvu4itpa4	30	207000	6210000	2025-11-29 05:56:48.503	2025-11-29 05:56:48.503	ord_1764395808475	cmgn5psn6000jk1ym0nm9ul1z	5000	AMOUNT
cmijz15zd011hk1pytzr1ypgo	10	171000	1710000	2025-11-29 07:29:50.474	2025-11-29 07:29:50.474	ord_1764401390463	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmildtfz5011sk1pyr725v033	5	171000	855000	2025-11-30 07:11:30.593	2025-11-30 07:11:30.593	ord_1764486690565	cmgn5lj74000fk1ymc1j8l0b1	3000	AMOUNT
cmildtfze011uk1pyw4yu98od	10	207000	2070000	2025-11-30 07:11:30.603	2025-11-30 07:11:30.603	ord_1764486690565	cmgn5psn6000jk1ym0nm9ul1z	3000	AMOUNT
cmilsfwxa012lk1py1p6vmaiq	5	350000	1750000	2025-11-30 14:00:53.615	2025-11-30 14:00:53.615	ord_1764511253604	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmilt6cjg0143k1py9i72o9dj	1	207000	207000	2025-11-30 14:21:26.908	2025-11-30 14:21:26.908	ord_1764512486899	cmgn5psn6000jk1ym0nm9ul1z	4000	AMOUNT
cmilt6cjl0145k1py1p4inu24	20	171000	3420000	2025-11-30 14:21:26.913	2025-11-30 14:21:26.913	ord_1764512486899	cmgn5lj74000fk1ymc1j8l0b1	3000	AMOUNT
cmimmw1x00154k1py82vca0js	1	207000	207000	2025-12-01 04:13:15.061	2025-12-01 04:13:15.061	ord_1764562395055	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmimmw1x40156k1pyr07a06xx	1	171000	171000	2025-12-01 04:13:15.064	2025-12-01 04:13:15.064	ord_1764562395055	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmimmy85r0158k1py4wb14v6n	1	207000	207000	2025-12-01 04:14:56.464	2025-12-01 04:14:56.464	ord_1764562496456	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmimmzvs3015ak1pyd38jyvmf	60	171000	10260000	2025-12-01 04:16:13.731	2025-12-01 04:16:13.731	ord_1764562250896	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmimmzvsc015ck1pynhuy474v	2	350000	700000	2025-12-01 04:16:13.74	2025-12-01 04:16:13.74	ord_1764562250896	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmimrv44t0165k1pykzganwjy	10	171000	1710000	2025-12-01 06:32:29.357	2025-12-01 06:32:29.357	ord_1764570749340	cmgn5lj74000fk1ymc1j8l0b1	2000	AMOUNT
cmimrwqgd0167k1pyu9g2dc6d	5	350000	1750000	2025-12-01 06:33:44.941	2025-12-01 06:33:44.941	ord_1764570824934	cmgn5qru0000lk1ymo5dieyhf	3000	AMOUNT
cmimrwqgj0169k1pymb5w543c	10	207000	2070000	2025-12-01 06:33:44.947	2025-12-01 06:33:44.947	ord_1764570824934	cmgn5psn6000jk1ym0nm9ul1z	3000	AMOUNT
cmintl6hr016tk1py7lqqr02a	1	350000	350000	2025-12-02 00:08:31.262	2025-12-02 00:08:31.262	ord_1764634111211	cmgn5qru0000lk1ymo5dieyhf	3000	AMOUNT
cminynl1x018ak1py6txgr8pn	1	350000	350000	2025-12-02 02:30:21.525	2025-12-02 02:30:21.525	ord_1764642621517	cmgn5qru0000lk1ymo5dieyhf	4000	AMOUNT
cminzg88x018ck1pyof2ytd2j	1	350000	350000	2025-12-02 02:52:37.953	2025-12-02 02:52:37.953	ord_1764643957947	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cminzg890018ek1pyoekduy0l	1	220000	220000	2025-12-02 02:52:37.957	2025-12-02 02:52:37.957	ord_1764643957947	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmio0eg9u019ak1py81tuvajw	2	350000	700000	2025-12-02 03:19:14.658	2025-12-02 03:19:14.658	ord_1764645554652	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmio0eg9z019ck1pykc8eqvpc	20	207000	4140000	2025-12-02 03:19:14.663	2025-12-02 03:19:14.663	ord_1764645554652	cmgn5psn6000jk1ym0nm9ul1z	4000	AMOUNT
cmio0exib019ek1pyoa2s867p	3	350000	1050000	2025-12-02 03:19:36.995	2025-12-02 03:19:36.995	ord_1764645576989	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmio2fpzr019wk1py5eqc501p	2	350000	700000	2025-12-02 04:16:13.143	2025-12-02 04:16:13.143	ord_1764648973133	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmio2fpzw019yk1pypp0uoqje	2	207000	414000	2025-12-02 04:16:13.149	2025-12-02 04:16:13.149	ord_1764648973133	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmio2fpzz01a0k1pysxg7ltgc	2	171000	342000	2025-12-02 04:16:13.151	2025-12-02 04:16:13.151	ord_1764648973133	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmio2fq0101a2k1pyqmtths3s	4	220000	880000	2025-12-02 04:16:13.154	2025-12-02 04:16:13.154	ord_1764648973133	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmio2gl3l01a4k1pyi5ucgz30	15	207000	3105000	2025-12-02 04:16:53.458	2025-12-02 04:16:53.458	ord_1764649013454	cmgn5psn6000jk1ym0nm9ul1z	4000	AMOUNT
cmio2gl3n01a6k1pyu1s1tgdg	5	171000	855000	2025-12-02 04:16:53.46	2025-12-02 04:16:53.46	ord_1764649013454	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmio5f6k901a8k1pyto1brqrj	5	171000	855000	2025-12-02 05:39:46.809	2025-12-02 05:39:46.809	ord_1764653986779	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmio5f6kl01aak1py2hnf8zqv	5	207000	1035000	2025-12-02 05:39:46.821	2025-12-02 05:39:46.821	ord_1764653986779	cmgn5psn6000jk1ym0nm9ul1z	3000	AMOUNT
cmio6e92z01ack1pyr90z87qm	1	171000	171000	2025-12-02 06:07:03.036	2025-12-02 06:07:03.036	ord_1764655623023	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmiohsf4t01bok1pyfbyl0950	5	350000	1750000	2025-12-02 11:25:59.837	2025-12-02 11:25:59.837	ord_1764674759806	cmgn5qru0000lk1ymo5dieyhf	4000	AMOUNT
cmiohsf5201bqk1py4npvd00o	10	207000	2070000	2025-12-02 11:25:59.846	2025-12-02 11:25:59.846	ord_1764674759806	cmgn5psn6000jk1ym0nm9ul1z	3000	AMOUNT
cmiohsf5901bsk1pymtls8jnt	10	171000	1710000	2025-12-02 11:25:59.854	2025-12-02 11:25:59.854	ord_1764674759806	cmgn5lj74000fk1ymc1j8l0b1	3000	AMOUNT
cmipj2tae01fak1pyuvrogw9b	1	350000	350000	2025-12-03 04:49:50.534	2025-12-03 04:49:50.534	ord_1764737390517	cmgn5qru0000lk1ymo5dieyhf	2000	AMOUNT
cmipj3d9401fck1pylekrypic	5	207000	1035000	2025-12-03 04:50:16.408	2025-12-03 04:50:16.408	ord_1764737416402	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmipj3vie01fek1pyehd021jo	2	207000	414000	2025-12-03 04:50:40.07	2025-12-03 04:50:40.07	ord_1764737440066	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmipj597f01fgk1pyq6s3rthr	1	207000	207000	2025-12-03 04:51:44.475	2025-12-03 04:51:44.475	ord_1764737504471	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmiplbsrs01fik1pyhxyq4fr8	1	207000	207000	2025-12-03 05:52:49	2025-12-03 05:52:49	ord_1764741168989	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmiq4unm101hnk1pyn3mzigws	5	207000	1035000	2025-12-03 14:59:21.48	2025-12-03 14:59:21.48	ord_1764773961447	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmiq4unmc01hpk1pyh3mne9aw	2	220000	440000	2025-12-03 14:59:21.493	2025-12-03 14:59:21.493	ord_1764773961447	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmiq4xfnd01hrk1pyet17d8k4	3	171000	513000	2025-12-03 15:01:31.13	2025-12-03 15:01:31.13	ord_1764774091121	cmgn5lj74000fk1ymc1j8l0b1	1000	AMOUNT
cmiq56rj701htk1py7ijq9ygg	10	350000	3500000	2025-12-03 15:08:46.435	2025-12-03 15:08:46.435	ord_1764774526429	cmgn5qru0000lk1ymo5dieyhf	5000	AMOUNT
cmiq56rjb01hvk1pya54xm0sw	10	207000	2070000	2025-12-03 15:08:46.44	2025-12-03 15:08:46.44	ord_1764774526429	cmgn5psn6000jk1ym0nm9ul1z	0	AMOUNT
cmiq56rje01hxk1pyjx66f784	40	171000	6840000	2025-12-03 15:08:46.443	2025-12-03 15:08:46.443	ord_1764774526429	cmgn5lj74000fk1ymc1j8l0b1	3000	AMOUNT
cmiq56rjg01hzk1pyz8utfo60	5	220000	1100000	2025-12-03 15:08:46.445	2025-12-03 15:08:46.445	ord_1764774526429	cmgn5k1ih000dk1ymqh1dgf3w	4000	AMOUNT
cmiqradnj01j9k1pyhxzek4wg	5	207000	1035000	2025-12-04 01:27:26.623	2025-12-04 01:27:26.623	ord_1764811646616	cmgn5psn6000jk1ym0nm9ul1z	2000	AMOUNT
cmiqradno01jbk1py8yun67ck	2	220000	440000	2025-12-04 01:27:26.628	2025-12-04 01:27:26.628	ord_1764811646616	cmgn5k1ih000dk1ymqh1dgf3w	0	AMOUNT
cmiqrdhdm01l4k1pyxzndckwr	3	207000	621000	2025-12-04 01:29:51.418	2025-12-04 01:29:51.418	ord_1764811791412	cmgn5psn6000jk1ym0nm9ul1z	4000	AMOUNT
cmir2kjil01p7k1pygqehawab	2	223000	446000	2025-12-04 06:43:16.557	2025-12-04 06:43:16.557	ord_1764830596542	cmgn5k1ih000dk1ymqh1dgf3w	3000	AMOUNT
cmir2lego01p9k1pyq2dae8a0	2	210000	420000	2025-12-04 06:43:56.665	2025-12-04 06:43:56.665	ord_1764830636660	cmgn5psn6000jk1ym0nm9ul1z	5000	AMOUNT
cmir4lorq01pbk1py9umdnomj	50	210000	10500000	2025-12-04 07:40:09.254	2025-12-04 07:40:09.254	ord_1764834009232	cmgn5psn6000jk1ym0nm9ul1z	7000	AMOUNT
cmir6s8oi01qak1py2ye29c7n	10	210000	2100000	2025-12-04 08:41:14.226	2025-12-04 08:41:14.226	ord_1764837674216	cmgn5psn6000jk1ym0nm9ul1z	5000	AMOUNT
cmir6vcsh01qek1pyvndobe36	1	125000	125000	2025-12-04 08:43:39.522	2025-12-04 08:43:39.522	ord_1764837819516	cmgn5ikqi000bk1ymn8dmgore	1000	AMOUNT
cmir6vcsk01qgk1py39ouusqn	2	223000	446000	2025-12-04 08:43:39.525	2025-12-04 08:43:39.525	ord_1764837819516	cmgn5k1ih000dk1ymqh1dgf3w	3000	AMOUNT
cmir6y7k601qik1pytcuiwkxh	1	223000	223000	2025-12-04 08:45:52.71	2025-12-04 08:45:52.71	ord_1764837952703	cmgn5k1ih000dk1ymqh1dgf3w	3000	AMOUNT
cmir70lay01qkk1py8rc3t05u	10	210000	2100000	2025-12-04 08:47:43.834	2025-12-04 08:47:43.834	ord_1764838063829	cmgn5psn6000jk1ym0nm9ul1z	5000	AMOUNT
cmir70lb101qmk1py3zoo1j33	5	175000	875000	2025-12-04 08:47:43.838	2025-12-04 08:47:43.838	ord_1764838063829	cmgn5lj74000fk1ymc1j8l0b1	5000	AMOUNT
cmir84rpm01rok1py53y0dtym	2	223000	446000	2025-12-04 09:18:58.378	2025-12-04 09:18:58.378	ord_1764839938372	cmgn5k1ih000dk1ymqh1dgf3w	3000	AMOUNT
cmirdudq001u0k1pys4ivgisb	3	353000	1059000	2025-12-04 11:58:51.384	2025-12-04 11:58:51.384	ord_1764849531373	cmgn5qru0000lk1ymo5dieyhf	6000	AMOUNT
cmirdudq501u2k1pyitgfk23r	5	210000	1050000	2025-12-04 11:58:51.39	2025-12-04 11:58:51.39	ord_1764849531373	cmgn5psn6000jk1ym0nm9ul1z	5000	AMOUNT
cmis3z08701u4k1py2hzmm3rb	20	210000	4200000	2025-12-05 00:10:17.19	2025-12-05 00:10:17.19	ord_1764893417149	cmgn5psn6000jk1ym0nm9ul1z	6000	AMOUNT
cmisigjgk01vsk1pyagqdilri	30	175000	5250000	2025-12-05 06:55:49.891	2025-12-05 06:55:49.891	ord_1764917749854	cmgn5lj74000fk1ymc1j8l0b1	7000	AMOUNT
cmit00lgp01wzk1pyb1rlkl72	10	353000	3530000	2025-12-05 15:07:19.081	2025-12-05 15:07:19.081	ord_1764947238977	cmgn5qru0000lk1ymo5dieyhf	6000	AMOUNT
cmit0dw5i01x1k1pygwgj01t7	30	175000	5250000	2025-12-05 15:17:39.463	2025-12-05 15:17:39.463	ord_1764947859452	cmgn5lj74000fk1ymc1j8l0b1	7000	AMOUNT
cmit0dw5r01x3k1pyd2efwme1	7	125000	875000	2025-12-05 15:17:39.471	2025-12-05 15:17:39.471	ord_1764947859452	cmgn5ikqi000bk1ymn8dmgore	1000	AMOUNT
cmit0dw5w01x5k1pyauy4dtu8	1	353000	353000	2025-12-05 15:17:39.476	2025-12-05 15:17:39.476	ord_1764947859452	cmgn5qru0000lk1ymo5dieyhf	7000	AMOUNT
cmit0dw5x01x7k1pyw42t46w7	20	210000	4200000	2025-12-05 15:17:39.478	2025-12-05 15:17:39.478	ord_1764947859452	cmgn5psn6000jk1ym0nm9ul1z	7000	AMOUNT
cmit0dw6201x9k1pyennxtle4	5	223000	1115000	2025-12-05 15:17:39.481	2025-12-05 15:17:39.481	ord_1764947859452	cmgn5k1ih000dk1ymqh1dgf3w	5000	AMOUNT
cmitpq1wm000mk16orp8gmydc	100	210000	21000000	2025-12-06 03:06:57.189	2025-12-06 03:06:57.189	ord_1764990417093	cmgn5psn6000jk1ym0nm9ul1z	6000	AMOUNT
cmitrqgc0000ok16o192m41hf	2	175000	350000	2025-12-06 04:03:15.12	2025-12-06 04:03:15.12	ord_1764993794125	cmgn5lj74000fk1ymc1j8l0b1	5000	AMOUNT
cmitrrkot000qk16on3pog8cp	2	353000	706000	2025-12-06 04:04:07.422	2025-12-06 04:04:07.422	ord_1764993847223	cmgn5qru0000lk1ymo5dieyhf	5000	AMOUNT
cmitrsvu7000sk16o18y9a68q	5	353000	1765000	2025-12-06 04:05:08.527	2025-12-06 04:05:08.527	ord_1764993908422	cmgn5qru0000lk1ymo5dieyhf	5000	AMOUNT
cmitrsvub000uk16ozc3m09ox	2	210000	420000	2025-12-06 04:05:08.531	2025-12-06 04:05:08.531	ord_1764993908422	cmgn5psn6000jk1ym0nm9ul1z	5000	AMOUNT
cmitrsvud000wk16oo7kbkq3x	1	223000	223000	2025-12-06 04:05:08.533	2025-12-06 04:05:08.533	ord_1764993908422	cmgn5k1ih000dk1ymqh1dgf3w	3000	AMOUNT
cmitu7gtk000yk16ozlfv39fb	2	210000	420000	2025-12-06 05:12:28.133	2025-12-06 05:12:28.133	ord_1764997947931	cmgn5psn6000jk1ym0nm9ul1z	5000	AMOUNT
cmituaunm0010k16o54clu4jf	10	175000	1750000	2025-12-06 05:15:06.034	2025-12-06 05:15:06.034	ord_1764998105640	cmgn5lj74000fk1ymc1j8l0b1	5000	AMOUNT
cmiu0aten0012k16ok9e4zyu3	10	353000	3530000	2025-12-06 08:03:02.111	2025-12-06 08:03:02.111	ord_1765008181312	cmgn5qru0000lk1ymo5dieyhf	7000	AMOUNT
cmiv6sivd0016k16o13000gnu	100	210000	21000000	2025-12-07 03:52:32.138	2025-12-07 03:52:32.138	ord_1765079551632	cmgn5psn6000jk1ym0nm9ul1z	7500	AMOUNT
cmivf4anp0018k16o895rg8dy	20	210000	4200000	2025-12-07 07:45:38.293	2025-12-07 07:45:38.293	ord_1765093536194	cmgn5psn6000jk1ym0nm9ul1z	6000	AMOUNT
cmivf4bcv001ak16old1qppxk	25	175000	4375000	2025-12-07 07:45:39.199	2025-12-07 07:45:39.199	ord_1765093536194	cmgn5lj74000fk1ymc1j8l0b1	7000	AMOUNT
cmivv35c0001ck16o8ixkgtr8	5	353000	1765000	2025-12-07 15:12:38.592	2025-12-07 15:12:38.592	ord_1765120357890	cmgn5qru0000lk1ymo5dieyhf	7000	AMOUNT
cmivv35eu001ek16o4titokov	10	175000	1750000	2025-12-07 15:12:38.694	2025-12-07 15:12:38.694	ord_1765120357890	cmgn5lj74000fk1ymc1j8l0b1	5000	AMOUNT
cmiwimdfk004ak17nyn33yepj	3	353000	1059000	2025-12-08 02:11:26.72	2025-12-08 02:11:26.72	ord_1765159886711	cmgn5qru0000lk1ymo5dieyhf	6000	AMOUNT
cmiwqyhnm005hk17nupovm8kz	15	175000	2625000	2025-12-08 06:04:48.994	2025-12-08 06:04:48.994	ord_1765173888964	cmgn5lj74000fk1ymc1j8l0b1	5000	AMOUNT
cmiwr2h8b0060k17nj6qkc88k	1	175000	175000	2025-12-08 06:07:55.067	2025-12-08 06:07:55.067	ord_1765174074976	cmgn5lj74000fk1ymc1j8l0b1	0	AMOUNT
cmiws83sy006mk17n3x9k8tp3	10	223000	2230000	2025-12-08 06:40:17.218	2025-12-08 06:40:17.218	ord_1765176017183	cmgn5k1ih000dk1ymqh1dgf3w	3000	AMOUNT
cmixwfj710010k1kvvm8gfj18	8	223000	1784000	2025-12-09 01:25:48.397	2025-12-09 01:25:48.397	ord_1765243548195	cmgn5k1ih000dk1ymqh1dgf3w	3000	AMOUNT
cmixwl8z3001bk1kvy8l0hhm4	1	175000	175000	2025-12-09 01:30:15.087	2025-12-09 01:30:15.087	ord_1765243814691	cmgn5lj74000fk1ymc1j8l0b1	2000	AMOUNT
cmixwl8z9001dk1kvdrmp3up7	1	353000	353000	2025-12-09 01:30:15.094	2025-12-09 01:30:15.094	ord_1765243814691	cmgn5qru0000lk1ymo5dieyhf	5000	AMOUNT
cmixwl94r001fk1kvzyl906ph	2	223000	446000	2025-12-09 01:30:15.291	2025-12-09 01:30:15.291	ord_1765243814691	cmgn5k1ih000dk1ymqh1dgf3w	3000	AMOUNT
cmiy3ve7x0026k1kv3gsnkrur	20	175000	3500000	2025-12-09 04:54:05.757	2025-12-09 04:54:05.757	ord_1765256045451	cmgn5lj74000fk1ymc1j8l0b1	3000	AMOUNT
cmiy3yhpv0028k1kvc1u6d0fs	1	210000	210000	2025-12-09 04:56:30.26	2025-12-09 04:56:30.26	ord_1765256190255	cmgn5psn6000jk1ym0nm9ul1z	3000	AMOUNT
cmiy3yhsi002ak1kvkf0fj32w	2	175000	350000	2025-12-09 04:56:30.354	2025-12-09 04:56:30.354	ord_1765256190255	cmgn5lj74000fk1ymc1j8l0b1	0	AMOUNT
cmiy6n4l2002ck1kvcbnv3v5i	50	223000	11150000	2025-12-09 06:11:38.87	2025-12-09 06:11:38.87	ord_1765260698842	cmgn5k1ih000dk1ymqh1dgf3w	5000	AMOUNT
cmiy6ojpd002ek1kvvn8ykw6c	40	210000	8400000	2025-12-09 06:12:45.122	2025-12-09 06:12:45.122	ord_1765260765116	cmgn5psn6000jk1ym0nm9ul1z	5000	AMOUNT
\.


--
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.orders (id, "orderNumber", "orderDate", "deliveryDate", status, "totalAmount", notes, "createdAt", "updatedAt", "customerId", "salesId", "adminNotes", "canceledAt", "completedAt", "confirmedAt", "confirmedBy", "requiresConfirmation", "deliveryAddress", "deliveryCity", "deliveryNotesOrder", "deliveryPostalCode", discount, "shippingCost", "dueDate", "discountType", "paymentDeadline", "paymentType", "discountUnit", "totalDiscount", subtotal) FROM stdin;
ord_1762742591687	ORD-202511-007	2025-11-10 02:43:11.687	\N	COMPLETED	170000	\N	2025-11-10 02:43:11.688	2025-11-12 13:37:50.439	cmhsjdj1x002wk1fno0kch49x	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-12 13:37:50.438	\N	\N	t	Kh moh toha	\N	\N	\N	0	0	2025-11-11 00:00:00	OVERALL	2025-11-11 00:00:00	DEFERRED	AMOUNT	1000	171000
ord_1762836726634	ORD-202511-018	2025-11-11 04:52:06.634	\N	COMPLETED	220000	\N	2025-11-11 04:52:06.634	2025-11-12 13:43:07.184	cust_1762836726631	sales123	\N	\N	2025-11-12 13:43:07.183	\N	\N	t	Ps tonaan	\N	\N	\N	0	0	2025-11-11 04:52:06.634	OVERALL	\N	IMMEDIATE	AMOUNT	0	220000
ord_1762860381924	ORD-202511-019	2025-11-11 11:26:21.924	\N	COMPLETED	8250000	Net 7 hari	2025-11-11 11:26:21.926	2025-11-27 09:37:25.705	cust_1762860381887	sales123	\N	\N	2025-11-27 09:37:25.704	\N	\N	t	Kemayoran	\N	\N	\N	0	0	2025-11-18 00:00:00	OVERALL	2025-11-18 00:00:00	DEFERRED	AMOUNT	300000	8550000
ord_1762860491018	ORD-202511-020	2025-11-11 11:28:11.018	\N	COMPLETED	840000	\N	2025-11-11 11:28:11.019	2025-11-12 13:42:09.135	cust_1762860491015	sales123	\N	\N	2025-11-12 13:42:09.135	\N	\N	t	Sepuluh dalam	\N	\N	\N	0	0	2025-11-11 11:28:11.018	OVERALL	\N	IMMEDIATE	AMOUNT	15000	855000
ord_1762921906642	ORD-202511-023	2025-11-12 04:31:46.642	\N	COMPLETED	516000	\N	2025-11-12 04:31:46.643	2025-11-18 01:11:46.164	cmhvi51xz001hk1gwmkz9cst5	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-18 01:11:46.163	\N	\N	t	Ps galis	\N	\N	\N	0	0	2025-11-13 00:00:00	OVERALL	2025-11-13 00:00:00	DEFERRED	AMOUNT	1000	517000
ord_1762689962744	ORD-202511-004	2025-11-09 12:06:02.744	\N	COMPLETED	3140000	\N	2025-11-09 12:06:02.745	2025-11-10 07:08:53.028	cust_1762689962733	sales123	\N	\N	2025-11-10 07:08:53.027	\N	\N	t	Galis	\N	\N	\N	0	0	2025-11-09 12:06:02.744	OVERALL	\N	IMMEDIATE	AMOUNT	10000	3150000
ord_1762742297758	ORD-202511-005	2025-11-10 02:38:17.758	\N	CANCELLED	170000	\N	2025-11-10 02:38:17.759	2025-11-29 04:25:44.194	cmhsj4jpn002mk1fnymp3ht0n	cmgm46vmj0001k1ymlswtaj4j	\N	2025-11-29 04:25:44.194	\N	\N	\N	t	Halim perdana kusuma	\N	\N	\N	100110000000	0	2025-11-11 00:00:00	OVERALL	2025-11-11 00:00:00	DEFERRED	AMOUNT	1000	171000
ord_1762836327249	ORD-202511-016	2025-11-11 04:45:27.249	\N	COMPLETED	340000	\N	2025-11-11 04:45:27.25	2025-11-12 13:38:47.797	cmhu37cfy006rk1fnifvb37z2	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-12 13:38:47.796	\N	\N	t	Ps tonaan	\N	\N	\N	0	0	2025-11-12 00:00:00	OVERALL	2025-11-12 00:00:00	DEFERRED	AMOUNT	2000	342000
ord_1762836527436	ORD-202511-017	2025-11-11 04:48:47.436	\N	COMPLETED	440000	\N	2025-11-11 04:48:47.437	2025-11-12 13:39:56.412	cust_1762836527433	sales123	\N	\N	2025-11-12 13:39:56.412	\N	\N	t	Ps tonaan	\N	\N	\N	0	0	2025-11-11 04:48:47.436	OVERALL	\N	IMMEDIATE	AMOUNT	0	440000
ord_1762835004173	ORD-202511-014	2025-11-11 04:23:24.173	\N	COMPLETED	440000	\N	2025-11-11 04:23:24.174	2025-11-12 13:40:44.867	cmhu2f766006hk1fnkwem8k4k	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-12 13:40:44.867	\N	\N	t	Ps tonaan	\N	\N	\N	0	0	2025-11-12 00:00:00	OVERALL	2025-11-12 00:00:00	DEFERRED	AMOUNT	0	440000
ord_1762835704801	ORD-202511-015	2025-11-11 04:35:04.801	\N	COMPLETED	170000	\N	2025-11-11 04:35:04.802	2025-11-12 13:42:37.533	cmhu2u2x8006mk1fn8k4upko7	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-12 13:42:37.532	\N	\N	t	Glegge	\N	\N	\N	0	0	2025-11-12 00:00:00	OVERALL	2025-11-12 00:00:00	DEFERRED	AMOUNT	1000	171000
ord_1762689812447	ORD-202511-003	2025-11-09 12:03:32.447	\N	COMPLETED	2180000	\N	2025-11-09 12:03:32.448	2025-11-11 05:26:03.625	cust_1762689812440	sales123	\N	\N	2025-11-11 05:26:03.624	\N	\N	t	Tanah merah	\N	\N	\N	0	0	2025-11-09 12:03:32.447	OVERALL	\N	IMMEDIATE	AMOUNT	20000	2200000
ord_1762764039981	ORD-202511-011	2025-11-10 08:40:39.981	\N	COMPLETED	170000	\N	2025-11-10 08:40:39.982	2025-11-12 01:55:54.214	cmhsj4jpn002mk1fnymp3ht0n	cmgm46vmj0001k1ymlswtaj4j	\N	2025-11-11 01:48:21.441	2025-11-12 01:55:54.213	\N	\N	t	Halim perdana kusuma	\N	\N	\N	0	0	2025-11-11 00:00:00	OVERALL	2025-11-11 00:00:00	DEFERRED	AMOUNT	1000	171000
ord_1762832752191	ORD-202511-013	2025-11-11 03:45:52.191	\N	COMPLETED	205000	\N	2025-11-11 03:45:52.192	2025-11-12 13:43:38.269	cmhu12e6n006ck1fnkk9njl21	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-12 13:43:38.268	\N	\N	t	Perum besel	\N	\N	\N	0	0	2025-11-12 00:00:00	OVERALL	2025-11-12 00:00:00	DEFERRED	AMOUNT	0	205000
ord_1762937850287	ORD-202511-027	2025-11-12 08:57:30.287	\N	COMPLETED	5510000	\N	2025-11-12 08:57:30.288	2025-11-29 08:13:45.653	cust_1762937850281	sales123	\N	\N	2025-11-29 08:13:45.652	\N	\N	t	Tanah merah	\N	\N	\N	0	0	2025-11-19 00:00:00	OVERALL	2025-11-19 00:00:00	DEFERRED	AMOUNT	60000	5570000
ord_1762938011998	ORD-202511-028	2025-11-12 09:00:11.998	\N	COMPLETED	3460000	\N	2025-11-12 09:00:11.999	2025-11-27 14:42:00.338	cust_1762938011992	sales123	\N	\N	2025-11-27 14:42:00.337	\N	\N	t	Tanah merah	\N	\N	\N	0	0	2025-11-19 00:00:00	OVERALL	2025-11-19 00:00:00	DEFERRED	AMOUNT	40000	3500000
ord_1762936988662	ORD-202511-026	2025-11-12 08:43:08.662	\N	COMPLETED	28795000	\N	2025-11-12 08:43:08.663	2025-11-18 04:08:55.785	cmhvr28ol0026k1gwesxujj4b	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-18 04:08:55.784	\N	\N	t	Depan ps galis	\N	\N	\N	0	0	2025-11-13 00:00:00	OVERALL	2025-11-13 00:00:00	DEFERRED	AMOUNT	235000	29030000
ord_1762832094539	ORD-202511-012	2025-11-11 03:34:54.539	\N	COMPLETED	170000	\N	2025-11-11 03:34:54.54	2025-11-12 13:41:18.818	cust_1762832094531	sales123	\N	\N	2025-11-12 13:41:18.818	\N	\N	t	Naroan	\N	\N	\N	0	0	2025-11-11 03:34:54.539	OVERALL	\N	IMMEDIATE	AMOUNT	1000	171000
ord_1762742441856	ORD-202511-006	2025-11-10 02:40:41.856	\N	COMPLETED	220000	\N	2025-11-10 02:40:41.857	2025-11-12 13:37:08.658	cmhsjanit002rk1fn8oeko17g	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-12 13:37:08.657	\N	\N	t	Hasyim asyari	\N	\N	\N	0	0	2025-11-11 00:00:00	OVERALL	2025-11-11 00:00:00	DEFERRED	AMOUNT	0	220000
ord_1762742689327	ORD-202511-008	2025-11-10 02:44:49.327	\N	COMPLETED	1025000	\N	2025-11-10 02:44:49.328	2025-11-12 13:37:22.59	cmhsjgej00031k1fncbl6u7vv	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-12 13:37:22.589	\N	\N	t	Raya bancaran	\N	\N	\N	0	0	2025-11-11 00:00:00	OVERALL	2025-11-11 00:00:00	DEFERRED	AMOUNT	0	1025000
ord_1762743491602	ORD-202511-009	2025-11-10 02:58:11.602	\N	COMPLETED	170000	\N	2025-11-10 02:58:11.603	2025-11-12 13:37:37.02	cmhsjxi9s0038k1fnhou7h10q	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-12 13:37:37.02	\N	\N	t	Pasar sore pocokan	\N	\N	\N	0	0	2025-11-11 00:00:00	OVERALL	2025-11-11 00:00:00	DEFERRED	AMOUNT	1000	171000
ord_1762989975392	ORD-202511-030	2025-11-12 23:26:15.392	\N	COMPLETED	440000	\N	2025-11-12 23:26:15.392	2025-11-18 01:12:22.332	cust_1762989975381	sales123	\N	\N	2025-11-18 01:12:22.331	\N	\N	t	Sreseh	\N	\N	\N	0	0	2025-11-12 23:26:15.392	OVERALL	\N	IMMEDIATE	AMOUNT	0	440000
ord_1762752872532	ORD-202511-010	2025-11-10 05:34:32.532	\N	COMPLETED	1371000	Net 7 hari	2025-11-10 05:34:32.533	2025-11-27 14:42:06.685	cust_1762752872515	sales123	\N	\N	2025-11-27 14:42:06.684	\N	\N	t	Raya sepuluh	\N	\N	\N	0	0	2025-11-10 05:34:32.532	OVERALL	\N	IMMEDIATE	AMOUNT	0	1371000
ord_1762672626711	ORD-202511-001	2025-11-09 07:17:06.711	\N	COMPLETED	1025000	Net 7 hari	2025-11-09 07:17:06.712	2025-11-25 02:34:28.907	cust_1762672626675	sales123	\N	\N	2025-11-25 02:34:28.906	\N	\N	t	Tanah merah	\N	\N	\N	0	0	2025-11-09 07:17:06.711	OVERALL	\N	IMMEDIATE	AMOUNT	0	1025000
ord_1763021860640	ORD-202511-033	2025-11-13 08:17:40.64	\N	COMPLETED	205000	\N	2025-11-13 08:17:40.642	2025-11-18 01:00:24.517	cust_1763021860610	sales123	\N	\N	2025-11-18 01:00:24.516	\N	\N	t	Jengkar	\N	\N	\N	0	0	2025-11-13 08:17:40.64	OVERALL	\N	IMMEDIATE	AMOUNT	2000	207000
ord_1762989875390	ORD-202511-029	2025-11-12 23:24:35.39	\N	COMPLETED	507000	\N	2025-11-12 23:24:35.392	2025-11-18 01:12:03.217	cust_1762989875348	sales123	\N	\N	2025-11-18 01:12:03.217	\N	\N	t	Sreseh	\N	\N	\N	0	0	2025-11-12 23:24:35.391	OVERALL	\N	IMMEDIATE	AMOUNT	6000	513000
ord_1762923026680	ORD-202511-024	2025-11-12 04:50:26.68	\N	COMPLETED	560000	\N	2025-11-12 04:50:26.68	2025-11-18 01:11:54.795	cmhvirvmu001qk1gw95jo61fz	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-18 01:11:54.794	\N	\N	t	Ps galis	\N	\N	\N	0	0	2025-11-13 00:00:00	OVERALL	2025-11-13 00:00:00	DEFERRED	AMOUNT	2000	562000
ord_1762926632962	ORD-202511-025	2025-11-12 05:50:32.962	\N	COMPLETED	346000	\N	2025-11-12 05:50:32.963	2025-11-15 13:40:12.54	cmhvkz334001xk1gw188smdl8	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-15 13:40:12.54	\N	\N	t	Seddeng laok	\N	\N	\N	0	0	2025-11-13 00:00:00	OVERALL	2025-11-13 00:00:00	DEFERRED	AMOUNT	0	346000
ord_1762921211049	ORD-202511-022	2025-11-12 04:20:11.049	\N	COMPLETED	205000	\N	2025-11-12 04:20:11.05	2025-11-15 13:39:37.754	cmhvhq0ui000nk1gwzyyjdetc	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-15 13:39:37.753	\N	\N	t	Ps seddeng	\N	\N	\N	0	0	2025-11-13 00:00:00	OVERALL	2025-11-13 00:00:00	DEFERRED	AMOUNT	0	205000
ord_1763002406343	ORD-202511-031	2025-11-13 02:53:26.343	\N	CANCELLED	12180000	\N	2025-11-13 02:53:26.344	2025-11-22 01:04:39.746	cmhwu311q0068k1gwrlt9hw8k	cmgm46vmj0001k1ymlswtaj4j	\N	2025-11-22 01:04:39.746	\N	\N	\N	t	Ps tonaan	\N	\N	\N	0	0	2025-11-14 00:00:00	OVERALL	2025-11-14 00:00:00	DEFERRED	AMOUNT	240000	12420000
ord_1762920708189	ORD-202511-021	2025-11-12 04:11:48.189	\N	COMPLETED	1296000	\N	2025-11-12 04:11:48.19	2025-11-15 01:53:26.973	cmhvhfqoq000ak1gwma9ononx	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-15 01:53:26.972	\N	\N	t	Ps seddeng	\N	\N	\N	0	0	2025-11-13 00:00:00	OVERALL	2025-11-13 00:00:00	DEFERRED	AMOUNT	3000	953000
ord_1763012109542	ORD-202511-032	2025-11-13 05:35:09.542	\N	COMPLETED	2405000	\N	2025-11-13 05:35:09.544	2025-11-18 01:12:17.192	cust_1763012109530	sales123	\N	\N	2025-11-18 01:12:17.192	\N	\N	t	Tanjung bumi	\N	\N	\N	0	0	2025-11-13 05:35:09.542	OVERALL	\N	IMMEDIATE	AMOUNT	2000	2407000
ord_1763183092524	ORD-202511-052	2025-11-15 05:04:52.524	\N	COMPLETED	3817000	\N	2025-11-15 05:04:52.525	2025-11-27 09:49:42.293	cust_1763183092518	sales123	\N	\N	2025-11-27 09:49:42.292	\N	\N	t	Bangkalan	\N	\N	\N	0	0	2025-11-17 00:00:00	OVERALL	2025-11-17 00:00:00	DEFERRED	AMOUNT	33000	3850000
ord_1763099471083	ORD-202511-041	2025-11-14 05:51:11.083	\N	COMPLETED	205000	\N	2025-11-14 05:51:11.084	2025-11-18 01:11:05.205	cmhydun8c00a5k1gwtns9h2zl	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-18 01:11:05.205	\N	\N	t	Ps arosbaya	\N	\N	\N	0	0	2025-11-15 00:00:00	OVERALL	2025-11-15 00:00:00	DEFERRED	AMOUNT	2000	207000
ord_1763049982487	ORD-202511-035	2025-11-13 16:06:22.487	\N	COMPLETED	205000	\N	2025-11-13 16:06:22.487	2025-11-18 01:12:10.444	cmgu7pbqz001qk1ym8dmixp2s	sales123	\N	\N	2025-11-18 01:12:10.443	\N	\N	t	Kelampis	\N	\N	\N	0	0	2025-11-13 16:06:22.487	OVERALL	\N	IMMEDIATE	AMOUNT	2000	207000
ord_1763092447759	ORD-202511-039	2025-11-14 03:54:07.759	\N	COMPLETED	220000	\N	2025-11-14 03:54:07.76	2025-11-18 01:10:51.698	cust_1763092447751	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-18 01:10:51.698	\N	\N	t	Raya tongguh	\N	\N	\N	0	0	2025-11-15 00:00:00	OVERALL	2025-11-15 00:00:00	DEFERRED	AMOUNT	0	220000
ord_1763109695714	ORD-202511-046	2025-11-14 08:41:35.714	\N	COMPLETED	850000	\N	2025-11-14 08:41:35.715	2025-11-18 01:11:15.566	cust_1763109695712	sales123	\N	\N	2025-11-18 01:11:15.565	\N	\N	t	Kombengan	\N	\N	\N	0	0	2025-11-14 08:41:35.714	OVERALL	\N	IMMEDIATE	AMOUNT	5000	855000
ord_1763090267281	ORD-202511-038	2025-11-14 03:17:47.281	\N	COMPLETED	170000	\N	2025-11-14 03:17:47.282	2025-11-18 01:10:25.541	cust_1762832094531	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-18 01:10:25.54	\N	\N	t	Naroan	\N	\N	\N	0	0	2025-11-15 00:00:00	OVERALL	2025-11-15 00:00:00	DEFERRED	AMOUNT	1000	171000
ord_1763098109110	ORD-202511-040	2025-11-14 05:28:29.11	\N	COMPLETED	2206000	\N	2025-11-14 05:28:29.111	2025-11-18 01:11:20.999	cmhyf12j700abk1gwhuck5fzk	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-18 01:11:20.999	\N	\N	t	Raya arosbaya	\N	\N	\N	0	0	2025-11-15 00:00:00	OVERALL	2025-11-15 00:00:00	DEFERRED	AMOUNT	9000	2215000
ord_1763090218392	ORD-202511-037	2025-11-14 03:16:58.392	\N	COMPLETED	205000	\N	2025-11-14 03:16:58.393	2025-11-18 01:11:36.93	cmhu12e6n006ck1fnkk9njl21	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-18 01:11:36.929	\N	\N	t	Perum besel	\N	\N	\N	0	0	2025-11-15 00:00:00	OVERALL	2025-11-15 00:00:00	DEFERRED	AMOUNT	2000	207000
ord_1763109530777	ORD-202511-045	2025-11-14 08:38:50.777	\N	COMPLETED	375000	\N	2025-11-14 08:38:50.779	2025-11-18 01:11:28.796	cust_1763109530730	sales123	\N	\N	2025-11-18 01:11:28.795	\N	\N	t	Sepuluh	\N	\N	\N	0	0	2025-11-14 08:38:50.777	OVERALL	\N	IMMEDIATE	AMOUNT	3000	378000
ord_1763099605961	ORD-202511-043	2025-11-14 05:53:25.961	\N	COMPLETED	348000	\N	2025-11-14 05:53:25.962	2025-11-18 01:10:58.241	cust_1763099605957	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-18 01:10:58.24	\N	\N	t	Ps arosbaya	\N	\N	\N	0	0	2025-11-15 00:00:00	OVERALL	2025-11-15 00:00:00	DEFERRED	AMOUNT	2000	350000
ord_1763090140961	ORD-202511-036	2025-11-14 03:15:40.961	\N	COMPLETED	350000	\N	2025-11-14 03:15:40.963	2025-11-18 01:10:44.853	cmhyaao9b009qk1gw0d1hilp6	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-18 01:10:44.852	\N	\N	t	Karang duwek	\N	\N	\N	0	0	2025-11-15 00:00:00	OVERALL	2025-11-15 00:00:00	DEFERRED	AMOUNT	0	350000
ord_1763109833295	ORD-202511-047	2025-11-14 08:43:53.295	\N	COMPLETED	3460000	\N	2025-11-14 08:43:53.296	2025-11-18 01:10:09.343	cust_1763109833288	sales123	\N	\N	2025-11-18 01:10:09.342	\N	\N	t	Katol	\N	\N	\N	0	0	2025-11-14 08:43:53.295	OVERALL	\N	IMMEDIATE	AMOUNT	40000	3500000
ord_1763101694845	ORD-202511-044	2025-11-14 06:28:14.845	\N	CANCELLED	11580000	\N	2025-11-14 06:28:14.846	2025-11-17 01:02:06.637	cust_1763101694839	sales123	\N	2025-11-17 01:02:06.636	\N	\N	\N	t	Bancaran	\N	\N	\N	0	0	2025-11-22 00:00:00	OVERALL	2025-11-22 00:00:00	DEFERRED	AMOUNT	200000	11780000
ord_1763344426584	ORD-202511-055	2025-11-17 01:53:46.584	\N	COMPLETED	1299000	\N	2025-11-17 01:53:46.584	2025-11-18 00:59:21.616	cust_1763344426578	sales123	\N	\N	2025-11-18 00:59:21.616	\N	\N	t	Galis	\N	\N	\N	0	0	2025-11-17 01:53:46.584	OVERALL	\N	IMMEDIATE	AMOUNT	22000	1321000
ord_1763362071401	ORD-202511-065	2025-11-17 06:47:51.401	\N	COMPLETED	1345000	\N	2025-11-17 06:47:51.402	2025-11-18 14:16:45.176	cust_1763362071389	sales123	\N	\N	2025-11-18 14:16:45.174	\N	\N	t	Galis, lantek	\N	\N	\N	0	0	2025-11-17 06:47:51.401	OVERALL	\N	IMMEDIATE	AMOUNT	9000	1354000
ord_1763049720939	ORD-202511-034	2025-11-13 16:02:00.94	\N	COMPLETED	3545000	\N	2025-11-13 16:02:00.942	2025-11-27 09:49:50.971	cust_1763049720888	sales123	\N	\N	2025-11-27 09:49:50.971	\N	\N	t	Tenaong	\N	\N	\N	0	0	2025-11-20 00:00:00	OVERALL	2025-11-20 00:00:00	DEFERRED	AMOUNT	55000	3600000
ord_1763192959491	ORD-202511-054	2025-11-15 07:49:19.491	\N	COMPLETED	170000	\N	2025-11-15 07:49:19.492	2025-11-18 00:59:03.561	cust_1763192959484	sales123	\N	\N	2025-11-18 00:59:03.56	\N	\N	t	Raya blega	\N	\N	\N	0	0	2025-11-15 07:49:19.491	OVERALL	\N	IMMEDIATE	AMOUNT	1000	171000
ord_1763182645816	ORD-202511-049	2025-11-15 04:57:25.816	\N	COMPLETED	13600000	\N	2025-11-15 04:57:25.82	2025-11-18 01:00:10.759	cust_1763182645805	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-18 01:00:10.758	\N	\N	t	Raya galis	\N	\N	\N	0	0	2025-11-15 04:57:25.816	OVERALL	\N	IMMEDIATE	AMOUNT	250000	13850000
ord_1763182669648	ORD-202511-050	2025-11-15 04:57:49.648	\N	COMPLETED	8600000	\N	2025-11-15 04:57:49.648	2025-11-18 00:59:49.986	cmhvr28ol0026k1gwesxujj4b	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-18 00:59:49.985	\N	\N	t	Depan ps galis	\N	\N	\N	0	0	2025-11-15 04:57:49.648	OVERALL	\N	IMMEDIATE	AMOUNT	150000	8750000
ord_1763182676719	ORD-202511-051	2025-11-15 04:57:56.719	\N	COMPLETED	1859000	\N	2025-11-15 04:57:56.72	2025-11-18 00:58:44.746	cust_1763182676715	sales123	\N	\N	2025-11-18 00:58:44.746	\N	\N	t	Cantian	\N	\N	\N	0	0	2025-11-15 04:57:56.719	OVERALL	\N	IMMEDIATE	AMOUNT	22000	1881000
ord_1763179433205	ORD-202511-048	2025-11-15 04:03:53.205	\N	COMPLETED	438000	\N	2025-11-15 04:03:53.206	2025-11-18 00:59:35.32	cust_1763179433192	sales123	\N	\N	2025-11-18 00:59:35.319	\N	\N	t	Galis Lantek	\N	\N	\N	0	0	2025-11-15 04:03:53.205	OVERALL	\N	IMMEDIATE	AMOUNT	2000	440000
ord_1763192860900	ORD-202511-053	2025-11-15 07:47:40.9	\N	COMPLETED	205000	\N	2025-11-15 07:47:40.902	2025-11-18 01:49:34.887	cust_1763021860610	sales123	\N	\N	2025-11-18 01:49:34.886	\N	\N	t	Jengkar	\N	\N	\N	0	0	2025-11-15 07:47:40.9	OVERALL	\N	IMMEDIATE	AMOUNT	2000	207000
ord_1763348409336	ORD-202511-057	2025-11-17 03:00:09.336	\N	CANCELED	1700000	CANCELLED	2025-11-17 03:00:09.337	2025-11-17 05:26:56.768	cmi2jxqm900lmk1gw6s5vfz8i	cmgm46vmj0001k1ymlswtaj4j	\N	\N	\N	\N	\N	t	Ps blega	\N	\N	\N	0	0	2025-11-17 03:00:09.336	OVERALL	\N	IMMEDIATE	AMOUNT	10000	1710000
ord_1763351577418	ORD-202511-060	2025-11-17 03:52:57.418	\N	COMPLETED	205000	\N	2025-11-17 03:52:57.419	2025-11-18 14:22:38.872	cmi2ly6gd00mwk1gwgmgio0q5	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-18 14:22:38.871	\N	\N	t	Depan ps blega	\N	\N	\N	0	0	2025-11-17 03:52:57.418	OVERALL	\N	IMMEDIATE	AMOUNT	2000	207000
ord_1763351855993	ORD-202511-061	2025-11-17 03:57:35.993	\N	COMPLETED	340000	\N	2025-11-17 03:57:35.993	2025-11-18 14:18:15.706	cmi2m442700n5k1gwthlz1tdl	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-18 14:18:15.706	\N	\N	t	Ps blega	\N	\N	\N	0	0	2025-11-17 03:57:35.993	OVERALL	\N	IMMEDIATE	AMOUNT	2000	342000
ord_1763351911051	ORD-202511-062	2025-11-17 03:58:31.051	\N	COMPLETED	696000	\N	2025-11-17 03:58:31.052	2025-11-18 14:23:25.252	cust_1763351911048	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-18 14:23:25.252	\N	\N	t	Ps blega	\N	\N	\N	0	0	2025-11-17 03:58:31.051	OVERALL	\N	IMMEDIATE	AMOUNT	4000	700000
ord_1763099511786	ORD-202511-042	2025-11-14 05:51:51.786	\N	CANCELLED	2040000	\N	2025-11-14 05:51:51.787	2025-11-21 01:54:41.545	cmhydvsac00a8k1gwimjuq7we	cmgm46vmj0001k1ymlswtaj4j	\N	2025-11-21 01:54:41.545	\N	\N	\N	t	Ps arosbaya	\N	\N	\N	0	0	2025-11-15 00:00:00	OVERALL	2025-11-15 00:00:00	DEFERRED	AMOUNT	30000	2070000
ord_1763350546868	ORD-202511-058	2025-11-17 03:35:46.868	\N	COMPLETED	1456000	\N	2025-11-17 03:35:46.869	2025-11-18 14:19:15.39	cmi2lda4z00mdk1gw035lmsz5	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-18 14:19:15.389	\N	\N	t	Ps blega	\N	\N	\N	0	0	2025-11-17 03:35:46.868	OVERALL	2025-11-17 00:00:00	IMMEDIATE	AMOUNT	8000	1050000
ord_1763352065878	ORD-202511-063	2025-11-17 04:01:05.878	\N	COMPLETED	553000	\N	2025-11-17 04:01:05.879	2025-11-18 14:22:58.402	cmi2m966s00nck1gwn2skrdap	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-18 14:22:58.401	\N	\N	t	Ps blega	\N	\N	\N	0	0	2025-11-17 04:01:05.878	OVERALL	\N	IMMEDIATE	AMOUNT	4000	557000
ord_1763362355232	ORD-202511-066	2025-11-17 06:52:35.232	\N	COMPLETED	2627000	\N	2025-11-17 06:52:35.233	2025-11-18 14:21:49.514	cust_1762689962733	sales123	\N	\N	2025-11-18 14:21:49.513	\N	\N	t	Galis	\N	\N	\N	0	0	2025-11-17 06:52:35.232	OVERALL	\N	IMMEDIATE	AMOUNT	28000	2655000
ord_1763351159074	ORD-202511-059	2025-11-17 03:45:59.074	\N	COMPLETED	1168000	\N	2025-11-17 03:45:59.075	2025-11-18 14:20:59.515	cmi2lpdww00mpk1gwrb2hud6j	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-18 14:20:59.513	\N	\N	t	Ps blega	\N	\N	\N	0	0	2025-11-17 03:45:59.074	OVERALL	\N	IMMEDIATE	AMOUNT	10000	1178000
ord_1763524962651	ORD-202511-088	2025-11-19 04:02:42.651	\N	COMPLETED	2050000	\N	2025-11-19 04:02:42.652	2025-11-27 09:56:16.54	cmi5h13s800fjk1jv4p57s3cx	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-27 09:56:16.539	\N	\N	t	Belakang BRI klampis	\N	\N	\N	0	0	2025-11-26 00:00:00	OVERALL	2025-11-26 00:00:00	DEFERRED	AMOUNT	20000	2070000
ord_1763344681101	ORD-202511-056	2025-11-17 01:58:01.101	\N	COMPLETED	1531000	\N	2025-11-17 01:58:01.103	2025-11-18 00:58:15.669	cust_1763344681096	sales123	\N	\N	2025-11-18 00:58:15.668	\N	\N	t	Dumajah timur	\N	\N	\N	0	0	2025-11-17 01:58:01.101	OVERALL	\N	IMMEDIATE	AMOUNT	24000	1555000
ord_1762673013245	ORD-202511-002	2025-11-09 07:23:33.245	\N	COMPLETED	4697000	Net 7 hari	2025-11-09 07:23:33.246	2025-11-18 01:09:51.353	cust_1762673013241	sales123	\N	\N	2025-11-18 01:09:51.352	\N	\N	t	Burneh,, Langkap	\N	\N	\N	0	0	2025-11-09 07:23:33.245	OVERALL	\N	IMMEDIATE	AMOUNT	70000	4767000
ord_1763441569985	ORD-202511-079	2025-11-18 04:52:49.985	\N	COMPLETED	205000	\N	2025-11-18 04:52:49.986	2025-11-19 14:58:54.394	cust_1763441569977	sales123	\N	\N	2025-11-19 14:58:54.393	\N	\N	t	Psr labeng	\N	\N	\N	0	0	2025-11-18 04:52:49.985	OVERALL	\N	IMMEDIATE	AMOUNT	2000	207000
ord_1763367090680	ORD-202511-070	2025-11-17 08:11:30.68	\N	PROCESSING	943000	\N	2025-11-17 08:11:30.681	2025-11-18 01:20:34.915	cust_1763367090674	sales123	\N	\N	\N	\N	\N	t	Galis	\N	\N	\N	0	0	2025-11-24 00:00:00	OVERALL	2025-11-24 00:00:00	DEFERRED	AMOUNT	5000	948000
ord_1763366756512	ORD-202511-069	2025-11-17 08:05:56.512	\N	PROCESSING	943000	\N	2025-11-17 08:05:56.513	2025-11-18 01:21:00.989	cust_1763366756508	sales123	\N	\N	\N	\N	\N	t	Tanah merah	\N	\N	\N	0	0	2025-11-24 00:00:00	OVERALL	2025-11-24 00:00:00	DEFERRED	AMOUNT	5000	948000
ord_1763453267639	ORD-202511-086	2025-11-18 08:07:47.639	\N	COMPLETED	340000	\N	2025-11-18 08:07:47.64	2025-11-19 14:58:45.121	cmi4ai38p005gk1jv2q5ytnir	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-19 14:58:45.12	\N	\N	t	Ps tanah merah	\N	\N	\N	0	0	2025-11-18 08:07:47.639	OVERALL	\N	IMMEDIATE	AMOUNT	2000	342000
ord_1763368592467	ORD-202511-071	2025-11-17 08:36:32.467	\N	COMPLETED	3450000	\N	2025-11-17 08:36:32.468	2025-11-18 14:17:58.61	cust_1763182645805	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-18 14:17:58.609	\N	\N	t	Raya galis	\N	\N	\N	0	0	2025-11-17 08:36:32.467	OVERALL	\N	IMMEDIATE	AMOUNT	50000	3500000
ord_1763366192084	ORD-202511-068	2025-11-17 07:56:32.084	\N	COMPLETED	1384000	\N	2025-11-17 07:56:32.085	2025-11-18 14:18:40.02	cust_1763366192079	sales123	\N	\N	2025-11-18 14:18:40.019	\N	\N	t	Psr blega	\N	\N	\N	0	0	2025-11-17 07:56:32.084	OVERALL	\N	IMMEDIATE	AMOUNT	16000	1400000
ord_1763354560420	ORD-202511-064	2025-11-17 04:42:40.42	\N	COMPLETED	5070000	\N	2025-11-17 04:42:40.421	2025-11-18 14:20:18.342	cmi2nqmg100nnk1gwbse8ty8c	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-18 14:20:18.341	\N	\N	t	Samping ps blega	\N	\N	\N	0	0	2025-11-17 04:42:40.42	OVERALL	\N	IMMEDIATE	AMOUNT	60000	5130000
ord_1763436909743	ORD-202511-075	2025-11-18 03:35:09.743	\N	COMPLETED	568000	\N	2025-11-18 03:35:09.744	2025-11-19 15:00:16.062	cmi40rprs000kk1jvbszv78qx	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-19 15:00:16.061	\N	\N	t	Ps trageh	\N	\N	\N	0	0	2025-11-18 03:35:09.743	OVERALL	\N	IMMEDIATE	AMOUNT	2000	570000
ord_1763364526896	ORD-202511-067	2025-11-17 07:28:46.896	\N	COMPLETED	11580000	\N	2025-11-17 07:28:46.897	2025-11-27 09:56:09.435	cust_1763101694839	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-27 09:56:09.435	\N	\N	t	Bancaran	\N	\N	\N	0	0	2025-11-24 00:00:00	OVERALL	2025-11-24 00:00:00	DEFERRED	AMOUNT	200000	11780000
ord_1763525278351	ORD-202511-090	2025-11-19 04:07:58.351	\N	COMPLETED	1373000	\N	2025-11-19 04:07:58.352	2025-11-25 02:36:23.68	cmi5he7d700gkk1jv5f1o11w4	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-25 02:36:23.68	\N	\N	t	Ps klampis	\N	\N	\N	0	0	2025-11-19 04:07:58.351	OVERALL	\N	IMMEDIATE	AMOUNT	12000	1385000
ord_1763527671425	ORD-202511-096	2025-11-19 04:47:51.425	\N	COMPLETED	348000	\N	2025-11-19 04:47:51.425	2025-11-21 09:44:58.984	cust_1763527671422	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-21 09:44:58.983	\N	\N	t	Ps klampis	\N	\N	\N	0	0	2025-11-19 04:47:51.425	OVERALL	\N	IMMEDIATE	AMOUNT	2000	350000
ord_1763437497260	ORD-202511-076	2025-11-18 03:44:57.26	\N	COMPLETED	205000	\N	2025-11-18 03:44:57.261	2025-11-19 14:59:21.237	cmi414x6b000rk1jvty17rx9g	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-19 14:59:21.237	\N	\N	t	Ps trageh	\N	\N	\N	0	0	2025-11-18 03:44:57.26	OVERALL	\N	IMMEDIATE	AMOUNT	2000	207000
ord_1763441953014	ORD-202511-082	2025-11-18 04:59:13.014	\N	CANCELLED	4797500	\N	2025-11-18 04:59:13.015	2025-11-21 01:57:32.276	cust_1763441953009	sales123	\N	2025-11-21 01:57:32.275	\N	\N	\N	t	Galis	\N	\N	\N	0	0	2025-11-18 04:59:13.014	OVERALL	\N	IMMEDIATE	AMOUNT	57500	4855000
ord_1763437649408	ORD-202511-077	2025-11-18 03:47:29.408	\N	COMPLETED	220000	\N	2025-11-18 03:47:29.41	2025-11-19 14:59:49.08	cust_1763437649404	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-19 14:59:49.08	\N	\N	t	Ps trageh	\N	\N	\N	0	0	2025-11-18 03:47:29.408	OVERALL	\N	IMMEDIATE	AMOUNT	0	220000
ord_1763437927024	ORD-202511-078	2025-11-18 03:52:07.024	\N	COMPLETED	205000	\N	2025-11-18 03:52:07.025	2025-11-19 14:59:56.006	cust_1763437927018	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-19 14:59:56.006	\N	\N	t	Ps trageh	\N	\N	\N	0	0	2025-11-18 03:52:07.024	OVERALL	\N	IMMEDIATE	AMOUNT	2000	207000
ord_1763436097738	ORD-202511-073	2025-11-18 03:21:37.738	\N	COMPLETED	1704000	\N	2025-11-18 03:21:37.739	2025-11-19 14:59:41.57	cust_1763436097732	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-19 14:59:41.569	\N	\N	t	Ps trageh	\N	\N	\N	0	0	2025-11-18 03:21:37.738	OVERALL	\N	IMMEDIATE	AMOUNT	6000	1710000
ord_1763441735817	ORD-202511-081	2025-11-18 04:55:35.817	\N	COMPLETED	1859000	\N	2025-11-18 04:55:35.818	2025-11-19 14:59:09.22	cust_1763441735813	sales123	\N	\N	2025-11-19 14:59:09.219	\N	\N	t	Psr labeng	\N	\N	\N	0	0	2025-11-18 04:55:35.817	OVERALL	\N	IMMEDIATE	AMOUNT	22000	1881000
ord_1763442103017	ORD-202511-083	2025-11-18 05:01:43.017	\N	COMPLETED	3270000	\N	2025-11-18 05:01:43.018	2025-11-19 15:00:26.476	cust_1763442103013	sales123	\N	\N	2025-11-19 15:00:26.476	\N	\N	t	Mandalay, tnh merah laok	\N	\N	\N	0	0	2025-11-18 05:01:43.017	OVERALL	\N	IMMEDIATE	AMOUNT	30000	3300000
ord_1763435526068	ORD-202511-072	2025-11-18 03:12:06.068	\N	COMPLETED	348000	\N	2025-11-18 03:12:06.069	2025-11-19 14:59:32.939	cmi3zyphv0006k1jvu8flu15k	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-19 14:59:32.939	\N	\N	t	Raya trageh	\N	\N	\N	0	0	2025-11-18 03:12:06.068	OVERALL	\N	IMMEDIATE	AMOUNT	2000	350000
ord_1763525803341	ORD-202511-091	2025-11-19 04:16:43.341	\N	COMPLETED	205000	\N	2025-11-19 04:16:43.342	2025-11-21 09:45:09.143	cmi5hpmsh00gvk1jvlzsh5w9h	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-21 09:45:09.142	\N	\N	t	Ps klampis	\N	\N	\N	0	0	2025-11-19 04:16:43.341	OVERALL	\N	IMMEDIATE	AMOUNT	2000	207000
ord_1763526460332	ORD-202511-092	2025-11-19 04:27:40.332	\N	CANCELED	2398000	CANCELLED	2025-11-19 04:27:40.333	2025-11-19 05:38:21.709	cmi5i10oe00h4k1jv3ecd7x3i	cmgm46vmj0001k1ymlswtaj4j	\N	\N	\N	\N	\N	t	Ps klampis	\N	\N	\N	0	0	2025-11-26 00:00:00	OVERALL	2025-11-26 00:00:00	DEFERRED	AMOUNT	22000	2420000
ord_1763513755586	ORD-202511-087	2025-11-19 00:55:55.586	\N	COMPLETED	8520000	\N	2025-11-19 00:55:55.587	2025-11-19 14:57:26.247	cust_1763441953009	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-11-19 14:57:26.246	\N	\N	t	Galis	\N	\N	\N	0	0	2025-11-19 00:55:55.586	OVERALL	\N	IMMEDIATE	AMOUNT	115000	8635000
ord_1763527567109	ORD-202511-094	2025-11-19 04:46:07.109	\N	CANCELLED	410000	\N	2025-11-19 04:46:07.11	2025-11-21 01:56:12.513	cust_1763527567103	cmgm46vmj0001k1ymlswtaj4j	\N	2025-11-21 01:56:12.512	\N	\N	\N	t	Pa klampis	\N	\N	\N	0	0	2025-11-19 04:46:07.109	OVERALL	\N	IMMEDIATE	AMOUNT	4000	414000
ord_1763441657198	ORD-202511-080	2025-11-18 04:54:17.198	\N	CANCELLED	410000	\N	2025-11-18 04:54:17.198	2025-11-21 01:57:11.064	cust_1763441657194	sales123	\N	2025-11-21 01:57:11.062	\N	\N	\N	t	Psr labeng	\N	\N	\N	0	0	2025-11-18 04:54:17.198	OVERALL	\N	IMMEDIATE	AMOUNT	4000	414000
ord_1763442529228	ORD-202511-085	2025-11-18 05:08:49.228	\N	COMPLETED	6655000	\N	2025-11-18 05:08:49.229	2025-11-27 09:43:28.191	cust_1763442529223	sales123	\N	\N	2025-11-27 09:43:28.19	\N	\N	t	Psr labeng	\N	\N	\N	0	0	2025-11-25 00:00:00	OVERALL	2025-11-25 00:00:00	DEFERRED	AMOUNT	90000	6745000
ord_1763525001373	ORD-202511-089	2025-11-19 04:03:21.373	\N	COMPLETED	17200000	\N	2025-11-19 04:03:21.374	2025-11-25 02:33:18.112	cmhvr28ol0026k1gwesxujj4b	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-25 02:33:18.111	\N	\N	t	Depan ps galis	\N	\N	\N	0	0	2025-11-19 04:03:21.373	OVERALL	\N	IMMEDIATE	AMOUNT	300000	17500000
ord_1763528386052	ORD-202511-097	2025-11-19 04:59:46.052	\N	COMPLETED	205000	\N	2025-11-19 04:59:46.054	2025-11-25 02:36:14.541	cmi5j8xxg00i1k1jvc44inanm	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-25 02:36:14.541	\N	\N	t	Depan ps klampis	\N	\N	\N	0	0	2025-11-19 04:59:46.052	OVERALL	\N	IMMEDIATE	AMOUNT	2000	207000
ord_1763442310417	ORD-202511-084	2025-11-18 05:05:10.417	\N	COMPLETED	4769000	\N	2025-11-18 05:05:10.417	2025-11-28 00:08:31.655	cust_1762673013241	sales123	\N	\N	2025-11-28 00:08:31.654	\N	\N	t	Burneh,, Langkap	\N	\N	\N	0	0	2025-11-25 00:00:00	OVERALL	2025-11-25 00:00:00	DEFERRED	AMOUNT	45000	4814000
ord_1763527614689	ORD-202511-095	2025-11-19 04:46:54.689	\N	CANCELLED	410000	\N	2025-11-19 04:46:54.69	2025-11-21 01:55:13.048	cust_1763527614684	cmgm46vmj0001k1ymlswtaj4j	\N	2025-11-21 01:55:13.048	\N	\N	\N	t	Ps klampis	\N	\N	\N	0	0	2025-11-19 04:46:54.689	OVERALL	\N	IMMEDIATE	AMOUNT	4000	414000
ord_1763436455339	ORD-202511-074	2025-11-18 03:27:35.339	\N	COMPLETED	410000	\N	2025-11-18 03:27:35.34	2025-11-19 15:00:01.746	cmi40il90000fk1jv6bq1ox9o	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-19 15:00:01.743	\N	\N	t	Ps trageh	\N	\N	\N	0	0	2025-11-18 03:27:35.339	OVERALL	\N	IMMEDIATE	AMOUNT	4000	414000
ord_1763534385929	ORD-202511-103	2025-11-19 06:39:45.929	\N	PROCESSING	943000	\N	2025-11-19 06:39:45.93	2025-11-20 01:35:19.868	cust_1763534385913	cmgm469pa0000k1ymivr9ihpj	\N	\N	\N	\N	\N	t	Arosbaya	\N	\N	\N	0	0	2025-11-26 00:00:00	OVERALL	2025-11-26 00:00:00	DEFERRED	AMOUNT	5000	948000
ord_1763680679443	ORD-202511-110	2025-11-20 23:17:59.443	\N	COMPLETED	4562000	\N	2025-11-20 23:17:59.445	2025-11-28 08:06:55.947	cmh1nhjy70002k179evyb80ix	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-11-28 08:06:55.946	\N	\N	t	Perumnas Besel	\N	\N	\N	0	0	2025-11-28 00:00:00	OVERALL	2025-11-28 00:00:00	DEFERRED	AMOUNT	52000	4614000
ord_1763609735921	ORD-202511-106	2025-11-20 03:35:35.921	\N	COMPLETED	1098000	\N	2025-11-20 03:35:35.922	2025-11-21 09:44:07.853	cmi6vnxmt00pdk1jv5y2zyj0m	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-21 09:44:07.853	\N	\N	t	Raya sbanenh	\N	\N	\N	0	0	2025-11-20 03:35:35.921	OVERALL	\N	IMMEDIATE	AMOUNT	8000	1106000
ord_1763532548821	ORD-202511-102	2025-11-19 06:09:08.821	\N	COMPLETED	1168000	\N	2025-11-19 06:09:08.822	2025-11-21 09:44:19.526	cust_1762860491015	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-11-21 09:44:19.525	\N	\N	t	Sepuluh dalam	\N	\N	\N	0	0	2025-11-19 06:09:08.821	OVERALL	\N	IMMEDIATE	AMOUNT	10000	1178000
ord_1763528952266	ORD-202511-098	2025-11-19 05:09:12.266	\N	COMPLETED	205000	\N	2025-11-19 05:09:12.267	2025-11-21 09:44:32.461	cust_1763528952261	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-11-21 09:44:32.46	\N	\N	t	Sepuluh dalam	\N	\N	\N	0	0	2025-11-19 05:09:12.266	OVERALL	\N	IMMEDIATE	AMOUNT	2000	207000
ord_1763782778595	ORD-202511-120	2025-11-22 03:39:38.595	\N	COMPLETED	2125000	\N	2025-11-22 03:39:38.596	2025-11-25 02:35:23.109	cmi9qoxmm0036k1pybz363mpq	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-25 02:35:23.108	\N	\N	t	Ps tanah merah	\N	\N	\N	0	0	2025-11-22 03:39:38.595	OVERALL	\N	IMMEDIATE	AMOUNT	10000	2135000
ord_1763526997344	ORD-202511-093	2025-11-19 04:36:37.344	\N	CANCELLED	3075000	\N	2025-11-19 04:36:37.344	2025-11-21 01:49:43.547	cmi5ic7l400hfk1jvotfwegmd	cmgm46vmj0001k1ymlswtaj4j	\N	2025-11-21 01:49:43.547	\N	\N	\N	t	Ps klampis	\N	\N	\N	0	0	2025-11-19 04:36:37.344	OVERALL	2025-11-19 00:00:00	IMMEDIATE	AMOUNT	30000	1035000
ord_1763530544301	ORD-202511-100	2025-11-19 05:35:44.301	\N	CANCELLED	205000	\N	2025-11-19 05:35:44.302	2025-11-21 01:55:51.401	cust_1763109530730	cmgm469pa0000k1ymivr9ihpj	\N	2025-11-21 01:55:51.4	\N	\N	\N	t	Sepuluh	\N	\N	\N	0	0	2025-11-19 05:35:44.301	OVERALL	\N	IMMEDIATE	AMOUNT	2000	207000
ord_1763779555457	ORD-202511-117	2025-11-22 02:45:55.457	\N	COMPLETED	2070000	\N	2025-11-22 02:45:55.458	2025-11-28 08:24:41.468	cust_1763344681096	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-11-28 08:24:41.468	\N	\N	t	Dumajah timur	\N	\N	\N	0	0	2025-11-22 02:45:55.457	OVERALL	\N	IMMEDIATE	AMOUNT	30000	2100000
ord_1763618986382	ORD-202511-108	2025-11-20 06:09:46.383	\N	PROCESSING	943000	\N	2025-11-20 06:09:46.384	2025-11-21 01:32:26.402	cust_1763618986348	cmgm469pa0000k1ymivr9ihpj	\N	\N	\N	\N	\N	t	Jeddih	\N	\N	\N	0	0	2025-11-20 06:09:46.383	OVERALL	\N	IMMEDIATE	AMOUNT	5000	948000
ord_1763529037952	ORD-202511-099	2025-11-19 05:10:37.952	\N	CANCELLED	347000	\N	2025-11-19 05:10:37.953	2025-11-21 01:56:36.011	cust_1763529037947	cmgm469pa0000k1ymivr9ihpj	\N	2025-11-21 01:56:36.01	\N	\N	\N	t	Sepuluh dalam	\N	\N	\N	0	0	2025-11-19 05:10:37.952	OVERALL	\N	IMMEDIATE	AMOUNT	3000	350000
ord_1763702529262	ORD-202511-113	2025-11-21 05:22:09.262	\N	CANCELLED	6075000	\N	2025-11-21 05:22:09.263	2025-11-28 02:30:35.49	cmhvr28ol0026k1gwesxujj4b	cmgm46vmj0001k1ymlswtaj4j	\N	2025-11-28 02:30:35.489	\N	\N	\N	t	Depan ps galis	\N	\N	\N	0	0	2025-11-21 05:22:09.262	OVERALL	\N	IMMEDIATE	AMOUNT	135000	6210000
ord_1763793695420	ORD-202511-123	2025-11-22 06:41:35.42	\N	COMPLETED	205000	\N	2025-11-22 06:41:35.421	2025-11-25 02:35:51.589	cust_1763793695417	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-11-25 02:35:51.588	\N	\N	t	Brakas, 	\N	\N	\N	0	0	2025-11-22 06:41:35.42	OVERALL	\N	IMMEDIATE	AMOUNT	2000	207000
ord_1763703286528	ORD-202511-114	2025-11-21 05:34:46.528	\N	COMPLETED	615000	\N	2025-11-21 05:34:46.529	2025-11-25 02:35:46.704	cmi8fbskw017jk1jvbc31ui5y	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-25 02:35:46.703	\N	\N	t	Ps kamal	\N	\N	\N	0	0	2025-11-21 05:34:46.528	OVERALL	\N	IMMEDIATE	AMOUNT	6000	621000
ord_1763781483919	ORD-202511-119	2025-11-22 03:18:03.919	\N	COMPLETED	680000	\N	2025-11-22 03:18:03.92	2025-11-26 02:19:42.811	cust_1763781483915	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-26 02:19:42.81	\N	\N	t	Raya batangan	\N	\N	\N	0	0	2025-11-22 03:18:03.919	OVERALL	\N	IMMEDIATE	AMOUNT	4000	684000
ord_1763619476451	ORD-202511-109	2025-11-20 06:17:56.451	\N	COMPLETED	170000	\N	2025-11-20 06:17:56.452	2025-11-21 09:42:25.607	cmi71hfj800quk1jv7bv1fhyz	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-21 09:42:25.606	\N	\N	t	Depan dr hikmah	\N	\N	\N	0	0	2025-11-20 06:17:56.451	OVERALL	\N	IMMEDIATE	AMOUNT	1000	171000
ord_1763611330553	ORD-202511-107	2025-11-20 04:02:10.553	\N	COMPLETED	170000	\N	2025-11-20 04:02:10.554	2025-11-21 09:43:23.538	cmi6wmqf200pvk1jvnykdvkfn	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-21 09:43:23.538	\N	\N	t	Jl mayjen sungkono	\N	\N	\N	0	0	2025-11-20 04:02:10.553	OVERALL	\N	IMMEDIATE	AMOUNT	1000	171000
ord_1763607469749	ORD-202511-104	2025-11-20 02:57:49.749	\N	COMPLETED	340000	\N	2025-11-20 02:57:49.75	2025-11-21 09:43:38.538	cmi6ubu7v00ovk1jv06kydk10	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-21 09:43:38.537	\N	\N	t	Ps bancaran	\N	\N	\N	0	0	2025-11-20 02:57:49.749	OVERALL	\N	IMMEDIATE	AMOUNT	2000	342000
ord_1763607542508	ORD-202511-105	2025-11-20 02:59:02.508	\N	COMPLETED	375000	\N	2025-11-20 02:59:02.509	2025-11-21 09:43:52.493	cust_1763607542504	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-21 09:43:52.493	\N	\N	t	Ps bancaran	\N	\N	\N	0	0	2025-11-20 02:59:02.508	OVERALL	\N	IMMEDIATE	AMOUNT	3000	378000
ord_1763715834694	ORD-202511-115	2025-11-21 09:03:54.694	\N	COMPLETED	9870000	\N	2025-11-21 09:03:54.695	2025-12-04 02:29:07.862	cust_1762860381887	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-12-04 02:29:07.861	\N	\N	t	Kemayoran	\N	\N	\N	0	0	2025-11-28 00:00:00	OVERALL	2025-11-28 00:00:00	DEFERRED	AMOUNT	170000	10740000
ord_1763697583452	ORD-202511-111	2025-11-21 03:59:43.452	\N	COMPLETED	170000	\N	2025-11-21 03:59:43.453	2025-11-25 02:35:55.517	cmi8bz95a016qk1jvtwm9o9f4	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-25 02:35:55.516	\N	\N	t	Ps kamal	\N	\N	\N	0	0	2025-11-21 03:59:43.452	OVERALL	\N	IMMEDIATE	AMOUNT	1000	171000
ord_1763790739120	ORD-202511-121	2025-11-22 05:52:19.12	\N	COMPLETED	13460000	\N	2025-11-22 05:52:19.122	2025-11-25 02:35:38.522	cmhvr28ol0026k1gwesxujj4b	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-25 02:35:38.521	\N	\N	t	Depan ps galis	\N	\N	\N	0	0	2025-11-22 05:52:19.12	OVERALL	\N	IMMEDIATE	AMOUNT	310000	13770000
ord_1763698701243	ORD-202511-112	2025-11-21 04:18:21.243	\N	COMPLETED	696000	\N	2025-11-21 04:18:21.244	2025-11-25 02:35:42.852	cust_1763698701239	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-11-25 02:35:42.851	\N	\N	t	Kamal	\N	\N	\N	0	0	2025-11-21 04:18:21.243	OVERALL	\N	IMMEDIATE	AMOUNT	4000	700000
ord_1763793628387	ORD-202511-122	2025-11-22 06:40:28.387	\N	COMPLETED	5040000	\N	2025-11-22 06:40:28.388	2025-11-25 02:35:31.308	cust_1763793628378	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-11-25 02:35:31.308	\N	\N	t	Tanah merah	\N	\N	\N	0	0	2025-11-22 06:40:28.387	OVERALL	\N	IMMEDIATE	AMOUNT	90000	5130000
ord_1763964725470	ORD-202511-127	2025-11-24 06:12:05.47	\N	COMPLETED	1690000	\N	2025-11-24 06:12:05.47	2025-11-26 02:20:31.506	cust_1763182676715	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-11-26 02:20:31.505	\N	\N	t	Cantian	\N	\N	\N	0	0	2025-11-24 06:12:05.47	OVERALL	\N	IMMEDIATE	AMOUNT	20000	1710000
ord_1763962035823	ORD-202511-125	2025-11-24 05:27:15.823	\N	COMPLETED	515000	\N	2025-11-24 05:27:15.824	2025-11-26 02:20:45.286	cust_1763021860610	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-11-26 02:20:45.285	\N	\N	t	Jengkar	\N	\N	\N	0	0	2025-11-24 05:27:15.823	OVERALL	\N	IMMEDIATE	AMOUNT	1000	516000
ord_1763531215957	ORD-202511-101	2025-11-19 05:46:55.957	\N	COMPLETED	346000	\N	2025-11-19 05:46:55.958	2025-11-27 09:56:02.075	cust_1762672626675	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-11-27 09:56:02.074	\N	\N	t	Tanah merah	\N	\N	\N	0	0	2025-11-26 00:00:00	OVERALL	2025-11-26 00:00:00	DEFERRED	AMOUNT	4000	350000
ord_1763964656550	ORD-202511-126	2025-11-24 06:10:56.55	\N	COMPLETED	850000	\N	2025-11-24 06:10:56.551	2025-11-26 02:20:51.854	cust_1762989875348	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-11-26 02:20:51.854	\N	\N	t	Sreseh	\N	\N	\N	0	0	2025-11-24 06:10:56.55	OVERALL	\N	IMMEDIATE	AMOUNT	5000	855000
ord_1763961924347	ORD-202511-124	2025-11-24 05:25:24.347	\N	COMPLETED	330000	\N	2025-11-24 05:25:24.348	2025-11-27 01:32:41.095	cust_1763961924325	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-11-27 01:32:41.094	\N	\N	t	Tanah merah	\N	\N	\N	0	0	2025-11-24 05:25:24.347	OVERALL	\N	IMMEDIATE	AMOUNT	2000	332000
ord_1763769911619	ORD-202511-116	2025-11-22 00:05:11.619	\N	COMPLETED	1095000	\N	2025-11-22 00:05:11.62	2025-11-25 02:34:39.845	cust_1763769911585	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-11-25 02:34:39.844	\N	\N	t	Modung	\N	\N	\N	0	0	2025-11-22 00:05:11.619	OVERALL	\N	IMMEDIATE	AMOUNT	5000	1100000
ord_1763968392052	ORD-202511-134	2025-11-24 07:13:12.052	\N	COMPLETED	1041000	\N	2025-11-24 07:13:12.052	2025-11-26 02:20:25.038	cust_1763968392044	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-11-26 02:20:25.038	\N	\N	t	Kapor	\N	\N	\N	0	0	2025-11-24 07:13:12.052	OVERALL	\N	IMMEDIATE	AMOUNT	9000	1050000
ord_1763965122763	ORD-202511-130	2025-11-24 06:18:42.763	\N	COMPLETED	205000	\N	2025-11-24 06:18:42.763	2025-11-26 02:20:39.162	cust_1763965122758	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-11-26 02:20:39.162	\N	\N	t	Tanah merah	\N	\N	\N	0	0	2025-11-24 06:18:42.763	OVERALL	\N	IMMEDIATE	AMOUNT	2000	207000
ord_1763964817365	ORD-202511-128	2025-11-24 06:13:37.365	\N	CANCELED	340000	CANCELLED	2025-11-24 06:13:37.366	2025-11-24 07:04:19.679	cust_1762989975381	cmgm469pa0000k1ymivr9ihpj	\N	\N	\N	\N	\N	t	Sreseh	\N	\N	\N	0	0	2025-11-24 06:13:37.365	OVERALL	\N	IMMEDIATE	AMOUNT	2000	342000
ord_1764151368651	ORD-202511-151	2025-11-26 10:02:48.651	\N	COMPLETED	615000	\N	2025-11-26 10:02:48.652	2025-11-27 09:45:22.283	cust_1764151368622	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-11-27 09:45:22.282	\N	\N	t	Dumajeh, tanah merah	\N	\N	\N	0	0	2025-11-26 10:02:48.651	OVERALL	\N	IMMEDIATE	AMOUNT	6000	621000
ord_1763964935025	ORD-202511-129	2025-11-24 06:15:35.025	\N	COMPLETED	5450000	\N	2025-11-24 06:15:35.026	2025-12-04 08:43:44.795	cust_1763049720888	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-12-04 08:43:44.794	\N	\N	t	Tenaong	\N	\N	\N	0	0	2025-12-01 00:00:00	OVERALL	2025-12-01 00:00:00	DEFERRED	AMOUNT	50000	5500000
ord_1764045354023	ORD-202511-140	2025-11-25 04:35:54.023	\N	COMPLETED	2417000	\N	2025-11-25 04:35:54.024	2025-12-02 11:37:45.688	cust_1763183092518	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-12-02 11:37:45.686	\N	\N	t	Bangkalan	\N	\N	\N	0	0	2025-12-02 00:00:00	OVERALL	2025-12-02 00:00:00	DEFERRED	AMOUNT	3000	2420000
ord_1764129117268	ORD-202511-143	2025-11-26 03:51:57.268	\N	COMPLETED	340000	\N	2025-11-26 03:51:57.269	2025-11-28 00:01:11.403	cmhsjxi9s0038k1fnhou7h10q	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-28 00:01:11.402	\N	\N	t	Pasar sore pocokan	\N	\N	\N	0	0	2025-11-26 03:51:57.268	OVERALL	\N	IMMEDIATE	AMOUNT	2000	342000
ord_1764134027799	ORD-202511-150	2025-11-26 05:13:47.799	\N	COMPLETED	4395000	\N	2025-11-26 05:13:47.8	2025-12-06 02:07:28.589	cust_1762673013241	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-12-06 02:07:28.588	\N	\N	t	Burneh,, Langkap	\N	\N	\N	0	0	2025-12-03 00:00:00	OVERALL	2025-12-03 00:00:00	DEFERRED	AMOUNT	60000	4455000
ord_1763781428411	ORD-202511-118	2025-11-22 03:17:08.411	\N	COMPLETED	340000	\N	2025-11-22 03:17:08.412	2025-11-25 02:35:59.561	cmi4ai38p005gk1jv2q5ytnir	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-25 02:35:59.561	\N	\N	t	Ps tanah merah	\N	\N	\N	0	0	2025-11-22 03:17:08.411	OVERALL	\N	IMMEDIATE	AMOUNT	2000	342000
ord_1764215525593	ORD-202511-153	2025-11-27 03:52:05.593	\N	PROCESSING	1373000	\N	2025-11-27 03:52:05.593	2025-11-27 04:22:44.912	cmi5i10oe00h4k1jv3ecd7x3i	cmgm469pa0000k1ymivr9ihpj	\N	\N	\N	\N	\N	t	Ps klampis	\N	\N	\N	0	0	2025-12-04 00:00:00	OVERALL	2025-12-04 00:00:00	DEFERRED	AMOUNT	12000	1385000
ord_1763967635334	ORD-202511-132	2025-11-24 07:00:35.334	\N	COMPLETED	3420000	\N	2025-11-24 07:00:35.335	2025-12-04 02:34:44.356	cust_1762938011992	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-12-04 02:34:44.355	\N	\N	t	Tanah merah	\N	\N	\N	0	0	2025-11-24 07:00:35.334	OVERALL	2025-12-01 00:00:00	DEFERRED	AMOUNT	40000	3460000
ord_1764215445681	ORD-202511-152	2025-11-27 03:50:45.681	\N	COMPLETED	205000	\N	2025-11-27 03:50:45.682	2025-11-28 08:21:00.433	cust_1763965122758	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-11-28 08:21:00.432	\N	\N	t	Tanah merah	\N	\N	\N	0	0	2025-11-27 03:50:45.681	OVERALL	\N	IMMEDIATE	AMOUNT	2000	207000
ord_1764235090812	ORD-202511-158	2025-11-27 09:18:10.812	\N	CANCELLED	850000	\N	2025-11-27 09:18:10.813	2025-11-29 04:24:48.776	cust_1764235090804	cmgm469pa0000k1ymivr9ihpj	\N	2025-11-29 04:24:48.776	\N	\N	\N	t	Sepuluh	\N	\N	\N	0	0	2025-11-27 09:18:10.812	OVERALL	\N	IMMEDIATE	AMOUNT	5000	855000
ord_1764129564220	ORD-202511-146	2025-11-26 03:59:24.22	\N	COMPLETED	440000	\N	2025-11-26 03:59:24.221	2025-11-28 00:01:01.632	cust_1764129564216	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-11-28 00:01:01.631	\N	\N	t	Psr labeng	\N	\N	\N	0	0	2025-11-26 03:59:24.22	OVERALL	\N	IMMEDIATE	AMOUNT	0	440000
ord_1763967951631	ORD-202511-133	2025-11-24 07:05:51.631	\N	COMPLETED	688000	\N	2025-11-24 07:05:51.632	2025-11-26 02:20:16.659	cust_1762989975381	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-11-26 02:20:16.659	\N	\N	t	Sreseh	\N	\N	\N	0	0	2025-11-24 07:05:51.631	OVERALL	\N	IMMEDIATE	AMOUNT	4000	692000
ord_1764217836107	ORD-202511-156	2025-11-27 04:30:36.107	\N	COMPLETED	2896000	\N	2025-11-27 04:30:36.108	2025-12-08 02:44:25.952	cmgu92zye001zk1ym0kwqyhaz	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-12-08 02:44:25.951	\N	\N	t	arosbaya	\N	\N	\N	0	0	2025-12-04 00:00:00	OVERALL	2025-12-04 00:00:00	DEFERRED	AMOUNT	4000	2900000
ord_1764221581568	ORD-202511-157	2025-11-27 05:33:01.568	\N	COMPLETED	330000	\N	2025-11-27 05:33:01.569	2025-11-28 08:11:33.819	cust_1763961924325	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-11-28 08:11:33.818	\N	\N	t	Tanah merah	\N	\N	\N	0	0	2025-11-27 05:33:01.568	OVERALL	\N	IMMEDIATE	AMOUNT	2000	332000
ord_1764129077596	ORD-202511-142	2025-11-26 03:51:17.596	\N	COMPLETED	696000	\N	2025-11-26 03:51:17.597	2025-11-28 00:00:35.242	cust_1764129077576	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-28 00:00:35.24	\N	\N	t	Raya kapor	\N	\N	\N	0	0	2025-11-26 03:51:17.596	OVERALL	\N	IMMEDIATE	AMOUNT	4000	700000
ord_1764133822692	ORD-202511-148	2025-11-26 05:10:22.692	\N	COMPLETED	800000	\N	2025-11-26 05:10:22.692	2025-11-28 00:00:20.454	cust_1763441569977	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-11-28 00:00:20.453	\N	\N	t	Psr labeng	\N	\N	\N	0	0	2025-11-26 05:10:22.692	OVERALL	\N	IMMEDIATE	AMOUNT	5000	805000
ord_1764129384018	ORD-202511-145	2025-11-26 03:56:24.018	\N	COMPLETED	170000	\N	2025-11-26 03:56:24.019	2025-11-28 00:00:07.532	cust_1764129384015	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-11-28 00:00:07.531	\N	\N	t	Psr. Labeng	\N	\N	\N	0	0	2025-11-26 03:56:24.018	OVERALL	\N	IMMEDIATE	AMOUNT	1000	171000
ord_1764133897664	ORD-202511-149	2025-11-26 05:11:37.664	\N	COMPLETED	170000	\N	2025-11-26 05:11:37.665	2025-11-28 00:01:22.642	cust_1764133897660	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-11-28 00:01:22.641	\N	\N	t	Psr labeng	\N	\N	\N	0	0	2025-11-26 05:11:37.664	OVERALL	\N	IMMEDIATE	AMOUNT	1000	171000
ord_1764044642038	ORD-202511-135	2025-11-25 04:24:02.038	\N	COMPLETED	205000	\N	2025-11-25 04:24:02.04	2025-11-28 00:00:50.805	cust_1764044641988	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-11-28 00:00:50.802	\N	\N	t	Psr kamal	\N	\N	\N	0	0	2025-11-25 04:24:02.038	OVERALL	\N	IMMEDIATE	AMOUNT	2000	207000
ord_1764081503016	ORD-202511-141	2025-11-25 14:38:23.016	\N	COMPLETED	1039500	\N	2025-11-25 14:38:23.017	2025-11-27 01:32:20.789	cust_1764081503007	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-11-27 01:32:20.788	\N	\N	t	Bangkalan	\N	\N	\N	0	0	2025-11-25 14:38:23.016	OVERALL	\N	IMMEDIATE	AMOUNT	10500	1050000
ord_1764045088893	ORD-202511-139	2025-11-25 04:31:28.893	\N	COMPLETED	1608000	\N	2025-11-25 04:31:28.894	2025-11-27 01:32:30.471	cust_1763179433192	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-11-27 01:32:30.47	\N	\N	t	Galis Lantek	\N	\N	\N	0	0	2025-11-25 04:31:28.893	OVERALL	\N	IMMEDIATE	AMOUNT	10000	1618000
ord_1764044751462	ORD-202511-136	2025-11-25 04:25:51.462	\N	COMPLETED	1000000	\N	2025-11-25 04:25:51.463	2025-11-27 01:32:37.192	cust_1764044751457	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-11-27 01:32:37.191	\N	\N	t	Psr kamal	\N	\N	\N	0	0	2025-11-25 04:25:51.462	OVERALL	\N	IMMEDIATE	AMOUNT	2000	1002000
ord_1764044988987	ORD-202511-138	2025-11-25 04:29:48.987	\N	COMPLETED	3322000	\N	2025-11-25 04:29:48.987	2025-11-27 01:32:50.863	cust_1762689962733	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-11-27 01:32:50.862	\N	\N	t	Galis	\N	\N	\N	0	0	2025-11-25 04:29:48.987	OVERALL	2025-11-25 00:00:00	IMMEDIATE	AMOUNT	38000	2660000
ord_1763967023043	ORD-202511-131	2025-11-24 06:50:23.043	\N	COMPLETED	1680000	\N	2025-11-24 06:50:23.044	2025-11-29 08:30:21.783	cust_1763344681096	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-11-29 08:30:21.782	\N	\N	t	Dumajah timur	\N	\N	\N	0	0	2025-12-01 00:00:00	OVERALL	2025-12-01 00:00:00	DEFERRED	AMOUNT	30000	1368000
ord_1764217787977	ORD-202511-155	2025-11-27 04:29:47.977	\N	COMPLETED	375000	\N	2025-11-27 04:29:47.978	2025-11-28 08:12:27.016	cust_1764217787974	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-28 08:12:27.015	\N	\N	t	Ps arosbaya	\N	\N	\N	0	0	2025-11-27 04:29:47.977	OVERALL	\N	IMMEDIATE	AMOUNT	3000	378000
ord_1764132964397	ORD-202511-147	2025-11-26 04:56:04.398	\N	CANCELLED	3480000	\N	2025-11-26 04:56:04.399	2025-11-27 09:32:00.559	cmgu92zye001zk1ym0kwqyhaz	cmgm46vmj0001k1ymlswtaj4j	\N	2025-11-27 09:32:00.558	\N	\N	\N	t	arosbaya	\N	\N	\N	0	0	2025-12-03 00:00:00	OVERALL	2025-12-03 00:00:00	DEFERRED	AMOUNT	20000	3500000
ord_1764217706193	ORD-202511-154	2025-11-27 04:28:26.193	\N	COMPLETED	696000	\N	2025-11-27 04:28:26.194	2025-11-28 08:12:05.056	cust_1764217706183	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-28 08:12:05.055	\N	\N	t	Ps arosbaya	\N	\N	\N	0	0	2025-11-27 04:28:26.193	OVERALL	\N	IMMEDIATE	AMOUNT	4000	700000
ord_1764237442007	ORD-202511-159	2025-11-27 09:57:22.007	\N	COMPLETED	205000	\N	2025-11-27 09:57:22.008	2025-11-28 08:10:59.506	cust_1764237442003	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-11-28 08:10:59.505	\N	\N	t	Tanah merah	\N	\N	\N	0	0	2025-11-27 09:57:22.007	OVERALL	\N	IMMEDIATE	AMOUNT	2000	207000
ord_1764129180031	ORD-202511-144	2025-11-26 03:53:00.031	\N	COMPLETED	510000	\N	2025-11-26 03:53:00.032	2025-11-27 23:59:52.934	cust_1764129180028	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-27 23:59:52.933	\N	\N	t	Raya sobih	\N	\N	\N	0	0	2025-11-26 03:53:00.031	OVERALL	\N	IMMEDIATE	AMOUNT	3000	513000
ord_1764301602663	ORD-202511-165	2025-11-28 03:46:42.663	\N	COMPLETED	410000	\N	2025-11-28 03:46:42.664	2025-11-29 08:18:34.272	cmi2lpdww00mpk1gwrb2hud6j	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-29 08:18:34.271	\N	\N	t	Ps blega	\N	\N	\N	0	0	2025-11-28 03:46:42.663	OVERALL	\N	IMMEDIATE	AMOUNT	4000	414000
ord_1764301347234	ORD-202511-163	2025-11-28 03:42:27.234	\N	COMPLETED	510000	\N	2025-11-28 03:42:27.234	2025-11-29 08:18:49.561	cmi2m442700n5k1gwthlz1tdl	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-29 08:18:49.56	\N	\N	t	Ps blega	\N	\N	\N	0	0	2025-11-28 03:42:27.234	OVERALL	\N	IMMEDIATE	AMOUNT	3000	513000
ord_1764309195340	ORD-202511-169	2025-11-28 05:53:15.34	\N	COMPLETED	3780000	\N	2025-11-28 05:53:15.341	2025-12-08 02:44:15.555	cmh1nhjy70002k179evyb80ix	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-12-08 02:44:15.553	\N	\N	t	Perumnas Besel	\N	\N	\N	0	0	2025-12-05 00:00:00	OVERALL	2025-12-05 00:00:00	DEFERRED	AMOUNT	40000	3820000
ord_1764044803612	ORD-202511-137	2025-11-25 04:26:43.612	\N	COMPLETED	1025000	\N	2025-11-25 04:26:43.613	2025-11-28 08:19:53.08	cmi8fbskw017jk1jvbc31ui5y	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-11-28 08:19:53.079	\N	\N	t	Ps kamal	\N	\N	\N	0	0	2025-11-25 04:26:43.612	OVERALL	\N	IMMEDIATE	AMOUNT	10000	1035000
ord_1764391889991	ORD-202511-173	2025-11-29 04:51:29.991	\N	COMPLETED	3048000	\N	2025-11-29 04:51:29.992	2025-12-08 02:45:09.654	cust_1764391889985	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-12-08 02:45:09.653	\N	\N	t	Psr kwanyar	\N	\N	\N	0	0	2025-12-06 00:00:00	OVERALL	2025-12-06 00:00:00	DEFERRED	AMOUNT	12000	3060000
ord_1764486690565	ORD-202511-176	2025-11-30 07:11:30.565	\N	COMPLETED	2880000	\N	2025-11-30 07:11:30.567	2025-12-02 02:01:05.264	cust_1762689962733	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-12-02 02:01:05.263	\N	\N	t	Galis	\N	\N	\N	0	0	2025-11-30 07:11:30.565	OVERALL	\N	IMMEDIATE	AMOUNT	45000	2925000
ord_1764300723352	ORD-202511-162	2025-11-28 03:32:03.352	\N	COMPLETED	2285000	\N	2025-11-28 03:32:03.353	2025-11-29 08:15:52.165	cmi2lda4z00mdk1gw035lmsz5	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-29 08:15:52.164	\N	\N	t	Ps blega	\N	\N	\N	0	0	2025-11-28 03:32:03.352	OVERALL	\N	IMMEDIATE	AMOUNT	14000	2299000
ord_1764300353830	ORD-202511-161	2025-11-28 03:25:53.83	\N	COMPLETED	1700000	\N	2025-11-28 03:25:53.832	2025-11-29 08:18:08.361	cmi2jxqm900lmk1gw6s5vfz8i	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-29 08:18:08.361	\N	\N	t	Ps blega	\N	\N	\N	0	0	2025-11-28 03:25:53.83	OVERALL	\N	IMMEDIATE	AMOUNT	10000	1710000
ord_1764301484285	ORD-202511-164	2025-11-28 03:44:44.285	\N	COMPLETED	553000	\N	2025-11-28 03:44:44.287	2025-11-29 08:19:10.731	cmi2m966s00nck1gwn2skrdap	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-29 08:19:10.731	\N	\N	t	Ps blega	\N	\N	\N	0	0	2025-11-28 03:44:44.285	OVERALL	\N	IMMEDIATE	AMOUNT	4000	557000
ord_1764308884288	ORD-202511-166	2025-11-28 05:48:04.288	\N	COMPLETED	750000	\N	2025-11-28 05:48:04.289	2025-11-29 08:19:30.663	cust_1764308884283	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-11-29 08:19:30.662	\N	\N	t	Katol timur,, 	\N	\N	\N	0	0	2025-11-28 05:48:04.288	OVERALL	\N	IMMEDIATE	AMOUNT	6000	756000
ord_1764309017870	ORD-202511-167	2025-11-28 05:50:17.87	\N	COMPLETED	850000	\N	2025-11-28 05:50:17.871	2025-11-29 08:20:00.881	cmhyaao9b009qk1gw0d1hilp6	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-11-29 08:20:00.881	\N	\N	t	Katol barat	\N	\N	\N	0	0	2025-11-28 05:50:17.87	OVERALL	\N	IMMEDIATE	AMOUNT	5000	855000
ord_1764309118204	ORD-202511-168	2025-11-28 05:51:58.204	\N	COMPLETED	1025000	\N	2025-11-28 05:51:58.205	2025-11-29 08:21:25.101	cust_1764309118200	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-11-29 08:21:25.1	\N	\N	t	Debung	\N	\N	\N	0	0	2025-11-28 05:51:58.204	OVERALL	\N	IMMEDIATE	AMOUNT	10000	1035000
ord_1764298102598	ORD-202511-160	2025-11-28 02:48:22.598	\N	COMPLETED	6920000	\N	2025-11-28 02:48:22.599	2025-11-29 08:22:21.364	cmii9iiz100tak1pyhzwun16x	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-11-29 08:22:21.363	\N	\N	t	Depan ps galis	\N	\N	\N	0	0	2025-11-28 02:48:22.598	OVERALL	\N	IMMEDIATE	AMOUNT	80000	7000000
ord_1764401390463	ORD-202511-175	2025-11-29 07:29:50.463	\N	COMPLETED	1700000	\N	2025-11-29 07:29:50.465	2025-12-04 01:57:28.824	cust_1763182676715	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-12-04 01:57:28.823	\N	\N	t	Cantian	\N	\N	\N	0	0	2025-11-29 07:29:50.463	OVERALL	\N	IMMEDIATE	AMOUNT	10000	1710000
ord_1764649013454	ORD-202512-012	2025-12-02 04:16:53.454	\N	COMPLETED	3895000	\N	2025-12-02 04:16:53.455	2025-12-04 08:55:59.636	cmio1b0ql019fk1pylggmwx9z	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-12-04 08:55:59.635	\N	\N	t	Ps jeddih	\N	\N	\N	0	0	2025-12-02 04:16:53.454	OVERALL	\N	IMMEDIATE	AMOUNT	65000	3960000
ord_1764312362130	ORD-202511-170	2025-11-28 06:46:02.13	\N	COMPLETED	375000	\N	2025-11-28 06:46:02.135	2025-12-02 02:05:05.446	cust_1762689812440	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-12-02 02:05:05.446	\N	\N	t	Tanah merah	\N	\N	\N	0	0	2025-11-28 06:46:02.13	OVERALL	\N	IMMEDIATE	AMOUNT	0	375000
ord_1764383099813	ORD-202511-171	2025-11-29 02:24:59.813	\N	COMPLETED	4080000	\N	2025-11-29 02:24:59.814	2025-12-10 06:25:59.376	cust_1763442529223	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-12-10 06:25:59.375	\N	\N	t	Psr labeng	\N	\N	\N	0	0	2025-12-06 00:00:00	OVERALL	2025-12-06 00:00:00	DEFERRED	AMOUNT	60000	4140000
ord_1764385814308	ORD-202511-172	2025-11-29 03:10:14.308	\N	PROCESSING	7440000	\N	2025-11-29 03:10:14.309	2025-11-30 11:06:18.267	cust_1762937850281	cmgm469pa0000k1ymivr9ihpj	\N	\N	\N	\N	\N	t	Tanah merah	\N	\N	\N	0	0	2025-12-13 00:00:00	OVERALL	2025-12-13 00:00:00	DEFERRED	AMOUNT	120000	7560000
ord_1764648973133	ORD-202512-011	2025-12-02 04:16:13.133	\N	COMPLETED	2326000	\N	2025-12-02 04:16:13.134	2025-12-04 09:00:24.732	cmio1fxur019ik1pycnxtr0po	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-12-04 09:00:24.731	\N	\N	t	Raya keleyan	\N	\N	\N	0	0	2025-12-02 04:16:13.133	OVERALL	\N	IMMEDIATE	AMOUNT	10000	2336000
ord_1764562395055	ORD-202512-002	2025-12-01 04:13:15.055	\N	PROCESSING	375000	\N	2025-12-01 04:13:15.056	2025-12-01 07:59:24.693	cmimmuzaz0150k1pykpromgum	cmgm46vmj0001k1ymlswtaj4j	\N	\N	\N	\N	\N	t	Bangkalan	\N	\N	\N	0	0	2025-12-01 04:13:15.055	OVERALL	\N	IMMEDIATE	AMOUNT	3000	378000
ord_1764570824934	ORD-202512-005	2025-12-01 06:33:44.934	\N	COMPLETED	3775000	\N	2025-12-01 06:33:44.935	2025-12-04 01:52:56.612	cmgyksc1c0020k1ymn45qadk5	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-12-04 01:52:56.611	\N	\N	t	Banyusangkah	\N	\N	\N	0	0	2025-12-01 06:33:44.934	OVERALL	\N	IMMEDIATE	AMOUNT	45000	3820000
ord_1764642621517	ORD-202512-007	2025-12-02 02:30:21.517	\N	COMPLETED	346000	\N	2025-12-02 02:30:21.518	2025-12-04 01:55:36.169	cust_1764642621507	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-12-04 01:55:36.168	\N	\N	t	Bangkalan	\N	\N	\N	0	0	2025-12-02 02:30:21.517	OVERALL	\N	IMMEDIATE	AMOUNT	4000	350000
ord_1764643957947	ORD-202512-008	2025-12-02 02:52:37.947	\N	COMPLETED	568000	\N	2025-12-02 02:52:37.948	2025-12-04 08:59:25.138	cust_1764643957942	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-12-04 08:59:25.138	\N	\N	t	Ps socah	\N	\N	\N	0	0	2025-12-02 02:52:37.947	OVERALL	\N	IMMEDIATE	AMOUNT	2000	570000
ord_1764511253604	ORD-202511-177	2025-11-30 14:00:53.604	\N	COMPLETED	1740000	\N	2025-11-30 14:00:53.605	2025-12-02 02:00:39.37	cmilsf9zi012hk1pyyxszpkld	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-12-02 02:00:39.369	\N	\N	t	Ps kwanyar	\N	\N	\N	0	0	2025-11-30 14:00:53.604	OVERALL	\N	IMMEDIATE	AMOUNT	10000	1750000
ord_1764395808475	ORD-202511-174	2025-11-29 05:56:48.475	\N	COMPLETED	6060000	\N	2025-11-29 05:56:48.476	2025-12-02 02:00:55.013	cmhvr28ol0026k1gwesxujj4b	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-12-02 02:00:55.012	\N	\N	t	Depan ps galis	\N	\N	\N	0	0	2025-11-29 05:56:48.475	OVERALL	\N	IMMEDIATE	AMOUNT	150000	6210000
ord_1764562250896	ORD-202512-001	2025-12-01 04:10:50.896	\N	PROCESSING	10896000	\N	2025-12-01 04:10:50.897	2025-12-03 01:26:35.049	cmimmruyq014tk1py36y6jmtq	cmgm46vmj0001k1ymlswtaj4j	\N	\N	\N	\N	\N	t	Ps aeng taber	\N	\N	\N	0	0	2025-12-01 04:10:50.896	OVERALL	2025-12-08 00:00:00	DEFERRED	AMOUNT	64000	10960000
ord_1764512486899	ORD-202511-178	2025-11-30 14:21:26.899	\N	COMPLETED	3563000	\N	2025-11-30 14:21:26.9	2025-12-08 01:32:26.655	cust_1762689812440	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-12-08 01:32:26.654	\N	\N	t	Tanah merah	\N	\N	\N	0	0	2025-12-08 00:00:00	OVERALL	2025-12-08 00:00:00	DEFERRED	AMOUNT	64000	3627000
ord_1764645554652	ORD-202512-009	2025-12-02 03:19:14.652	\N	COMPLETED	4756000	\N	2025-12-02 03:19:14.652	2025-12-06 02:24:28.375	cmio0chh10193k1pyocznh0lh	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-12-06 02:24:28.374	\N	\N	t	Ps jeddih	\N	\N	\N	0	0	2025-12-02 03:19:14.652	OVERALL	\N	IMMEDIATE	AMOUNT	84000	4840000
ord_1764645576989	ORD-202512-010	2025-12-02 03:19:36.989	\N	COMPLETED	1044000	\N	2025-12-02 03:19:36.99	2025-12-04 09:00:43.632	cmio0dfxp0196k1pycjneytk6	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-12-04 09:00:43.631	\N	\N	t	Ps jeddih	\N	\N	\N	0	0	2025-12-02 03:19:36.989	OVERALL	\N	IMMEDIATE	AMOUNT	6000	1050000
ord_1764562496456	ORD-202512-003	2025-12-01 04:14:56.456	\N	COMPLETED	205000	\N	2025-12-01 04:14:56.457	2025-12-04 01:42:54.9	cmhydun8c00a5k1gwtns9h2zl	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-12-04 01:42:54.899	\N	\N	t	Ps arosbaya	\N	\N	\N	0	0	2025-12-01 04:14:56.456	OVERALL	\N	IMMEDIATE	AMOUNT	2000	207000
ord_1764570749340	ORD-202512-004	2025-12-01 06:32:29.34	\N	COMPLETED	1690000	\N	2025-12-01 06:32:29.342	2025-12-02 11:38:20.843	cust_1764570749307	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-12-02 11:38:20.842	\N	\N	t	Jambu	\N	\N	\N	0	0	2025-12-01 06:32:29.34	OVERALL	\N	IMMEDIATE	AMOUNT	20000	1710000
ord_1764674759806	ORD-202512-015	2025-12-02 11:25:59.806	\N	PROCESSING	5450000	\N	2025-12-02 11:25:59.807	2025-12-03 01:27:03.972	cust_1763183092518	cmgm469pa0000k1ymivr9ihpj	\N	\N	\N	\N	\N	t	Bangkalan	\N	\N	\N	0	0	2025-12-10 00:00:00	OVERALL	2025-12-10 00:00:00	DEFERRED	AMOUNT	80000	5530000
ord_1764830636660	ORD-202512-027	2025-12-04 06:43:56.66	\N	COMPLETED	410000	\N	2025-12-04 06:43:56.661	2025-12-08 02:53:36.159	cmhu2u2x8006mk1fn8k4upko7	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-12-08 02:53:36.158	\N	\N	t	Glegge	\N	\N	\N	0	0	2025-12-04 06:43:56.66	OVERALL	\N	IMMEDIATE	AMOUNT	10000	420000
ord_1764811791412	ORD-202512-025	2025-12-04 01:29:51.412	\N	COMPLETED	609000	\N	2025-12-04 01:29:51.413	2025-12-08 02:49:28.36	cust_1763344681096	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-12-08 02:49:28.359	\N	\N	t	Dumajah timur	\N	\N	\N	0	0	2025-12-04 01:29:51.412	OVERALL	\N	IMMEDIATE	AMOUNT	12000	621000
ord_1764737390517	ORD-202512-016	2025-12-03 04:49:50.517	\N	PROCESSING	348000	\N	2025-12-03 04:49:50.518	2025-12-04 01:26:09.943	cmi5hpmsh00gvk1jvlzsh5w9h	cmgm46vmj0001k1ymlswtaj4j	\N	\N	\N	\N	\N	t	Ps klampis	\N	\N	\N	0	0	2025-12-03 04:49:50.517	OVERALL	\N	IMMEDIATE	AMOUNT	2000	350000
ord_1764830596542	ORD-202512-026	2025-12-04 06:43:16.542	\N	COMPLETED	440000	\N	2025-12-04 06:43:16.543	2025-12-06 02:24:54.77	cmhu2f766006hk1fnkwem8k4k	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-12-06 02:24:54.769	\N	\N	t	Ps tonaan	\N	\N	\N	0	0	2025-12-04 06:43:16.542	OVERALL	\N	IMMEDIATE	AMOUNT	6000	446000
ord_1764849531373	ORD-202512-034	2025-12-04 11:58:51.373	\N	COMPLETED	2066000	\N	2025-12-04 11:58:51.374	2025-12-06 02:25:07.998	cust_1763344426578	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-12-06 02:25:07.998	\N	\N	t	Galis	\N	\N	\N	0	0	2025-12-04 11:58:51.373	OVERALL	\N	IMMEDIATE	AMOUNT	43000	2109000
ord_1764837952703	ORD-202512-031	2025-12-04 08:45:52.703	\N	PROCESSING	220000	\N	2025-12-04 08:45:52.704	2025-12-04 09:05:45.477	cust_1764837952697	cmgm469pa0000k1ymivr9ihpj	\N	\N	\N	\N	\N	t	Klampis	\N	\N	\N	0	0	2025-12-04 08:45:52.703	OVERALL	\N	IMMEDIATE	AMOUNT	3000	223000
ord_1764838063829	ORD-202512-032	2025-12-04 08:47:43.829	\N	PROCESSING	2900000	\N	2025-12-04 08:47:43.83	2025-12-04 09:05:56.743	cust_1763049720888	cmgm469pa0000k1ymivr9ihpj	\N	\N	\N	\N	\N	t	Tenaong	\N	\N	\N	0	0	2025-12-12 00:00:00	OVERALL	2025-12-12 00:00:00	DEFERRED	AMOUNT	75000	2975000
ord_1764774526429	ORD-202512-023	2025-12-03 15:08:46.429	\N	PROCESSING	13320000	\N	2025-12-03 15:08:46.429	2025-12-04 01:27:40.244	cust_1762860381887	cmgm469pa0000k1ymivr9ihpj	\N	\N	\N	\N	\N	t	Kemayoran	\N	\N	\N	0	0	2025-12-11 00:00:00	OVERALL	2025-12-11 00:00:00	DEFERRED	AMOUNT	190000	13510000
ord_1764811646616	ORD-202512-024	2025-12-04 01:27:26.616	\N	CANCELED	1465000	CANCELLED	2025-12-04 01:27:26.617	2025-12-04 01:28:37.501	cust_1764773961406	cmgm469pa0000k1ymivr9ihpj	\N	\N	\N	\N	\N	t	Patemon	\N	\N	\N	0	0	2025-12-04 01:27:26.616	OVERALL	\N	IMMEDIATE	AMOUNT	10000	1475000
ord_1764634111211	ORD-202512-006	2025-12-02 00:08:31.211	\N	COMPLETED	347000	\N	2025-12-02 00:08:31.213	2025-12-04 01:43:21.873	cust_1763182676715	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-12-04 01:43:21.872	\N	\N	t	Cantian	\N	\N	\N	0	0	2025-12-02 00:08:31.211	OVERALL	\N	IMMEDIATE	AMOUNT	3000	350000
ord_1764655623023	ORD-202512-014	2025-12-02 06:07:03.023	\N	COMPLETED	170000	\N	2025-12-02 06:07:03.024	2025-12-04 01:44:35.469	cmhsjxi9s0038k1fnhou7h10q	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-12-04 01:44:35.469	\N	\N	t	Pasar sore pocokan	\N	\N	\N	0	0	2025-12-02 06:07:03.023	OVERALL	\N	IMMEDIATE	AMOUNT	1000	171000
ord_1764990417093	ORD-202512-039	2025-12-06 03:06:57.093	\N	PROCESSING	20400000	\N	2025-12-06 03:06:57.094	2025-12-10 01:35:55.911	cust_1762937850281	cmgm469pa0000k1ymivr9ihpj	\N	\N	\N	\N	\N	t	Tanah merah	\N	\N	\N	0	0	2025-12-20 00:00:00	OVERALL	2025-12-20 00:00:00	DEFERRED	AMOUNT	600000	21000000
ord_1764773961447	ORD-202512-021	2025-12-03 14:59:21.447	\N	COMPLETED	1465000	\N	2025-12-03 14:59:21.45	2025-12-04 08:59:03.855	cust_1764773961406	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-12-04 08:59:03.854	\N	\N	t	Patemon	\N	\N	\N	0	0	2025-12-03 14:59:21.447	OVERALL	\N	IMMEDIATE	AMOUNT	10000	1475000
ord_1764741168989	ORD-202512-020	2025-12-03 05:52:48.989	\N	COMPLETED	205000	\N	2025-12-03 05:52:48.99	2025-12-04 09:01:33.218	cust_1764741168967	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-12-04 09:01:33.217	\N	\N	t	Raya tobadung	\N	\N	\N	0	0	2025-12-03 05:52:48.989	OVERALL	\N	IMMEDIATE	AMOUNT	2000	207000
ord_1764737504471	ORD-202512-019	2025-12-03 04:51:44.471	\N	COMPLETED	205000	\N	2025-12-03 04:51:44.472	2025-12-04 09:01:44.187	cust_1764737504464	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-12-04 09:01:44.186	\N	\N	t	Ps klampis	\N	\N	\N	0	0	2025-12-03 04:51:44.471	OVERALL	\N	IMMEDIATE	AMOUNT	2000	207000
ord_1764774091121	ORD-202512-022	2025-12-03 15:01:31.121	\N	COMPLETED	510000	\N	2025-12-03 15:01:31.122	2025-12-04 09:02:13.494	cust_1764774091112	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-12-04 09:02:13.494	\N	\N	t	Batah barat	\N	\N	\N	0	0	2025-12-03 15:01:31.121	OVERALL	\N	IMMEDIATE	AMOUNT	3000	513000
ord_1764837674216	ORD-202512-029	2025-12-04 08:41:14.216	\N	PROCESSING	2050000	\N	2025-12-04 08:41:14.217	2025-12-04 09:05:34.773	cust_1762672626675	cmgm469pa0000k1ymivr9ihpj	\N	\N	\N	\N	\N	t	Tanah merah	\N	\N	\N	0	0	2025-12-12 00:00:00	OVERALL	2025-12-12 00:00:00	DEFERRED	AMOUNT	50000	2100000
ord_1764837819516	ORD-202512-030	2025-12-04 08:43:39.516	\N	COMPLETED	564000	\N	2025-12-04 08:43:39.517	2025-12-06 02:25:13.776	cust_1763021860610	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-12-06 02:25:13.775	\N	\N	t	Jengkar	\N	\N	\N	0	0	2025-12-04 08:43:39.516	OVERALL	\N	IMMEDIATE	AMOUNT	7000	571000
ord_1764947859452	ORD-202512-038	2025-12-05 15:17:39.452	\N	COMPLETED	11404000	\N	2025-12-05 15:17:39.453	2025-12-08 01:32:49.452	cust_1764947859430	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-12-08 01:32:49.451	\N	\N	t	Banyuates	\N	\N	\N	0	0	2025-12-05 15:17:39.452	OVERALL	\N	IMMEDIATE	AMOUNT	389000	11793000
ord_1764839938372	ORD-202512-033	2025-12-04 09:18:58.372	\N	COMPLETED	440000	\N	2025-12-04 09:18:58.373	2025-12-05 13:11:46.664	cust_1764839938365	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-12-05 13:11:46.663	\N	\N	t	Dhumajeh	\N	\N	\N	0	0	2025-12-04 09:18:58.372	OVERALL	\N	IMMEDIATE	AMOUNT	6000	446000
ord_1764653986779	ORD-202512-013	2025-12-02 05:39:46.779	\N	COMPLETED	1870000	\N	2025-12-02 05:39:46.78	2025-12-08 01:51:43.815	cmi3zyphv0006k1jvu8flu15k	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-12-08 01:51:43.814	\N	\N	t	Raya trageh	\N	\N	\N	0	0	2025-12-02 05:39:46.779	OVERALL	\N	IMMEDIATE	AMOUNT	20000	1890000
ord_1764947238977	ORD-202512-037	2025-12-05 15:07:18.977	\N	PROCESSING	3470000	\N	2025-12-05 15:07:18.979	2025-12-06 01:24:14.603	cust_1762673013241	cmgm469pa0000k1ymivr9ihpj	\N	\N	\N	\N	\N	t	Burneh,, Langkap	\N	\N	\N	0	0	2025-12-13 00:00:00	OVERALL	2025-12-13 00:00:00	DEFERRED	AMOUNT	60000	3530000
ord_1764893417149	ORD-202512-035	2025-12-05 00:10:17.149	\N	COMPLETED	4080000	\N	2025-12-05 00:10:17.151	2025-12-06 02:24:20.973	cust_1763012109530	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-12-06 02:24:20.972	\N	\N	t	Tanjung bumi	\N	\N	\N	0	0	2025-12-05 00:10:17.149	OVERALL	\N	IMMEDIATE	AMOUNT	120000	4200000
ord_1764834009232	ORD-202512-028	2025-12-04 07:40:09.232	\N	CANCELLED	10150000	\N	2025-12-04 07:40:09.233	2025-12-06 01:25:50.937	cust_1763101694839	cmgm46vmj0001k1ymlswtaj4j	\N	2025-12-06 01:25:50.937	\N	\N	\N	t	Bancaran	\N	\N	\N	0	0	2025-12-11 00:00:00	OVERALL	2025-12-11 00:00:00	DEFERRED	AMOUNT	350000	10500000
ord_1764737416402	ORD-202512-017	2025-12-03 04:50:16.402	\N	COMPLETED	1025000	\N	2025-12-03 04:50:16.403	2025-12-06 02:24:42.234	cust_1763527614684	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-12-06 02:24:42.233	\N	\N	t	Ps klampis	\N	\N	\N	0	0	2025-12-03 04:50:16.402	OVERALL	\N	IMMEDIATE	AMOUNT	10000	1035000
ord_1764737440066	ORD-202512-018	2025-12-03 04:50:40.066	\N	COMPLETED	410000	\N	2025-12-03 04:50:40.067	2025-12-06 02:24:48.683	cust_1763527567103	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-12-06 02:24:48.682	\N	\N	t	Pa klampis	\N	\N	\N	0	0	2025-12-03 04:50:40.066	OVERALL	\N	IMMEDIATE	AMOUNT	4000	414000
ord_1764993794125	ORD-202512-040	2025-12-06 04:03:14.125	\N	PROCESSING	340000	\N	2025-12-06 04:03:14.319	2025-12-08 01:30:06.683	cmhvhfqoq000ak1gwma9ononx	cmgm46vmj0001k1ymlswtaj4j	\N	\N	\N	\N	\N	t	Ps seddeng	\N	\N	\N	0	0	2025-12-06 04:03:14.125	OVERALL	\N	IMMEDIATE	AMOUNT	10000	350000
ord_1764993847223	ORD-202512-041	2025-12-06 04:04:07.223	\N	PROCESSING	696000	\N	2025-12-06 04:04:07.223	2025-12-08 01:30:23.089	cust_1764993847026	cmgm46vmj0001k1ymlswtaj4j	\N	\N	\N	\N	\N	t	Ps seddeng	\N	\N	\N	0	0	2025-12-06 04:04:07.223	OVERALL	\N	IMMEDIATE	AMOUNT	10000	706000
ord_1764993908422	ORD-202512-042	2025-12-06 04:05:08.422	\N	PROCESSING	2370000	\N	2025-12-06 04:05:08.423	2025-12-08 01:30:52.823	cmi2lda4z00mdk1gw035lmsz5	cmgm46vmj0001k1ymlswtaj4j	\N	\N	\N	\N	\N	t	Ps blega	\N	\N	\N	0	0	2025-12-06 04:05:08.422	OVERALL	\N	IMMEDIATE	AMOUNT	38000	2408000
ord_1764917749854	ORD-202512-036	2025-12-05 06:55:49.854	\N	COMPLETED	5040000	\N	2025-12-05 06:55:49.857	2025-12-08 01:32:40.562	cmhvr28ol0026k1gwesxujj4b	cmgm46vmj0001k1ymlswtaj4j	\N	\N	2025-12-08 01:32:40.561	\N	\N	t	Depan ps galis	\N	\N	\N	0	0	2025-12-05 06:55:49.854	OVERALL	\N	IMMEDIATE	AMOUNT	210000	5250000
ord_1764998105640	ORD-202512-044	2025-12-06 05:15:05.64	\N	PROCESSING	1700000	\N	2025-12-06 05:15:05.641	2025-12-08 01:31:05.686	cust_1764391889985	cmgm469pa0000k1ymivr9ihpj	\N	\N	\N	\N	\N	t	Psr kwanyar	\N	\N	\N	0	0	2025-12-13 00:00:00	OVERALL	2025-12-13 00:00:00	DEFERRED	AMOUNT	50000	1750000
ord_1765120357890	ORD-202512-048	2025-12-07 15:12:37.89	\N	PROCESSING	3430000	\N	2025-12-07 15:12:37.892	2025-12-08 01:31:39.603	cust_1762689962733	cmgm469pa0000k1ymivr9ihpj	\N	\N	\N	\N	\N	t	Galis	\N	\N	\N	0	0	2025-12-07 15:12:37.89	OVERALL	\N	IMMEDIATE	AMOUNT	85000	3515000
ord_1765093536194	ORD-202512-047	2025-12-07 07:45:36.194	\N	PROCESSING	8280000	\N	2025-12-07 07:45:36.199	2025-12-08 01:38:19.435	cmh1nhjy70002k179evyb80ix	cmgm469pa0000k1ymivr9ihpj	\N	\N	\N	\N	\N	t	Perumnas Besel	\N	\N	\N	0	0	2025-12-16 00:00:00	OVERALL	2025-12-16 00:00:00	DEFERRED	AMOUNT	295000	8575000
ord_1765008181312	ORD-202512-045	2025-12-06 08:03:01.312	\N	PROCESSING	3460000	\N	2025-12-06 08:03:01.315	2025-12-08 01:43:43.485	cmii9iiz100tak1pyhzwun16x	cmgm46vmj0001k1ymlswtaj4j	\N	\N	\N	\N	\N	t	Depan ps galis	\N	\N	\N	0	0	2025-12-06 08:03:01.312	OVERALL	\N	IMMEDIATE	AMOUNT	70000	3530000
ord_1764997947931	ORD-202512-043	2025-12-06 05:12:27.931	\N	COMPLETED	410000	\N	2025-12-06 05:12:27.934	2025-12-08 01:50:54.013	cust_1764997946234	cmgm469pa0000k1ymivr9ihpj	\N	\N	2025-12-08 01:50:53.992	\N	\N	t	Tanah merah	\N	\N	\N	0	0	2025-12-06 05:12:27.931	OVERALL	\N	IMMEDIATE	AMOUNT	10000	420000
ord_1765079551632	ORD-202512-046	2025-12-07 03:52:31.632	\N	PROCESSING	20250000	\N	2025-12-07 03:52:31.633	2025-12-08 01:57:05.885	cmii9iiz100tak1pyhzwun16x	cmgm46vmj0001k1ymlswtaj4j	\N	\N	\N	\N	\N	t	Depan ps galis	\N	\N	\N	0	0	2025-12-07 03:52:31.632	OVERALL	\N	IMMEDIATE	AMOUNT	750000	21000000
ord_1765159886711	ORD-202512-049	2025-12-08 02:11:26.711	\N	PROCESSING	1041000	\N	2025-12-08 02:11:26.712	2025-12-08 02:18:04.111	cust_1763366192079	cmgm469pa0000k1ymivr9ihpj	\N	\N	\N	\N	\N	t	Psr blega	\N	\N	\N	0	0	2025-12-08 02:11:26.711	OVERALL	\N	IMMEDIATE	AMOUNT	18000	1059000
ord_1765176017183	ORD-202512-052	2025-12-08 06:40:17.183	\N	PROCESSING	2200000	\N	2025-12-08 06:40:17.184	2025-12-09 01:13:24.596	cmi5h13s800fjk1jv4p57s3cx	cmgm46vmj0001k1ymlswtaj4j	\N	\N	\N	\N	\N	t	Belakang BRI klampis	\N	\N	\N	0	0	2025-12-15 00:00:00	OVERALL	2025-12-15 00:00:00	DEFERRED	AMOUNT	30000	2230000
ord_1765174074976	ORD-202512-051	2025-12-08 06:07:54.976	\N	PROCESSING	175000	\N	2025-12-08 06:07:54.976	2025-12-09 01:14:06.198	cmhsjxi9s0038k1fnhou7h10q	cmgm46vmj0001k1ymlswtaj4j	\N	\N	\N	\N	\N	t	Pasar sore pocokan	\N	\N	\N	0	0	2025-12-08 06:07:54.976	OVERALL	\N	IMMEDIATE	AMOUNT	0	175000
ord_1765173888964	ORD-202512-050	2025-12-08 06:04:48.964	\N	PROCESSING	2550000	\N	2025-12-08 06:04:48.966	2025-12-09 01:14:24.891	cust_1763442529223	cmgm46vmj0001k1ymlswtaj4j	\N	\N	\N	\N	\N	t	Psr labeng	\N	\N	\N	0	0	2025-12-15 00:00:00	OVERALL	2025-12-15 00:00:00	DEFERRED	AMOUNT	75000	2625000
ord_1765243548195	ORD-202512-053	2025-12-09 01:25:48.195	\N	PROCESSING	1760000	\N	2025-12-09 01:25:48.389	2025-12-09 01:26:27.588	cust_1765243547698	cmgm469pa0000k1ymivr9ihpj	\N	\N	\N	\N	\N	t	Patemon	\N	\N	\N	0	0	2025-12-09 01:25:48.195	OVERALL	\N	IMMEDIATE	AMOUNT	24000	1784000
ord_1765243814691	ORD-202512-054	2025-12-09 01:30:14.691	\N	PROCESSING	961000	\N	2025-12-09 01:30:14.692	2025-12-09 01:31:34.188	cust_1763441569977	cmgm469pa0000k1ymivr9ihpj	\N	\N	\N	\N	\N	t	Psr labeng	\N	\N	\N	0	0	2025-12-09 01:30:14.691	OVERALL	\N	IMMEDIATE	AMOUNT	13000	974000
ord_1765260698842	ORD-202512-057	2025-12-09 06:11:38.842	\N	PENDING_CONFIRMATION	10900000	\N	2025-12-09 06:11:38.843	2025-12-09 06:11:38.842	cmhvr28ol0026k1gwesxujj4b	cmgm46vmj0001k1ymlswtaj4j	\N	\N	\N	\N	\N	t	Depan ps galis	\N	\N	\N	0	0	2025-12-09 06:11:38.842	OVERALL	\N	IMMEDIATE	AMOUNT	250000	11150000
ord_1765256045451	ORD-202512-055	2025-12-09 04:54:05.451	\N	PROCESSING	3440000	\N	2025-12-09 04:54:05.454	2025-12-10 01:22:19.045	cmgu92zye001zk1ym0kwqyhaz	cmgm46vmj0001k1ymlswtaj4j	\N	\N	\N	\N	\N	t	arosbaya	\N	\N	\N	0	0	2025-12-16 00:00:00	OVERALL	2025-12-16 00:00:00	DEFERRED	AMOUNT	60000	3500000
ord_1765256190255	ORD-202512-056	2025-12-09 04:56:30.255	\N	PROCESSING	557000	\N	2025-12-09 04:56:30.256	2025-12-10 01:22:40.036	cust_1765256190249	cmgm46vmj0001k1ymlswtaj4j	\N	\N	\N	\N	\N	t	Raya burneh	\N	\N	\N	0	0	2025-12-09 04:56:30.255	OVERALL	\N	IMMEDIATE	AMOUNT	3000	560000
ord_1765260765116	ORD-202512-058	2025-12-09 06:12:45.116	\N	PROCESSING	8200000	\N	2025-12-09 06:12:45.116	2025-12-10 01:36:10.754	cust_1763101694839	cmgm46vmj0001k1ymlswtaj4j	\N	\N	\N	\N	\N	t	Bancaran	\N	\N	\N	0	0	2025-12-16 00:00:00	OVERALL	2025-12-16 00:00:00	DEFERRED	AMOUNT	200000	8400000
\.


--
-- Data for Name: payments; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.payments ("paymentDate", amount, notes, "createdAt", "updatedAt", "invoiceId", id, method, reference, "paymentCode", "proofUrl", status, "userId", "namaBankPenerbit", "namaPenerima", "namaPengirim", "nomorCek", "rekeningPenerima", "rekeningPengirim", "tanggalCek", "tanggalJatuhTempo") FROM stdin;
2025-11-10 00:00:00	3140000	\N	2025-11-10 04:41:10.336	2025-11-10 07:08:53.006	cmhsf5q0a001ak1fnj6ugdj7o	cmhsnn2kg003ek1fnzeo5m8j8	TRANSFER_BANK	\N	PAY/11/2025/0001	\N	CLEARED	owner123	\N	CV HM Jaya berkah 	Moh Shohibul bahri	\N	1855999911	1851619823	\N	\N
2025-11-11 00:00:00	1736000	\N	2025-11-11 05:24:27.32	2025-11-11 05:26:03.616	cmhsf72t1001kk1fnc9rhr8ar	cmhu4ml2v0075k1fnd3o9c8cz	CASH	\N	PAY/11/2025/0002	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-11 00:00:00	170000	\N	2025-11-11 05:29:30.041	2025-11-12 01:55:54.176	cmhtwqenc0058k1fnjebrvpra	cmhu4t2nt007fk1fnizmjtcvn	CASH	\N	PAY/11/2025/0007	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-11 00:00:00	220000	\N	2025-11-11 05:29:03.738	2025-11-12 13:37:08.631	cmhtwk3tt004ak1fnqk91qtji	cmhu4sid5007bk1fnudo2ez1h	CASH	\N	PAY/11/2025/0005	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-11 00:00:00	1025000	\N	2025-11-11 05:28:47.035	2025-11-12 13:37:22.585	cmhtwnsto004mk1fn4f8bsuvo	cmhu4s5h70079k1fnvt2iexw5	CASH	\N	PAY/11/2025/0004	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-11 00:00:00	170000	\N	2025-11-11 05:28:11.409	2025-11-12 13:37:37.016	cmhtwp3dx004sk1fnus2vadag	cmhu4rdzk0077k1fnnhxufong	CASH	\N	PAY/11/2025/0003	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-11 00:00:00	170000	\N	2025-11-11 05:29:17.599	2025-11-12 13:37:50.433	cmhtwltkp004gk1fnvro6r5to	cmhu4st26007dk1fnkg8qjzsd	CASH	\N	PAY/11/2025/0006	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-12 00:00:00	340000	\N	2025-11-12 03:21:45.442	2025-11-12 13:38:47.79	cmhvcva4f0095k1fn9uitgwir	cmhvfonab0001k1gwd7fsxdhc	CASH	\N	PAY/11/2025/0008	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-12 00:00:00	440000	\N	2025-11-12 03:34:24.87	2025-11-12 13:39:56.406	cmhvcvh4s009bk1fnf4964vel	cmhvg4x9i0003k1gw3g2t8orr	CASH	\N	PAY/11/2025/0009	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-12 00:00:00	440000	\N	2025-11-12 03:41:55.995	2025-11-12 13:40:44.852	cmhvcsucv008rk1fn3mry6w71	cmhvgelcq0007k1gwqk018bdm	CASH	\N	PAY/11/2025/0011	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-12 00:00:00	170000	\N	2025-11-12 04:26:02.131	2025-11-12 13:41:18.814	cmhvcr2mo008fk1fncy8fxg1f	cmhvhzb4j0010k1gwqjgywvno	CASH	\N	PAY/11/2025/0013	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-12 00:00:00	840000	Lunas	2025-11-12 07:04:13.041	2025-11-12 13:42:09.13	cmhvcwu19009tk1fnybvxva81	cmhvnmqcy0023k1gwg0jho7sh	CASH	\N	PAY/11/2025/0015	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-12 00:00:00	170000	\N	2025-11-12 04:07:52.315	2025-11-12 13:42:37.526	cmhvcv2o6008zk1fncsbu0a9n	cmhvhby7v0009k1gwyhhsdzcs	CASH	\N	PAY/11/2025/0012	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-12 00:00:00	220000	\N	2025-11-12 03:36:59.054	2025-11-12 13:43:07.177	cmhvcvvd8009hk1fn19ty3jmg	cmhvg888d0005k1gwtc04e1ou	CASH	\N	PAY/11/2025/0010	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-12 00:00:00	205000	Lunas	2025-11-12 07:07:33.04	2025-11-12 13:43:38.265	cmhvcrzrn008lk1fn3441kra5	cmhvnr0og0025k1gwaqs8akx2	CASH	\N	PAY/11/2025/0016	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-13 00:00:00	1296000	Lunas 	2025-11-13 03:25:56.612	2025-11-15 01:53:26.963	cmhwskfbh003rk1gw2yd6wqeq	cmhwv9vr8006zk1gwytqh3r34	CASH	\N	PAY/11/2025/0018	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-13 00:00:00	205000	Lunas	2025-11-13 03:15:26.329	2025-11-15 13:39:37.735	cmhwslkl70045k1gwprd9dkox	cmhwuwdfd006sk1gwyrh4h92u	CASH	\N	PAY/11/2025/0017	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-13 00:00:00	346000	Lunas 	2025-11-13 03:29:23.247	2025-11-15 13:40:12.536	cmhwsy35o0057k1gwzt8qrbmy	cmhwveb730074k1gwwiojw14c	CASH	\N	PAY/11/2025/0019	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-17 00:00:00	1859000	Lunas 	2025-11-17 07:14:47.793	2025-11-18 00:58:44.742	cmi2gbmqv00jfk1gw79apjnig	cmi2t7lgx00oyk1gwrmkb6xvv	CASH	\N	PAY/11/2025/0042	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-17 00:00:00	170000	Lunas 	2025-11-17 07:14:00.708	2025-11-18 00:59:03.557	cmi2gedmb00jxk1gwm1fhyota	cmi2t6l5000otk1gwuye1ba4d	CASH	\N	PAY/11/2025/0041	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-17 00:00:00	1299000	Lunas 	2025-11-17 07:13:30.269	2025-11-18 00:59:21.613	cmi2iicfk00l3k1gwfrwpoqv4	cmi2t5xnh00ook1gwfhavyrrx	CASH	\N	PAY/11/2025/0040	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-17 00:00:00	438000	Lunas	2025-11-17 07:12:55.598	2025-11-18 00:59:35.313	cmi2g773l00ixk1gw77fl31jh	cmi2t56we00oik1gwud263baw	CASH	\N	PAY/11/2025/0039	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-17 00:00:00	8600000	Lunas 	2025-11-17 07:12:17.333	2025-11-18 00:59:49.978	cmi2g8jvh00j3k1gw3mem5fjv	cmi2t4ddh00odk1gwqu5d16hn	CASH	\N	PAY/11/2025/0038	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-17 00:00:00	13600000	Lunas 	2025-11-17 05:27:16.464	2025-11-18 01:00:10.752	cmi2ihg4a00ktk1gwhrdco0np	cmi2pdblc00nwk1gwd6asx40h	CASH	\N	PAY/11/2025/0037	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-16 00:00:00	205000	Lunas+ nambah 1	2025-11-16 01:55:54.739	2025-11-18 01:00:24.508	cmhy7mspv008vk1gw7vs40ojl	cmi12dnn700hdk1gwyspeh801	CASH	\N	PAY/11/2025/0036	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-12 00:00:00	4697000	\N	2025-11-12 04:30:30.897	2025-11-18 01:09:51.346	cmhsf8ats001qk1fnfwj4olh0	cmhvi52i9001lk1gwdvb8ehg0	CASH	\N	PAY/11/2025/0014	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-15 00:00:00	3460000	Lunas 	2025-11-15 06:39:56.337	2025-11-18 01:10:09.338	cmhzmy1rw00dvk1gw6wp9pvnm	cmhzx32cx00gyk1gwxnczufvr	CASH	\N	PAY/11/2025/0035	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-15 00:00:00	170000	Lunas 	2025-11-15 06:32:12.903	2025-11-18 01:10:25.536	cmhzmzjdx00f1k1gw3kuec1cv	cmhzwt4rr00gwk1gw2ar4zfxd	CASH	\N	PAY/11/2025/0034	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-15 00:00:00	350000	Lunas 	2025-11-15 03:54:51.364	2025-11-18 01:10:44.847	cmhzmwani00d1k1gw0sjx787z	cmhzr6rms00ffk1gw9dnj5t82	CASH	\N	PAY/11/2025/0027	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-15 00:00:00	220000	Lunas	2025-11-15 04:07:53.664	2025-11-18 01:10:51.692	cmhzmz66u00evk1gw5wrotryk	cmhzrnj9b00fmk1gwa9yco55t	CASH	\N	PAY/11/2025/0028	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-15 00:00:00	348000	Lunas 	2025-11-15 04:47:12.289	2025-11-18 01:10:58.233	cmhzmx2vb00ddk1gwmxprnjj0	cmhzt236o00frk1gwwg9oid7u	CASH	\N	PAY/11/2025/0029	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-15 00:00:00	205000	Lunas 	2025-11-15 04:48:01.513	2025-11-18 01:11:05.197	cmhzmxsfj00dpk1gwij6eqgt5	cmhzt356100fwk1gwi94p90bt	CASH	\N	PAY/11/2025/0030	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-15 00:00:00	850000	Lunas 	2025-11-15 05:55:18.61	2025-11-18 01:11:15.562	cmhzmycbx00e1k1gwm59pgpok	cmhzvho7m00gok1gw9njd61zw	CASH	\N	PAY/11/2025/0033	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-15 00:00:00	2206000	Lunas 	2025-11-15 04:48:41.732	2025-11-18 01:11:20.995	cmhzmyykf00ehk1gwct7x591v	cmhzt407800g3k1gwi1zztv7c	CASH	\N	PAY/11/2025/0031	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-15 00:00:00	375000	Lunas	2025-11-15 05:18:46.304	2025-11-18 01:11:28.789	cmhzmylwy00e7k1gwlhn36ym3	cmhzu6om800gjk1gwz2xbtb5h	CASH	\N	PAY/11/2025/0032	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-15 00:00:00	205000	Lunas	2025-11-15 03:13:16.505	2025-11-18 01:11:36.925	cmhzmwp3m00d7k1gw1t1gjbbk	cmhzppal500fak1gw80juexhq	CASH	\N	PAY/11/2025/0026	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-13 00:00:00	516000	Lunas 	2025-11-13 03:41:02.472	2025-11-18 01:11:46.157	cmhwspwjd004bk1gwo2u0vj6x	cmhwvtapz007ak1gwwygcvwmn	CASH	\N	PAY/11/2025/0020	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-13 00:00:00	560000	Lunas 	2025-11-13 04:56:35.816	2025-11-18 01:11:54.79	cmhwsr5ko004lk1gw9d2z8dr5	cmhwyigo8007rk1gwvobu3009	CASH	\N	PAY/11/2025/0021	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-13 00:00:00	507000	Lunas	2025-11-13 06:04:42.581	2025-11-18 01:12:03.211	cmhwt15uz005dk1gwyliso9mc	cmhx0y21h0080k1gwhakps0o6	CASH	\N	PAY/11/2025/0022	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-14 00:00:00	205000	Lunas 	2025-11-14 07:48:07.921	2025-11-18 01:12:10.44	cmhy7nizd009bk1gwgw7hhcoi	cmhyk2ws100bqk1gwlaol1u6a	CASH	\N	PAY/11/2025/0025	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-14 00:00:00	2405000	Lunas 	2025-11-14 06:33:35.286	2025-11-18 01:12:17.189	cmhy7nuoa009hk1gwzkeg810a	cmhyhf1o600avk1gwvzpkkmin	CASH	\N	PAY/11/2025/0024	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-13 00:00:00	440000	Lunas	2025-11-13 06:17:48.924	2025-11-18 01:12:22.325	cmhwt1szs005jk1gw1xt4m1s4	cmhx1ewsb0085k1gwi2yx4bka	CASH	\N	PAY/11/2025/0023	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-17 00:00:00	1531000	Lunas 	2025-11-17 07:39:58.378	2025-11-18 00:58:15.638	cmi2iizw100ldk1gw6qf5j469	cmi2u3z1m00pbk1gwouovlzpj	CASH	\N	PAY/11/2025/0043	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-18 00:00:00	205000	Lunas 	2025-11-18 01:33:05.158	2025-11-18 01:49:34.874	cmi2gdlgx00jrk1gwku1eqxdu	cmi3wg07a00sak1gwn09tjfap	CASH	\N	PAY/11/2025/0044	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-18 00:00:00	23560000	\N	2025-11-18 04:08:39.029	2025-11-18 04:08:55.77	cmhwt5nvr005vk1gw80v0gi19	cmi42029g0015k1jvgw51ks7o	CASH	\N	PAY/11/2025/0045	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-18 06:02:36.806	1458000	Lunas 	2025-11-18 06:02:36.808	2025-11-18 06:02:36.808	cmi3wjyaz00szk1gw4tkz91q2	cmi462mbs004rk1jvfk4iqg0q	CASH	\N	PAY/11/2025/0053	\N	PENDING	cmgm48o4n0004k1ymnqg3muxa	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-18 00:00:00	1345000	Lunas 	2025-11-18 06:55:22.625	2025-11-18 14:16:45.136	cmi3wl02o00uhk1gwmkoj3f4k	cmi47yh350059k1jvneunicj2	CASH	\N	PAY/11/2025/0057	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-18 00:00:00	3450000	Lunas	2025-11-18 06:09:24.25	2025-11-18 14:17:58.604	cmi3wllwn00wfk1gwqv6rbvz7	cmi46bcpm004vk1jv64me0m13	CASH	\N	PAY/11/2025/0055	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-18 00:00:00	340000	Lunas	2025-11-18 04:13:38.749	2025-11-18 14:18:15.702	cmi3wki7g00tpk1gwli7nvxig	cmi426hj1001dk1jv48vw7p1n	CASH	\N	PAY/11/2025/0046	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-18 00:00:00	1384000	Lunas 	2025-11-18 04:46:46.862	2025-11-18 14:18:40.016	cmi3wl95t00v9k1gwbez7lz8r	cmi43d3ke003wk1jvcbz2dehj	CASH	\N	PAY/11/2025/0052	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-18 00:00:00	1458000	Lunas 	2025-11-18 06:02:37.505	2025-11-18 14:19:15.384	cmi3wjyaz00szk1gw4tkz91q2	cmi462mv5004tk1jvg412qofr	CASH	\N	PAY/11/2025/0054	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-18 00:00:00	5070000	Lunas 	2025-11-18 04:46:22.056	2025-11-18 14:20:18.336	cmi3wkwil00ubk1gwdfriv8pz	cmi43ckfb003uk1jv0ynx9961	CASH	\N	PAY/11/2025/0051	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-18 00:00:00	1168000	Lunas	2025-11-18 04:14:21.248	2025-11-18 14:20:59.509	cmi3wk6t100t9k1gwhq4h1cj1	cmi427ebk001hk1jvyzg1slof	CASH	\N	PAY/11/2025/0048	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-18 00:00:00	2627000	Lunas 	2025-11-18 06:29:13.245	2025-11-18 14:21:49.506	cmi3wl5r400uvk1gwsu4q2i4a	cmi470u580052k1jv7v0jaq9x	CASH	\N	PAY/11/2025/0056	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-18 00:00:00	205000	Lunas	2025-11-18 04:14:02.53	2025-11-18 14:22:38.868	cmi3wkc8000tjk1gwn0uslp5r	cmi426zvm001fk1jvvecg21ca	CASH	\N	PAY/11/2025/0047	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-18 00:00:00	553000	Lunas	2025-11-18 04:14:54.209	2025-11-18 14:22:58.398	cmi3wksr100u1k1gwcsebjdow	cmi4283r4001nk1jvqhv2qwd5	CASH	\N	PAY/11/2025/0049	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-18 00:00:00	696000	Lunas 	2025-11-18 04:16:37.887	2025-11-18 14:23:25.248	cmi3wknpl00tvk1gwy7s3v4nu	cmi42abr3001vk1jvzssfonq8	CASH	\N	PAY/11/2025/0050	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-19 00:00:00	9140000	Lunas 	2025-11-19 08:36:13.039	2025-11-19 14:57:26.22	cmi5cqrla00clk1jvc9tv977z	cmi5r00a800jok1jv7kzjzibe	CASH	\N	PAY/11/2025/0069	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-19 00:00:00	340000	Lunas 	2025-11-19 05:55:37.638	2025-11-19 14:58:45.114	cmi5cmvxn00b5k1jvbr1za6o0	cmi5l9hk600j0k1jvnaul56tk	CASH	\N	PAY/11/2025/0068	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-19 00:00:00	205000	Lunas 	2025-11-19 05:55:08.331	2025-11-19 14:58:54.39	cmi5cj5qa009nk1jvj1k5z92v	cmi5l8uy300ivk1jvfov8x84c	CASH	\N	PAY/11/2025/0067	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-19 00:00:00	1859000	Lunas 	2025-11-19 05:54:19.526	2025-11-19 14:59:09.211	cmi5cjzt7009zk1jvuru6onwr	cmi5l7tae00iqk1jv9fjhedrk	CASH	\N	PAY/11/2025/0066	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-19 00:00:00	205000	Lunas 	2025-11-19 04:54:12.757	2025-11-19 14:59:21.232	cmi5ci8th0095k1jv9i0dh39x	cmi5j2iac00i0k1jvbhv0bo1w	CASH	\N	PAY/11/2025/0065	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-19 00:00:00	348000	Lunas 	2025-11-19 04:53:16.005	2025-11-19 14:59:32.934	cmi5chl0f0089k1jviagoikdt	cmi5j1ahx00hvk1jvu61vqbau	CASH	\N	PAY/11/2025/0064	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-19 00:00:00	1704000	Lunas 	2025-11-19 04:52:48.218	2025-11-19 14:59:41.566	cmi5chsri008fk1jv9t6i6dq3	cmi5j0p2100htk1jvdeqxxiai	CASH	\N	PAY/11/2025/0063	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-19 00:00:00	220000	Lunas	2025-11-19 04:28:13.343	2025-11-19 14:59:49.075	cmi5citac009bk1jvudykwjxo	cmi5i531a00hek1jv10ngix5k	CASH	\N	PAY/11/2025/0062	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-19 00:00:00	205000	Lunas 	2025-11-19 04:27:33.917	2025-11-19 14:59:56.001	cmi5cizcn009hk1jvl2p4rt9n	cmi5i48m500h8k1jvw5uoduw2	CASH	\N	PAY/11/2025/0061	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-19 00:00:00	410000	Lunas 	2025-11-19 04:21:25.016	2025-11-19 15:00:01.732	cmi5chxts008pk1jvvjt1r5l9	cmi5hwbyw00h3k1jvn8z9oaps	CASH	\N	PAY/11/2025/0060	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-19 00:00:00	568000	Lunas 	2025-11-19 04:20:54.046	2025-11-19 15:00:16.056	cmi5ci3ck008vk1jvwfq9wy06	cmi5hvo2m00h1k1jvzogzhqgu	CASH	\N	PAY/11/2025/0059	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-19 00:00:00	3270000	Lunas	2025-11-19 03:53:16.862	2025-11-19 15:00:26.471	cmi5cltwl00apk1jvrdp9zunt	cmi5gw5dq00fck1jv1nrolraa	CASH	\N	PAY/11/2025/0058	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-20 05:02:45.118	410000	Lunas	2025-11-20 05:02:45.119	2025-11-21 01:55:13.038	cmi6rsxka00o4k1jvotasd9gn	cmi6ytcan00qlk1jvz3c7st95	CASH	\N	PAY/11/2025/0076	\N	CANCELED	cmgm48o4n0004k1ymnqg3muxa	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-21 00:00:00	170000	Lunas 	2025-11-21 04:29:47.692	2025-11-21 09:42:25.599	cmi86hjev00uhk1jveq9iv66v	cmi8d2t640176k1jvlgsd1s07	CASH	\N	PAY/11/2025/0082	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-21 00:00:00	170000	Lunas 	2025-11-21 04:29:11.581	2025-11-21 09:43:23.535	cmi86945500u5k1jv48vtx6bt	cmi8d21b00171k1jvc3syv3zc	CASH	\N	PAY/11/2025/0081	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-21 00:00:00	340000	Lunas	2025-11-21 03:33:21.086	2025-11-21 09:43:38.532	cmi866ln000tlk1jve3uh3uic	cmi8b281p016lk1jvxfba8efk	CASH	\N	PAY/11/2025/0080	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-21 00:00:00	375000	Lunas 	2025-11-21 03:32:33.148	2025-11-21 09:43:52.488	cmi86649l00tbk1jv29wa7kcb	cmi8b17240164k1jvizexneeq	CASH	\N	PAY/11/2025/0079	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-21 00:00:00	1098000	Lunas 	2025-11-21 03:31:34.038	2025-11-21 09:44:07.85	cmi868rkp00trk1jvpnr3fwkt	cmi8azxg6015ik1jvzu8mu66c	CASH	\N	PAY/11/2025/0078	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-20 00:00:00	1168000	Lunas 	2025-11-20 06:26:18.143	2025-11-21 09:44:19.516	cmi6rnb5000muk1jvg2aq9uc0	cmi71ssdb00r4k1jve45pubop	CASH	\N	PAY/11/2025/0077	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-20 00:00:00	205000	Lunas 	2025-11-20 05:02:04.128	2025-11-21 09:44:32.455	cmi6rqtrg00nmk1jv6s3v8yqm	cmi6ysgo000qgk1jvt2xbuh9c	CASH	\N	PAY/11/2025/0075	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-20 00:00:00	348000	Lunas 	2025-11-20 04:41:44.584	2025-11-21 09:44:58.98	cmi6rs6h000nyk1jvsln4h8rt	cmi6y2bns00qbk1jva8lkc5bt	CASH	\N	PAY/11/2025/0074	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-20 00:00:00	205000	Lunas 	2025-11-20 04:25:27.259	2025-11-21 09:45:09.138	cmi6rihmr00lkk1jvyp7ou4td	cmi6xhdjv00q6k1jvzi1jft6w	CASH	\N	PAY/11/2025/0073	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-19 00:00:00	1025000	\N	2025-11-19 15:12:53.457	2025-11-25 02:34:28.901	cmhrnrq1w000fk1fnfu0dm1g4	cmi6564sx00jyk1jvahviyuf7	CASH	\N	PAY/11/2025/0070	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-22 00:00:00	1095000	Lunas	2025-11-22 06:05:19.529	2025-11-25 02:34:39.841	cmi9lai8i0025k1pyeruyqe7z	cmi9vxijt003sk1pyfbvy52gp	CASH	\N	PAY/11/2025/0085	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-24 00:00:00	2125000	Lunas 	2025-11-24 02:54:59.013	2025-11-25 02:35:23.104	cmiazj04z004uk1pynbuhm7ck	cmick0fr80064k1pyfnup1e5t	CASH	\N	PAY/11/2025/0086	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-24 00:00:00	5040000	Lunas 	2025-11-24 02:55:34.096	2025-11-25 02:35:31.304	cmiazkgqs005ek1pyilc95571	cmick16tr0069k1py3lxrcbjh	CASH	\N	PAY/11/2025/0087	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-20 00:00:00	205000	Lunas 	2025-11-20 03:49:07.74	2025-11-25 02:36:14.538	cmi6rraqy00nsk1jvrgydte7b	cmi6w6ntn00pqk1jvvb9ycxgq	CASH	\N	PAY/11/2025/0071	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-20 00:00:00	1373000	Lunas 	2025-11-20 04:24:03.154	2025-11-25 02:36:23.677	cmi6riwca00lqk1jvwapta0t7	cmi6xfknm00q4k1jv2v2vve3c	CASH	\N	PAY/11/2025/0072	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-22 00:00:00	2070000	Lunas 	2025-11-22 02:51:36.986	2025-11-28 08:24:41.464	cmi9ov8s3002sk1pyqv1qu38h	cmi9p0eje0031k1pyjztixh0r	CASH	\N	PAY/11/2025/0084	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-21 00:00:00	17200000	Lunas	2025-11-21 10:57:26.047	2025-11-25 02:33:18.1	cmi6rwab900oqk1jv0tvjgte0	cmi8qxbfj000ok1py28q58h1k	CASH	\N	PAY/11/2025/0083	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-24 00:00:00	13460000	Lunas 	2025-11-24 07:01:11.77	2025-11-25 02:35:38.517	cmiazk4p00054k1pyv8aaooyn	cmicst2hm0082k1pyolqf7645	CASH	\N	PAY/11/2025/0093	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-24 00:00:00	696000	Lunas 	2025-11-24 04:40:02.238	2025-11-25 02:35:42.848	cmi8g5k3e018jk1jv4jisozsb	cmicnrjcu006yk1pyc060k5rx	CASH	\N	PAY/11/2025/0092	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-24 00:00:00	615000	Lunas 	2025-11-24 04:39:33.254	2025-11-25 02:35:46.699	cmi8g55em0187k1jvficbnp9a	cmicnqwzq006tk1py9ekjc58j	CASH	\N	PAY/11/2025/0091	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-24 00:00:00	205000	Lunas 	2025-11-24 04:38:42.053	2025-11-25 02:35:51.585	cmib090ks005uk1pylhm5po2n	cmicnpthg006ok1py7xskv7ne	CASH	\N	PAY/11/2025/0090	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-24 00:00:00	170000	Lunas 	2025-11-24 04:35:53.964	2025-11-25 02:35:55.513	cmi8g5c4i018dk1jv11wr22b6	cmicnm7sc006jk1py4lyhmftc	CASH	\N	PAY/11/2025/0089	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-24 00:00:00	340000	Lunas	2025-11-24 02:56:26.972	2025-11-25 02:35:59.557	cmiaziad6004ik1pyw3e35wfp	cmick2bmk006ek1pyovxoe0pv	CASH	\N	PAY/11/2025/0088	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-25 00:00:00	680000	Lunas	2025-11-25 07:57:54.703	2025-11-26 02:19:42.79	cmiaziqis004ok1pyzu894yyj	cmiea9uvj00cpk1pyql9p74e3	CASH	\N	PAY/11/2025/0094	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-25 00:00:00	688000	Lunas	2025-11-25 08:02:55.023	2025-11-26 02:20:16.653	cmidwzapy00bbk1pyhhj3tu1v	cmieagalr00dpk1pyoen5vvqs	CASH	\N	PAY/11/2025/0100	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-25 00:00:00	1041000	Lunas	2025-11-25 08:02:12.238	2025-11-26 02:20:25.034	cmidx09fy00blk1pyfne6jjjb	cmieafdl900djk1pya2jrsf1u	CASH	\N	PAY/11/2025/0099	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-25 00:00:00	1690000	Lunas	2025-11-25 07:59:03.711	2025-11-26 02:20:31.503	cmidwug5q00a3k1py8tylyy8t	cmieabc4e00cuk1pyklmw6s6d	CASH	\N	PAY/11/2025/0095	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-25 00:00:00	205000	Lunas	2025-11-25 07:59:42.24	2025-11-26 02:20:39.158	cmidww1pb00afk1pyslsil3lk	cmieac5uo00czk1pygu4fjuzu	CASH	\N	PAY/11/2025/0096	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-25 00:00:00	515000	Lunas 	2025-11-25 08:00:15.361	2025-11-26 02:20:45.282	cmidwt0hs009jk1pyky9k6yd4	cmieacveo00d6k1pyeljw0ywi	CASH	\N	PAY/11/2025/0097	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-25 00:00:00	850000	Lunas 	2025-11-25 08:00:56.293	2025-11-26 02:20:51.849	cmidwtzif009xk1pyntze15s2	cmieadqzp00dbk1py34c4ao8t	CASH	\N	PAY/11/2025/0098	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-26 00:00:00	1039500	Lunas	2025-11-26 05:55:05.054	2025-11-27 01:32:20.779	cmifbn87500gqk1pyon6jmoiz	cmiflbr3100idk1pyt0o5b40g	CASH	\N	PAY/11/2025/0106	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-26 00:00:00	1608000	Lunas	2025-11-26 05:54:33.067	2025-11-27 01:32:30.465	cmifbm0ul00g2k1pyal0oc9yd	cmiflb2ej00i8k1py02lvj26g	CASH	\N	PAY/11/2025/0105	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-26 00:00:00	1000000	Lunas	2025-11-26 05:54:16.287	2025-11-27 01:32:37.186	cmifbhi4300f8k1pyrd3wdb76	cmiflapge00i6k1pyd9xh35lf	CASH	\N	PAY/11/2025/0104	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-26 00:00:00	330000	Lunas	2025-11-26 05:53:56.765	2025-11-27 01:32:41.09	cmidwy45q00ark1pya816gzu8	cmiflaae500i4k1pygwehw6q0	CASH	\N	PAY/11/2025/0103	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-26 00:00:00	3322000	\N	2025-11-26 03:01:31.592	2025-11-27 01:32:50.857	cmifbl5mk00fok1pynn6nuw66	cmiff4k0800h1k1py078hhoo0	TRANSFER_BANK	\N	PAY/11/2025/0102	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	CV.hm jaya berkah 	Moh Shohibul bahri	\N	1855999911	1851619823	\N	\N
2025-11-25 00:00:00	8250000	\N	2025-11-25 14:01:48.332	2025-11-27 09:37:25.695	cmhvcwmcp009nk1fn27x3wpsw	cmien9tt900e1k1py879seh9f	CASH	\N	PAY/11/2025/0101	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-27 00:00:00	6779000	\N	2025-11-27 09:42:45.47	2025-11-27 09:43:28.185	cmi5ct4fl00dnk1jvynevbf1m	cmih8we7200qik1py84fw1526	CASH	\N	PAY/11/2025/0117	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-27 00:00:00	615000	Lunas	2025-11-27 01:55:38.401	2025-11-27 09:45:22.275	cmigrag7j00lck1py49k17etf	cmigs7odd00mdk1pybw371pun	CASH	\N	PAY/11/2025/0107	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-27 00:00:00	3817000	\N	2025-11-27 09:49:10.63	2025-11-27 09:49:42.285	cmi2gc1iq00jlk1gwn2kbgkxw	cmih94ndy00qmk1py0sx64lrs	CASH	\N	PAY/11/2025/0119	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-27 00:00:00	3545000	\N	2025-11-27 09:47:56.455	2025-11-27 09:49:50.967	cmhy7naev0091k1gw4gfc3lje	cmih9325j00qkk1pytr9dkxnc	CASH	\N	PAY/11/2025/0118	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-27 00:00:00	346000	\N	2025-11-27 09:51:49.604	2025-11-27 09:56:02.065	cmi6ro7p300n4k1jvesuqurbf	cmih9821w00qok1pye3v6gh99	CASH	\N	PAY/11/2025/0120	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-27 00:00:00	11580000	\N	2025-11-27 09:55:41.509	2025-11-27 09:56:09.431	cmi2u6ypa00pnk1gwjlzsyr4r	cmih9d0zo00qsk1py0lfq7i5o	CASH	\N	PAY/11/2025/0122	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-27 00:00:00	2050000	\N	2025-11-27 09:54:30.58	2025-11-27 09:56:16.533	cmi6rggen00lek1jvbggbaodt	cmih9bi9g00qqk1py33t2s88y	CASH	\N	PAY/11/2025/0121	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-27 00:00:00	3460000	\N	2025-11-27 14:41:01.756	2025-11-27 14:42:00.316	cmi2fzbzu00i9k1gwi02k6qn5	cmihjjz2300qyk1py1y2ij67s	CASH	\N	PAY/11/2025/0124	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-27 00:00:00	1371000	\N	2025-11-27 14:39:01.998	2025-11-27 14:42:06.676	cmhtwq4yk004yk1fnwmuskmrl	cmihjhenl00qwk1pyzf6dh0ud	CASH	\N	PAY/11/2025/0123	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-27 00:00:00	510000	Lunas 	2025-11-27 07:27:19.492	2025-11-27 23:59:52.908	cmigr400h00juk1py2xn2lge9	cmih4285f00q0k1pyiylt1k4t	CASH	\N	PAY/11/2025/0116	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-27 00:00:00	170000	Lunas 	2025-11-27 05:14:41.338	2025-11-28 00:00:07.499	cmigr4cpm00k0k1py7vxssieu	cmigzbnll00pck1py3fgkksg8	CASH	\N	PAY/11/2025/0112	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-27 00:00:00	800000	Lunas 	2025-11-27 05:12:22.177	2025-11-28 00:00:20.392	cmigr7igp00kik1pydbzxd4xh	cmigz8o8000p3k1py9sm6uocm	CASH	\N	PAY/11/2025/0111	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-27 00:00:00	696000	Lunas 	2025-11-27 07:26:41.771	2025-11-28 00:00:35.221	cmigr29qk00jik1pysqbaeg8o	cmih41f1m00pvk1py69t97swq	CASH	\N	PAY/11/2025/0115	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-27 00:00:00	205000	Lunas	2025-11-27 04:34:05.593	2025-11-28 00:00:50.79	cmifbh2se00f2k1pyltc43ied	cmigxvg6100nlk1pyhsfpjhes	CASH	\N	PAY/11/2025/0108	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-27 00:00:00	440000	Lunas 	2025-11-27 04:34:47.821	2025-11-28 00:01:01.627	cmigr5pjd00k6k1pyuat2t197	cmigxwcr100nqk1py8grhxzp9	CASH	\N	PAY/11/2025/0109	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-27 00:00:00	340000	Lunas 	2025-11-27 05:11:10.798	2025-11-28 00:01:11.394	cmigr3eyp00jok1pyppplu8jp	cmigz755a00owk1py5e7cr3wo	CASH	\N	PAY/11/2025/0110	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-27 00:00:00	170000	Lunas 	2025-11-27 05:15:21.682	2025-11-28 00:01:22.637	cmigr8ajm00kwk1pysc57fa53	cmigzciq900phk1py9bkun0a3	CASH	\N	PAY/11/2025/0113	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-28 00:00:00	4770000	\N	2025-11-28 00:08:19.216	2025-11-28 00:08:31.648	cmi5cm0y300avk1jv5d6gvnmc	cmii3tij500r0k1pyd3sj2nrk	CASH	\N	PAY/11/2025/0125	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-28 00:00:00	205000	Lunas	2025-11-28 06:35:22.2	2025-11-28 08:10:59.499	cmii65fut00rsk1pyvz1ehqqn	cmiihn9i000wnk1pyhr2a89wh	CASH	\N	PAY/11/2025/0127	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-28 00:00:00	330000	Lunas	2025-11-28 06:37:21.73	2025-11-28 08:11:33.814	cmii64yb100rck1pys55xvnkq	cmiihptqa00wzk1py6ip12v9z	CASH	\N	PAY/11/2025/0129	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-28 00:00:00	696000	Lunas 	2025-11-28 06:33:19.304	2025-11-28 08:12:05.051	cmigyvzjc00o3k1pytkoso6ar	cmiihkmo800wak1pyiu5ycfhl	CASH	\N	PAY/11/2025/0126	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-28 00:00:00	375000	Lunas 	2025-11-28 06:36:13.893	2025-11-28 08:12:27.012	cmigywkqn00o9k1pyvmrd82yr	cmiihoddw00wtk1pynwfyp5xp	CASH	\N	PAY/11/2025/0128	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-27 00:00:00	1025000	Lunas 	2025-11-27 05:16:21.947	2025-11-28 08:19:53.071	cmifbk7ra00fik1py1p5dfrem	cmigzdt8b00pmk1py2r6sc3tc	CASH	\N	PAY/11/2025/0114	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-28 00:00:00	4562000	\N	2025-11-28 08:05:50.941	2025-11-28 08:06:55.937	cmi86qc1k00v7k1jvt6ytz3c4	cmiikvmcd00x3k1pyzoicxm04	CASH	\N	PAY/11/2025/0130	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-28 00:00:00	205000	\N	2025-11-28 08:18:41.048	2025-11-28 08:21:00.426	cmigxh5sr00msk1pyf00u9g1w	cmiilc4k800x9k1pyey1xestn	CASH	\N	PAY/11/2025/0131	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-29 00:00:00	5510000	\N	2025-11-29 08:13:00.148	2025-11-29 08:13:45.643	cmi2fyprd00hzk1gw2xuty0hw	cmik0ko6t011jk1pyxzm5xp2a	CASH	\N	PAY/11/2025/0140	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-29 00:00:00	2285000	Lunas 	2025-11-29 06:56:05.607	2025-11-29 08:15:52.157	cmijm3atw00ywk1py30hqm8jd	cmijxtrl2011bk1py2xlqauht	CASH	\N	PAY/11/2025/0139	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-29 00:00:00	1700000	Minta potong 3000	2025-11-29 06:52:57.192	2025-11-29 08:18:08.356	cmiibh03l00u7k1pygl9v59si	cmijxpq7c010dk1pysiwj765r	CASH	\N	PAY/11/2025/0133	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-29 00:00:00	410000	Lunas 	2025-11-29 06:54:33.158	2025-11-29 08:18:34.267	cmiibnv0h00vnk1py9pa4xapw	cmijxrs92010tk1pybzy31r76	CASH	\N	PAY/11/2025/0136	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-29 00:00:00	510000	Lunas 	2025-11-29 06:53:30.883	2025-11-29 08:18:49.554	cmiiblszu00v2k1py6m9o4uma	cmijxqg77010ik1pyh58e8bbr	CASH	\N	PAY/11/2025/0134	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-29 00:00:00	553000	Lunas 	2025-11-29 06:54:01.466	2025-11-29 08:19:10.727	cmiibm4vb00v8k1pysv367p89	cmijxr3sq010ok1py4dwfxqqm	CASH	\N	PAY/11/2025/0135	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-29 00:00:00	750000	Lunas 	2025-11-29 06:55:00.997	2025-11-29 08:19:30.655	cmijm14fv00xuk1pypgydhvv8	cmijxsdqc010zk1pymz0omosc	CASH	\N	PAY/11/2025/0137	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-29 00:00:00	850000	Lunas 	2025-11-29 06:55:34.093	2025-11-29 08:20:00.876	cmijm1p4300y4k1py9q5tki0w	cmijxt39o0114k1pyjnmrnzy0	CASH	\N	PAY/11/2025/0138	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-29 00:00:00	1025000	\N	2025-11-29 08:20:57.735	2025-11-29 08:21:25.093	cmijm2a3k00yak1py8ebwd3k9	cmik0uwp2011ok1py073jsrio	CASH	\N	PAY/11/2025/0141	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-29 00:00:00	3460000	Lunas 	2025-11-29 02:59:32.61	2025-11-29 08:22:21.359	cmiibgo1m00tzk1pyb3rie6b5	cmijpdk7600zfk1pyfbj7zvgy	CASH	\N	PAY/11/2025/0132	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-11-29 00:00:00	1680000	\N	2025-11-29 08:30:05.087	2025-11-29 08:30:21.776	cmidwwwea00alk1pykha830x4	cmik16n1b011qk1pyr9qc7giz	CASH	\N	PAY/11/2025/0142	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-01 00:00:00	1740000	Lunas	2025-12-01 05:28:27.212	2025-12-02 02:00:39.363	cmimhkd4o014ok1pyrcopajyb	cmimpkrij015uk1py76zaygt7	CASH	\N	PAY/12/2025/0002	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-01 00:00:00	6060000	Lunas 	2025-12-01 05:26:59.27	2025-12-02 02:00:55.006	cmilsr4mt013hk1pyaertfv4d	cmimpivnp015kk1pyvnq10cfl	CASH	\N	PAY/12/2025/0001	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-01 00:00:00	2880000	Lunas 	2025-12-01 05:29:19.038	2025-12-02 02:01:05.259	cmilsris9013tk1pyzzyfhbap	cmimplvi60160k1pys3n4q1fa	CASH	\N	PAY/12/2025/0003	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-02 00:00:00	375000	\N	2025-12-02 02:04:54.563	2025-12-02 02:05:05.438	cmijm2wcr00yqk1py4a51fqky	cminxquub0188k1py09xu0hkq	CASH	\N	PAY/12/2025/0005	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-02 07:08:29.532	347000	Lunas 	2025-12-02 07:08:29.533	2025-12-02 07:08:29.533	cminwmww6017sk1py5gqknjwr	cmio8l9lo01ask1py7tzeudrr	CASH	\N	PAY/12/2025/0008	\N	PENDING	cmgm48o4n0004k1ymnqg3muxa	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-02 00:00:00	2417000	\N	2025-12-02 11:36:56.03	2025-12-02 11:37:45.679	cmifbmzqo00ggk1py62v91vwb	cmioi6hge01buk1pyzkt70h6s	CASH	\N	PAY/12/2025/0009	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-02 00:00:00	1690000	Lunas 	2025-12-02 07:07:42.322	2025-12-02 11:38:20.837	cminzunws018yk1pywqfks3j6	cmio8k96a01alk1py0rq49fgl	CASH	\N	PAY/12/2025/0006	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-03 00:00:00	205000	Lunas 	2025-12-03 06:49:44.374	2025-12-04 01:42:54.891	cminwmcw0017ck1pys0jkm0li	cmipnd03901frk1pyflas1irg	CASH	\N	PAY/12/2025/0011	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-02 00:00:00	347000	Lunas 	2025-12-02 07:08:23.344	2025-12-04 01:43:21.867	cminwmww6017sk1py5gqknjwr	cmio8l4tr01aqk1pyxoqk9j8c	CASH	\N	PAY/12/2025/0007	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-03 00:00:00	170000	Lunas 	2025-12-03 03:22:06.214	2025-12-04 01:44:35.464	cmipc20ud01euk1pylhnag4om	cmipfxzba01f3k1py5jf3ugk5	CASH	\N	PAY/12/2025/0010	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-03 00:00:00	3775000	Lunas 	2025-12-03 06:50:46.534	2025-12-04 01:52:56.605	cminwmr27017ik1pyqwc59nok	cmipnec1x01fxk1py4hyqlivh	CASH	\N	PAY/12/2025/0012	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-04 00:00:00	346000	\N	2025-12-04 01:55:26.546	2025-12-04 01:55:36.162	cminzorn7018jk1pyjaq7dsza	cmiqsadw201nbk1pyggxmix92	CASH	\N	PAY/12/2025/0013	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-01 00:00:00	1700000	Lunas 	2025-12-01 07:34:44.357	2025-12-04 01:57:28.82	cmilsr9f7013nk1pyv1plgncl	cmimu362s016ek1pyco6mkxju	CASH	\N	PAY/12/2025/0004	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-04 00:00:00	9870000	\N	2025-12-04 02:28:40.541	2025-12-04 02:29:07.855	cmi9l773u001jk1pyni2tzrtf	cmiqth4gt01ndk1pyrvni5c3z	CASH	\N	PAY/12/2025/0014	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-04 00:00:00	3420000	\N	2025-12-04 02:34:08.985	2025-12-04 02:34:44.35	cmidwz1pi00b1k1pymv3zoy9s	cmiqto5w801nfk1pyxjhel7ll	CASH	\N	PAY/12/2025/0015	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-04 04:29:55.356	1044000	Lunas 	2025-12-04 04:29:55.357	2025-12-04 04:29:55.357	cmiqrcfmr01k6k1py6jg8yjzw	cmiqxt1r001nuk1pyh403skxi	CASH	\N	PAY/12/2025/0017	\N	PENDING	cmgm48o4n0004k1ymnqg3muxa	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-04 08:05:36.555	510000	Lunas 	2025-12-04 08:05:36.556	2025-12-04 08:05:36.556	cmiqrgmlq01mkk1pyacwkojce	cmir5if8s01pdk1pyjcxyamaj	CASH	\N	PAY/12/2025/0025	\N	PENDING	cmgm48o4n0004k1ymnqg3muxa	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-04 08:05:44.38	510000	Lunas 	2025-12-04 08:05:44.381	2025-12-04 08:05:44.381	cmiqrgmlq01mkk1pyacwkojce	cmir5ila501pfk1pydy127vhu	CASH	\N	PAY/12/2025/0026	\N	PENDING	cmgm48o4n0004k1ymnqg3muxa	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-04 00:00:00	5450000	\N	2025-12-04 08:43:36.898	2025-12-04 08:43:44.788	cmidwv9n500a9k1pyqc76on6r	cmir6varl01qck1pylmznh5ae	CASH	\N	PAY/12/2025/0028	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-04 00:00:00	3895000	Lunas 	2025-12-04 04:55:37.885	2025-12-04 08:55:59.629	cmiqrd4ot01kuk1pykwcv0vv3	cmiqyq3z101o2k1pykkzto9yo	CASH	\N	PAY/12/2025/0019	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-04 00:00:00	1465000	Lunas 	2025-12-04 06:09:27.068	2025-12-04 08:59:03.851	cmiqrga1b01mak1pyeok95gbu	cmir1d1jw01p5k1pysegvbi86	CASH	\N	PAY/12/2025/0024	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-04 00:00:00	568000	Lunas 	2025-12-04 05:42:38.985	2025-12-04 08:59:25.134	cmiqrbnql01jmk1pyez19prkd	cmir0ekqx01omk1pytxqxn51v	CASH	\N	PAY/12/2025/0021	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-04 00:00:00	2326000	Lunas 	2025-12-04 05:40:41.75	2025-12-04 09:00:24.727	cmiqrct3o01kck1pynheq0vkm	cmir0c2ae01oak1pyr53521va	CASH	\N	PAY/12/2025/0020	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-04 00:00:00	1044000	Lunas 	2025-12-04 04:30:05.175	2025-12-04 09:00:43.628	cmiqrcfmr01k6k1py6jg8yjzw	cmiqxt9br01nwk1pyhmqc9dv7	CASH	\N	PAY/12/2025/0018	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-04 00:00:00	205000	Lunas 	2025-12-04 06:06:40.554	2025-12-04 09:01:33.213	cmiqrg0fl01m4k1pyn45qcpd0	cmir19h2i01ork1py5tdqz05a	CASH	\N	PAY/12/2025/0022	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-04 00:00:00	205000	Lunas 	2025-12-04 06:07:44.434	2025-12-04 09:01:44.182	cmiqrfqpv01lyk1pyo9hqgokz	cmir1aucy01owk1py98mjmyf2	CASH	\N	PAY/12/2025/0023	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-04 00:00:00	510000	Lunas 	2025-12-04 08:05:51.292	2025-12-04 09:02:13.49	cmiqrgmlq01mkk1pyacwkojce	cmir5iqm401phk1py6snna3pt	CASH	\N	PAY/12/2025/0027	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-05 00:00:00	440000	\N	2025-12-05 13:11:28.172	2025-12-05 13:11:46.617	cmis76ltv01vgk1pymw4trhv1	cmisvvm3w01wuk1pyjnvw4v9i	CASH	\N	PAY/12/2025/0029	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-06 00:00:00	4395000	\N	2025-12-06 02:07:14.19	2025-12-06 02:07:28.526	cmigr9rns00l2k1pypwmwz7jl	cmitnl98u001nk1q3svqehbr7	CASH	\N	PAY/12/2025/0030	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-06 00:00:00	4756000	\N	2025-12-06 02:22:55.383	2025-12-06 02:24:28.313	cmiqrc6g001jwk1pyjcvu29iy	cmito5fh2000ak16ovfj5pswy	CASH	\N	PAY/12/2025/0032	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-04 00:00:00	1870000	Lunas	2025-12-04 04:19:11.755	2025-12-08 01:51:43.791	cmiqrejbl01l6k1pynqi3i4zd	cmiqxf95601npk1pyv5uv4te1	CASH	\N	PAY/12/2025/0016	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-06 00:00:00	4080000	\N	2025-12-06 02:22:44.083	2025-12-06 02:24:20.917	cmis76g3f01vak1pyhue77jip	cmito56r70008k16o5aq116fk	CASH	\N	PAY/12/2025/0031	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-06 00:00:00	1025000	\N	2025-12-06 02:23:04.68	2025-12-06 02:24:42.23	cmiqrf4cx01lmk1pyanl8poos	cmito5mnb000ck16omcgbq7r4	CASH	\N	PAY/12/2025/0033	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-06 00:00:00	410000	\N	2025-12-06 02:23:18.382	2025-12-06 02:24:48.678	cmiqrfewl01lsk1pylety67xa	cmito5x7x000ek16oixpqnap1	CASH	\N	PAY/12/2025/0034	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-06 00:00:00	440000	\N	2025-12-06 02:23:37.28	2025-12-06 02:24:54.727	cmir6kktn01pyk1pyee2pn57w	cmito6bsv000gk16ojpktmcfe	CASH	\N	PAY/12/2025/0035	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-06 00:00:00	2066000	\N	2025-12-06 02:23:49.173	2025-12-06 02:25:07.992	cmis76axy01v0k1pyceyi5mw3	cmito6kz9000ik16osodg9ldo	CASH	\N	PAY/12/2025/0036	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-06 00:00:00	564000	\N	2025-12-06 02:23:59.972	2025-12-06 02:25:13.77	cmir7og8t01r8k1pyfb4dc9b1	cmito6tb7000kk16ofj4j9crw	CASH	\N	PAY/12/2025/0037	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-08 00:00:00	3563000	\N	2025-12-08 01:32:26.648	2025-12-08 01:32:26.648	cmimdhd9s014bk1pyxs64d6d8	cmiwh87tj0024k17nnbg1bnh4	CASH	\N	PAY/12/2025/0039	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-08 00:00:00	5040000	\N	2025-12-08 01:32:40.558	2025-12-08 01:32:40.558	cmitm4p59001bk1q3yvzjyz3n	cmiwh8ijy0026k17n5aa9lhk3	CASH	\N	PAY/12/2025/0040	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-08 00:00:00	11404000	\N	2025-12-08 01:32:49.446	2025-12-08 01:32:49.446	cmitm49a1000pk1q3ybh02amb	cmiwh8peu0028k17ndpohozld	CASH	\N	PAY/12/2025/0041	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-08 00:00:00	410000	\N	2025-12-08 01:50:53.988	2025-12-08 01:50:53.988	cmiwh9y39002ak17nvz4bwlkz	cmiwhvy8z003zk17nsdlw9qmg	CASH	\N	PAY/12/2025/0042	\N	CLEARED	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-08 00:00:00	3780000	\N	2025-12-08 02:43:05.469	2025-12-08 02:44:15.467	cmijm2nc200ygk1py4adog8fk	cmiwjr2kq004lk17n7zegp75s	CASH	\N	PAY/12/2025/0043	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-08 00:00:00	2896000	\N	2025-12-08 02:43:44.348	2025-12-08 02:44:25.926	cmigyxhby00ojk1pyh2e0j2da	cmiwjrwik004nk17n9ve1tb0a	CASH	\N	PAY/12/2025/0044	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-07 00:00:00	3048000	\N	2025-12-07 02:50:48.898	2025-12-08 02:45:09.649	cmilsqvsj0133k1py5nb0ywev	cmiv4l5i60014k16oztb4t1c0	CASH	\N	PAY/12/2025/0038	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-08 00:00:00	618000	\N	2025-12-08 02:48:48.254	2025-12-08 02:49:28.348	cmir6kh8i01psk1pykawx0umw	cmiwjyf0e004sk17nw4uvfgaf	CASH	\N	PAY/12/2025/0045	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-08 00:00:00	410000	\N	2025-12-08 02:52:47.456	2025-12-08 02:53:36.107	cmir6ko1e01q4k1pyc0nwxr61	cmiwk3jkv004xk17n38pri4w9	CASH	\N	PAY/12/2025/0046	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-08 06:05:46.373	3430000	Lumas	2025-12-08 06:05:46.374	2025-12-08 06:05:46.374	cmiwhbwcu003ck17nk5lazzwv	cmiwqzpxi005nk17nlhp5pnsw	CASH	\N	PAY/12/2025/0047	\N	PENDING	cmgm48o4n0004k1ymnqg3muxa	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-08 06:06:52.771	696000	Linas	2025-12-08 06:06:52.772	2025-12-08 06:06:52.772	cmiwhb26g002mk17n017cnf2r	cmiwr155w005vk17nxa3roe35	CASH	\N	PAY/12/2025/0048	\N	PENDING	cmgm48o4n0004k1ymnqg3muxa	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-08 06:09:17.58	340000	Lunas 	2025-12-08 06:09:17.581	2025-12-08 06:09:17.581	cmiwharwf002gk17n90zpxjxq	cmiwr48wc0065k17nwa4f8trp	CASH	\N	PAY/12/2025/0049	\N	PENDING	cmgm48o4n0004k1ymnqg3muxa	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-08 06:10:50.569	5467500	Lunas 	2025-12-08 06:10:50.57	2025-12-08 06:10:50.57	cmiwi4hx30044k17n8g8qamsp	cmiwr68ne006ak17nfhr34tt9	CASH	\N	PAY/12/2025/0050	\N	PENDING	cmgm48o4n0004k1ymnqg3muxa	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-08 06:11:42.373	3460000	Lunas	2025-12-08 06:11:42.374	2025-12-08 06:11:42.374	cmiwhn55c003tk17njzkubhgg	cmiwr7cme006fk17n748jaupm	CASH	\N	PAY/12/2025/0051	\N	PENDING	cmgm48o4n0004k1ymnqg3muxa	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-08 06:12:43.279	1041000	Lunas 	2025-12-08 06:12:43.28	2025-12-08 06:12:43.28	cmiwiv50j004fk17npp0toy3w	cmiwr8nm8006kk17n68k8d9v6	CASH	\N	PAY/12/2025/0052	\N	PENDING	cmgm48o4n0004k1ymnqg3muxa	\N	\N	\N	\N	\N	\N	\N	\N
2025-12-10 00:00:00	4080000	\N	2025-12-10 06:25:45.425	2025-12-10 06:25:59.367	cmilsqggp012nk1py6i1x65b3	cmizml4gg0001k110hwer1pll	CASH	\N	PAY/12/2025/0053	\N	CLEARED	owner123	\N	\N	\N	\N	\N	\N	\N	\N
\.


--
-- Data for Name: production_log_items; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.production_log_items (id, quantity, "productionLogId", "productId", notes) FROM stdin;
cmhvhxheu000wk1gw2vxf60r7	38	cmhvhxher000uk1gwd8cwfsj0	cmgn5qru0000lk1ymo5dieyhf	\N
cmhvhzfe10014k1gwmfge39ku	39	cmhvhzfdw0012k1gwg438f367	cmgn5psn6000jk1ym0nm9ul1z	\N
cmhvi13r1001ak1gwzv8z94df	45	cmhvi13r00018k1gw5vej1lwv	cmgn5lj74000fk1ymc1j8l0b1	\N
cmhzkpc3o00c8k1gw17clqxf2	15	cmhzkpc3k00c6k1gwrql8xu0d	cmgn5qru0000lk1ymo5dieyhf	\N
cmi05dda900h6k1gws7q5le6t	45	cmi05dd9m00h4k1gw22iic7z0	cmgn5qru0000lk1ymo5dieyhf	\N
cmi2g9fv700jbk1gwk4gh4hfd	67	cmi2g9fv300j9k1gwnurmfimz	cmgn5qru0000lk1ymo5dieyhf	\N
cmi2ig2n300klk1gwp273kvg0	15	cmi2ig2n000kjk1gw9dch38dp	cmgn5psn6000jk1ym0nm9ul1z	\N
cmi2kkfb000luk1gwjoge3f99	1	cmi2kkfas00lsk1gwvvddep20	cmgn5psn6000jk1ym0nm9ul1z	\N
cmi2u5xfp00pfk1gwbakjy3k6	39	cmi2u5xfl00pdk1gwxb4ortta	cmgn5psn6000jk1ym0nm9ul1z	\N
cmi2uubiv00q1k1gw7utlxfgq	1	cmi2uubis00pzk1gwi4sn3050	cmgn5psn6000jk1ym0nm9ul1z	\N
cmi3w7zf000rck1gwd82aviwg	57	cmi3w7zev00rak1gw1aq8dpt9	cmgn5psn6000jk1ym0nm9ul1z	\N
cmi3w9i9z00rik1gwsx3xm8pk	10	cmi3w9i9x00rgk1gwt8bycjee	cmgn5lj74000fk1ymc1j8l0b1	\N
cmi3waa5w00rok1gw56r1nxs8	3	cmi3waa5t00rmk1gwups8gb6z	cmgn5k1ih000dk1ymqh1dgf3w	\N
cmi5tjsjp00jsk1jvnncgwwkb	43	cmi5tjsj500jqk1jvsyig43rq	cmgn5psn6000jk1ym0nm9ul1z	\N
cmi7fis7n00slk1jv8jc23q63	8	cmi7fis7k00sjk1jvyxgb4arc	cmgn5psn6000jk1ym0nm9ul1z	\N
cmi8ah0pl0129k1jv7zjfxrwo	40	cmi869gbc00ubk1jvrm1lfamk	cmgn5qru0000lk1ymo5dieyhf	\N
cmi8akl6w012fk1jv0nf4zqhf	30	cmi8akl6s012dk1jvn51imp6f	cmgn5psn6000jk1ym0nm9ul1z	\N
cmi8autkx012lk1jvvgalwqi9	16	cmi8autku012jk1jv3a0k8u74	cmgn5psn6000jk1ym0nm9ul1z	\N
cmi8b2rhl016nk1jvcshnmbkc	39	cmi75dj0y00r9k1jvqofacx63	cmgn5qru0000lk1ymo5dieyhf	\N
cmi9l4y4e0014k1pyuoqhtbvb	33	cmi9l4y4b0012k1py1cv6fhxv	cmgn5psn6000jk1ym0nm9ul1z	\N
cmi9oumle002lk1pybb9ki854	5	cmi9oumlc002jk1py2cdrf3yt	cmgn5qru0000lk1ymo5dieyhf	\N
cmib06ux3005mk1pyjq99l41e	39	cmib06uwz005kk1pydfbsxls0	cmgn5psn6000jk1ym0nm9ul1z	\N
cmib06uxf005qk1pyrj1zzg7h	30	cmib06uwz005kk1pydfbsxls0	cmgn5k1ih000dk1ymqh1dgf3w	\N
cmicskpl8007ok1py27xdbnjt	60	cmicskpl2007mk1pyxlbkelqw	cmgn5qru0000lk1ymo5dieyhf	\N
cmicywx03008gk1py45wrkptl	72	cmicywwzf008ek1pyagbrviri	cmgn5qru0000lk1ymo5dieyhf	\N
cmiedb42i00dtk1pyu390tojl	74	cmiedb41y00drk1pysm4wd885	cmgn5psn6000jk1ym0nm9ul1z	\N
cmiedb43a00dxk1py2rey4us6	38	cmiedb41y00drk1pysm4wd885	cmgn5k1ih000dk1ymqh1dgf3w	\N
cmih6er6c00q4k1pycyw01qsp	38	cmih6er5y00q2k1pygc9mjmvz	cmgn5k1ih000dk1ymqh1dgf3w	\N
cmih6fmue00qak1py83sp1xpn	23	cmih6fmuc00q8k1py9vzw15x4	cmgn5psn6000jk1ym0nm9ul1z	\N
cmiobich501awk1pyhn3qow63	58	cmiobicgm01auk1py0m4btj50	cmgn5psn6000jk1ym0nm9ul1z	\N
cmiobo3lj01b8k1pymi0dgthu	60	cmiobo3lg01b6k1py3evc5ow0	cmgn5lj74000fk1ymc1j8l0b1	\N
cmipbyjmy01edk1pynyq7j7x0	50	cmipbyjmu01ebk1py6tsvltw7	cmgn5lj74000fk1ymc1j8l0b1	\N
cmiptujln01g7k1pyluzryj6c	33	cmiptujlj01g5k1pyxbilqywo	cmgn5lj74000fk1ymc1j8l0b1	\N
cmiptux0y01gdk1pywwnwhijh	75	cmiptux0w01gbk1py3abtwh1y	cmgn5psn6000jk1ym0nm9ul1z	\N
cmis75nqe01uik1pymjpzb9b0	53	cmis75nq801ugk1pyacwwhkil	cmgn5psn6000jk1ym0nm9ul1z	\N
cmis75nqr01umk1pybzomllit	50	cmis75nq801ugk1pyacwwhkil	cmgn5lj74000fk1ymc1j8l0b1	\N
cmisd09i201vok1pyk8p66fe2	35	cmisd09hk01vmk1pymhzmic3g	cmgn5psn6000jk1ym0nm9ul1z	\N
cmiwgv0pe000xk17n25ua9kr7	8	cmiwgv0pc000vk17n9cqwfm4o	cmgn5qru0000lk1ymo5dieyhf	\N
cmiwgylih001fk17n7jt40eze	90	cmiwgylif001dk17n27tec3n3	cmgn5psn6000jk1ym0nm9ul1z	\N
cmiycg8c4003uk1kvfry6wghq	151	cmiycg8bp003sk1kv20g0fnrh	cmgn5psn6000jk1ym0nm9ul1z	\N
\.


--
-- Data for Name: production_logs; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.production_logs (id, "productionDate", status, notes, "producedById", code) FROM stdin;
cmhvhxher000uk1gwd8cwfsj0	2025-11-10 00:00:00	COMPLETED	\N	warehouse123	PRD/11/2025/0003
cmhvhzfdw0012k1gwg438f367	2025-11-12 00:00:00	COMPLETED	Ridok irfan izin	warehouse123	PRD/11/2025/0004
cmhvi13r00018k1gw5vej1lwv	2025-11-11 00:00:00	COMPLETED	Irfan izin	warehouse123	PRD/11/2025/0007
cmhzkpc3k00c6k1gwrql8xu0d	2025-11-14 00:00:00	COMPLETED	\N	warehouse123	PRD/11/2025/0010
cmi05dd9m00h4k1gw22iic7z0	2025-11-15 00:00:00	COMPLETED	\N	warehouse123	PRD/11/2025/0013
cmi2g9fv300j9k1gwnurmfimz	2025-11-16 00:00:00	COMPLETED	\N	warehouse123	PRD/11/2025/0015
cmi2ig2n000kjk1gw9dch38dp	2025-11-17 00:00:00	COMPLETED	\N	warehouse123	PRD/11/2025/0017
cmi2kkfas00lsk1gwvvddep20	2025-11-17 00:00:00	COMPLETED	\N	warehouse123	PRD/11/2025/0020
cmi2u5xfl00pdk1gwxb4ortta	2025-11-17 00:00:00	COMPLETED	\N	warehouse123	PRD/11/2025/0021
cmi2uubis00pzk1gwi4sn3050	2025-11-17 00:00:00	COMPLETED	\N	warehouse123	PRD/11/2025/0023
cmi3w7zev00rak1gw1aq8dpt9	2025-11-17 00:00:00	COMPLETED	Total Produksi tgl 17 1 liter 	warehouse123	PRD/11/2025/0026
cmi3w9i9x00rgk1gwt8bycjee	2025-11-17 00:00:00	COMPLETED	Tgl 17   produksi 800 ml juga	warehouse123	PRD/11/2025/0028
cmi3waa5t00rmk1gwups8gb6z	2025-11-17 00:00:00	COMPLETED	500 ml  produksi juga tgl 17 	warehouse123	PRD/11/2025/0031
cmi5tjsj500jqk1jvsyig43rq	2025-11-19 00:00:00	COMPLETED	Irpan (izin)	warehouse123	PRD/11/2025/0034
cmi7fis7k00sjk1jvyxgb4arc	2025-11-20 00:00:00	COMPLETED	\N	warehouse123	PRD/11/2025/0042
cmi869gbc00ubk1jvrm1lfamk	2025-11-21 00:00:00	COMPLETED	\N	cmgm49o7d0005k1ym45qi2n13	PRD/11/2025/0045
cmi8akl6s012dk1jvn51imp6f	2025-11-20 00:00:00	COMPLETED	\N	warehouse123	PRD/11/2025/0048
cmi8autku012jk1jv3a0k8u74	2025-11-17 00:00:00	COMPLETED	Catatan tgl 17 di web sini 97 tapi realitanya  mendapatkan 113 krat	warehouse123	PRD/11/2025/0049
cmi75dj0y00r9k1jvqofacx63	2025-11-18 00:00:00	COMPLETED	\N	warehouse123	PRD/11/2025/0040
cmi9l4y4b0012k1py1cv6fhxv	2025-11-22 00:00:00	COMPLETED	\N	warehouse123	PRD/11/2025/0051
cmi9oumlc002jk1py2cdrf3yt	2025-11-22 00:00:00	COMPLETED	\N	warehouse123	PRD/11/2025/0053
cmib06uwz005kk1pydfbsxls0	2025-11-23 00:00:00	COMPLETED	\N	owner123	PRD/11/2025/0055
cmicskpl2007mk1pyxlbkelqw	2025-11-24 00:00:00	COMPLETED	\N	warehouse123	PRD/11/2025/0057
cmicywwzf008ek1pyagbrviri	2025-11-24 00:00:00	COMPLETED	\N	warehouse123	PRD/11/2025/0058
cmiedb41y00drk1pysm4wd885	2025-11-25 00:00:00	COMPLETED	\N	warehouse123	PRD/11/2025/0061
cmih6er5y00q2k1pygc9mjmvz	2025-11-27 00:00:00	COMPLETED	\N	warehouse123	PRD/11/2025/0063
cmih6fmuc00q8k1py9vzw15x4	2025-11-27 00:00:00	COMPLETED	\N	warehouse123	PRD/11/2025/0066
cmiobicgm01auk1py0m4btj50	2025-12-02 00:00:00	COMPLETED	\N	warehouse123	PRD/12/2025/0006
cmiobo3lg01b6k1py3evc5ow0	2025-12-02 00:00:00	COMPLETED	\N	warehouse123	PRD/12/2025/0008
cmipbyjmu01ebk1py6tsvltw7	2025-12-03 00:00:00	COMPLETED	\N	warehouse123	PRD/12/2025/0011
cmiptujlj01g5k1pyxbilqywo	2025-12-03 00:00:00	COMPLETED	\N	warehouse123	PRD/12/2025/0013
cmiptux0w01gbk1py3abtwh1y	2025-12-03 00:00:00	COMPLETED	\N	warehouse123	PRD/12/2025/0015
cmis75nq801ugk1pyacwwhkil	2025-12-04 00:00:00	COMPLETED	\N	warehouse123	PRD/12/2025/0016
cmisd09hk01vmk1pymhzmic3g	2025-12-05 00:00:00	COMPLETED	\N	warehouse123	PRD/12/2025/0019
cmiwgv0pc000vk17n9cqwfm4o	2025-12-07 00:00:00	COMPLETED	\N	warehouse123	PRD/12/2025/0023
cmiwgylif001dk17n27tec3n3	2025-12-06 00:00:00	COMPLETED	\N	warehouse123	PRD/12/2025/0025
cmiycg8bp003sk1kv20g0fnrh	2025-12-09 00:00:00	COMPLETED	\N	warehouse123	PRD/12/2025/0026
\.


--
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.products (id, name, description, unit, price, cost, "minStock", "currentStock", "bottlesPerCrate", "isActive", "createdAt", "updatedAt", "categoryId", code, "sellingPrice", "taxId", "salaryPerBottle") FROM stdin;
cmiqumcyj01njk1pyoaww2jd2	INDANA 4500 ML	\N	Krat	330000	279170	0	0	4	t	2025-12-04 03:00:44.442	2025-12-04 03:01:13.398	cmgn5b2g80009k1ymxmq4b1wh	IND 4500 ML	330000	cmgn57d2e0007k1ym2c6qcxtd	0
cmgn5qru0000lk1ymo5dieyhf	INDANA 5000 ML	\N	Krat	353000	303041	0	12	4	t	2025-10-12 03:41:36.73	2025-12-09 01:31:49.992	cmgn5b2g80009k1ymxmq4b1wh	IND 5000 ML	353000	cmgn57d2e0007k1ym2c6qcxtd	0
cmgn5k1ih000dk1ymqh1dgf3w	INDANA 500 ML	\N	Krat	223000	186698	0	31	24	t	2025-10-12 03:36:22.684	2025-12-09 08:57:12.142	cmgn5b2g80009k1ymxmq4b1wh	IND 500 ML	223000	cmgn57d2e0007k1ym2c6qcxtd	0
cmgn5moi4000hk1ym1y5px4ey	INDANA 900 ML	\N	Krat	190500	163149	0	0	12	t	2025-10-12 03:38:25.804	2025-11-11 03:36:59.215	cmgn5b2g80009k1ymxmq4b1wh	IND  900 ML	190500	cmgn57d2e0007k1ym2c6qcxtd	0
cmgn5psn6000jk1ym0nm9ul1z	INDANA 1000 ML	\N	Krat	210000	176537	0	10	12	t	2025-10-12 03:40:51.139	2025-12-10 03:22:33.63	cmgn5b2g80009k1ymxmq4b1wh	IND 1000 ML	210000	cmgn57d2e0007k1ym2c6qcxtd	0
cmgn5lj74000fk1ymc1j8l0b1	INDANA 800 ML	\N	Krat	175000	143067	0	29	12	t	2025-10-12 03:37:32.272	2025-12-10 03:22:38.293	cmgn5b2g80009k1ymxmq4b1wh	IND 800 ML	175000	cmgn57d2e0007k1ym2c6qcxtd	0
cmgn5ikqi000bk1ymn8dmgore	INDANA 250 ML	\N	Krat	125000	98235	0	0	24	t	2025-10-12 03:35:14.298	2025-12-06 01:26:01.533	cmgn5b2g80009k1ymxmq4b1wh	IND 250 ML	125000	cmgn57d2e0007k1ym2c6qcxtd	0
\.


--
-- Data for Name: purchase_order_items; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.purchase_order_items (id, quantity, "purchaseOrderId", "productId", price, "totalPrice", discount, "discountType") FROM stdin;
cmhrnq6fm0009k1fn9qj41d7t	5	cmhrnlt7k0007k1fnvhrqo3zv	cmgn5psn6000jk1ym0nm9ul1z	205000	1025000	0	AMOUNT
cmhrp4aij000wk1fnhjp4kp6w	8	cmhrp4aid000vk1fn2dbzqxjk	cmgn5k1ih000dk1ymqh1dgf3w	220000	1736000	3000	AMOUNT
cmhsezznq0011k1fnwgysmto3	15	cmhrnl4rk0001k1fn75lk30r5	cmgn5lj74000fk1ymc1j8l0b1	171000	2505000	4000	AMOUNT
cmhsezznq0012k1fn3n65un0q	5	cmhrnl4rk0001k1fn75lk30r5	cmgn5k1ih000dk1ymqh1dgf3w	220000	1090000	2000	AMOUNT
cmhsezznq0013k1fnk9d5udin	2	cmhrnl4rk0001k1fn75lk30r5	cmgn5qru0000lk1ymo5dieyhf	346000	692000	0	AMOUNT
cmhsezznq0014k1fnmr8cc7v9	2	cmhrnl4rk0001k1fn75lk30r5	cmgn5psn6000jk1ym0nm9ul1z	205000	410000	0	AMOUNT
cmhsf4qgk0017k1fnh3ril0eo	10	cmhrp4ycw000yk1fnv1twa3ty	cmgn5psn6000jk1ym0nm9ul1z	205000	2050000	0	AMOUNT
cmhsf4qgk0018k1fn9vrsbqau	5	cmhrp4ycw000yk1fnv1twa3ty	cmgn5k1ih000dk1ymqh1dgf3w	220000	1090000	2000	AMOUNT
cmhtwi4rl003qk1fnh1deno2h	1	cmhtwi4ri003pk1fn31dt3qiu	cmgn5qru0000lk1ymo5dieyhf	346000	346000	0	AMOUNT
cmhtwi4rl003rk1fncw0azr3j	5	cmhtwi4ri003pk1fn31dt3qiu	cmgn5psn6000jk1ym0nm9ul1z	205000	1025000	0	AMOUNT
cmhtwiakq003uk1fn63xowjx9	1	cmhtwiakn003tk1fnl7npxach	cmgn5lj74000fk1ymc1j8l0b1	171000	170000	1000	AMOUNT
cmhtwieg6003xk1fndmibeg2e	5	cmhtwieg1003wk1fnqmjry7sf	cmgn5psn6000jk1ym0nm9ul1z	205000	1025000	0	AMOUNT
cmhtwihew0040k1fnaviqlvb7	1	cmhtwihes003zk1fnpnerahfo	cmgn5lj74000fk1ymc1j8l0b1	171000	170000	1000	AMOUNT
cmhtwj4yw0047k1fnbu709p2u	1	cmhtwhxmj003mk1fnhg87258r	cmgn5lj74000fk1ymc1j8l0b1	171000	170000	1000	AMOUNT
cmhtwjhnz0048k1fns6su9loe	1	cmhtwijyb0042k1fnit5qtg8k	cmgn5k1ih000dk1ymqh1dgf3w	220000	220000	0	AMOUNT
cmhvcn9iv007mk1fnd9380kd3	5	cmhvcn9i5007lk1fnbvddb73a	cmgn5lj74000fk1ymc1j8l0b1	171000	840000	3000	AMOUNT
cmhvco6ze007nk1fnrr4l618e	1	cmhtwz25h005gk1fnl1759uo2	cmgn5lj74000fk1ymc1j8l0b1	171000	170000	1000	AMOUNT
cmhvcoo7p007qk1fnxb2vxvwm	50	cmhvcoo7k007pk1fn1xan2dbf	cmgn5lj74000fk1ymc1j8l0b1	171000	8250000	6000	AMOUNT
cmhvcozzs007tk1fnc0gbyijh	1	cmhvcozzp007sk1fn1h3bhoym	cmgn5k1ih000dk1ymqh1dgf3w	220000	220000	0	AMOUNT
cmhvcp72z007wk1fn1d5zw3ab	2	cmhvcp72v007vk1fne9h5gvvv	cmgn5k1ih000dk1ymqh1dgf3w	220000	440000	0	AMOUNT
cmhvcpcuw007zk1fnfzo5qa90	2	cmhvcpcus007yk1fnuj8uhwcj	cmgn5lj74000fk1ymc1j8l0b1	171000	340000	1000	AMOUNT
cmhvcpiel0082k1fnldq14u59	1	cmhvcpiej0081k1fn9aibt4x2	cmgn5lj74000fk1ymc1j8l0b1	171000	170000	1000	AMOUNT
cmhvcpmgy0085k1fndq58f47h	2	cmhvcpmgv0084k1fnwsowsr07	cmgn5k1ih000dk1ymqh1dgf3w	220000	440000	0	AMOUNT
cmhvcpqwy0088k1fnegxjqkga	1	cmhvcpqwv0087k1fnq13tabwj	cmgn5psn6000jk1ym0nm9ul1z	205000	205000	0	AMOUNT
cmhvcpx33008dk1fnb34gffxq	1	cmhvcpx31008ck1fn563jiljn	cmgn5lj74000fk1ymc1j8l0b1	171000	170000	1000	AMOUNT
cmhwsdth1002rk1gwrzse8c87	2	cmhwsdtg9002qk1gwq8brei5g	cmgn5k1ih000dk1ymqh1dgf3w	220000	440000	0	AMOUNT
cmhwse628002uk1gwpqyqjbbn	3	cmhwse623002tk1gwi3h0wdzt	cmgn5lj74000fk1ymc1j8l0b1	171000	507000	2000	AMOUNT
cmhwsg5g7002xk1gwdf7qod2g	10	cmhwsg5g3002wk1gwqnjyhlze	cmgn5qru0000lk1ymo5dieyhf	350000	3460000	4000	AMOUNT
cmhwsgh960030k1gwovfrpxr2	10	cmhwsgh92002zk1gwnf3dg9gt	cmgn5qru0000lk1ymo5dieyhf	350000	3460000	4000	AMOUNT
cmhwsgh960031k1gwv2f7am2q	10	cmhwsgh92002zk1gwnf3dg9gt	cmgn5psn6000jk1ym0nm9ul1z	207000	2050000	2000	AMOUNT
cmhwsig1a0034k1gw3th83dv7	39	cmhwsig160033k1gw2v8856gx	cmgn5qru0000lk1ymo5dieyhf	350000	13630500	500	AMOUNT
cmhwsig1a0035k1gwy78cocjj	30	cmhwsig160033k1gw2v8856gx	cmgn5lj74000fk1ymc1j8l0b1	171000	5010000	4000	AMOUNT
cmhwsig1a0036k1gwml65eyni	30	cmhwsig160033k1gw2v8856gx	cmgn5k1ih000dk1ymqh1dgf3w	220000	6510000	3000	AMOUNT
cmhwsitto0039k1gwrjx2xhs5	1	cmhwsitt80038k1gwht3u21be	cmgn5qru0000lk1ymo5dieyhf	350000	350000	0	AMOUNT
cmhwsj5u6003ck1gwfcsn3txt	2	cmhwsj5u4003bk1gwovez10qd	cmgn5lj74000fk1ymc1j8l0b1	171000	340000	1000	AMOUNT
cmhwsj5u6003dk1gwhdhe7g1g	1	cmhwsj5u4003bk1gwovez10qd	cmgn5k1ih000dk1ymqh1dgf3w	220000	220000	0	AMOUNT
cmhwsjd59003gk1gwhin4ir79	1	cmhwsjd55003fk1gwkssuma1b	cmgn5qru0000lk1ymo5dieyhf	350000	350000	0	AMOUNT
cmhwsjd59003hk1gw7hxxyx86	1	cmhwsjd55003fk1gwkssuma1b	cmgn5lj74000fk1ymc1j8l0b1	171000	170000	1000	AMOUNT
cmhwsjjdy003kk1gwjvss8zo5	1	cmhwsjjdr003jk1gwy93dqjm5	cmgn5psn6000jk1ym0nm9ul1z	207000	207000	0	AMOUNT
cmhwsjpb8003nk1gw4jmstzt5	3	cmhwsjpb4003mk1gwp3er8enh	cmgn5lj74000fk1ymc1j8l0b1	171000	510000	1000	AMOUNT
cmhwsjpb8003ok1gwepzhhisw	2	cmhwsjpb4003mk1gwp3er8enh	cmgn5k1ih000dk1ymqh1dgf3w	220000	440000	0	AMOUNT
cmhwsjpb8003pk1gwopndgcs3	1	cmhwsjpb4003mk1gwp3er8enh	cmgn5qru0000lk1ymo5dieyhf	350000	350000	0	AMOUNT
cmhy7jvna008gk1gwi9el3g65	10	cmhy7jvmc008fk1gwt0l62nqv	cmgn5k1ih000dk1ymqh1dgf3w	220000	2200000	0	AMOUNT
cmhy7jvna008hk1gwnlvhtq1x	1	cmhy7jvmc008fk1gwt0l62nqv	cmgn5psn6000jk1ym0nm9ul1z	207000	205000	2000	AMOUNT
cmhy7k6up008kk1gwbhvwl4vd	1	cmhy7k6ul008jk1gw56b7asnt	cmgn5psn6000jk1ym0nm9ul1z	207000	205000	2000	AMOUNT
cmhy7l2bh008nk1gw6vr83axg	15	cmhy7l2bd008mk1gwzkmuutbq	cmgn5lj74000fk1ymc1j8l0b1	171000	2520000	3000	AMOUNT
cmhy7l2bh008ok1gwxgvs7a4p	5	cmhy7l2bd008mk1gwzkmuutbq	cmgn5psn6000jk1ym0nm9ul1z	207000	1025000	2000	AMOUNT
cmhy7l8px008rk1gwnsh2ql6w	1	cmhy7l8pr008qk1gwvg5qmnaj	cmgn5psn6000jk1ym0nm9ul1z	207000	205000	2000	AMOUNT
cmhyj6g7w00bbk1gw8j7ft8b2	10	cmhyj6g7t00bak1gw2nvjtzk4	cmgn5psn6000jk1ym0nm9ul1z	207000	2040000	3000	AMOUNT
cmhyj6oms00bck1gwqgcuwd6m	1	cmhyj19rk00b7k1gwv7vmu87b	cmgn5qru0000lk1ymo5dieyhf	350000	348000	2000	AMOUNT
cmhyj6v7w00bdk1gwzw4i0m72	1	cmhyj10q600b4k1gwn9cv1u3t	cmgn5psn6000jk1ym0nm9ul1z	207000	205000	2000	AMOUNT
cmhyj748k00bek1gwuq4qrfxb	1	cmhyj04fu00b1k1gw8cvgpwpt	cmgn5qru0000lk1ymo5dieyhf	350000	350000	0	AMOUNT
cmhyjsybr00blk1gwswgxxcqx	1	cmhyjsybl00bkk1gwg52jvoae	cmgn5psn6000jk1ym0nm9ul1z	207000	205000	2000	AMOUNT
cmhzmq7ri00cdk1gw4nkr83bt	10	cmhzmq7qo00cck1gw23m8il9p	cmgn5qru0000lk1ymo5dieyhf	350000	3460000	4000	AMOUNT
cmhzmqgyi00cgk1gwwugmsmay	5	cmhzmqgye00cfk1gwfaze4es8	cmgn5lj74000fk1ymc1j8l0b1	171000	850000	1000	AMOUNT
cmhzmqt2300cjk1gwd3lzb6w6	1	cmhzmqt2000cik1gweabdpk3w	cmgn5psn6000jk1ym0nm9ul1z	207000	205000	2000	AMOUNT
cmhzmqt2300ckk1gw63v55iww	1	cmhzmqt2000cik1gweabdpk3w	cmgn5lj74000fk1ymc1j8l0b1	171000	170000	1000	AMOUNT
cmhzmr90w00cnk1gww0es6igd	2	cmhzmr90r00cmk1gw6fimyoae	cmgn5qru0000lk1ymo5dieyhf	350000	696000	2000	AMOUNT
cmhzmr90w00cok1gw325jz9is	5	cmhzmr90r00cmk1gw6fimyoae	cmgn5lj74000fk1ymc1j8l0b1	171000	850000	1000	AMOUNT
cmhzmr90w00cpk1gwfk7a2jdk	3	cmhzmr90r00cmk1gw6fimyoae	cmgn5k1ih000dk1ymqh1dgf3w	220000	660000	0	AMOUNT
cmhzmrhk300csk1gwlz0zkiip	1	cmhzmrhjx00crk1gw0vxssa0w	cmgn5k1ih000dk1ymqh1dgf3w	220000	220000	0	AMOUNT
cmhzmrpsp00cvk1gwl3cgrimx	1	cmhzmrpsm00cuk1gwh4bbihen	cmgn5lj74000fk1ymc1j8l0b1	171000	170000	1000	AMOUNT
cmhzmrxtl00cyk1gweymje3g7	10	cmhzmrxti00cxk1gwrhi26pfy	cmgn5qru0000lk1ymo5dieyhf	350000	3460000	4000	AMOUNT
cmhzmrxtl00czk1gwvhopghlm	40	cmhzmrxti00cxk1gwrhi26pfy	cmgn5psn6000jk1ym0nm9ul1z	207000	8120000	4000	AMOUNT
cmi2g1zef00igk1gwxn5sctxo	1	cmi2g1zea00ifk1gwn8ztrt3w	cmgn5lj74000fk1ymc1j8l0b1	171000	170000	1000	AMOUNT
cmi2g23hz00ijk1gw1m10mtcf	1	cmi2g23hw00iik1gwjb3hp9v2	cmgn5psn6000jk1ym0nm9ul1z	207000	205000	2000	AMOUNT
cmi2g279j00imk1gwns8gm6yp	11	cmi2g279g00ilk1gw3fzmyaig	cmgn5qru0000lk1ymo5dieyhf	350000	3817000	3000	AMOUNT
cmi2g2a8n00ipk1gw3kw4zsbu	11	cmi2g2a8h00iok1gwikxq1gbz	cmgn5lj74000fk1ymc1j8l0b1	171000	1859000	2000	AMOUNT
cmi2g2e0o00isk1gw6lvjxft7	25	cmi2g2e0l00irk1gwru4l0x2c	cmgn5qru0000lk1ymo5dieyhf	350000	8600000	6000	AMOUNT
cmi2g2he100ivk1gweiycxnt3	2	cmi2g2hdx00iuk1gwy0vyk3c8	cmgn5k1ih000dk1ymqh1dgf3w	220000	438000	1000	AMOUNT
cmi2id25100kck1gwa1frqt7y	5	cmi2id24t00kbk1gwr76amj4z	cmgn5lj74000fk1ymc1j8l0b1	171000	840000	3000	AMOUNT
cmi2id25100kdk1gwhxh84t8l	2	cmi2id24t00kbk1gwr76amj4z	cmgn5qru0000lk1ymo5dieyhf	350000	691000	4500	AMOUNT
cmi2id7ai00kgk1gw8yghwt8b	2	cmi2id7ae00kfk1gwxw0tbvw9	cmgn5qru0000lk1ymo5dieyhf	350000	690000	5000	AMOUNT
cmi2id7ai00khk1gw6e3k3hhf	3	cmi2id7ae00kfk1gwxw0tbvw9	cmgn5psn6000jk1ym0nm9ul1z	207000	609000	4000	AMOUNT
cmi2ih7px00kqk1gwmahanu7z	50	cmi2ih7pt00kpk1gwwep8wbgh	cmgn5psn6000jk1ym0nm9ul1z	207000	10150000	4000	AMOUNT
cmi2ih7px00krk1gwba0onrez	10	cmi2ih7pt00kpk1gwwep8wbgh	cmgn5qru0000lk1ymo5dieyhf	350000	3450000	5000	AMOUNT
cmi2u6p1500pkk1gweooq0ixm	40	cmi2u6p0y00pjk1gw5gjozwsf	cmgn5psn6000jk1ym0nm9ul1z	207000	8120000	4000	AMOUNT
cmi2u6p1500plk1gwcg5x3f65	10	cmi2u6p0y00pjk1gw5gjozwsf	cmgn5qru0000lk1ymo5dieyhf	350000	3460000	4000	AMOUNT
cmi3vzmki00qok1gw2qwacad9	10	cmi3vzmk500qnk1gw2x2v3pp8	cmgn5qru0000lk1ymo5dieyhf	350000	3450000	5000	AMOUNT
cmi3vzxb700qrk1gwne9yq67b	1	cmi3vzxb500qqk1gwz7nxbwfi	cmgn5qru0000lk1ymo5dieyhf	350000	348000	2000	AMOUNT
cmi3vzxb700qsk1gwisg1a6ud	1	cmi3vzxb500qqk1gwz7nxbwfi	cmgn5psn6000jk1ym0nm9ul1z	207000	205000	2000	AMOUNT
cmi3vzxb700qtk1gwy1tna3r2	1	cmi3vzxb500qqk1gwz7nxbwfi	cmgn5lj74000fk1ymc1j8l0b1	171000	170000	1000	AMOUNT
cmi3vzxb700quk1gwhum4ubcc	1	cmi3vzxb500qqk1gwz7nxbwfi	cmgn5k1ih000dk1ymqh1dgf3w	220000	220000	0	AMOUNT
cmi3w0hfj00qxk1gwo0i3bwn6	1	cmi3w0hff00qwk1gw1l7jl06j	cmgn5qru0000lk1ymo5dieyhf	350000	348000	2000	AMOUNT
cmi3w0hfj00qyk1gw47hd4f47	1	cmi3w0hff00qwk1gw1l7jl06j	cmgn5psn6000jk1ym0nm9ul1z	207000	205000	2000	AMOUNT
cmi3w0hfj00qzk1gwmksb3q9t	1	cmi3w0hff00qwk1gw1l7jl06j	cmgn5lj74000fk1ymc1j8l0b1	171000	170000	1000	AMOUNT
cmi3w0hfj00r0k1gwz2gbzrad	1	cmi3w0hff00qwk1gw1l7jl06j	cmgn5k1ih000dk1ymqh1dgf3w	220000	220000	0	AMOUNT
cmi3w14l500r3k1gwhc1dn74r	4	cmi3w14l000r2k1gw5k634m9a	cmgn5qru0000lk1ymo5dieyhf	350000	1384000	4000	AMOUNT
cmi3w1ud300r6k1gw73jm4kw0	2	cmi3w1ucz00r5k1gwqnzk8t9u	cmgn5qru0000lk1ymo5dieyhf	350000	692000	4000	AMOUNT
cmi3w1ud300r7k1gwyn8ftu1m	5	cmi3w1ucz00r5k1gwqnzk8t9u	cmgn5lj74000fk1ymc1j8l0b1	171000	840000	3000	AMOUNT
cmi3w1ud300r8k1gw30atg8lo	5	cmi3w1ucz00r5k1gwqnzk8t9u	cmgn5k1ih000dk1ymqh1dgf3w	220000	1095000	1000	AMOUNT
cmi3wf4yt00s3k1gw5yvj6iew	3	cmi3wf4yn00s2k1gw7torf6j0	cmgn5psn6000jk1ym0nm9ul1z	207000	615000	2000	AMOUNT
cmi3wf4yt00s4k1gwwfoufdms	3	cmi3wf4yn00s2k1gw7torf6j0	cmgn5lj74000fk1ymc1j8l0b1	171000	510000	1000	AMOUNT
cmi3wf4yt00s5k1gwive728zd	1	cmi3wf4yn00s2k1gw7torf6j0	cmgn5k1ih000dk1ymqh1dgf3w	220000	220000	0	AMOUNT
cmi3wfci000s8k1gweqvnqpyu	30	cmi3wfchw00s7k1gwgslj9auw	cmgn5lj74000fk1ymc1j8l0b1	171000	5070000	2000	AMOUNT
cmi3wg14s00sdk1gw3r338c34	1	cmi3wg14o00sck1gw5rhyafcb	cmgn5qru0000lk1ymo5dieyhf	350000	348000	2000	AMOUNT
cmi3wg14s00sek1gwqiv4da03	1	cmi3wg14o00sck1gw5rhyafcb	cmgn5psn6000jk1ym0nm9ul1z	207000	205000	2000	AMOUNT
cmi3wgg5e00shk1gwlp926spz	2	cmi3wgg5b00sgk1gw3bcw0mma	cmgn5qru0000lk1ymo5dieyhf	350000	696000	2000	AMOUNT
cmi3wgppd00skk1gwra28m10y	2	cmi3wgpp900sjk1gwefzeop1t	cmgn5lj74000fk1ymc1j8l0b1	171000	340000	1000	AMOUNT
cmi3wh9ct00snk1gw19gdghnp	1	cmi3wh9cq00smk1gwdjnyp7pp	cmgn5psn6000jk1ym0nm9ul1z	207000	205000	2000	AMOUNT
cmi3whxb900ssk1gwf34uco2i	1	cmi3whxb500srk1gw93omeuup	cmgn5qru0000lk1ymo5dieyhf	350000	348000	2000	AMOUNT
cmi3whxb900stk1gw77rvivlu	4	cmi3whxb500srk1gw93omeuup	cmgn5psn6000jk1ym0nm9ul1z	207000	820000	2000	AMOUNT
cmi3wiaiq00swk1gwudvagxvk	3	cmi3wiain00svk1gwft2037lx	cmgn5qru0000lk1ymo5dieyhf	350000	1044000	2000	AMOUNT
cmi3wiaiq00sxk1gwde7zhsps	2	cmi3wiain00svk1gwft2037lx	cmgn5psn6000jk1ym0nm9ul1z	207000	414000	0	AMOUNT
cmi5c291d005tk1jveukq8yhk	2	cmi5c2910005sk1jvcr49g7w8	cmgn5lj74000fk1ymc1j8l0b1	171000	340000	1000	AMOUNT
cmi5c3eux006gk1jvrwzbhgz9	5	cmi5c3euv006fk1jvek6zdjzd	cmgn5qru0000lk1ymo5dieyhf	350000	1730000	4000	AMOUNT
cmi5c3eux006hk1jv25u56h26	25	cmi5c3euv006fk1jvek6zdjzd	cmgn5psn6000jk1ym0nm9ul1z	207000	5100000	3000	AMOUNT
cmi5c3eux006ik1jvyg52jcqw	10	cmi5c3euv006fk1jvek6zdjzd	cmgn5lj74000fk1ymc1j8l0b1	171000	1690000	2000	AMOUNT
cmi5c3eux006jk1jvs3j1mnmm	5	cmi5c3euv006fk1jvek6zdjzd	cmgn5ikqi000bk1ymn8dmgore	125000	620000	1000	AMOUNT
cmi5c3ysp006qk1jvycoeyfwk	5	cmi5c3qyt006lk1jvxfwk56pp	cmgn5qru0000lk1ymo5dieyhf	350000	1730000	4000	AMOUNT
cmi5c3ysp006rk1jvtgb0vzfh	5	cmi5c3qyt006lk1jvxfwk56pp	cmgn5lj74000fk1ymc1j8l0b1	171000	845000	2000	AMOUNT
cmi5c3ysp006sk1jvcck7c8qb	20	cmi5c3qyt006lk1jvxfwk56pp	cmgn5psn6000jk1ym0nm9ul1z	207000	4080000	3000	AMOUNT
cmi5c3ysp006tk1jvzhrdmu5a	1	cmi5c3qyt006lk1jvxfwk56pp	cmgn5ikqi000bk1ymn8dmgore	125000	124000	1000	AMOUNT
cmi5c6f9u006wk1jvrs8v9tmm	20	cmi5c6f9q006vk1jvtn07194p	cmgn5k1ih000dk1ymqh1dgf3w	220000	4360000	2000	AMOUNT
cmi5c6f9u006xk1jva49sdzl3	2	cmi5c6f9q006vk1jvtn07194p	cmgn5psn6000jk1ym0nm9ul1z	207000	410000	2000	AMOUNT
cmi5c6p3r0070k1jvw134acrs	15	cmi5c6p3n006zk1jvwx6x09dn	cmgn5k1ih000dk1ymqh1dgf3w	220000	3270000	2000	AMOUNT
cmi5c9yra0073k1jvozv4xb6i	5	cmi5c9yr60072k1jv78vc1bn0	cmgn5qru0000lk1ymo5dieyhf	350000	1730000	4000	AMOUNT
cmi5c9yra0074k1jvtksip7vl	15	cmi5c9yr60072k1jv78vc1bn0	cmgn5psn6000jk1ym0nm9ul1z	207000	3067500	2500	AMOUNT
cmi5cac3i0077k1jvdtwzf0sj	11	cmi5cac3b0076k1jvkpslri72	cmgn5lj74000fk1ymc1j8l0b1	171000	1859000	2000	AMOUNT
cmi5cbd3l007ek1jvwu5hy2lr	2	cmi5cbd3g007dk1jvy45qzv5e	cmgn5psn6000jk1ym0nm9ul1z	207000	412000	1000	AMOUNT
cmi5cch0v007nk1jvvgk7w299	1	cmi5cch0s007mk1jvqk4wa8lh	cmgn5k1ih000dk1ymqh1dgf3w	220000	220000	0	AMOUNT
cmi5cfhko007rk1jv2ga0c6m9	1	cmi5cbt8z007gk1jvkhay5w5q	cmgn5psn6000jk1ym0nm9ul1z	207000	205000	2000	AMOUNT
cmi5cfskf007sk1jvercugf38	1	cmi5cc93m007jk1jvosifdo3o	cmgn5psn6000jk1ym0nm9ul1z	207000	205000	2000	AMOUNT
cmi5cg25k007tk1jvwn76xose	1	cmi5cf1y6007pk1jv6leke697	cmgn5psn6000jk1ym0nm9ul1z	207000	205000	2000	AMOUNT
cmi5cginr007wk1jvxd7xsc9w	1	cmi5cgino007vk1jvt134j8ho	cmgn5qru0000lk1ymo5dieyhf	350000	348000	2000	AMOUNT
cmi5cginr007xk1jvlxke0vhm	1	cmi5cgino007vk1jvt134j8ho	cmgn5k1ih000dk1ymqh1dgf3w	220000	220000	0	AMOUNT
cmi5cgpn00080k1jvs622chqt	2	cmi5cgpmx007zk1jvp6c63jw9	cmgn5psn6000jk1ym0nm9ul1z	207000	410000	2000	AMOUNT
cmi5cgvoh0083k1jvtywqy032	3	cmi5cgvoc0082k1jvi09dudh6	cmgn5qru0000lk1ymo5dieyhf	350000	1044000	2000	AMOUNT
cmi5cgvoh0084k1jv6vztvwf5	3	cmi5cgvoc0082k1jvi09dudh6	cmgn5k1ih000dk1ymqh1dgf3w	220000	660000	0	AMOUNT
cmi5ch15a0087k1jvfqklp1fi	1	cmi5ch1560086k1jvf7yre2ls	cmgn5qru0000lk1ymo5dieyhf	350000	348000	2000	AMOUNT
cmi6relhi00k1k1jvw1j050zf	1	cmi6relgl00k0k1jvc0s3dani	cmgn5qru0000lk1ymo5dieyhf	350000	348000	2000	AMOUNT
cmi6relhi00k2k1jvpxww1n41	1	cmi6relgl00k0k1jvc0s3dani	cmgn5psn6000jk1ym0nm9ul1z	207000	205000	2000	AMOUNT
cmi6relhi00k3k1jvyiei4107	1	cmi6relgl00k0k1jvc0s3dani	cmgn5lj74000fk1ymc1j8l0b1	171000	170000	1000	AMOUNT
cmi6relhi00k4k1jv3iw0pj2z	1	cmi6relgl00k0k1jvc0s3dani	cmgn5k1ih000dk1ymqh1dgf3w	220000	220000	0	AMOUNT
cmi6reppc00k7k1jv7rs35e1b	1	cmi6repp900k6k1jvb9r8aj4v	cmgn5qru0000lk1ymo5dieyhf	350000	348000	2000	AMOUNT
cmi6reppc00k8k1jvlyrmzuyb	4	cmi6repp900k6k1jvb9r8aj4v	cmgn5psn6000jk1ym0nm9ul1z	207000	820000	2000	AMOUNT
cmi6retbf00kbk1jv4k04r30m	1	cmi6retb800kak1jvnd5j4ur4	cmgn5qru0000lk1ymo5dieyhf	350000	346000	4000	AMOUNT
cmi6rewiz00kek1jvhlz08fb9	1	cmi6rewis00kdk1jv3ikdqxns	cmgn5psn6000jk1ym0nm9ul1z	207000	205000	2000	AMOUNT
cmi6rezea00khk1jv2riowlck	1	cmi6reze700kgk1jvchl0fj8c	cmgn5qru0000lk1ymo5dieyhf	350000	347000	3000	AMOUNT
cmi6rf3oc00kkk1jvji2ehnpt	1	cmi6rf3o700kjk1jvgdewgptb	cmgn5psn6000jk1ym0nm9ul1z	207000	205000	2000	AMOUNT
cmi6rf7wx00knk1jv3chfaugo	1	cmi6rf7wt00kmk1jvgtio2m5b	cmgn5psn6000jk1ym0nm9ul1z	207000	205000	2000	AMOUNT
cmi6rfc4y00kqk1jvxsbv9j4a	1	cmi6rfc4w00kpk1jvtchpl2j5	cmgn5qru0000lk1ymo5dieyhf	350000	348000	2000	AMOUNT
cmi6rfevr00ktk1jv44hmn48m	2	cmi6rfevo00ksk1jvsavwg9vr	cmgn5psn6000jk1ym0nm9ul1z	207000	410000	2000	AMOUNT
cmi6rfiri00kwk1jvcuaz1d34	2	cmi6rfire00kvk1jv7co9o3e8	cmgn5psn6000jk1ym0nm9ul1z	207000	410000	2000	AMOUNT
cmi6rfn4g00kzk1jv5cqlgoai	15	cmi6rfn4d00kyk1jvm9put1xn	cmgn5psn6000jk1ym0nm9ul1z	207000	3075000	2000	AMOUNT
cmi6rfqf200l2k1jvwzxpwddl	1	cmi6rfqez00l1k1jv9rxdxfl6	cmgn5qru0000lk1ymo5dieyhf	350000	348000	2000	AMOUNT
cmi6rfqf200l3k1jvl0ci7lyw	5	cmi6rfqez00l1k1jv9rxdxfl6	cmgn5psn6000jk1ym0nm9ul1z	207000	1025000	2000	AMOUNT
cmi6rfswr00l6k1jvwm62xv15	1	cmi6rfswn00l5k1jvd40bs3ep	cmgn5psn6000jk1ym0nm9ul1z	207000	205000	2000	AMOUNT
cmi6rfvf200l9k1jvs81h2xhe	50	cmi6rfvez00l8k1jvbf6utee3	cmgn5qru0000lk1ymo5dieyhf	350000	17200000	6000	AMOUNT
cmi6rfymm00lck1jv87oz8486	10	cmi6rfymj00lbk1jvaqse5n5r	cmgn5psn6000jk1ym0nm9ul1z	207000	2050000	2000	AMOUNT
cmi864mys00suk1jvpa65kxuf	1	cmi864my300stk1jvssr4ht5g	cmgn5lj74000fk1ymc1j8l0b1	171000	170000	1000	AMOUNT
cmi864xco00sxk1jv5vosjzsm	1	cmi864xck00swk1jvrg0pake3	cmgn5lj74000fk1ymc1j8l0b1	171000	170000	1000	AMOUNT
cmi86523000t0k1jvclklccpx	1	cmi86522w00szk1jvdd3htnt5	cmgn5qru0000lk1ymo5dieyhf	350000	348000	2000	AMOUNT
cmi86523000t1k1jvcp9392fh	2	cmi86522w00szk1jvdd3htnt5	cmgn5lj74000fk1ymc1j8l0b1	171000	340000	1000	AMOUNT
cmi86523000t2k1jvw99vzqyp	2	cmi86522w00szk1jvdd3htnt5	cmgn5psn6000jk1ym0nm9ul1z	207000	410000	2000	AMOUNT
cmi8658kw00t5k1jvowre6v5j	2	cmi8658ks00t4k1jvjc2w9yy0	cmgn5lj74000fk1ymc1j8l0b1	171000	340000	1000	AMOUNT
cmi865tvk00t8k1jve31ds4a6	1	cmi865tvh00t7k1jvoj52b974	cmgn5psn6000jk1ym0nm9ul1z	207000	205000	2000	AMOUNT
cmi865tvk00t9k1jvwhr4cjqy	1	cmi865tvh00t7k1jvoj52b974	cmgn5lj74000fk1ymc1j8l0b1	171000	170000	1000	AMOUNT
cmi86q3hc00v4k1jvhvmgsr7q	12	cmi86jm2800unk1jvwthfw65o	cmgn5qru0000lk1ymo5dieyhf	350000	4152000	4000	AMOUNT
cmi86q3hc00v5k1jv43spg7kp	2	cmi86jm2800unk1jvwthfw65o	cmgn5psn6000jk1ym0nm9ul1z	207000	410000	2000	AMOUNT
cmi86qqar00vik1jvih87fki2	1	cmi86qqan00vhk1jvdh9xlgye	cmgn5qru0000lk1ymo5dieyhf	350000	348000	2000	AMOUNT
cmi86qqar00vjk1jvk6601lo4	1	cmi86qqan00vhk1jvdh9xlgye	cmgn5psn6000jk1ym0nm9ul1z	207000	205000	2000	AMOUNT
cmi86qqar00vkk1jvykxheusq	1	cmi86qqan00vhk1jvdh9xlgye	cmgn5lj74000fk1ymc1j8l0b1	171000	170000	1000	AMOUNT
cmi86qqar00vlk1jvr926sr85	1	cmi86qqan00vhk1jvdh9xlgye	cmgn5k1ih000dk1ymqh1dgf3w	220000	220000	0	AMOUNT
cmi8g3o8w017tk1jvc82pmcqf	3	cmi8g3o8r017sk1jvwg2r805g	cmgn5psn6000jk1ym0nm9ul1z	207000	615000	2000	AMOUNT
cmi8g3vx4017wk1jveqd11u4y	2	cmi8g3vx1017vk1jvt57xrm1x	cmgn5qru0000lk1ymo5dieyhf	350000	696000	2000	AMOUNT
cmi8g41sz017zk1jvyqel8f1c	1	cmi8g41sw017yk1jv2brqrjx2	cmgn5lj74000fk1ymc1j8l0b1	171000	170000	1000	AMOUNT
cmi9l3fsk000tk1pyfk3irqj7	5	cmi9l3fs3000sk1pya15e6dip	cmgn5k1ih000dk1ymqh1dgf3w	220000	1095000	1000	AMOUNT
cmi9l3l2p000wk1pybh9x0n21	3	cmi9l3l2l000vk1pyawfme4qi	cmgn5qru0000lk1ymo5dieyhf	350000	1035000	5000	AMOUNT
cmi9l3l2p000xk1py35w1i7z9	5	cmi9l3l2l000vk1pyawfme4qi	cmgn5psn6000jk1ym0nm9ul1z	207000	1015000	4000	AMOUNT
cmi9l3l2p000yk1pyizqo6vzy	30	cmi9l3l2l000vk1pyawfme4qi	cmgn5lj74000fk1ymc1j8l0b1	171000	5040000	3000	AMOUNT
cmi9l3l2p000zk1pycdoswewj	10	cmi9l3l2l000vk1pyawfme4qi	cmgn5k1ih000dk1ymqh1dgf3w	220000	2160000	4000	AMOUNT
cmi9l3l2p0010k1py8ylgzp41	5	cmi9l3l2l000vk1pyawfme4qi	cmgn5ikqi000bk1ymn8dmgore	125000	620000	1000	AMOUNT
cmi9l65qp0019k1py80sdox32	60	cmi9l65ql0018k1pynt1d4rn8	cmgn5psn6000jk1ym0nm9ul1z	207000	12180000	4000	AMOUNT
cmi9ouy6e002qk1py35aponvz	6	cmi9ouy67002pk1pygkikyslj	cmgn5qru0000lk1ymo5dieyhf	350000	2070000	5000	AMOUNT
cmiazej2v003zk1py2gwku62u	1	cmiazej21003yk1pymnrmmmlb	cmgn5psn6000jk1ym0nm9ul1z	207000	205000	2000	AMOUNT
cmiazez0g0042k1py7c5jomoc	30	cmiazez0c0041k1py5udoyhn1	cmgn5lj74000fk1ymc1j8l0b1	171000	5040000	3000	AMOUNT
cmiazgmao0045k1pyg8jgv9ca	50	cmiazgmah0044k1pygs8iho41	cmgn5psn6000jk1ym0nm9ul1z	207000	10100000	5000	AMOUNT
cmiazgmao0046k1pyxo769sag	20	cmiazgmah0044k1pygs8iho41	cmgn5lj74000fk1ymc1j8l0b1	171000	3360000	3000	AMOUNT
cmiazh02e0049k1pyq99hekot	5	cmiazh02a0048k1py1kwzh51v	cmgn5psn6000jk1ym0nm9ul1z	207000	1025000	2000	AMOUNT
cmiazh02e004ak1py5zis9cn5	5	cmiazh02a0048k1py1kwzh51v	cmgn5k1ih000dk1ymqh1dgf3w	220000	1100000	0	AMOUNT
cmiazh8vw004dk1pykbrkyk3t	4	cmiazh8vs004ck1pyyrhwdsbo	cmgn5lj74000fk1ymc1j8l0b1	171000	680000	1000	AMOUNT
cmiazhhta004gk1pyjv098grw	2	cmiazhht6004fk1py11edeyyo	cmgn5lj74000fk1ymc1j8l0b1	171000	340000	1000	AMOUNT
cmidwrg14008lk1py84xiz3xv	3	cmidwrg0f008kk1py9mwp1ljj	cmgn5qru0000lk1ymo5dieyhf	350000	1041000	3000	AMOUNT
cmidwrkpj008ok1pyi0ridb5n	1	cmidwrkpf008nk1pynstnefcq	cmgn5qru0000lk1ymo5dieyhf	350000	348000	2000	AMOUNT
cmidwrkpj008pk1py8gx4owg6	2	cmidwrkpf008nk1pynstnefcq	cmgn5lj74000fk1ymc1j8l0b1	171000	340000	1000	AMOUNT
cmidwrp8m008sk1py44o8m4w7	5	cmidwrp8f008rk1pyiv1bdu4p	cmgn5qru0000lk1ymo5dieyhf	350000	1730000	4000	AMOUNT
cmidwrp8m008tk1pyzq6zg7kz	10	cmidwrp8f008rk1pyiv1bdu4p	cmgn5lj74000fk1ymc1j8l0b1	171000	1690000	2000	AMOUNT
cmidwrud6008wk1pyrc0yoljq	1	cmidwrud2008vk1pyqfrcpadm	cmgn5psn6000jk1ym0nm9ul1z	207000	205000	2000	AMOUNT
cmidwrud6008xk1pynkhlnh09	1	cmidwrud2008vk1pyqfrcpadm	cmgn5ikqi000bk1ymn8dmgore	125000	125000	0	AMOUNT
cmidwrya00090k1pyn64ytuh8	10	cmidwry9v008zk1pyurbyt1vk	cmgn5lj74000fk1ymc1j8l0b1	171000	1680000	3000	AMOUNT
cmidws1gg0093k1py1mromkyr	1	cmidws1gb0092k1pyjzuqaeib	cmgn5psn6000jk1ym0nm9ul1z	207000	205000	2000	AMOUNT
cmidws4b60096k1pyn2w3lkh1	25	cmidws4b30095k1pyhenbg8xb	cmgn5k1ih000dk1ymqh1dgf3w	220000	5450000	2000	AMOUNT
cmidwsohe0099k1pyn4tslpr5	10	cmidwsoha0098k1pynkle1551	cmgn5lj74000fk1ymc1j8l0b1	171000	1690000	2000	AMOUNT
cmidwsrts009ck1py4imz8v8d	5	cmidwsrtn009bk1pybr5kcmq5	cmgn5lj74000fk1ymc1j8l0b1	171000	850000	1000	AMOUNT
cmidwsv5z009fk1pylofgq1xs	1	cmidwsv5v009ek1pydcpw03bq	cmgn5lj74000fk1ymc1j8l0b1	171000	170000	1000	AMOUNT
cmidwsv5z009gk1py2h1upz5u	1	cmidwsv5v009ek1pydcpw03bq	cmgn5k1ih000dk1ymqh1dgf3w	220000	220000	0	AMOUNT
cmidwsv5z009hk1pyv8bxud9o	1	cmidwsv5v009ek1pydcpw03bq	cmgn5ikqi000bk1ymn8dmgore	125000	125000	0	AMOUNT
cmifbg96400eck1pyktz0mh1b	3	cmifbg95h00ebk1py25gcekru	cmgn5qru0000lk1ymo5dieyhf	350000	1039500	3500	AMOUNT
cmifbgcvx00efk1pyud7745ty	10	cmifbgcvo00eek1py9helegse	cmgn5psn6000jk1ym0nm9ul1z	207000	2070000	0	AMOUNT
cmifbgcvx00egk1pyb5655byc	1	cmifbgcvo00eek1py9helegse	cmgn5qru0000lk1ymo5dieyhf	350000	347000	3000	AMOUNT
cmifbgjbc00ejk1pyogwcllmq	1	cmifbgjb700eik1pyb42jy5aw	cmgn5qru0000lk1ymo5dieyhf	350000	348000	2000	AMOUNT
cmifbgjbc00ekk1pylm1l3wx7	4	cmifbgjb700eik1pyb42jy5aw	cmgn5psn6000jk1ym0nm9ul1z	207000	820000	2000	AMOUNT
cmifbgjbc00elk1py6sstugzk	2	cmifbgjb700eik1pyb42jy5aw	cmgn5k1ih000dk1ymqh1dgf3w	220000	440000	0	AMOUNT
cmifbgmb500eok1py935wtc2j	4	cmifbgmb000enk1pygnlcxrsw	cmgn5qru0000lk1ymo5dieyhf	350000	1384000	4000	AMOUNT
cmifbgmb500epk1pyytjigmch	10	cmifbgmb000enk1pygnlcxrsw	cmgn5lj74000fk1ymc1j8l0b1	171000	1690000	2000	AMOUNT
cmifbgmb500eqk1pyz63opd01	2	cmifbgmb000enk1pygnlcxrsw	cmgn5ikqi000bk1ymn8dmgore	125000	248000	1000	AMOUNT
cmifbgpec00etk1pywyisvdwt	5	cmifbgpe400esk1pyuy9z0j8q	cmgn5psn6000jk1ym0nm9ul1z	207000	1025000	2000	AMOUNT
cmifbgs1t00ewk1pydvxcajhh	2	cmifbgs1o00evk1py0rwlmtbi	cmgn5lj74000fk1ymc1j8l0b1	171000	340000	1000	AMOUNT
cmifbgs1t00exk1pyqn4tx34e	3	cmifbgs1o00evk1py0rwlmtbi	cmgn5k1ih000dk1ymqh1dgf3w	220000	660000	0	AMOUNT
cmifbguzn00f0k1pynkq47p6f	1	cmifbguzj00ezk1pyzssoti2j	cmgn5psn6000jk1ym0nm9ul1z	207000	205000	2000	AMOUNT
cmigr1hqs00imk1py18dhyjsy	3	cmigr1hq200ilk1py9mcbs6fd	cmgn5psn6000jk1ym0nm9ul1z	207000	615000	2000	AMOUNT
cmigr1ko500ipk1pyc15zkcp7	5	cmigr1ko100iok1py7v2uwnsq	cmgn5psn6000jk1ym0nm9ul1z	207000	1035000	0	AMOUNT
cmigr1ko500iqk1py2q14a3ki	20	cmigr1ko100iok1py7v2uwnsq	cmgn5lj74000fk1ymc1j8l0b1	171000	3360000	3000	AMOUNT
cmigr1n3d00itk1pyiakp1gno	1	cmigr1n3600isk1pynuoc5av8	cmgn5lj74000fk1ymc1j8l0b1	171000	170000	1000	AMOUNT
cmigr1peq00iwk1py6722aulv	2	cmigr1pen00ivk1pyvhxw53g1	cmgn5psn6000jk1ym0nm9ul1z	207000	410000	2000	AMOUNT
cmigr1peq00ixk1pyyhtqiit4	1	cmigr1pen00ivk1pyvhxw53g1	cmgn5lj74000fk1ymc1j8l0b1	171000	170000	1000	AMOUNT
cmigr1peq00iyk1pydkbxbw2l	1	cmigr1pen00ivk1pyvhxw53g1	cmgn5k1ih000dk1ymqh1dgf3w	220000	220000	0	AMOUNT
cmigr1v0t00j4k1pyaikwjsfg	2	cmigr1v0q00j3k1py182b24ew	cmgn5k1ih000dk1ymqh1dgf3w	220000	440000	0	AMOUNT
cmigr1xcx00j7k1pyiwl8qn5v	1	cmigr1xct00j6k1pyubsjkhsh	cmgn5lj74000fk1ymc1j8l0b1	171000	170000	1000	AMOUNT
cmigr207m00jak1py2qgvll1y	3	cmigr207j00j9k1pyiyi95zd9	cmgn5lj74000fk1ymc1j8l0b1	171000	510000	1000	AMOUNT
cmigr22dr00jdk1py12nujvtv	2	cmigr22dn00jck1pybnbbu8on	cmgn5lj74000fk1ymc1j8l0b1	171000	340000	1000	AMOUNT
cmigr24iv00jgk1py692jlsm0	2	cmigr24is00jfk1pyyhaqcu1x	cmgn5qru0000lk1ymo5dieyhf	350000	696000	2000	AMOUNT
cmigxguyh00mmk1pylro8mxb2	1	cmigxguy100mlk1pyoc2gunpz	cmgn5qru0000lk1ymo5dieyhf	350000	348000	2000	AMOUNT
cmigxguyh00mnk1pyqrkvdryz	5	cmigxguy100mlk1pyoc2gunpz	cmgn5psn6000jk1ym0nm9ul1z	207000	1025000	2000	AMOUNT
cmigxgzo600mqk1pyg21ywvsd	1	cmigxgzny00mpk1pyg4rufpuq	cmgn5psn6000jk1ym0nm9ul1z	207000	205000	2000	AMOUNT
cmigyvgo400ntk1pydgo7fpb8	10	cmigyvgnz00nsk1py2kgr7zek	cmgn5k1ih000dk1ymqh1dgf3w	220000	2200000	0	AMOUNT
cmigyvgo400nuk1pypmtrddt2	2	cmigyvgnz00nsk1py2kgr7zek	cmgn5qru0000lk1ymo5dieyhf	350000	696000	2000	AMOUNT
cmigyvol400nxk1pykjhcp3ji	1	cmigyvol100nwk1pywpe0xbpt	cmgn5lj74000fk1ymc1j8l0b1	171000	170000	1000	AMOUNT
cmigyvol400nyk1pyy1307nc3	1	cmigyvol100nwk1pywpe0xbpt	cmgn5psn6000jk1ym0nm9ul1z	207000	205000	2000	AMOUNT
cmigyvril00o1k1pyuwbxesz5	2	cmigyvrig00o0k1pyuhs5ycz2	cmgn5qru0000lk1ymo5dieyhf	350000	696000	2000	AMOUNT
cmii64gnw00r3k1py4fhii6nd	1	cmii64gn900r2k1pyjoonzbuz	cmgn5psn6000jk1ym0nm9ul1z	207000	205000	2000	AMOUNT
cmii64lfx00r6k1pyg7gx45fj	5	cmii64lft00r5k1py3o20zg6z	cmgn5lj74000fk1ymc1j8l0b1	171000	850000	1000	AMOUNT
cmii64ql700r9k1py5ts2w33o	1	cmii64ql300r8k1py5fxn3xza	cmgn5psn6000jk1ym0nm9ul1z	207000	205000	2000	AMOUNT
cmii64ql700rak1pynssb9w11	1	cmii64ql300r8k1py5fxn3xza	cmgn5ikqi000bk1ymn8dmgore	125000	125000	0	AMOUNT
cmiibg34w00tpk1py223xbem1	5	cmiibg34j00tok1py59joogr3	cmgn5qru0000lk1ymo5dieyhf	350000	1740000	2000	AMOUNT
cmiibg34w00tqk1pyj1cct9bi	2	cmiibg34j00tok1py59joogr3	cmgn5lj74000fk1ymc1j8l0b1	171000	340000	1000	AMOUNT
cmiibg34w00trk1pyy4obljfv	1	cmiibg34j00tok1py59joogr3	cmgn5psn6000jk1ym0nm9ul1z	207000	205000	2000	AMOUNT
cmiibg7sk00tuk1py185hrll6	10	cmiibg7s600ttk1py17c7tfaa	cmgn5lj74000fk1ymc1j8l0b1	171000	1700000	1000	AMOUNT
cmiibgasf00txk1py71pqa23z	20	cmiibgasc00twk1py382n614v	cmgn5qru0000lk1ymo5dieyhf	350000	6920000	4000	AMOUNT
cmiible7f00uwk1py9askmook	1	cmiible7b00uvk1pyzkvzc4mx	cmgn5qru0000lk1ymo5dieyhf	350000	348000	2000	AMOUNT
cmiible7f00uxk1pyo8g95ghg	1	cmiible7b00uvk1pyzkvzc4mx	cmgn5psn6000jk1ym0nm9ul1z	207000	205000	2000	AMOUNT
cmiiblhpq00v0k1pyan2wltgf	3	cmiiblhpj00uzk1pyo46ywfr0	cmgn5lj74000fk1ymc1j8l0b1	171000	510000	1000	AMOUNT
cmiibnqo000vlk1pym57qvf9y	2	cmiibnqnw00vkk1py0e64ymoy	cmgn5psn6000jk1ym0nm9ul1z	207000	410000	2000	AMOUNT
cmijm00dh00xek1pypt1pxp1h	3	cmijm00ck00xdk1pyz44gxw2u	cmgn5ikqi000bk1ymn8dmgore	125000	375000	0	AMOUNT
cmijm09ky00xhk1pyask5v13f	5	cmijm09kw00xgk1py2t4zdoyd	cmgn5qru0000lk1ymo5dieyhf	350000	1730000	4000	AMOUNT
cmijm09ky00xik1pytayadxac	10	cmijm09kw00xgk1py2t4zdoyd	cmgn5psn6000jk1ym0nm9ul1z	207000	2050000	2000	AMOUNT
cmijm0g4f00xlk1pya89y2j67	5	cmijm0g4c00xkk1pyxhaeylze	cmgn5psn6000jk1ym0nm9ul1z	207000	1025000	2000	AMOUNT
cmijm0mf600xok1pyogj9tpsv	5	cmijm0mf300xnk1pyyecgsjlq	cmgn5lj74000fk1ymc1j8l0b1	171000	850000	1000	AMOUNT
cmijm0sd000xrk1py14ydwtsn	2	cmijm0scx00xqk1py1w52d4c9	cmgn5psn6000jk1ym0nm9ul1z	207000	410000	2000	AMOUNT
cmijm0sd000xsk1pyagrdaxtx	2	cmijm0scx00xqk1py1w52d4c9	cmgn5lj74000fk1ymc1j8l0b1	171000	340000	1000	AMOUNT
cmilltkcp011xk1pyw33lu363	5	cmilltkc3011wk1pysrkftvnc	cmgn5lj74000fk1ymc1j8l0b1	171000	840000	3000	AMOUNT
cmilltkcp011yk1pyfvadmbjj	10	cmilltkc3011wk1pysrkftvnc	cmgn5psn6000jk1ym0nm9ul1z	207000	2040000	3000	AMOUNT
cmilltoph0121k1py9nhaa12w	10	cmilltope0120k1pyxgfrdevl	cmgn5lj74000fk1ymc1j8l0b1	171000	1700000	1000	AMOUNT
cmillu89u0124k1pyxkqotkjq	30	cmillu89p0123k1pyifpryj36	cmgn5psn6000jk1ym0nm9ul1z	207000	6060000	5000	AMOUNT
cmillued80127k1pybtovzgh6	10	cmillued60126k1pyig13affj	cmgn5lj74000fk1ymc1j8l0b1	171000	1700000	1000	AMOUNT
cmillued80128k1pyx2psg0hh	5	cmillued60126k1pyig13affj	cmgn5k1ih000dk1ymqh1dgf3w	220000	1100000	0	AMOUNT
cmillued80129k1pyvby4wjnw	2	cmillued60126k1pyig13affj	cmgn5ikqi000bk1ymn8dmgore	125000	248000	1000	AMOUNT
cmilm7e3g012ck1pytl36dqjx	20	cmilm7e3a012bk1pyn1u2exwa	cmgn5psn6000jk1ym0nm9ul1z	207000	4080000	3000	AMOUNT
cmilm7e3g012dk1pyfzhho2kr	20	cmilm7e3a012bk1pyn1u2exwa	cmgn5lj74000fk1ymc1j8l0b1	171000	3360000	3000	AMOUNT
cmilm7w29012gk1py8e4watwr	20	cmilm7w27012fk1pyntckt06l	cmgn5psn6000jk1ym0nm9ul1z	207000	4080000	3000	AMOUNT
cmimdgwpl0148k1py9rlq0fzr	1	cmimdgwpe0147k1py8i8gen72	cmgn5psn6000jk1ym0nm9ul1z	207000	203000	4000	AMOUNT
cmimdgwpl0149k1pyacjy4f7j	20	cmimdgwpe0147k1py8i8gen72	cmgn5lj74000fk1ymc1j8l0b1	171000	3360000	3000	AMOUNT
cmimhk522014mk1pysnnqx99w	5	cmimhk50t014lk1py12buec0f	cmgn5qru0000lk1ymo5dieyhf	350000	1740000	2000	AMOUNT
cmimuywbb016nk1pyng2d9a3t	1	cmimuywb3016mk1pyft7lvhqd	cmgn5psn6000jk1ym0nm9ul1z	207000	205000	2000	AMOUNT
cmimuywbb016ok1py9dorw62r	1	cmimuywb3016mk1pyft7lvhqd	cmgn5lj74000fk1ymc1j8l0b1	171000	170000	1000	AMOUNT
cmimuz1q4016rk1pyrv09p95z	1	cmimuz1q1016qk1pyz9sa5iul	cmgn5psn6000jk1ym0nm9ul1z	207000	205000	2000	AMOUNT
cminwjuzq016wk1pyuahnx6fr	5	cminwjuz3016vk1pyeh4kfv1n	cmgn5qru0000lk1ymo5dieyhf	350000	1735000	3000	AMOUNT
cminwjuzq016xk1pyae0ar00u	10	cminwjuz3016vk1pyeh4kfv1n	cmgn5psn6000jk1ym0nm9ul1z	207000	2040000	3000	AMOUNT
cminwk4ir0170k1pysu7mcx57	1	cminwk4in016zk1pybs5wpacz	cmgn5qru0000lk1ymo5dieyhf	350000	347000	3000	AMOUNT
cminzocap018hk1pyjy2hq4aj	1	cminzocae018gk1pyanz2qfm2	cmgn5qru0000lk1ymo5dieyhf	350000	346000	4000	AMOUNT
cminzub87018wk1pytvqdtacl	10	cminzub84018vk1py8fc8wop7	cmgn5lj74000fk1ymc1j8l0b1	171000	1690000	2000	AMOUNT
cmipbtf7401dpk1pyftuu7yad	60	cmipbtf6j01dok1pyolinv09i	cmgn5lj74000fk1ymc1j8l0b1	171000	10200000	1000	AMOUNT
cmipbtf7401dqk1py0vrovp01	2	cmipbtf6j01dok1pyolinv09i	cmgn5qru0000lk1ymo5dieyhf	350000	696000	2000	AMOUNT
cmipbu1ic01dtk1pycvtyixq3	5	cmipbu1ia01dsk1pyy7nak5nq	cmgn5qru0000lk1ymo5dieyhf	350000	1730000	4000	AMOUNT
cmipbu1ic01duk1py3hi84xz4	10	cmipbu1ia01dsk1pyy7nak5nq	cmgn5psn6000jk1ym0nm9ul1z	207000	2040000	3000	AMOUNT
cmipbu1ic01dvk1py0djcesn9	10	cmipbu1ia01dsk1pyy7nak5nq	cmgn5lj74000fk1ymc1j8l0b1	171000	1680000	3000	AMOUNT
cmipc0pdx01esk1py6fosiz15	1	cmipc0pds01erk1pyh0zok3g0	cmgn5lj74000fk1ymc1j8l0b1	171000	170000	1000	AMOUNT
cmiqr79qq01i2k1pyoffsj0fy	1	cmiqr79px01i1k1pyas7y003w	cmgn5qru0000lk1ymo5dieyhf	350000	348000	2000	AMOUNT
cmiqr79qq01i3k1py4j83vka1	1	cmiqr79px01i1k1pyas7y003w	cmgn5k1ih000dk1ymqh1dgf3w	220000	220000	0	AMOUNT
cmiqr7irz01i6k1py4wpjtosy	2	cmiqr7irs01i5k1pye6h9m0q0	cmgn5qru0000lk1ymo5dieyhf	350000	696000	2000	AMOUNT
cmiqr7irz01i7k1pywwai4e0y	20	cmiqr7irs01i5k1pye6h9m0q0	cmgn5psn6000jk1ym0nm9ul1z	207000	4060000	4000	AMOUNT
cmiqr7r7m01iak1pyl6x3k28a	3	cmiqr7r7k01i9k1pytmaq5f00	cmgn5qru0000lk1ymo5dieyhf	350000	1044000	2000	AMOUNT
cmiqr7yg301idk1pyp85gfxf7	2	cmiqr7yfx01ick1pye1auhzpy	cmgn5qru0000lk1ymo5dieyhf	350000	696000	2000	AMOUNT
cmiqr7yg301iek1py3yz9zbxn	2	cmiqr7yfx01ick1pye1auhzpy	cmgn5psn6000jk1ym0nm9ul1z	207000	410000	2000	AMOUNT
cmiqr7yg301ifk1pyn0vwzj6y	2	cmiqr7yfx01ick1pye1auhzpy	cmgn5lj74000fk1ymc1j8l0b1	171000	340000	1000	AMOUNT
cmiqr7yg301igk1pyho5mvmzd	4	cmiqr7yfx01ick1pye1auhzpy	cmgn5k1ih000dk1ymqh1dgf3w	220000	880000	0	AMOUNT
cmiqr876a01ijk1pykm2rrtzd	15	cmiqr876701iik1pyfcqpdtc5	cmgn5psn6000jk1ym0nm9ul1z	207000	3045000	4000	AMOUNT
cmiqr876a01ikk1py6ijuco19	5	cmiqr876701iik1pyfcqpdtc5	cmgn5lj74000fk1ymc1j8l0b1	171000	850000	1000	AMOUNT
cmiqr8fu701ink1py8li1375m	5	cmiqr8fu101imk1py8gg2n74u	cmgn5lj74000fk1ymc1j8l0b1	171000	850000	1000	AMOUNT
cmiqr8fu701iok1pykgudy734	5	cmiqr8fu101imk1py8gg2n74u	cmgn5psn6000jk1ym0nm9ul1z	207000	1020000	3000	AMOUNT
cmiqr8qhm01irk1pyt3m0oxnq	1	cmiqr8qhh01iqk1pyafwqb33h	cmgn5qru0000lk1ymo5dieyhf	350000	348000	2000	AMOUNT
cmiqr91lk01iuk1pybvsme5ni	5	cmiqr91lh01itk1pyvak7cvjd	cmgn5psn6000jk1ym0nm9ul1z	207000	1025000	2000	AMOUNT
cmiqr9bwm01ixk1pyi3uj8dgg	2	cmiqr9bwj01iwk1pynukei8kj	cmgn5psn6000jk1ym0nm9ul1z	207000	410000	2000	AMOUNT
cmiqr9ift01j0k1py3jskbkwn	1	cmiqr9ifq01izk1pyzia61ai1	cmgn5psn6000jk1ym0nm9ul1z	207000	205000	2000	AMOUNT
cmiqr9owa01j3k1pyobngcmyo	1	cmiqr9ow801j2k1py78lkn8bi	cmgn5psn6000jk1ym0nm9ul1z	207000	205000	2000	AMOUNT
cmiqra16e01j6k1pyyzrshxk5	5	cmiqra16b01j5k1py23z852um	cmgn5psn6000jk1ym0nm9ul1z	207000	1025000	2000	AMOUNT
cmiqra16e01j7k1pyrbqo9i82	2	cmiqra16b01j5k1py23z852um	cmgn5k1ih000dk1ymqh1dgf3w	220000	440000	0	AMOUNT
cmiqrafqv01jek1pyylbmt32h	3	cmiqrafqu01jdk1pyrqp7gn3k	cmgn5lj74000fk1ymc1j8l0b1	171000	510000	1000	AMOUNT
cmiqrao5x01jhk1pylxl822cg	10	cmiqrao5t01jgk1pyidim9m1r	cmgn5qru0000lk1ymo5dieyhf	350000	3450000	5000	AMOUNT
cmiqrao5x01jik1pyk15negnh	10	cmiqrao5t01jgk1pyidim9m1r	cmgn5psn6000jk1ym0nm9ul1z	207000	2070000	0	AMOUNT
cmiqrao5x01jjk1pybw3es0w2	40	cmiqrao5t01jgk1pyidim9m1r	cmgn5lj74000fk1ymc1j8l0b1	171000	6720000	3000	AMOUNT
cmiqrao5x01jkk1py8pp6z5s1	5	cmiqrao5t01jgk1pyidim9m1r	cmgn5k1ih000dk1ymqh1dgf3w	220000	1080000	4000	AMOUNT
cmir6j9ol01pkk1pyfq3ogxn6	3	cmir6j9of01pjk1pybe8j54om	cmgn5psn6000jk1ym0nm9ul1z	210000	618000	4000	AMOUNT
cmir6k3r801pnk1pyadgzz5w0	2	cmir6k3r401pmk1pympetofoz	cmgn5k1ih000dk1ymqh1dgf3w	223000	440000	3000	AMOUNT
cmir6k9md01pqk1pyo8ipleto	2	cmir6k9lw01ppk1pycq0x2jhv	cmgn5psn6000jk1ym0nm9ul1z	210000	410000	5000	AMOUNT
cmir7njnb01qpk1pymr0knf0u	10	cmir7njn601qok1pyx6r81jty	cmgn5psn6000jk1ym0nm9ul1z	210000	2050000	5000	AMOUNT
cmir7no6w01qsk1pyeri0ib3f	1	cmir7no6t01qrk1pykpkfgefx	cmgn5ikqi000bk1ymn8dmgore	125000	124000	1000	AMOUNT
cmir7no6w01qtk1pyw8t1vuxc	2	cmir7no6t01qrk1pykpkfgefx	cmgn5k1ih000dk1ymqh1dgf3w	223000	440000	3000	AMOUNT
cmir7nrwn01qwk1py0wdamw7d	1	cmir7nrwk01qvk1pyp8f7mjng	cmgn5k1ih000dk1ymqh1dgf3w	223000	220000	3000	AMOUNT
cmir7o0lk01qzk1pyddeeoz9a	10	cmir7o0lg01qyk1pyq5v1k01l	cmgn5psn6000jk1ym0nm9ul1z	210000	2050000	5000	AMOUNT
cmir7o0lk01r0k1pylooe1l8z	5	cmir7o0lg01qyk1pyq5v1k01l	cmgn5lj74000fk1ymc1j8l0b1	175000	850000	5000	AMOUNT
cmis74ns401u7k1pye62krjwj	3	cmis74nrc01u6k1pyyxjvnstw	cmgn5qru0000lk1ymo5dieyhf	353000	1041000	6000	AMOUNT
cmis74ns401u8k1pyu4yar3aa	5	cmis74nrc01u6k1pyyxjvnstw	cmgn5psn6000jk1ym0nm9ul1z	210000	1025000	5000	AMOUNT
cmis74spm01ubk1pycv3xrzd2	20	cmis74sph01uak1py1j1i69ak	cmgn5psn6000jk1ym0nm9ul1z	210000	4080000	6000	AMOUNT
cmis74x4401uek1py1mktskg9	2	cmis74x3y01udk1pyu2bo17lw	cmgn5k1ih000dk1ymqh1dgf3w	223000	440000	3000	AMOUNT
cmitm1rx00002k1q3e0t7l0xz	30	cmitm1rtt0001k1q3qncafarf	cmgn5lj74000fk1ymc1j8l0b1	175000	5040000	7000	AMOUNT
cmitm1rx00003k1q33xagr9vv	7	cmitm1rtt0001k1q3qncafarf	cmgn5ikqi000bk1ymn8dmgore	125000	868000	1000	AMOUNT
cmitm1rx00004k1q34i3mkrs2	1	cmitm1rtt0001k1q3qncafarf	cmgn5qru0000lk1ymo5dieyhf	353000	346000	7000	AMOUNT
cmitm1rx00005k1q3fdsggjuo	20	cmitm1rtt0001k1q3qncafarf	cmgn5psn6000jk1ym0nm9ul1z	210000	4060000	7000	AMOUNT
cmitm1rx00006k1q37swbq4hz	5	cmitm1rtt0001k1q3qncafarf	cmgn5k1ih000dk1ymqh1dgf3w	223000	1090000	5000	AMOUNT
cmitm1yto0009k1q3wa775ax1	10	cmitm1ytl0008k1q3577dydvl	cmgn5qru0000lk1ymo5dieyhf	353000	3470000	6000	AMOUNT
cmitm24pg000ck1q3pwcpd7pd	30	cmitm24pa000bk1q3sh4r14k7	cmgn5lj74000fk1ymc1j8l0b1	175000	5040000	7000	AMOUNT
cmitm2ncv000fk1q3si3e0wbe	50	cmitm2ncs000ek1q33ybr7o6i	cmgn5psn6000jk1ym0nm9ul1z	210000	10150000	7000	AMOUNT
cmiwh4ct1001kk17ns05wcp6t	2	cmiwh4cst001jk17ntiyt1ffr	cmgn5psn6000jk1ym0nm9ul1z	210000	410000	5000	AMOUNT
cmiwh57tu001nk17nta1kcjk5	2	cmiwh57tl001mk17nmk91xl07	cmgn5lj74000fk1ymc1j8l0b1	175000	340000	5000	AMOUNT
cmiwh5khe001qk17n2ztqtlgh	2	cmiwh5kha001pk17noul5wuvq	cmgn5qru0000lk1ymo5dieyhf	353000	696000	5000	AMOUNT
cmiwh67fc001tk17nlh4k4c85	5	cmiwh67f9001sk17n2hpbmmam	cmgn5qru0000lk1ymo5dieyhf	353000	1740000	5000	AMOUNT
cmiwh67fc001uk17ncj2mw18k	2	cmiwh67f9001sk17n2hpbmmam	cmgn5psn6000jk1ym0nm9ul1z	210000	410000	5000	AMOUNT
cmiwh67fc001vk17nhmhkmqmw	1	cmiwh67f9001sk17n2hpbmmam	cmgn5k1ih000dk1ymqh1dgf3w	223000	220000	3000	AMOUNT
cmiwh6hcn001yk17n1fxkr34g	10	cmiwh6hck001xk17nqq9czqsv	cmgn5lj74000fk1ymc1j8l0b1	175000	1700000	5000	AMOUNT
cmiwh77ir0021k17nlz587flk	5	cmiwh77ip0020k17n5emf6lue	cmgn5qru0000lk1ymo5dieyhf	353000	1730000	7000	AMOUNT
cmiwh77ir0022k17nnj47vpb9	10	cmiwh77ip0020k17n5emf6lue	cmgn5lj74000fk1ymc1j8l0b1	175000	1700000	5000	AMOUNT
cmiwhfs18003nk17nei2hnox9	20	cmiwhfs15003mk17ncs1a1wsd	cmgn5psn6000jk1ym0nm9ul1z	210000	4100000	5000	AMOUNT
cmiwhfs18003ok17ni91q4htk	25	cmiwhfs15003mk17ncs1a1wsd	cmgn5lj74000fk1ymc1j8l0b1	175000	4250000	5000	AMOUNT
cmiwhmq2m003rk17n1x8mmeqt	10	cmiwhmq2h003qk17nl9lp9l9p	cmgn5qru0000lk1ymo5dieyhf	353000	3460000	7000	AMOUNT
cmiwi3x880042k17nuj5nr2o0	27	cmiwi3x7e0041k17nl3c98lbf	cmgn5psn6000jk1ym0nm9ul1z	210000	5467500	7500	AMOUNT
cmiwiuw29004dk17nabom5a12	3	cmiwiuw24004ck17njhh9ywwh	cmgn5qru0000lk1ymo5dieyhf	353000	1041000	6000	AMOUNT
cmixvzlfi0002k1kvqvw7iofe	10	cmixvzkyr0001k1kv3m92mdw8	cmgn5k1ih000dk1ymqh1dgf3w	223000	2200000	3000	AMOUNT
cmixw0hdj0007k1kvotqdx5gp	1	cmixw0hde0006k1kv7ep8h450	cmgn5lj74000fk1ymc1j8l0b1	175000	175000	0	AMOUNT
cmixw0vss000ak1kv6xzd8pz5	15	cmixw0vpz0009k1kvb35ep677	cmgn5lj74000fk1ymc1j8l0b1	175000	2550000	5000	AMOUNT
cmixwgdfq0013k1kv80jg7cwy	8	cmixwgdd10012k1kvqq7iu2o4	cmgn5k1ih000dk1ymqh1dgf3w	223000	1760000	3000	AMOUNT
cmixwmy5w001ik1kve7hn5cnb	1	cmixwmxxp001hk1kvl9jpk9jg	cmgn5lj74000fk1ymc1j8l0b1	175000	173000	2000	AMOUNT
cmixwmy5w001jk1kvqdd79vm1	1	cmixwmxxp001hk1kvl9jpk9jg	cmgn5qru0000lk1ymo5dieyhf	353000	348000	5000	AMOUNT
cmixwmy5w001kk1kv00b0kuci	2	cmixwmxxp001hk1kvl9jpk9jg	cmgn5k1ih000dk1ymqh1dgf3w	223000	440000	3000	AMOUNT
cmizbqwbz0002k1n2iddpnrq4	20	cmizbqwb40001k1n232n64gzf	cmgn5lj74000fk1ymc1j8l0b1	175000	3440000	3000	AMOUNT
cmizbrcit0005k1n2wgpslylp	1	cmizbrcip0004k1n2kiaovh3z	cmgn5psn6000jk1ym0nm9ul1z	210000	207000	3000	AMOUNT
cmizbrcit0006k1n2gizw7jbp	2	cmizbrcip0004k1n2kiaovh3z	cmgn5lj74000fk1ymc1j8l0b1	175000	350000	0	AMOUNT
cmizc8emh0009k1n2c2bh15ue	100	cmizc8emb0008k1n2rk7s6ukv	cmgn5psn6000jk1ym0nm9ul1z	210000	20400000	6000	AMOUNT
cmizc8q2r000ck1n2t78g1l3s	40	cmizc8q2o000bk1n2q63iitq8	cmgn5psn6000jk1ym0nm9ul1z	210000	8200000	5000	AMOUNT
\.


--
-- Data for Name: purchase_orders; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.purchase_orders (id, "poDate", status, notes, "createdAt", "updatedAt", "creatorId", dateline, code, "totalAmount", "dateStockConfirmation", "notesStockConfirmation", "statusStockConfirmation", "userStockConfirmationId", "orderId", "orderLevelDiscount", "orderLevelDiscountType", "paymentDeadline", "paymentMethod", "shippingCost", "taxPercentage", "totalDiscount", "totalPayment", "totalTax", "taxAmount") FROM stdin;
cmhtwz25h005gk1fnl1759uo2	2025-11-11 00:00:00	CANCELLED		2025-11-11 01:50:12.389	2025-11-29 04:25:44.193	cmgm4ago20006k1ymx544a6mu	2025-11-11 01:50:12.389	DPO/11/2025/0011	170000	\N	\N	WAITING_CONFIRMATION	\N	ord_1762742297758	0	AMOUNT	2025-11-11 00:00:00	\N	0	11	1000	170000	0	11
cmhvcoo7k007pk1fn1xan2dbf	2025-11-12 00:00:00	COMPLETED		2025-11-12 01:57:47.792	2025-11-27 09:37:25.708	cmgm4ago20006k1ymx544a6mu	2025-11-12 01:57:47.792	DPO/11/2025/0013	8250000	\N	\N	WAITING_CONFIRMATION	\N	ord_1762860381924	0	AMOUNT	2025-11-18 00:00:00	\N	0	11	300000	8250000	0	11
cmhrp4aid000vk1fn2dbzqxjk	2025-11-09 00:00:00	COMPLETED		2025-11-09 12:34:47.222	2025-11-11 05:26:03.629	cmgm4ago20006k1ymx544a6mu	2025-11-09 12:34:47.222	DPO/11/2025/0003	1736000	\N	\N	WAITING_CONFIRMATION	\N	ord_1762689812447	0	AMOUNT	\N	\N	0	11	24000	1736000	0	11
cmhtwhxmj003mk1fnhg87258r	2025-11-11 00:00:00	COMPLETED		2025-11-11 01:36:53.369	2025-11-12 01:55:54.22	cmgm4ago20006k1ymx544a6mu	2025-11-11 01:36:53.369	DPO/11/2025/0005	170000	\N	\N	WAITING_CONFIRMATION	\N	ord_1762764039981	0	AMOUNT	2025-11-11 00:00:00	\N	0	11	1000	170000	0	11
cmhwsjd55003fk1gwkssuma1b	2025-11-13 00:00:00	COMPLETED		2025-11-13 02:09:20.202	2025-11-18 01:11:46.166	cmgm4ago20006k1ymx544a6mu	2025-11-13 02:09:20.202	DPO/11/2025/0028	520000	\N	\N	WAITING_CONFIRMATION	\N	ord_1762921906642	0	AMOUNT	2025-11-13 00:00:00	\N	0	11	1000	520000	0	11
cmhrp4ycw000yk1fnv1twa3ty	2025-11-09 00:00:00	COMPLETED		2025-11-09 12:35:18.129	2025-11-10 07:08:53.031	cmgm4ago20006k1ymx544a6mu	2025-11-09 12:35:18.129	DPO/11/2025/0004	3140000	\N	\N	WAITING_CONFIRMATION	\N	ord_1762689962744	0	AMOUNT	\N	\N	0	11	10000	3140000	0	11
cmhvcpmgv0084k1fnwsowsr07	2025-11-12 00:00:00	COMPLETED		2025-11-12 01:58:32.191	2025-11-12 13:40:44.869	cmgm4ago20006k1ymx544a6mu	2025-11-12 01:58:32.191	DPO/11/2025/0018	440000	\N	\N	WAITING_CONFIRMATION	\N	ord_1762835004173	0	AMOUNT	2025-11-12 00:00:00	\N	0	11	0	440000	0	11
cmhvcpx31008ck1fn563jiljn	2025-11-12 00:00:00	COMPLETED		2025-11-12 01:58:45.949	2025-11-12 13:41:18.82	cmgm4ago20006k1ymx544a6mu	2025-11-12 01:58:45.949	DPO/11/2025/0020	170000	\N	\N	WAITING_CONFIRMATION	\N	ord_1762832094539	0	AMOUNT	\N	\N	0	11	1000	170000	0	11
cmhvcn9i5007lk1fnbvddb73a	2025-11-12 00:00:00	COMPLETED		2025-11-12 01:56:42.076	2025-11-12 13:42:09.137	cmgm4ago20006k1ymx544a6mu	2025-11-12 01:56:42.076	DPO/11/2025/0012	840000	\N	\N	WAITING_CONFIRMATION	\N	ord_1762860491018	0	AMOUNT	\N	\N	0	11	15000	840000	0	11
cmhvcpiej0081k1fn9aibt4x2	2025-11-12 00:00:00	COMPLETED		2025-11-12 01:58:26.923	2025-11-12 13:42:37.534	cmgm4ago20006k1ymx544a6mu	2025-11-12 01:58:26.923	DPO/11/2025/0017	170000	\N	\N	WAITING_CONFIRMATION	\N	ord_1762835704801	0	AMOUNT	2025-11-12 00:00:00	\N	0	11	1000	170000	0	11
cmhvcozzp007sk1fn1h3bhoym	2025-11-12 00:00:00	COMPLETED		2025-11-12 01:58:03.061	2025-11-12 13:43:07.186	cmgm4ago20006k1ymx544a6mu	2025-11-12 01:58:03.061	DPO/11/2025/0014	220000	\N	\N	WAITING_CONFIRMATION	\N	ord_1762836726634	0	AMOUNT	\N	\N	0	11	0	220000	0	11
cmhvcpqwv0087k1fnq13tabwj	2025-11-12 00:00:00	COMPLETED		2025-11-12 01:58:37.952	2025-11-12 13:43:38.269	cmgm4ago20006k1ymx544a6mu	2025-11-12 01:58:37.952	DPO/11/2025/0019	205000	\N	\N	WAITING_CONFIRMATION	\N	ord_1762832752191	0	AMOUNT	2025-11-12 00:00:00	\N	0	11	0	205000	0	11
cmhwsg5g3002wk1gwqnjyhlze	2025-11-13 00:00:00	COMPLETED		2025-11-13 02:06:50.26	2025-11-27 14:42:00.348	cmgm4ago20006k1ymx544a6mu	2025-11-13 02:06:50.26	DPO/11/2025/0023	3460000	\N	\N	WAITING_CONFIRMATION	\N	ord_1762938011998	0	AMOUNT	2025-11-20 00:00:00	\N	0	11	40000	3460000	0	11
cmhrnlt7k0007k1fnvhrqo3zv	2025-11-09 00:00:00	COMPLETED		2025-11-09 11:52:25.376	2025-11-25 02:34:28.909	cmgm4ago20006k1ymx544a6mu	2025-11-09 11:52:25.376	DPO/11/2025/0002	1025000	\N	\N	WAITING_CONFIRMATION	\N	ord_1762672626711	0	AMOUNT	2025-11-16 00:00:00	\N	0	11	0	1025000	0	11
cmhtwijyb0042k1fnit5qtg8k	2025-11-11 00:00:00	COMPLETED		2025-11-11 01:37:22.307	2025-11-12 13:37:08.662	cmgm4ago20006k1ymx544a6mu	2025-11-11 01:37:22.307	DPO/11/2025/0010	220000	\N	\N	WAITING_CONFIRMATION	\N	ord_1762742441856	0	AMOUNT	2025-11-11 00:00:00	\N	0	11	0	220000	0	11
cmhtwieg1003wk1fnqmjry7sf	2025-11-11 00:00:00	COMPLETED		2025-11-11 01:37:15.169	2025-11-12 13:37:22.591	cmgm4ago20006k1ymx544a6mu	2025-11-11 01:37:15.169	DPO/11/2025/0008	1025000	\N	\N	WAITING_CONFIRMATION	\N	ord_1762742689327	0	AMOUNT	2025-11-11 00:00:00	\N	0	11	0	1025000	0	11
cmhtwiakn003tk1fnl7npxach	2025-11-11 00:00:00	COMPLETED		2025-11-11 01:37:10.151	2025-11-12 13:37:37.022	cmgm4ago20006k1ymx544a6mu	2025-11-11 01:37:10.151	DPO/11/2025/0007	170000	\N	\N	WAITING_CONFIRMATION	\N	ord_1762743491602	0	AMOUNT	2025-11-11 00:00:00	\N	0	11	1000	170000	0	11
cmhtwihes003zk1fnpnerahfo	2025-11-11 00:00:00	COMPLETED		2025-11-11 01:37:19.012	2025-11-12 13:37:50.441	cmgm4ago20006k1ymx544a6mu	2025-11-11 01:37:19.012	DPO/11/2025/0009	170000	\N	\N	WAITING_CONFIRMATION	\N	ord_1762742591687	0	AMOUNT	2025-11-11 00:00:00	\N	0	11	1000	170000	0	11
cmhvcpcus007yk1fnuj8uhwcj	2025-11-12 00:00:00	COMPLETED		2025-11-12 01:58:19.732	2025-11-12 13:38:47.798	cmgm4ago20006k1ymx544a6mu	2025-11-12 01:58:19.732	DPO/11/2025/0016	340000	\N	\N	WAITING_CONFIRMATION	\N	ord_1762836327249	0	AMOUNT	2025-11-12 00:00:00	\N	0	11	2000	340000	0	11
cmhvcp72v007vk1fne9h5gvvv	2025-11-12 00:00:00	COMPLETED		2025-11-12 01:58:12.247	2025-11-12 13:39:56.414	cmgm4ago20006k1ymx544a6mu	2025-11-12 01:58:12.247	DPO/11/2025/0015	440000	\N	\N	WAITING_CONFIRMATION	\N	ord_1762836527436	0	AMOUNT	\N	\N	0	11	0	440000	0	11
cmhwsitt80038k1gwht3u21be	2025-11-13 00:00:00	COMPLETED		2025-11-13 02:08:55.148	2025-11-15 13:40:12.541	cmgm4ago20006k1ymx544a6mu	2025-11-13 02:08:55.148	DPO/11/2025/0026	350000	\N	\N	WAITING_CONFIRMATION	\N	ord_1762926632962	0	AMOUNT	2025-11-13 00:00:00	\N	0	11	0	350000	0	11
cmhwsj5u4003bk1gwovez10qd	2025-11-13 00:00:00	COMPLETED		2025-11-13 02:09:10.732	2025-11-18 01:11:54.796	cmgm4ago20006k1ymx544a6mu	2025-11-13 02:09:10.732	DPO/11/2025/0027	560000	\N	\N	WAITING_CONFIRMATION	\N	ord_1762923026680	0	AMOUNT	2025-11-13 00:00:00	\N	0	11	2000	560000	0	11
cmhwse623002tk1gwi3h0wdzt	2025-11-13 00:00:00	COMPLETED		2025-11-13 02:05:17.739	2025-11-18 01:12:03.219	cmgm4ago20006k1ymx544a6mu	2025-11-13 02:05:17.739	DPO/11/2025/0022	507000	\N	\N	WAITING_CONFIRMATION	\N	ord_1762989875390	0	AMOUNT	\N	\N	0	11	6000	507000	0	11
cmhwsgh92002zk1gwnf3dg9gt	2025-11-13 00:00:00	COMPLETED		2025-11-13 02:07:05.558	2025-11-29 08:13:45.658	cmgm4ago20006k1ymx544a6mu	2025-11-13 02:07:05.558	DPO/11/2025/0024	5510000	\N	\N	WAITING_CONFIRMATION	\N	ord_1762937850287	0	AMOUNT	2025-11-20 00:00:00	\N	0	11	60000	5510000	0	11
cmhwsdtg9002qk1gwq8brei5g	2025-11-13 00:00:00	COMPLETED		2025-11-13 02:05:01.4	2025-11-18 01:12:22.334	cmgm4ago20006k1ymx544a6mu	2025-11-13 02:05:01.4	DPO/11/2025/0021	440000	\N	\N	WAITING_CONFIRMATION	\N	ord_1762989975392	0	AMOUNT	\N	\N	0	11	0	440000	0	11
cmhwsig160033k1gw2v8856gx	2025-11-13 00:00:00	COMPLETED		2025-11-13 02:08:37.29	2025-11-18 04:08:55.79	cmgm4ago20006k1ymx544a6mu	2025-11-13 02:08:37.29	DPO/11/2025/0025	25150500	\N	\N	WAITING_CONFIRMATION	\N	ord_1762936988662	0	AMOUNT	\N	\N	0	11	229500	25150500	0	11
cmhwsjjdr003jk1gwy93dqjm5	2025-11-13 00:00:00	COMPLETED		2025-11-13 02:09:28.287	2025-11-15 13:39:37.758	cmgm4ago20006k1ymx544a6mu	2025-11-13 02:09:28.287	DPO/11/2025/0029	207000	\N	\N	WAITING_CONFIRMATION	\N	ord_1762921211049	0	AMOUNT	2025-11-13 00:00:00	\N	0	11	0	207000	0	11
cmhtwi4ri003pk1fn31dt3qiu	2025-11-11 00:00:00	COMPLETED		2025-11-11 01:37:02.623	2025-11-27 14:42:06.688	cmgm4ago20006k1ymx544a6mu	2025-11-11 01:37:02.623	DPO/11/2025/0006	1371000	\N	\N	WAITING_CONFIRMATION	\N	ord_1762752872532	0	AMOUNT	\N	\N	0	11	0	1371000	0	11
cmhrnl4rk0001k1fn75lk30r5	2025-11-09 00:00:00	COMPLETED		2025-11-09 11:51:53.695	2025-11-18 01:09:51.355	cmgm4ago20006k1ymx544a6mu	2025-11-09 11:51:53.695	DPO/11/2025/0001	4697000	\N	\N	WAITING_CONFIRMATION	\N	ord_1762673013245	0	AMOUNT	2025-11-16 00:00:00	\N	0	11	70000	4697000	0	11
cmhzmrhjx00crk1gw0vxssa0w	2025-11-15 00:00:00	COMPLETED		2025-11-15 01:50:59.998	2025-11-18 01:10:51.7	cmgm4ago20006k1ymx544a6mu	2025-11-15 01:50:59.998	DPO/11/2025/0045	220000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763092447759	0	AMOUNT	2025-11-15 00:00:00	\N	0	11	0	220000	0	11
cmi2ih7pt00kpk1gwwep8wbgh	2025-11-17 00:00:00	COMPLETED		2025-11-17 02:14:20.753	2025-11-18 01:00:10.761	cmgm4ago20006k1ymx544a6mu	2025-11-17 02:14:20.753	DPO/11/2025/0056	13600000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763182645816	0	AMOUNT	\N	\N	0	11	250000	13600000	0	11
cmhzmq7qo00cck1gw23m8il9p	2025-11-15 00:00:00	COMPLETED		2025-11-15 01:50:00.623	2025-11-18 01:10:09.345	cmgm4ago20006k1ymx544a6mu	2025-11-15 01:50:00.623	DPO/11/2025/0041	3460000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763109833295	0	AMOUNT	\N	\N	0	11	40000	3460000	0	11
cmi2u6p0y00pjk1gw5gjozwsf	2025-11-17 00:00:00	COMPLETED		2025-11-17 07:42:05.362	2025-11-27 09:56:09.437	cmgm4ago20006k1ymx544a6mu	2025-11-17 07:42:05.362	DPO/11/2025/0057	11580000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763364526896	0	AMOUNT	2025-11-24 00:00:00	\N	0	11	200000	11580000	0	11
cmhy7jvmc008fk1gwt0l62nqv	2025-11-14 00:00:00	COMPLETED		2025-11-14 01:57:24.562	2025-11-18 01:12:17.193	cmgm4ago20006k1ymx544a6mu	2025-11-14 01:57:24.562	DPO/11/2025/0032	2405000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763012109542	0	AMOUNT	\N	\N	0	11	2000	2405000	0	11
cmhyj04fu00b1k1gw8cvgpwpt	2025-11-14 00:00:00	COMPLETED		2025-11-14 07:17:58.266	2025-11-18 01:10:44.854	cmgm4ago20006k1ymx544a6mu	2025-11-14 07:17:58.266	DPO/11/2025/0036	350000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763090140961	0	AMOUNT	\N	\N	0	11	0	350000	0	11
cmi2g1zea00ifk1gwn8ztrt3w	2025-11-17 00:00:00	COMPLETED		2025-11-17 01:06:30.898	2025-11-18 00:59:03.562	cmgm4ago20006k1ymx544a6mu	2025-11-17 01:06:30.898	DPO/11/2025/0048	170000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763192959491	0	AMOUNT	\N	\N	0	11	1000	170000	0	11
cmhzmrxti00cxk1gwrhi26pfy	2025-11-15 00:00:00	CANCELLED		2025-11-15 01:51:21.079	2025-11-17 01:02:06.635	cmgm4ago20006k1ymx544a6mu	2025-11-15 01:51:21.079	DPO/11/2025/0047	11580000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763101694845	0	AMOUNT	2025-11-22 00:00:00	\N	0	11	200000	11580000	0	11
cmhwsjpb4003mk1gwp3er8enh	2025-11-13 00:00:00	COMPLETED		2025-11-13 02:09:35.969	2025-11-15 01:53:26.975	cmgm4ago20006k1ymx544a6mu	2025-11-13 02:09:35.969	DPO/11/2025/0030	1300000	\N	\N	WAITING_CONFIRMATION	\N	ord_1762920708189	0	AMOUNT	2025-11-13 00:00:00	\N	0	11	3000	1300000	0	11
cmhy7k6ul008jk1gw56b7asnt	2025-11-14 00:00:00	COMPLETED		2025-11-14 01:57:39.118	2025-11-18 01:12:10.445	cmgm4ago20006k1ymx544a6mu	2025-11-14 01:57:39.118	DPO/11/2025/0033	205000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763049982487	0	AMOUNT	\N	\N	0	11	2000	205000	0	11
cmhyjsybl00bkk1gwg52jvoae	2025-11-14 00:00:00	COMPLETED		2025-11-14 07:40:23.362	2025-11-18 01:11:05.208	cmgm4ago20006k1ymx544a6mu	2025-11-14 07:40:23.362	DPO/11/2025/0040	205000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763099471083	0	AMOUNT	\N	\N	0	11	2000	205000	0	11
cmi3w0hff00qwk1gw1l7jl06j	2025-11-18 00:00:00	PROCESSING		2025-11-18 01:21:00.987	2025-11-18 01:37:16.338	cmgm4ago20006k1ymx544a6mu	2025-11-18 01:21:00.987	DPO/11/2025/0060	943000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763366756512	0	AMOUNT	2025-11-24 00:00:00	\N	0	11	5000	943000	0	11
cmhzmqgye00cfk1gwfaze4es8	2025-11-15 00:00:00	COMPLETED		2025-11-15 01:50:12.567	2025-11-18 01:11:15.567	cmgm4ago20006k1ymx544a6mu	2025-11-15 01:50:12.567	DPO/11/2025/0042	850000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763109695714	0	AMOUNT	\N	\N	0	11	5000	850000	0	11
cmhzmrpsm00cuk1gwh4bbihen	2025-11-15 00:00:00	COMPLETED		2025-11-15 01:51:10.678	2025-11-18 01:10:25.543	cmgm4ago20006k1ymx544a6mu	2025-11-15 01:51:10.678	DPO/11/2025/0046	170000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763090267281	0	AMOUNT	2025-11-15 00:00:00	\N	0	11	1000	170000	0	11
cmhzmr90r00cmk1gw6fimyoae	2025-11-15 00:00:00	COMPLETED		2025-11-15 01:50:48.939	2025-11-18 01:11:21	cmgm4ago20006k1ymx544a6mu	2025-11-15 01:50:48.939	DPO/11/2025/0044	2206000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763098109110	0	AMOUNT	2025-11-15 00:00:00	\N	0	11	9000	2206000	0	11
cmhyj10q600b4k1gwn9cv1u3t	2025-11-14 00:00:00	COMPLETED		2025-11-14 07:18:40.11	2025-11-18 01:11:36.931	cmgm4ago20006k1ymx544a6mu	2025-11-14 07:18:40.11	DPO/11/2025/0037	205000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763090218392	0	AMOUNT	\N	\N	0	11	2000	205000	0	11
cmhzmqt2000cik1gweabdpk3w	2025-11-15 00:00:00	COMPLETED		2025-11-15 01:50:28.248	2025-11-18 01:11:28.798	cmgm4ago20006k1ymx544a6mu	2025-11-15 01:50:28.248	DPO/11/2025/0043	375000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763109530777	0	AMOUNT	\N	\N	0	11	3000	375000	0	11
cmhyj19rk00b7k1gwv7vmu87b	2025-11-14 00:00:00	COMPLETED		2025-11-14 07:18:51.825	2025-11-18 01:10:58.243	cmgm4ago20006k1ymx544a6mu	2025-11-14 07:18:51.825	DPO/11/2025/0038	348000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763099605961	0	AMOUNT	\N	\N	0	11	2000	348000	0	11
cmi2g2e0l00irk1gwru4l0x2c	2025-11-17 00:00:00	COMPLETED		2025-11-17 01:06:49.845	2025-11-18 00:59:49.988	cmgm4ago20006k1ymx544a6mu	2025-11-17 01:06:49.845	DPO/11/2025/0052	8600000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763182669648	0	AMOUNT	\N	\N	0	11	150000	8600000	0	11
cmhy7l2bd008mk1gwzkmuutbq	2025-11-14 00:00:00	COMPLETED		2025-11-14 01:58:19.898	2025-11-27 09:49:50.973	cmgm4ago20006k1ymx544a6mu	2025-11-14 01:58:19.898	DPO/11/2025/0034	3545000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763049720939	0	AMOUNT	2025-11-20 00:00:00	\N	0	11	55000	3545000	0	11
cmi3vzmk500qnk1gw2x2v3pp8	2025-11-18 00:00:00	COMPLETED		2025-11-18 01:20:20.98	2025-11-18 14:17:58.611	cmgm4ago20006k1ymx544a6mu	2025-11-18 01:20:20.98	DPO/11/2025/0058	3450000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763368592467	0	AMOUNT	\N	\N	0	11	50000	3450000	0	11
cmi2id7ae00kfk1gwxw0tbvw9	2025-11-17 00:00:00	COMPLETED		2025-11-17 02:11:13.574	2025-11-18 00:59:21.618	cmgm4ago20006k1ymx544a6mu	2025-11-17 02:11:13.574	DPO/11/2025/0055	1299000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763344426584	0	AMOUNT	\N	\N	0	11	22000	1299000	0	11
cmhy7l8pr008qk1gwvg5qmnaj	2025-11-14 00:00:00	COMPLETED		2025-11-14 01:58:28.192	2025-11-18 01:00:24.518	cmgm4ago20006k1ymx544a6mu	2025-11-14 01:58:28.192	DPO/11/2025/0035	205000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763021860640	0	AMOUNT	\N	\N	0	11	2000	205000	0	11
cmi2g2hdx00iuk1gwy0vyk3c8	2025-11-17 00:00:00	COMPLETED		2025-11-17 01:06:54.213	2025-11-18 00:59:35.322	cmgm4ago20006k1ymx544a6mu	2025-11-17 01:06:54.213	DPO/11/2025/0053	438000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763179433205	0	AMOUNT	\N	\N	0	11	2000	438000	0	11
cmi2g2a8h00iok1gwikxq1gbz	2025-11-17 00:00:00	COMPLETED		2025-11-17 01:06:44.945	2025-11-18 00:58:44.748	cmgm4ago20006k1ymx544a6mu	2025-11-17 01:06:44.945	DPO/11/2025/0051	1859000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763182676719	0	AMOUNT	\N	\N	0	11	22000	1859000	0	11
cmi2id24t00kbk1gwr76amj4z	2025-11-17 00:00:00	COMPLETED		2025-11-17 02:11:06.893	2025-11-18 00:58:15.673	cmgm4ago20006k1ymx544a6mu	2025-11-17 02:11:06.893	DPO/11/2025/0054	1531000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763344681101	0	AMOUNT	\N	\N	0	11	24000	1531000	0	11
cmi3vzxb500qqk1gwz7nxbwfi	2025-11-18 00:00:00	PROCESSING		2025-11-18 01:20:34.913	2025-11-18 01:37:20.744	cmgm4ago20006k1ymx544a6mu	2025-11-18 01:20:34.913	DPO/11/2025/0059	943000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763367090680	0	AMOUNT	2025-11-24 00:00:00	\N	0	11	5000	943000	0	11
cmi2g279g00ilk1gw3fzmyaig	2025-11-17 00:00:00	COMPLETED		2025-11-17 01:06:41.093	2025-11-27 09:49:42.296	cmgm4ago20006k1ymx544a6mu	2025-11-17 01:06:41.093	DPO/11/2025/0050	3817000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763183092524	0	AMOUNT	2025-11-17 00:00:00	\N	0	11	33000	3817000	0	11
cmi2g23hw00iik1gwjb3hp9v2	2025-11-17 00:00:00	COMPLETED		2025-11-17 01:06:36.213	2025-11-18 01:49:34.889	cmgm4ago20006k1ymx544a6mu	2025-11-17 01:06:36.213	DPO/11/2025/0049	205000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763192860900	0	AMOUNT	\N	\N	0	11	2000	205000	0	11
cmi3wg14o00sck1gw5rhyafcb	2025-11-18 00:00:00	COMPLETED		2025-11-18 01:33:06.36	2025-11-18 14:22:58.403	cmgm4ago20006k1ymx544a6mu	2025-11-18 01:33:06.36	DPO/11/2025/0065	553000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763352065878	0	AMOUNT	\N	\N	0	11	4000	553000	0	11
cmi3wgg5b00sgk1gw3bcw0mma	2025-11-18 00:00:00	COMPLETED		2025-11-18 01:33:25.824	2025-11-18 14:23:25.254	cmgm4ago20006k1ymx544a6mu	2025-11-18 01:33:25.824	DPO/11/2025/0066	696000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763351911051	0	AMOUNT	\N	\N	0	11	4000	696000	0	11
cmi5c9yr60072k1jv78vc1bn0	2025-11-19 00:00:00	CANCELLED		2025-11-19 01:44:03.378	2025-11-21 01:57:32.275	cmgm4ago20006k1ymx544a6mu	2025-11-19 01:44:03.378	DPO/11/2025/0076	4797500	\N	\N	WAITING_CONFIRMATION	\N	ord_1763441953014	0	AMOUNT	\N	\N	0	11	57500	4797500	0	11
cmi5cac3b0076k1jvkpslri72	2025-11-19 00:00:00	COMPLETED		2025-11-19 01:44:20.664	2025-11-19 14:59:09.221	cmgm4ago20006k1ymx544a6mu	2025-11-19 01:44:20.664	DPO/11/2025/0077	1859000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763441735817	0	AMOUNT	\N	\N	0	11	22000	1859000	0	11
cmi5c3euv006fk1jvek6zdjzd	2025-11-19 00:00:00	COMPLETED		2025-11-19 01:38:57.655	2025-11-19 14:57:26.253	cmgm4ago20006k1ymx544a6mu	2025-11-19 01:38:57.655	DPO/11/2025/0072	9140000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763513755586	0	AMOUNT	\N	\N	0	11	120000	9140000	0	11
cmi3wf4yn00s2k1gw7torf6j0	2025-11-18 00:00:00	COMPLETED		2025-11-18 01:32:24.672	2025-11-18 14:16:45.182	cmgm4ago20006k1ymx544a6mu	2025-11-18 01:32:24.672	DPO/11/2025/0063	1345000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763362071401	0	AMOUNT	\N	\N	0	11	9000	1345000	0	11
cmi3wgpp900sjk1gwefzeop1t	2025-11-18 00:00:00	COMPLETED		2025-11-18 01:33:38.205	2025-11-18 14:18:15.708	cmgm4ago20006k1ymx544a6mu	2025-11-18 01:33:38.205	DPO/11/2025/0067	340000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763351855993	0	AMOUNT	\N	\N	0	11	2000	340000	0	11
cmi3w14l000r2k1gw5k634m9a	2025-11-18 00:00:00	COMPLETED		2025-11-18 01:21:30.997	2025-11-18 14:18:40.021	cmgm4ago20006k1ymx544a6mu	2025-11-18 01:21:30.997	DPO/11/2025/0061	1384000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763366192084	0	AMOUNT	\N	\N	0	11	16000	1384000	0	11
cmi3wiain00svk1gwft2037lx	2025-11-18 00:00:00	COMPLETED		2025-11-18 01:34:51.839	2025-11-18 14:19:15.393	cmgm4ago20006k1ymx544a6mu	2025-11-18 01:34:51.839	DPO/11/2025/0070	1458000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763350546868	0	AMOUNT	2025-11-17 00:00:00	\N	0	11	6000	1458000	0	11
cmi3wfchw00s7k1gwgslj9auw	2025-11-18 00:00:00	COMPLETED		2025-11-18 01:32:34.437	2025-11-18 14:20:18.343	cmgm4ago20006k1ymx544a6mu	2025-11-18 01:32:34.437	DPO/11/2025/0064	5070000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763354560420	0	AMOUNT	\N	\N	0	11	60000	5070000	0	11
cmi3whxb500srk1gw93omeuup	2025-11-18 00:00:00	COMPLETED		2025-11-18 01:34:34.721	2025-11-18 14:20:59.517	cmgm4ago20006k1ymx544a6mu	2025-11-18 01:34:34.721	DPO/11/2025/0069	1168000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763351159074	0	AMOUNT	\N	\N	0	11	10000	1168000	0	11
cmi3w1ucz00r5k1gwqnzk8t9u	2025-11-18 00:00:00	COMPLETED		2025-11-18 01:22:04.403	2025-11-18 14:21:49.516	cmgm4ago20006k1ymx544a6mu	2025-11-18 01:22:04.403	DPO/11/2025/0062	2627000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763362355232	0	AMOUNT	\N	\N	0	11	28000	2627000	0	11
cmi3wh9cq00smk1gwdjnyp7pp	2025-11-18 00:00:00	COMPLETED		2025-11-18 01:34:03.674	2025-11-18 14:22:38.873	cmgm4ago20006k1ymx544a6mu	2025-11-18 01:34:03.674	DPO/11/2025/0068	205000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763351577418	0	AMOUNT	\N	\N	0	11	2000	205000	0	11
cmi5cc93m007jk1jvosifdo3o	2025-11-19 00:00:00	COMPLETED		2025-11-19 01:45:50.098	2025-11-19 14:59:56.008	cmgm4ago20006k1ymx544a6mu	2025-11-19 01:45:50.098	DPO/11/2025/0080	205000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763437927024	0	AMOUNT	\N	\N	0	11	2000	205000	0	11
cmi5cgvoc0082k1jvi09dudh6	2025-11-19 00:00:00	COMPLETED		2025-11-19 01:49:25.98	2025-11-19 14:59:41.571	cmgm4ago20006k1ymx544a6mu	2025-11-19 01:49:25.98	DPO/11/2025/0085	1704000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763436097738	0	AMOUNT	\N	\N	0	11	6000	1704000	0	11
cmi5cch0s007mk1jvqk4wa8lh	2025-11-19 00:00:00	COMPLETED		2025-11-19 01:46:00.365	2025-11-19 14:59:49.081	cmgm4ago20006k1ymx544a6mu	2025-11-19 01:46:00.365	DPO/11/2025/0081	220000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763437649408	0	AMOUNT	\N	\N	0	11	0	220000	0	11
cmi5cgino007vk1jvt134j8ho	2025-11-19 00:00:00	COMPLETED		2025-11-19 01:49:09.109	2025-11-19 15:00:16.065	cmgm4ago20006k1ymx544a6mu	2025-11-19 01:49:09.109	DPO/11/2025/0083	568000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763436909743	0	AMOUNT	\N	\N	0	11	2000	568000	0	11
cmi5c6p3n006zk1jvwx6x09dn	2025-11-19 00:00:00	COMPLETED		2025-11-19 01:41:30.899	2025-11-19 15:00:26.48	cmgm4ago20006k1ymx544a6mu	2025-11-19 01:41:30.899	DPO/11/2025/0075	3270000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763442103017	0	AMOUNT	\N	\N	0	11	30000	3270000	0	11
cmi5ch1560086k1jvf7yre2ls	2025-11-19 00:00:00	COMPLETED		2025-11-19 01:49:33.066	2025-11-19 14:59:32.94	cmgm4ago20006k1ymx544a6mu	2025-11-19 01:49:33.066	DPO/11/2025/0086	348000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763435526068	0	AMOUNT	\N	\N	0	11	2000	348000	0	11
cmi5cgpmx007zk1jvp6c63jw9	2025-11-19 00:00:00	COMPLETED		2025-11-19 01:49:18.154	2025-11-19 15:00:01.75	cmgm4ago20006k1ymx544a6mu	2025-11-19 01:49:18.154	DPO/11/2025/0084	410000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763436455339	0	AMOUNT	\N	\N	0	11	4000	410000	0	11
cmi5cf1y6007pk1jv6leke697	2025-11-19 00:00:00	COMPLETED		2025-11-19 01:48:00.798	2025-11-19 14:59:21.239	cmgm4ago20006k1ymx544a6mu	2025-11-19 01:48:00.798	DPO/11/2025/0082	205000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763437497260	0	AMOUNT	\N	\N	0	11	2000	205000	0	11
cmi5cbt8z007gk1jvkhay5w5q	2025-11-19 00:00:00	COMPLETED		2025-11-19 01:45:29.556	2025-11-19 14:58:54.396	cmgm4ago20006k1ymx544a6mu	2025-11-19 01:45:29.556	DPO/11/2025/0079	205000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763441569985	0	AMOUNT	\N	\N	0	11	2000	205000	0	11
cmi6retb800kak1jvnd5j4ur4	2025-11-20 00:00:00	COMPLETED		2025-11-20 01:35:30.021	2025-11-27 09:56:02.078	cmgm4ago20006k1ymx544a6mu	2025-11-20 01:35:30.021	DPO/11/2025/0089	346000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763531215957	0	AMOUNT	2025-11-26 00:00:00	\N	0	11	4000	346000	0	11
cmi5c2910005sk1jvcr49g7w8	2025-11-19 00:00:00	COMPLETED		2025-11-19 01:38:03.444	2025-11-19 14:58:45.123	cmgm4ago20006k1ymx544a6mu	2025-11-19 01:38:03.444	DPO/11/2025/0071	340000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763453267639	0	AMOUNT	\N	\N	0	11	2000	340000	0	11
cmhyj6g7t00bak1gw2nvjtzk4	2025-11-14 00:00:00	CANCELLED		2025-11-14 07:22:53.465	2025-11-21 01:54:41.543	cmgm4ago20006k1ymx544a6mu	2025-11-14 07:22:53.465	DPO/11/2025/0039	2040000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763099511786	0	AMOUNT	\N	\N	0	11	30000	2040000	0	11
cmi5c3qyt006lk1jvxfwk56pp	2025-11-19 00:00:00	COMPLETED		2025-11-19 01:39:13.349	2025-11-27 09:43:28.192	cmgm4ago20006k1ymx544a6mu	2025-11-19 01:39:13.349	DPO/11/2025/0073	6779000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763442529228	0	AMOUNT	2025-11-25 00:00:00	\N	0	11	91000	6779000	0	11
cmi5c6f9q006vk1jvtn07194p	2025-11-19 00:00:00	COMPLETED		2025-11-19 01:41:18.159	2025-11-28 00:08:31.657	cmgm4ago20006k1ymx544a6mu	2025-11-19 01:41:18.159	DPO/11/2025/0074	4770000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763442310417	0	AMOUNT	2025-11-25 00:00:00	\N	0	11	44000	4770000	0	11
cmi6repp900k6k1jvb9r8aj4v	2025-11-20 00:00:00	COMPLETED		2025-11-20 01:35:25.342	2025-11-21 09:44:19.528	cmgm4ago20006k1ymx544a6mu	2025-11-20 01:35:25.342	DPO/11/2025/0088	1168000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763532548821	0	AMOUNT	\N	\N	0	11	10000	1168000	0	11
cmi5cbd3g007dk1jvy45qzv5e	2025-11-19 00:00:00	CANCELLED		2025-11-19 01:45:08.62	2025-11-21 01:57:11.06	cmgm4ago20006k1ymx544a6mu	2025-11-19 01:45:08.62	DPO/11/2025/0078	412000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763441657198	0	AMOUNT	\N	\N	0	11	2000	412000	0	11
cmi86jm2800unk1jvwthfw65o	2025-11-21 00:00:00	COMPLETED		2025-11-21 01:26:54.321	2025-11-28 08:06:55.953	cmgm4ago20006k1ymx544a6mu	2025-11-21 01:26:54.321	DPO/11/2025/0107	4562000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763680679443	0	AMOUNT	2025-11-28 00:00:00	\N	0	11	52000	4562000	0	11
cmi9ouy67002pk1pygkikyslj	2025-11-22 00:00:00	COMPLETED		2025-11-22 02:47:22.495	2025-11-28 08:24:41.47	cmgm4ago20006k1ymx544a6mu	2025-11-22 02:47:22.495	DPO/11/2025/0116	2070000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763779555457	0	AMOUNT	\N	\N	0	11	30000	2070000	0	11
cmi6relgl00k0k1jvc0s3dani	2025-11-20 00:00:00	PROCESSING		2025-11-20 01:35:19.844	2025-11-20 01:41:15.304	cmgm4ago20006k1ymx544a6mu	2025-11-20 01:35:19.844	DPO/11/2025/0087	943000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763534385929	0	AMOUNT	2025-11-26 00:00:00	\N	0	11	5000	943000	0	11
cmi6rfymj00lbk1jvaqse5n5r	2025-11-20 00:00:00	COMPLETED		2025-11-20 01:36:23.563	2025-11-27 09:56:16.541	cmgm4ago20006k1ymx544a6mu	2025-11-20 01:36:23.563	DPO/11/2025/0101	2050000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763524962651	0	AMOUNT	2025-11-26 00:00:00	\N	0	11	20000	2050000	0	11
cmi6rfqez00l1k1jv9rxdxfl6	2025-11-20 00:00:00	COMPLETED		2025-11-20 01:36:12.923	2025-11-25 02:36:23.681	cmgm4ago20006k1ymx544a6mu	2025-11-20 01:36:12.923	DPO/11/2025/0098	1373000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763525278351	0	AMOUNT	\N	\N	0	11	12000	1373000	0	11
cmiazej21003yk1pymnrmmmlb	2025-11-23 00:00:00	COMPLETED		2025-11-23 00:30:18.359	2025-11-25 02:35:51.59	cmgm4ago20006k1ymx544a6mu	2025-11-23 00:30:18.359	DPO/11/2025/0117	205000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763793695420	0	AMOUNT	\N	\N	0	11	2000	205000	0	11
cmi6rf7wt00kmk1jvgtio2m5b	2025-11-20 00:00:00	COMPLETED		2025-11-20 01:35:48.942	2025-11-25 02:36:14.542	cmgm4ago20006k1ymx544a6mu	2025-11-20 01:35:48.942	DPO/11/2025/0093	205000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763528386052	0	AMOUNT	\N	\N	0	11	2000	205000	0	11
cmi9l3fs3000sk1pya15e6dip	2025-11-22 00:00:00	COMPLETED		2025-11-22 01:02:00.098	2025-11-25 02:34:39.846	cmgm4ago20006k1ymx544a6mu	2025-11-22 01:02:00.098	DPO/11/2025/0113	1095000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763769911619	0	AMOUNT	\N	\N	0	11	5000	1095000	0	11
cmi86522w00szk1jvdd3htnt5	2025-11-21 00:00:00	COMPLETED		2025-11-21 01:15:35.24	2025-11-21 09:44:07.855	cmgm4ago20006k1ymx544a6mu	2025-11-21 01:15:35.24	DPO/11/2025/0104	1098000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763609735921	0	AMOUNT	\N	\N	0	11	8000	1098000	0	11
cmi6rf3o700kjk1jvgdewgptb	2025-11-20 00:00:00	COMPLETED		2025-11-20 01:35:43.447	2025-11-21 09:44:32.462	cmgm4ago20006k1ymx544a6mu	2025-11-20 01:35:43.447	DPO/11/2025/0092	205000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763528952266	0	AMOUNT	\N	\N	0	11	2000	205000	0	11
cmi6rfc4w00kpk1jvtchpl2j5	2025-11-20 00:00:00	COMPLETED		2025-11-20 01:35:54.416	2025-11-21 09:44:58.985	cmgm4ago20006k1ymx544a6mu	2025-11-20 01:35:54.416	DPO/11/2025/0094	348000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763527671425	0	AMOUNT	\N	\N	0	11	2000	348000	0	11
cmi6rfswn00l5k1jvd40bs3ep	2025-11-20 00:00:00	COMPLETED		2025-11-20 01:36:16.151	2025-11-21 09:45:09.145	cmgm4ago20006k1ymx544a6mu	2025-11-20 01:36:16.151	DPO/11/2025/0099	205000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763525803341	0	AMOUNT	\N	\N	0	11	2000	205000	0	11
cmi86qqan00vhk1jvdh9xlgye	2025-11-21 00:00:00	PROCESSING		2025-11-21 01:32:26.399	2025-11-21 01:33:05.813	cmgm4ago20006k1ymx544a6mu	2025-11-21 01:32:26.399	DPO/11/2025/0108	943000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763618986382	0	AMOUNT	\N	\N	0	11	5000	943000	0	11
cmi6rfn4d00kyk1jvm9put1xn	2025-11-20 00:00:00	CANCELLED		2025-11-20 01:36:08.653	2025-11-21 01:49:43.545	cmgm4ago20006k1ymx544a6mu	2025-11-20 01:36:08.653	DPO/11/2025/0097	3075000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763526997344	0	AMOUNT	2025-11-19 00:00:00	\N	0	11	30000	3075000	0	11
cmi9l3l2l000vk1pyawfme4qi	2025-11-22 00:00:00	COMPLETED		2025-11-22 01:02:06.957	2025-12-04 02:29:07.864	cmgm4ago20006k1ymx544a6mu	2025-11-22 01:02:06.957	DPO/11/2025/0114	9870000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763715834694	0	AMOUNT	2025-11-28 00:00:00	\N	0	11	170000	9870000	0	11
cmi6rfevo00ksk1jvsavwg9vr	2025-11-20 00:00:00	CANCELLED		2025-11-20 01:35:57.973	2025-11-21 01:55:13.047	cmgm4ago20006k1ymx544a6mu	2025-11-20 01:35:57.973	DPO/11/2025/0095	410000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763527614689	0	AMOUNT	\N	\N	0	11	4000	410000	0	11
cmi6rewis00kdk1jv3ikdqxns	2025-11-20 00:00:00	CANCELLED		2025-11-20 01:35:34.181	2025-11-21 01:55:51.399	cmgm4ago20006k1ymx544a6mu	2025-11-20 01:35:34.181	DPO/11/2025/0090	205000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763530544301	0	AMOUNT	\N	\N	0	11	2000	205000	0	11
cmi6rfire00kvk1jv7co9o3e8	2025-11-20 00:00:00	CANCELLED		2025-11-20 01:36:03.002	2025-11-21 01:56:12.512	cmgm4ago20006k1ymx544a6mu	2025-11-20 01:36:03.002	DPO/11/2025/0096	410000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763527567109	0	AMOUNT	\N	\N	0	11	4000	410000	0	11
cmi6reze700kgk1jvchl0fj8c	2025-11-20 00:00:00	CANCELLED		2025-11-20 01:35:37.903	2025-11-21 01:56:36.009	cmgm4ago20006k1ymx544a6mu	2025-11-20 01:35:37.903	DPO/11/2025/0091	347000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763529037952	0	AMOUNT	\N	\N	0	11	3000	347000	0	11
cmi8g3o8r017sk1jvwg2r805g	2025-11-21 00:00:00	COMPLETED		2025-11-21 05:54:26.811	2025-11-25 02:35:46.705	cmgm4ago20006k1ymx544a6mu	2025-11-21 05:54:26.811	DPO/11/2025/0110	615000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763703286528	0	AMOUNT	\N	\N	0	11	6000	615000	0	11
cmi864my300stk1jvssr4ht5g	2025-11-21 00:00:00	COMPLETED		2025-11-21 01:15:15.626	2025-11-21 09:42:25.61	cmgm4ago20006k1ymx544a6mu	2025-11-21 01:15:15.626	DPO/11/2025/0102	170000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763619476451	0	AMOUNT	\N	\N	0	11	1000	170000	0	11
cmi864xck00swk1jvrg0pake3	2025-11-21 00:00:00	COMPLETED		2025-11-21 01:15:29.108	2025-11-21 09:43:23.539	cmgm4ago20006k1ymx544a6mu	2025-11-21 01:15:29.108	DPO/11/2025/0103	170000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763611330553	0	AMOUNT	\N	\N	0	11	1000	170000	0	11
cmi8658ks00t4k1jvjc2w9yy0	2025-11-21 00:00:00	COMPLETED		2025-11-21 01:15:43.661	2025-11-21 09:43:38.54	cmgm4ago20006k1ymx544a6mu	2025-11-21 01:15:43.661	DPO/11/2025/0105	340000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763607469749	0	AMOUNT	\N	\N	0	11	2000	340000	0	11
cmi865tvh00t7k1jvoj52b974	2025-11-21 00:00:00	COMPLETED		2025-11-21 01:16:11.262	2025-11-21 09:43:52.495	cmgm4ago20006k1ymx544a6mu	2025-11-21 01:16:11.262	DPO/11/2025/0106	375000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763607542508	0	AMOUNT	\N	\N	0	11	3000	375000	0	11
cmi9l65ql0018k1pynt1d4rn8	2025-11-22 00:00:00	CANCELLED		2025-11-22 01:04:07.054	2025-11-22 01:04:39.745	cmgm4ago20006k1ymx544a6mu	2025-11-22 01:04:07.054	DPO/11/2025/0115	12180000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763002406343	0	AMOUNT	2025-11-14 00:00:00	\N	0	11	240000	12180000	0	11
cmi8g3vx1017vk1jvt57xrm1x	2025-11-21 00:00:00	COMPLETED		2025-11-21 05:54:36.758	2025-11-25 02:35:42.853	cmgm4ago20006k1ymx544a6mu	2025-11-21 05:54:36.758	DPO/11/2025/0111	696000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763698701243	0	AMOUNT	\N	\N	0	11	4000	696000	0	11
cmi8g41sw017yk1jv2brqrjx2	2025-11-21 00:00:00	COMPLETED		2025-11-21 05:54:44.384	2025-11-25 02:35:55.518	cmgm4ago20006k1ymx544a6mu	2025-11-21 05:54:44.384	DPO/11/2025/0112	170000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763697583452	0	AMOUNT	\N	\N	0	11	1000	170000	0	11
cmi6rfvez00l8k1jvbf6utee3	2025-11-20 00:00:00	COMPLETED		2025-11-20 01:36:19.404	2025-11-25 02:33:18.114	cmgm4ago20006k1ymx544a6mu	2025-11-20 01:36:19.404	DPO/11/2025/0100	17200000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763525001373	0	AMOUNT	\N	\N	0	11	300000	17200000	0	11
cmidwry9v008zk1pyurbyt1vk	2025-11-25 00:00:00	COMPLETED		2025-11-25 01:40:04.292	2025-11-29 08:30:21.786	cmgm4ago20006k1ymx544a6mu	2025-11-25 01:40:04.292	DPO/11/2025/0127	1680000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763967023043	0	AMOUNT	2025-12-01 00:00:00	\N	0	11	30000	1680000	0	11
cmidwrkpf008nk1pynstnefcq	2025-11-25 00:00:00	COMPLETED		2025-11-25 01:39:46.707	2025-11-26 02:20:16.663	cmgm4ago20006k1ymx544a6mu	2025-11-25 01:39:46.707	DPO/11/2025/0124	688000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763967951631	0	AMOUNT	\N	\N	0	11	4000	688000	0	11
cmifbgpe400esk1pyuy9z0j8q	2025-11-26 00:00:00	COMPLETED		2025-11-26 01:18:59.981	2025-11-28 08:19:53.084	cmgm4ago20006k1ymx544a6mu	2025-11-26 01:18:59.981	DPO/11/2025/0137	1025000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764044803612	0	AMOUNT	\N	\N	0	11	10000	1025000	0	11
cmifbgs1o00evk1py0rwlmtbi	2025-11-26 00:00:00	COMPLETED		2025-11-26 01:19:03.42	2025-11-27 01:32:37.193	cmgm4ago20006k1ymx544a6mu	2025-11-26 01:19:03.42	DPO/11/2025/0138	1000000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764044751462	0	AMOUNT	\N	\N	0	11	2000	1000000	0	11
cmigr1ko100iok1py7v2uwnsq	2025-11-27 00:00:00	COMPLETED		2025-11-27 01:22:54.049	2025-12-06 02:07:28.591	cmgm4ago20006k1ymx544a6mu	2025-11-27 01:22:54.049	DPO/11/2025/0141	4395000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764134027799	0	AMOUNT	2025-12-03 00:00:00	\N	0	11	60000	4395000	0	11
cmifbgcvo00eek1py9helegse	2025-11-26 00:00:00	COMPLETED		2025-11-26 01:18:43.765	2025-12-02 11:37:45.693	cmgm4ago20006k1ymx544a6mu	2025-11-26 01:18:43.765	DPO/11/2025/0134	2417000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764045354023	0	AMOUNT	2025-12-02 00:00:00	\N	0	11	3000	2417000	0	11
cmifbgmb000enk1pygnlcxrsw	2025-11-26 00:00:00	COMPLETED		2025-11-26 01:18:55.98	2025-11-27 01:32:50.864	cmgm4ago20006k1ymx544a6mu	2025-11-26 01:18:55.98	DPO/11/2025/0136	3322000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764044988987	0	AMOUNT	2025-11-25 00:00:00	\N	0	11	38000	3322000	0	11
cmidws4b30095k1pyhenbg8xb	2025-11-25 00:00:00	COMPLETED		2025-11-25 01:40:12.112	2025-12-04 08:43:44.798	cmgm4ago20006k1ymx544a6mu	2025-11-25 01:40:12.112	DPO/11/2025/0129	5450000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763964935025	0	AMOUNT	2025-12-01 00:00:00	\N	0	11	50000	5450000	0	11
cmiazh02a0048k1py1kwzh51v	2025-11-23 00:00:00	COMPLETED		2025-11-23 00:32:13.715	2025-11-25 02:35:23.111	cmgm4ago20006k1ymx544a6mu	2025-11-23 00:32:13.715	DPO/11/2025/0120	2125000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763782778595	0	AMOUNT	\N	\N	0	11	10000	2125000	0	11
cmiazez0c0041k1py5udoyhn1	2025-11-23 00:00:00	COMPLETED		2025-11-23 00:30:39.036	2025-11-25 02:35:31.31	cmgm4ago20006k1ymx544a6mu	2025-11-23 00:30:39.036	DPO/11/2025/0118	5040000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763793628387	0	AMOUNT	\N	\N	0	11	90000	5040000	0	11
cmiazgmah0044k1pygs8iho41	2025-11-23 00:00:00	COMPLETED		2025-11-23 00:31:55.865	2025-11-25 02:35:38.523	cmgm4ago20006k1ymx544a6mu	2025-11-23 00:31:55.865	DPO/11/2025/0119	13460000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763790739120	0	AMOUNT	\N	\N	0	11	310000	13460000	0	11
cmiazhht6004fk1py11edeyyo	2025-11-23 00:00:00	COMPLETED		2025-11-23 00:32:36.714	2025-11-25 02:35:59.565	cmgm4ago20006k1ymx544a6mu	2025-11-23 00:32:36.714	DPO/11/2025/0122	340000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763781428411	0	AMOUNT	\N	\N	0	11	2000	340000	0	11
cmigr1v0q00j3k1py182b24ew	2025-11-27 00:00:00	COMPLETED		2025-11-27 01:23:07.466	2025-11-28 00:01:01.633	cmgm4ago20006k1ymx544a6mu	2025-11-27 01:23:07.466	DPO/11/2025/0145	440000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764129564220	0	AMOUNT	\N	\N	0	11	0	440000	0	11
cmidwrud2008vk1pyqfrcpadm	2025-11-25 00:00:00	COMPLETED		2025-11-25 01:39:59.223	2025-11-27 01:32:41.096	cmgm4ago20006k1ymx544a6mu	2025-11-25 01:39:59.223	DPO/11/2025/0126	330000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763961924347	0	AMOUNT	\N	\N	0	11	2000	330000	0	11
cmidwrp8f008rk1pyiv1bdu4p	2025-11-25 00:00:00	COMPLETED		2025-11-25 01:39:52.575	2025-12-04 02:34:44.358	cmgm4ago20006k1ymx544a6mu	2025-11-25 01:39:52.575	DPO/11/2025/0125	3420000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763967635334	0	AMOUNT	2025-12-01 00:00:00	\N	0	11	40000	3420000	0	11
cmifbgjb700eik1pyb42jy5aw	2025-11-26 00:00:00	COMPLETED		2025-11-26 01:18:52.1	2025-11-27 01:32:30.472	cmgm4ago20006k1ymx544a6mu	2025-11-26 01:18:52.1	DPO/11/2025/0135	1608000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764045088893	0	AMOUNT	\N	\N	0	11	10000	1608000	0	11
cmiazh8vs004ck1pyyrhwdsbo	2025-11-23 00:00:00	COMPLETED		2025-11-23 00:32:25.145	2025-11-26 02:19:42.817	cmgm4ago20006k1ymx544a6mu	2025-11-23 00:32:25.145	DPO/11/2025/0121	680000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763781483919	0	AMOUNT	\N	\N	0	11	4000	680000	0	11
cmidwrg0f008kk1py9mwp1ljj	2025-11-25 00:00:00	COMPLETED		2025-11-25 01:39:40.62	2025-11-26 02:20:25.04	cmgm4ago20006k1ymx544a6mu	2025-11-25 01:39:40.62	DPO/11/2025/0123	1041000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763968392052	0	AMOUNT	\N	\N	0	11	9000	1041000	0	11
cmidwsoha0098k1pynkle1551	2025-11-25 00:00:00	COMPLETED		2025-11-25 01:40:38.254	2025-11-26 02:20:31.507	cmgm4ago20006k1ymx544a6mu	2025-11-25 01:40:38.254	DPO/11/2025/0130	1690000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763964725470	0	AMOUNT	\N	\N	0	11	20000	1690000	0	11
cmidws1gb0092k1pyjzuqaeib	2025-11-25 00:00:00	COMPLETED		2025-11-25 01:40:08.411	2025-11-26 02:20:39.164	cmgm4ago20006k1ymx544a6mu	2025-11-25 01:40:08.411	DPO/11/2025/0128	205000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763965122763	0	AMOUNT	\N	\N	0	11	2000	205000	0	11
cmidwsv5v009ek1pydcpw03bq	2025-11-25 00:00:00	COMPLETED		2025-11-25 01:40:46.916	2025-11-26 02:20:45.287	cmgm4ago20006k1ymx544a6mu	2025-11-25 01:40:46.916	DPO/11/2025/0132	515000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763962035823	0	AMOUNT	\N	\N	0	11	1000	515000	0	11
cmidwsrtn009bk1pybr5kcmq5	2025-11-25 00:00:00	COMPLETED		2025-11-25 01:40:42.588	2025-11-26 02:20:51.856	cmgm4ago20006k1ymx544a6mu	2025-11-25 01:40:42.588	DPO/11/2025/0131	850000	\N	\N	WAITING_CONFIRMATION	\N	ord_1763964656550	0	AMOUNT	\N	\N	0	11	5000	850000	0	11
cmigr1pen00ivk1pyvhxw53g1	2025-11-27 00:00:00	COMPLETED		2025-11-27 01:23:00.191	2025-11-28 00:00:20.457	cmgm4ago20006k1ymx544a6mu	2025-11-27 01:23:00.191	DPO/11/2025/0143	800000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764133822692	0	AMOUNT	\N	\N	0	11	5000	800000	0	11
cmigr1n3600isk1pynuoc5av8	2025-11-27 00:00:00	COMPLETED		2025-11-27 01:22:57.187	2025-11-28 00:01:22.644	cmgm4ago20006k1ymx544a6mu	2025-11-27 01:22:57.187	DPO/11/2025/0142	170000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764133897664	0	AMOUNT	\N	\N	0	11	1000	170000	0	11
cmigr1hq200ilk1py9mcbs6fd	2025-11-27 00:00:00	COMPLETED		2025-11-27 01:22:50.232	2025-11-27 09:45:22.286	cmgm4ago20006k1ymx544a6mu	2025-11-27 01:22:50.232	DPO/11/2025/0140	615000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764151368651	0	AMOUNT	\N	\N	0	11	6000	615000	0	11
cmifbguzj00ezk1pyzssoti2j	2025-11-26 00:00:00	COMPLETED		2025-11-26 01:19:07.232	2025-11-28 00:00:50.809	cmgm4ago20006k1ymx544a6mu	2025-11-26 01:19:07.232	DPO/11/2025/0139	205000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764044642038	0	AMOUNT	\N	\N	0	11	2000	205000	0	11
cmigr1xct00j6k1pyubsjkhsh	2025-11-27 00:00:00	COMPLETED		2025-11-27 01:23:10.493	2025-11-28 00:00:07.534	cmgm4ago20006k1ymx544a6mu	2025-11-27 01:23:10.493	DPO/11/2025/0146	170000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764129384018	0	AMOUNT	\N	\N	0	11	1000	170000	0	11
cmifbg95h00ebk1py25gcekru	2025-11-26 00:00:00	COMPLETED		2025-11-26 01:18:38.932	2025-11-27 01:32:20.791	cmgm4ago20006k1ymx544a6mu	2025-11-26 01:18:38.932	DPO/11/2025/0133	1039500	\N	\N	WAITING_CONFIRMATION	\N	ord_1764081503016	0	AMOUNT	\N	\N	0	11	10500	1039500	0	11
cmigxguy100mlk1pyoc2gunpz	2025-11-27 00:00:00	PROCESSING		2025-11-27 04:22:44.904	2025-11-27 04:23:37.007	cmgm4ago20006k1ymx544a6mu	2025-11-27 04:22:44.904	DPO/11/2025/0150	1373000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764215525593	0	AMOUNT	2025-12-04 00:00:00	\N	0	11	12000	1373000	0	11
cmillued60126k1pyig13affj	2025-11-30 00:00:00	COMPLETED		2025-11-30 10:56:12.09	2025-12-08 02:45:09.656	owner123	2025-11-30 10:56:12.09	DPO/11/2025/0172	3048000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764391889991	0	AMOUNT	2025-12-06 00:00:00	\N	0	11	12000	3048000	0	11
cmigr207j00j9k1pyiyi95zd9	2025-11-27 00:00:00	COMPLETED		2025-11-27 01:23:14.191	2025-11-27 23:59:52.943	cmgm4ago20006k1ymx544a6mu	2025-11-27 01:23:14.191	DPO/11/2025/0147	510000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764129180031	0	AMOUNT	\N	\N	0	11	3000	510000	0	11
cmigr24is00jfk1pyyhaqcu1x	2025-11-27 00:00:00	COMPLETED		2025-11-27 01:23:19.781	2025-11-28 00:00:35.25	cmgm4ago20006k1ymx544a6mu	2025-11-27 01:23:19.781	DPO/11/2025/0149	696000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764129077596	0	AMOUNT	\N	\N	0	11	4000	696000	0	11
cmigr22dn00jck1pybnbbu8on	2025-11-27 00:00:00	COMPLETED		2025-11-27 01:23:17.003	2025-11-28 00:01:11.406	cmgm4ago20006k1ymx544a6mu	2025-11-27 01:23:17.003	DPO/11/2025/0148	340000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764129117268	0	AMOUNT	\N	\N	0	11	2000	340000	0	11
cmijm0scx00xqk1py1w52d4c9	2025-11-29 00:00:00	COMPLETED		2025-11-29 01:25:37.809	2025-11-29 08:19:30.664	cmgm4ago20006k1ymx544a6mu	2025-11-29 01:25:37.809	DPO/11/2025/0168	750000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764308884288	0	AMOUNT	\N	\N	0	11	6000	750000	0	11
cmijm0mf300xnk1pyyecgsjlq	2025-11-29 00:00:00	COMPLETED		2025-11-29 01:25:30.111	2025-11-29 08:20:00.883	cmgm4ago20006k1ymx544a6mu	2025-11-29 01:25:30.111	DPO/11/2025/0167	850000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764309017870	0	AMOUNT	\N	\N	0	11	5000	850000	0	11
cmijm0g4c00xkk1pyxhaeylze	2025-11-29 00:00:00	COMPLETED		2025-11-29 01:25:21.948	2025-11-29 08:21:25.103	cmgm4ago20006k1ymx544a6mu	2025-11-29 01:25:21.948	DPO/11/2025/0166	1025000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764309118204	0	AMOUNT	\N	\N	0	11	10000	1025000	0	11
cmiibgasc00twk1py382n614v	2025-11-28 00:00:00	COMPLETED		2025-11-28 03:41:59.58	2025-11-29 08:22:21.366	cmgm4ago20006k1ymx544a6mu	2025-11-28 03:41:59.58	DPO/11/2025/0160	6920000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764298102598	0	AMOUNT	\N	\N	0	11	80000	6920000	0	11
cmii64gn900r2k1pyjoonzbuz	2025-11-27 00:00:00	COMPLETED		2025-11-28 01:12:49.22	2025-11-28 08:10:59.507	cmgm4ago20006k1ymx544a6mu	2025-11-28 01:12:49.22	DPO/11/2025/0155	205000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764237442007	0	AMOUNT	\N	\N	0	11	2000	205000	0	11
cmii64ql300r8k1py5fxn3xza	2025-11-27 00:00:00	COMPLETED		2025-11-28 01:13:02.104	2025-11-28 08:11:33.82	cmgm4ago20006k1ymx544a6mu	2025-11-28 01:13:02.104	DPO/11/2025/0157	330000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764221581568	0	AMOUNT	\N	\N	0	11	2000	330000	0	11
cmigyvrig00o0k1pyuhs5ycz2	2025-11-27 00:00:00	COMPLETED		2025-11-27 05:02:19.912	2025-11-28 08:12:05.058	cmgm4ago20006k1ymx544a6mu	2025-11-27 05:02:19.912	DPO/11/2025/0154	696000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764217706193	0	AMOUNT	\N	\N	0	11	4000	696000	0	11
cmigyvol100nwk1pywpe0xbpt	2025-11-27 00:00:00	COMPLETED		2025-11-27 05:02:16.117	2025-11-28 08:12:27.017	cmgm4ago20006k1ymx544a6mu	2025-11-27 05:02:16.117	DPO/11/2025/0153	375000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764217787977	0	AMOUNT	\N	\N	0	11	3000	375000	0	11
cmigxgzny00mpk1pyg4rufpuq	2025-11-27 00:00:00	COMPLETED		2025-11-27 04:22:51.022	2025-11-28 08:21:00.435	cmgm4ago20006k1ymx544a6mu	2025-11-27 04:22:51.022	DPO/11/2025/0151	205000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764215445681	0	AMOUNT	\N	\N	0	11	2000	205000	0	11
cmii64lft00r5k1py3o20zg6z	2025-11-27 00:00:00	CANCELLED		2025-11-28 01:12:55.433	2025-11-29 04:24:48.773	cmgm4ago20006k1ymx544a6mu	2025-11-28 01:12:55.433	DPO/11/2025/0156	850000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764235090812	0	AMOUNT	\N	\N	0	11	5000	850000	0	11
cmigyvgnz00nsk1py2kgr7zek	2025-11-27 00:00:00	COMPLETED		2025-11-27 05:02:05.856	2025-12-08 02:44:25.954	cmgm4ago20006k1ymx544a6mu	2025-11-27 05:02:05.856	DPO/11/2025/0152	2896000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764217836107	0	AMOUNT	2025-12-04 00:00:00	\N	0	11	4000	2896000	0	11
cmilltope0120k1pyxgfrdevl	2025-11-30 00:00:00	COMPLETED		2025-11-30 10:55:38.835	2025-12-04 01:57:28.826	owner123	2025-11-30 10:55:38.835	DPO/11/2025/0170	1700000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764401390463	0	AMOUNT	\N	\N	0	11	10000	1700000	0	11
cmiibg34j00tok1py59joogr3	2025-11-28 00:00:00	COMPLETED		2025-11-28 03:41:49.65	2025-11-29 08:15:52.167	cmgm4ago20006k1ymx544a6mu	2025-11-28 03:41:49.65	DPO/11/2025/0158	2285000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764300723352	0	AMOUNT	\N	\N	0	11	14000	2285000	0	11
cmiibg7s600ttk1py17c7tfaa	2025-11-28 00:00:00	COMPLETED		2025-11-28 03:41:55.686	2025-11-29 08:18:08.363	cmgm4ago20006k1ymx544a6mu	2025-11-28 03:41:55.686	DPO/11/2025/0159	1700000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764300353830	0	AMOUNT	\N	\N	0	11	10000	1700000	0	11
cmiibnqnw00vkk1py0e64ymoy	2025-11-28 00:00:00	COMPLETED		2025-11-28 03:47:46.748	2025-11-29 08:18:34.274	cmgm4ago20006k1ymx544a6mu	2025-11-28 03:47:46.748	DPO/11/2025/0163	410000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764301602663	0	AMOUNT	\N	\N	0	11	4000	410000	0	11
cmiiblhpj00uzk1pyo46ywfr0	2025-11-28 00:00:00	COMPLETED		2025-11-28 03:46:01.831	2025-11-29 08:18:49.563	cmgm4ago20006k1ymx544a6mu	2025-11-28 03:46:01.831	DPO/11/2025/0162	510000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764301347234	0	AMOUNT	\N	\N	0	11	3000	510000	0	11
cmiible7b00uvk1pyzkvzc4mx	2025-11-28 00:00:00	COMPLETED		2025-11-28 03:45:57.287	2025-11-29 08:19:10.733	cmgm4ago20006k1ymx544a6mu	2025-11-28 03:45:57.287	DPO/11/2025/0161	553000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764301484285	0	AMOUNT	\N	\N	0	11	4000	553000	0	11
cmilm7e3a012bk1pyn1u2exwa	2025-11-30 00:00:00	PROCESSING		2025-11-30 11:06:18.263	2025-11-30 14:09:17.703	owner123	2025-11-30 11:06:18.263	DPO/11/2025/0173	7440000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764385814308	0	AMOUNT	2025-12-13 00:00:00	\N	0	11	120000	7440000	0	11
cmilm7w27012fk1pyntckt06l	2025-11-30 00:00:00	COMPLETED		2025-11-30 11:06:41.551	2025-12-10 06:25:59.381	owner123	2025-11-30 11:06:41.551	DPO/11/2025/0174	4080000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764383099813	0	AMOUNT	2025-12-06 00:00:00	\N	0	11	60000	4080000	0	11
cmilltkc3011wk1pysrkftvnc	2025-11-30 00:00:00	COMPLETED		2025-11-30 10:55:33.17	2025-12-02 02:01:05.265	owner123	2025-11-30 10:55:33.17	DPO/11/2025/0169	2880000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764486690565	0	AMOUNT	\N	\N	0	11	45000	2880000	0	11
cmimdgwpe0147k1py8i8gen72	2025-11-30 00:00:00	COMPLETED		2025-11-30 23:49:31.921	2025-12-08 01:32:26.66	owner123	2025-11-30 23:49:31.921	DPO/11/2025/0175	3563000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764512486899	0	AMOUNT	2025-12-08 00:00:00	\N	0	11	64000	3563000	0	11
cmijm00ck00xdk1pyz44gxw2u	2025-11-29 00:00:00	COMPLETED		2025-11-29 01:25:01.505	2025-12-02 02:05:05.449	cmgm4ago20006k1ymx544a6mu	2025-11-29 01:25:01.505	DPO/11/2025/0164	375000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764312362130	0	AMOUNT	\N	\N	0	11	0	375000	0	11
cmijm09kw00xgk1py2t4zdoyd	2025-11-29 00:00:00	COMPLETED		2025-11-29 01:25:13.472	2025-12-08 02:44:15.559	cmgm4ago20006k1ymx544a6mu	2025-11-29 01:25:13.472	DPO/11/2025/0165	3780000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764309195340	0	AMOUNT	2025-12-05 00:00:00	\N	0	11	40000	3780000	0	11
cmillu89p0123k1pyifpryj36	2025-11-30 00:00:00	COMPLETED		2025-11-30 10:56:04.19	2025-12-02 02:00:55.015	owner123	2025-11-30 10:56:04.19	DPO/11/2025/0171	6060000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764395808475	0	AMOUNT	\N	\N	0	11	150000	6060000	0	11
cmimhk50t014lk1py12buec0f	2025-11-30 00:00:00	COMPLETED		2025-12-01 01:44:01.131	2025-12-02 02:00:39.372	owner123	2025-12-01 01:44:01.131	DPO/11/2025/0176	1740000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764511253604	0	AMOUNT	\N	\N	0	11	10000	1740000	0	11
cmimuywb3016mk1pyft7lvhqd	2025-12-01 00:00:00	PROCESSING		2025-12-01 07:59:24.687	2025-12-02 01:33:12.842	owner123	2025-12-01 07:59:24.687	DPO/12/2025/0001	375000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764562395055	0	AMOUNT	\N	\N	0	11	3000	375000	0	11
cminzocae018gk1pyanz2qfm2	2025-12-02 00:00:00	COMPLETED		2025-12-02 02:58:56.438	2025-12-04 01:55:36.171	cmgm4ago20006k1ymx544a6mu	2025-12-02 02:58:56.438	DPO/12/2025/0005	346000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764642621517	0	AMOUNT	\N	\N	0	11	4000	346000	0	11
cminzub84018vk1py8fc8wop7	2025-12-02 00:00:00	COMPLETED		2025-12-02 03:03:34.996	2025-12-02 11:38:20.844	cmgm4ago20006k1ymx544a6mu	2025-12-02 03:03:34.996	DPO/12/2025/0006	1690000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764570749340	0	AMOUNT	\N	\N	0	11	20000	1690000	0	11
cmipbu1ia01dsk1pyy7nak5nq	2025-12-03 00:00:00	PROCESSING		2025-12-03 01:27:03.97	2025-12-03 01:28:28.268	cmgm4ago20006k1ymx544a6mu	2025-12-03 01:27:03.97	DPO/12/2025/0008	5450000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764674759806	0	AMOUNT	2025-12-10 00:00:00	\N	0	11	80000	5450000	0	11
cmipbtf6j01dok1pyolinv09i	2025-12-03 00:00:00	PROCESSING		2025-12-03 01:26:35.033	2025-12-03 01:31:15.251	cmgm4ago20006k1ymx544a6mu	2025-12-03 01:26:35.033	DPO/12/2025/0007	10896000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764562250896	0	AMOUNT	2025-12-08 00:00:00	\N	0	11	64000	10896000	0	11
cmiqr9ow801j2k1py78lkn8bi	2025-12-04 00:00:00	COMPLETED		2025-12-04 01:26:54.536	2025-12-04 09:01:33.219	cmgm4ago20006k1ymx544a6mu	2025-12-04 01:26:54.536	DPO/12/2025/0020	205000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764741168989	0	AMOUNT	\N	\N	0	11	2000	205000	0	11
cmiqr91lh01itk1pyvak7cvjd	2025-12-04 00:00:00	COMPLETED		2025-12-04 01:26:24.341	2025-12-06 02:24:42.235	cmgm4ago20006k1ymx544a6mu	2025-12-04 01:26:24.341	DPO/12/2025/0017	1025000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764737416402	0	AMOUNT	\N	\N	0	11	10000	1025000	0	11
cmiqr9ifq01izk1pyzia61ai1	2025-12-04 00:00:00	COMPLETED		2025-12-04 01:26:46.167	2025-12-04 09:01:44.188	cmgm4ago20006k1ymx544a6mu	2025-12-04 01:26:46.167	DPO/12/2025/0019	205000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764737504471	0	AMOUNT	\N	\N	0	11	2000	205000	0	11
cmiqrafqu01jdk1pyrqp7gn3k	2025-12-04 00:00:00	COMPLETED		2025-12-04 01:27:29.334	2025-12-04 09:02:13.496	cmgm4ago20006k1ymx544a6mu	2025-12-04 01:27:29.334	DPO/12/2025/0022	510000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764774091121	0	AMOUNT	\N	\N	0	11	3000	510000	0	11
cmiqr79px01i1k1pyas7y003w	2025-12-04 00:00:00	COMPLETED		2025-12-04 01:25:01.555	2025-12-04 08:59:25.14	cmgm4ago20006k1ymx544a6mu	2025-12-04 01:25:01.555	DPO/12/2025/0010	568000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764643957947	0	AMOUNT	\N	\N	0	11	2000	568000	0	11
cmir6j9of01pjk1pybe8j54om	2025-12-04 00:00:00	COMPLETED		2025-12-04 08:34:15.616	2025-12-08 02:49:28.362	owner123	2025-12-04 08:34:15.616	DPO/12/2025/0024	618000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764811791412	0	AMOUNT	\N	\N	0	11	12000	618000	0	11
cmiqr8qhh01iqk1pyafwqb33h	2025-12-04 00:00:00	PROCESSING		2025-12-04 01:26:09.942	2025-12-04 01:30:53.633	cmgm4ago20006k1ymx544a6mu	2025-12-04 01:26:09.942	DPO/12/2025/0016	348000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764737390517	0	AMOUNT	\N	\N	0	11	2000	348000	0	11
cmiqr9bwj01iwk1pynukei8kj	2025-12-04 00:00:00	COMPLETED		2025-12-04 01:26:37.7	2025-12-06 02:24:48.684	cmgm4ago20006k1ymx544a6mu	2025-12-04 01:26:37.7	DPO/12/2025/0018	410000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764737440066	0	AMOUNT	\N	\N	0	11	4000	410000	0	11
cmir6k3r401pmk1pympetofoz	2025-12-04 00:00:00	COMPLETED		2025-12-04 08:34:54.592	2025-12-06 02:24:54.772	owner123	2025-12-04 08:34:54.592	DPO/12/2025/0025	440000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764830596542	0	AMOUNT	\N	\N	0	11	6000	440000	0	11
cmiqr7yfx01ick1pye1auhzpy	2025-12-04 00:00:00	COMPLETED		2025-12-04 01:25:33.597	2025-12-04 09:00:24.733	cmgm4ago20006k1ymx544a6mu	2025-12-04 01:25:33.597	DPO/12/2025/0013	2326000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764648973133	0	AMOUNT	\N	\N	0	11	10000	2326000	0	11
cmiqrao5t01jgk1pyidim9m1r	2025-12-04 00:00:00	PROCESSING		2025-12-04 01:27:40.241	2025-12-04 01:32:44.116	cmgm4ago20006k1ymx544a6mu	2025-12-04 01:27:40.241	DPO/12/2025/0023	13320000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764774526429	0	AMOUNT	2025-12-11 00:00:00	\N	0	11	190000	13320000	0	11
cmimuz1q1016qk1pyz9sa5iul	2025-12-01 00:00:00	COMPLETED		2025-12-01 07:59:31.706	2025-12-04 01:42:54.902	owner123	2025-12-01 07:59:31.706	DPO/12/2025/0002	205000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764562496456	0	AMOUNT	\N	\N	0	11	2000	205000	0	11
cminwk4in016zk1pybs5wpacz	2025-12-02 00:00:00	COMPLETED		2025-12-02 01:31:40.896	2025-12-04 01:43:21.875	cmgm4ago20006k1ymx544a6mu	2025-12-02 01:31:40.896	DPO/12/2025/0004	347000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764634111211	0	AMOUNT	\N	\N	0	11	3000	347000	0	11
cmipc0pds01erk1pyh0zok3g0	2025-12-03 00:00:00	COMPLETED		2025-12-03 01:32:14.849	2025-12-04 01:44:35.471	cmgm4ago20006k1ymx544a6mu	2025-12-03 01:32:14.849	DPO/12/2025/0009	170000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764655623023	0	AMOUNT	\N	\N	0	11	1000	170000	0	11
cminwjuz3016vk1pyeh4kfv1n	2025-12-02 00:00:00	COMPLETED		2025-12-02 01:31:28.526	2025-12-04 01:52:56.614	cmgm4ago20006k1ymx544a6mu	2025-12-02 01:31:28.526	DPO/12/2025/0003	3775000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764570824934	0	AMOUNT	\N	\N	0	11	45000	3775000	0	11
cmir6k9lw01ppk1pycq0x2jhv	2025-12-04 00:00:00	COMPLETED		2025-12-04 08:35:02.179	2025-12-08 02:53:36.162	owner123	2025-12-04 08:35:02.179	DPO/12/2025/0026	410000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764830636660	0	AMOUNT	\N	\N	0	11	10000	410000	0	11
cmis74nrc01u6k1pyyxjvnstw	2025-12-05 00:00:00	COMPLETED		2025-12-05 01:38:39.814	2025-12-06 02:25:08.067	cmgm4ago20006k1ymx544a6mu	2025-12-05 01:38:39.814	DPO/12/2025/0031	2066000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764849531373	0	AMOUNT	\N	\N	0	11	43000	2066000	0	11
cmiqr876701iik1pyfcqpdtc5	2025-12-04 00:00:00	COMPLETED		2025-12-04 01:25:44.911	2025-12-04 08:55:59.637	cmgm4ago20006k1ymx544a6mu	2025-12-04 01:25:44.911	DPO/12/2025/0014	3895000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764649013454	0	AMOUNT	\N	\N	0	11	65000	3895000	0	11
cmiqra16b01j5k1py23z852um	2025-12-04 00:00:00	COMPLETED		2025-12-04 01:27:10.451	2025-12-04 08:59:03.857	cmgm4ago20006k1ymx544a6mu	2025-12-04 01:27:10.451	DPO/12/2025/0021	1465000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764773961447	0	AMOUNT	\N	\N	0	11	10000	1465000	0	11
cmiqr7r7k01i9k1pytmaq5f00	2025-12-04 00:00:00	COMPLETED		2025-12-04 01:25:24.224	2025-12-04 09:00:43.633	cmgm4ago20006k1ymx544a6mu	2025-12-04 01:25:24.224	DPO/12/2025/0012	1044000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764645576989	0	AMOUNT	\N	\N	0	11	6000	1044000	0	11
cmir7njn601qok1pyx6r81jty	2025-12-04 00:00:00	PROCESSING		2025-12-04 09:05:34.77	2025-12-04 09:06:10.966	owner123	2025-12-04 09:05:34.77	DPO/12/2025/0027	2050000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764837674216	0	AMOUNT	2025-12-12 00:00:00	\N	0	11	50000	2050000	0	11
cmiqr8fu101imk1py8gg2n74u	2025-12-04 00:00:00	COMPLETED		2025-12-04 01:25:56.138	2025-12-08 01:51:43.817	cmgm4ago20006k1ymx544a6mu	2025-12-04 01:25:56.138	DPO/12/2025/0015	1870000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764653986779	0	AMOUNT	\N	\N	0	11	20000	1870000	0	11
cmir7nrwk01qvk1pyp8f7mjng	2025-12-04 00:00:00	PROCESSING		2025-12-04 09:05:45.476	2025-12-04 09:06:22.606	owner123	2025-12-04 09:05:45.476	DPO/12/2025/0029	220000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764837952703	0	AMOUNT	\N	\N	0	11	3000	220000	0	11
cmir7no6t01qrk1pykpkfgefx	2025-12-04 00:00:00	COMPLETED		2025-12-04 09:05:40.661	2025-12-06 02:25:13.777	owner123	2025-12-04 09:05:40.661	DPO/12/2025/0028	564000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764837819516	0	AMOUNT	\N	\N	0	11	7000	564000	0	11
cmiqr7irs01i5k1pye6h9m0q0	2025-12-04 00:00:00	COMPLETED		2025-12-04 01:25:13.289	2025-12-06 02:24:28.378	cmgm4ago20006k1ymx544a6mu	2025-12-04 01:25:13.289	DPO/12/2025/0011	4756000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764645554652	0	AMOUNT	\N	\N	0	11	84000	4756000	0	11
cmir7o0lg01qyk1pyq5v1k01l	2025-12-04 00:00:00	PROCESSING		2025-12-04 09:05:56.74	2025-12-05 01:39:45.373	owner123	2025-12-04 09:05:56.74	DPO/12/2025/0030	2900000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764838063829	0	AMOUNT	2025-12-12 00:00:00	\N	0	11	75000	2900000	0	11
cmiwh77ip0020k17n5emf6lue	2025-12-08 00:00:00	PROCESSING		2025-12-08 01:31:39.601	2025-12-08 01:35:18.442	cmgm4ago20006k1ymx544a6mu	2025-12-08 01:31:39.601	DPO/12/2025/0043	3430000	\N	\N	WAITING_CONFIRMATION	\N	ord_1765120357890	0	AMOUNT	\N	\N	0	11	85000	3430000	0	11
cmiwhfs15003mk17ncs1a1wsd	2025-12-08 00:00:00	PENDING		2025-12-08 01:38:19.433	2025-12-08 01:38:19.433	cmgm4ago20006k1ymx544a6mu	2025-12-08 01:38:19.433	DPO/12/2025/0044	8350000	\N	\N	WAITING_CONFIRMATION	\N	ord_1765093536194	0	AMOUNT	2025-12-16 00:00:00	\N	0	11	225000	8350000	0	11
cmis74x3y01udk1pyu2bo17lw	2025-12-05 00:00:00	COMPLETED		2025-12-05 01:38:51.935	2025-12-05 13:11:46.68	cmgm4ago20006k1ymx544a6mu	2025-12-05 01:38:51.935	DPO/12/2025/0033	440000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764839938372	0	AMOUNT	\N	\N	0	11	6000	440000	0	11
cmitm2ncs000ek1q33ybr7o6i	2025-12-06 00:00:00	CANCELLED		2025-12-06 01:24:46.397	2025-12-06 01:25:50.936	cmgm4ago20006k1ymx544a6mu	2025-12-06 01:24:46.397	DPO/12/2025/0037	10150000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764834009232	0	AMOUNT	2025-12-11 00:00:00	\N	0	11	350000	10150000	0	11
cmiwhmq2h003qk17nl9lp9l9p	2025-12-08 00:00:00	PROCESSING		2025-12-08 01:43:43.481	2025-12-08 01:44:03.036	cmgm4ago20006k1ymx544a6mu	2025-12-08 01:43:43.481	DPO/12/2025/0045	3460000	\N	\N	WAITING_CONFIRMATION	\N	ord_1765008181312	0	AMOUNT	\N	\N	0	11	70000	3460000	0	11
cmiwh4cst001jk17ntiyt1ffr	2025-12-08 00:00:00	COMPLETED		2025-12-08 01:29:26.478	2025-12-08 01:50:54.016	cmgm4ago20006k1ymx544a6mu	2025-12-08 01:29:26.478	DPO/12/2025/0038	410000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764997947931	0	AMOUNT	\N	\N	0	11	10000	410000	0	11
cmitm1ytl0008k1q3577dydvl	2025-12-06 00:00:00	PROCESSING		2025-12-06 01:24:14.601	2025-12-06 01:27:15.332	cmgm4ago20006k1ymx544a6mu	2025-12-06 01:24:14.601	DPO/12/2025/0035	3470000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764947238977	0	AMOUNT	2025-12-13 00:00:00	\N	0	11	60000	3470000	0	11
cmis74sph01uak1py1j1i69ak	2025-12-05 00:00:00	COMPLETED		2025-12-05 01:38:46.23	2025-12-06 02:24:20.976	cmgm4ago20006k1ymx544a6mu	2025-12-05 01:38:46.23	DPO/12/2025/0032	4080000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764893417149	0	AMOUNT	\N	\N	0	11	120000	4080000	0	11
cmitm24pa000bk1q3sh4r14k7	2025-12-06 00:00:00	COMPLETED		2025-12-06 01:24:22.222	2025-12-08 01:32:40.563	cmgm4ago20006k1ymx544a6mu	2025-12-06 01:24:22.222	DPO/12/2025/0036	5040000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764917749854	0	AMOUNT	\N	\N	0	11	210000	5040000	0	11
cmitm1rtt0001k1q3qncafarf	2025-12-06 00:00:00	COMPLETED		2025-12-06 01:24:05.536	2025-12-08 01:32:49.453	cmgm4ago20006k1ymx544a6mu	2025-12-06 01:24:05.536	DPO/12/2025/0034	11404000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764947859452	0	AMOUNT	\N	\N	0	11	389000	11404000	0	11
cmiwh57tl001mk17nmk91xl07	2025-12-08 00:00:00	PROCESSING		2025-12-08 01:30:06.681	2025-12-08 01:34:26.044	cmgm4ago20006k1ymx544a6mu	2025-12-08 01:30:06.681	DPO/12/2025/0039	340000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764993794125	0	AMOUNT	\N	\N	0	11	10000	340000	0	11
cmiwh5kha001pk17noul5wuvq	2025-12-08 00:00:00	PROCESSING		2025-12-08 01:30:23.086	2025-12-08 01:34:39.312	cmgm4ago20006k1ymx544a6mu	2025-12-08 01:30:23.086	DPO/12/2025/0040	696000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764993847223	0	AMOUNT	\N	\N	0	11	10000	696000	0	11
cmiwh67f9001sk17n2hpbmmam	2025-12-08 00:00:00	PROCESSING		2025-12-08 01:30:52.821	2025-12-08 01:34:48.45	cmgm4ago20006k1ymx544a6mu	2025-12-08 01:30:52.821	DPO/12/2025/0041	2370000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764993908422	0	AMOUNT	\N	\N	0	11	38000	2370000	0	11
cmiwh6hck001xk17nqq9czqsv	2025-12-08 00:00:00	PROCESSING		2025-12-08 01:31:05.684	2025-12-08 01:35:10.123	cmgm4ago20006k1ymx544a6mu	2025-12-08 01:31:05.684	DPO/12/2025/0042	1700000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764998105640	0	AMOUNT	2025-12-13 00:00:00	\N	0	11	50000	1700000	0	11
cmiwi3x7e0041k17nl3c98lbf	2025-12-08 00:00:00	PROCESSING		2025-12-08 01:57:05.882	2025-12-08 01:57:32.817	owner123	2025-12-08 01:57:05.882	DPO/12/2025/0046	5467500	\N	\N	WAITING_CONFIRMATION	\N	ord_1765079551632	0	AMOUNT	\N	\N	0	11	202500	5467500	0	11
cmiwiuw24004ck17njhh9ywwh	2025-12-08 00:00:00	PROCESSING		2025-12-08 02:18:04.108	2025-12-08 02:18:15.727	owner123	2025-12-08 02:18:04.108	DPO/12/2025/0047	1041000	\N	\N	WAITING_CONFIRMATION	\N	ord_1765159886711	0	AMOUNT	\N	\N	0	11	18000	1041000	0	11
cmixw0vpz0009k1kvb35ep677	2025-12-09 00:00:00	PROCESSING		2025-12-09 01:14:24.791	2025-12-09 01:14:55.099	cmgm4ago20006k1ymx544a6mu	2025-12-09 01:14:24.791	DPO/12/2025/0050	2550000	\N	\N	WAITING_CONFIRMATION	\N	ord_1765173888964	0	AMOUNT	2025-12-15 00:00:00	\N	0	11	75000	2550000	0	11
cmixw0hde0006k1kv7ep8h450	2025-12-09 00:00:00	PROCESSING		2025-12-09 01:14:06.194	2025-12-09 01:15:18.89	cmgm4ago20006k1ymx544a6mu	2025-12-09 01:14:06.194	DPO/12/2025/0049	175000	\N	\N	WAITING_CONFIRMATION	\N	ord_1765174074976	0	AMOUNT	\N	\N	0	11	0	175000	0	11
cmixvzkyr0001k1kv3m92mdw8	2025-12-09 00:00:00	PROCESSING		2025-12-09 01:13:24.193	2025-12-09 01:15:57.796	cmgm4ago20006k1ymx544a6mu	2025-12-09 01:13:24.193	DPO/12/2025/0048	2200000	\N	\N	WAITING_CONFIRMATION	\N	ord_1765176017183	0	AMOUNT	2025-12-15 00:00:00	\N	0	11	30000	2200000	0	11
cmixwgdd10012k1kvqq7iu2o4	2025-12-09 00:00:00	PROCESSING		2025-12-09 01:26:27.493	2025-12-09 01:26:44.194	cmgm4ago20006k1ymx544a6mu	2025-12-09 01:26:27.493	DPO/12/2025/0051	1760000	\N	\N	WAITING_CONFIRMATION	\N	ord_1765243548195	0	AMOUNT	\N	\N	0	11	24000	1760000	0	11
cmixwmxxp001hk1kvl9jpk9jg	2025-12-09 00:00:00	PROCESSING		2025-12-09 01:31:34.093	2025-12-09 01:31:50.195	cmgm4ago20006k1ymx544a6mu	2025-12-09 01:31:34.093	DPO/12/2025/0052	961000	\N	\N	WAITING_CONFIRMATION	\N	ord_1765243814691	0	AMOUNT	\N	\N	0	11	13000	961000	0	11
cmizc8q2o000bk1n2q63iitq8	2025-12-10 00:00:00	PROCESSING		2025-12-10 01:36:10.752	2025-12-10 03:22:23.592	cmgm4ago20006k1ymx544a6mu	2025-12-10 01:36:10.752	DPO/12/2025/0056	8200000	\N	\N	WAITING_CONFIRMATION	\N	ord_1765260765116	0	AMOUNT	2025-12-16 00:00:00	\N	0	11	200000	8200000	0	11
cmizc8emb0008k1n2rk7s6ukv	2025-12-10 00:00:00	PROCESSING		2025-12-10 01:35:55.907	2025-12-10 03:22:29.617	cmgm4ago20006k1ymx544a6mu	2025-12-10 01:35:55.907	DPO/12/2025/0055	20400000	\N	\N	WAITING_CONFIRMATION	\N	ord_1764990417093	0	AMOUNT	2025-12-20 00:00:00	\N	0	11	600000	20400000	0	11
cmizbrcip0004k1n2kiaovh3z	2025-12-10 00:00:00	PROCESSING		2025-12-10 01:22:40.034	2025-12-10 03:22:33.633	cmgm4ago20006k1ymx544a6mu	2025-12-10 01:22:40.034	DPO/12/2025/0054	557000	\N	\N	WAITING_CONFIRMATION	\N	ord_1765256190255	0	AMOUNT	\N	\N	0	11	3000	557000	0	11
cmizbqwb40001k1n232n64gzf	2025-12-10 00:00:00	PROCESSING		2025-12-10 01:22:19.022	2025-12-10 03:22:38.294	cmgm4ago20006k1ymx544a6mu	2025-12-10 01:22:19.022	DPO/12/2025/0053	3440000	\N	\N	WAITING_CONFIRMATION	\N	ord_1765256045451	0	AMOUNT	2025-12-16 00:00:00	\N	0	11	60000	3440000	0	11
\.


--
-- Data for Name: sales_return_items; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.sales_return_items (id, quantity, "returnId", "productId") FROM stdin;
\.


--
-- Data for Name: sales_returns; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.sales_returns (id, "returnDate", reason, status, notes, "orderId", "invoiceId", "requesterId", "processorId") FROM stdin;
\.


--
-- Data for Name: sales_targets; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.sales_targets (id, "userId", "targetType", "targetPeriod", "targetAmount", "achievedAmount", "isActive", "createdAt", "updatedAt") FROM stdin;
cmhu4bh7v0071k1fnd4nokd6i	cmgm469pa0000k1ymivr9ihpj	MONTHLY	2025-11	750	0	t	2025-11-11 05:15:49.099	2025-11-18 04:10:58.195
cmhu4bvyx0073k1fnti0flm5s	cmgm46vmj0001k1ymlswtaj4j	MONTHLY	2025-11	750	0	t	2025-11-11 05:16:08.217	2025-11-18 04:11:05.203
cmiim2er200xbk1py4mk85lft	sales123	MONTHLY	2025-11	750	0	t	2025-11-28 08:39:07.311	2025-11-28 08:39:07.311
\.


--
-- Data for Name: settings; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.settings (id, key, value, description, "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: stock_movements; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.stock_movements (id, "movementDate", type, quantity, "previousStock", "newStock", reference, notes, "createdAt", "updatedAt", "productId", "userId", "ordersId", "ManagementStockItemsId", "stockOpnameItemId", "productionItemsId", "swapId") FROM stdin;
cmi8b2rhn016pk1jv2f1md0q5	2025-11-21 03:33:46.284	PRODUCTION_IN	39	-33	6	Productions Log #cmi75dj0y00r9k1jvqofacx63	\N	2025-11-21 03:33:46.284	2025-11-21 03:33:46.284	cmgn5qru0000lk1ymo5dieyhf	warehouse123	\N	\N	\N	cmi8b2rhl016nk1jvcshnmbkc	\N
cmi9oumlg002nk1py393obtrm	2025-11-22 02:47:07.493	PRODUCTION_IN	5	1	6	Productions Log #cmi9oumlc002jk1py2cdrf3yt	\N	2025-11-22 02:47:07.493	2025-11-22 02:47:07.493	cmgn5qru0000lk1ymo5dieyhf	warehouse123	\N	\N	\N	cmi9oumle002lk1pybb9ki854	\N
cmi9ov8sd002wk1pyjxoyslai	2025-11-22 02:47:36.253	SALES_OUT	6	6	0	Invoice: cmi9ov8s3002sk1pyqv1qu38h	Pengurangan stok untuk pembuatan invoice	2025-11-22 02:47:36.253	2025-11-22 02:47:36.253	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmib06ux8005ok1pyatvx5a2x	2025-11-23 00:52:20.108	PRODUCTION_IN	39	0	39	Productions Log #cmib06uwz005kk1pydfbsxls0	\N	2025-11-23 00:52:20.108	2025-11-23 00:52:20.108	cmgn5psn6000jk1ym0nm9ul1z	owner123	\N	\N	\N	cmib06ux3005mk1pyjq99l41e	\N
cmhrnrq29000jk1fnikt5phll	2025-11-09 11:57:01.232	SALES_OUT	5	45	45	Invoice: cmhrnrq1w000fk1fnfu0dm1g4	Update stok untuk perubahan invoice	2025-11-09 11:57:01.232	2025-11-19 15:11:31.821	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi87cyk200w5k1jviszuh5sm	2025-11-21 01:49:43.538	RETURN_IN	15	9	24	Pembatalan Invoice: cmi6rk1of00m0k1jvv8t2x1w7	Pemulihan stok karena pembatalan invoice	2025-11-21 01:49:43.538	2025-11-21 01:49:43.538	cmgn5psn6000jk1ym0nm9ul1z	owner123	\N	\N	\N	\N	\N
cmi87e2dx00wbk1jv4y513b69	2025-11-21 01:50:35.157	SALES_OUT	10	14	14	Invoice: cmi87e2dq00w7k1jvshbwo0j2	Update stok untuk perubahan invoice	2025-11-21 01:50:35.157	2025-11-21 01:50:57.778	cmgn5psn6000jk1ym0nm9ul1z	owner123	\N	\N	\N	\N	\N
cmib06uxh005sk1py5qsa83kj	2025-11-23 00:52:20.117	PRODUCTION_IN	30	17	47	Productions Log #cmib06uwz005kk1pydfbsxls0	\N	2025-11-23 00:52:20.117	2025-11-23 00:52:20.117	cmgn5k1ih000dk1ymqh1dgf3w	owner123	\N	\N	\N	cmib06uxf005qk1pyrj1zzg7h	\N
cmicywx0q008ik1py99rwn48i	2025-11-24 09:52:09.001	PRODUCTION_IN	72	60	132	Productions Log #cmicywwzf008ek1pyagbrviri	\N	2025-11-24 09:52:09.001	2025-11-24 09:52:09.001	cmgn5qru0000lk1ymo5dieyhf	warehouse123	\N	\N	\N	cmicywx03008gk1py45wrkptl	\N
cmidww1pi00ajk1py7xqjr6p2	2025-11-25 01:43:15.366	SALES_OUT	1	38	37	Invoice: cmidww1pb00afk1pyslsil3lk	Pengurangan stok untuk pembuatan invoice	2025-11-25 01:43:15.366	2025-11-25 01:43:15.366	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmidwwwef00apk1py3s8aywxh	2025-11-25 01:43:55.143	SALES_OUT	10	159	149	Invoice: cmidwwwea00alk1pykha830x4	Pengurangan stok untuk pembuatan invoice	2025-11-25 01:43:55.143	2025-11-25 01:43:55.143	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmidwy45v00axk1pyfw8kti9w	2025-11-25 01:44:51.859	SALES_OUT	1	37	36	Invoice: cmidwy45q00ark1pya816gzu8	Pengurangan stok untuk pembuatan invoice	2025-11-25 01:44:51.859	2025-11-25 01:44:51.859	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmidwy45y00azk1pylzwhohif	2025-11-25 01:44:51.862	SALES_OUT	1	17	16	Invoice: cmidwy45q00ark1pya816gzu8	Pengurangan stok untuk pembuatan invoice	2025-11-25 01:44:51.862	2025-11-25 01:44:51.862	cmgn5ikqi000bk1ymn8dmgore	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiedb42x00dvk1pyakscoazz	2025-11-25 09:22:52.137	PRODUCTION_IN	74	36	110	Productions Log #cmiedb41y00drk1pysm4wd885	\N	2025-11-25 09:22:52.137	2025-11-25 09:22:52.137	cmgn5psn6000jk1ym0nm9ul1z	warehouse123	\N	\N	\N	cmiedb42i00dtk1pyu390tojl	\N
cmiedb43f00dzk1pyzekpsnnq	2025-11-25 09:22:52.155	PRODUCTION_IN	38	21	59	Productions Log #cmiedb41y00drk1pysm4wd885	\N	2025-11-25 09:22:52.155	2025-11-25 09:22:52.155	cmgn5k1ih000dk1ymqh1dgf3w	warehouse123	\N	\N	\N	cmiedb43a00dxk1py2rey4us6	\N
cmifbl5mz00g0k1pyebfpqt1z	2025-11-26 01:22:27.66	SALES_OUT	2	16	14	Invoice: cmifbl5mk00fok1pynn6nuw66	Pengurangan stok untuk pembuatan invoice	2025-11-26 01:22:27.66	2025-11-26 01:22:27.66	cmgn5ikqi000bk1ymn8dmgore	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhppks4g003sk1793qd35adr	2025-11-08 03:12:04.192	RETURN_IN	5	50	55	Credit Note Return: CN2025110001	Pengembalian barang - INDANA 1000 ML	2025-11-08 03:12:04.192	2025-11-08 03:12:04.192	cmgn5psn6000jk1ym0nm9ul1z	cmgm48o4n0004k1ymnqg3muxa	\N	\N	\N	\N	\N
cmhsf5q0o001gk1fnoz5zbtjv	2025-11-10 00:43:43.991	SALES_OUT	10	50	40	Invoice: cmhsf5q0a001ak1fnj6ugdj7o	Pengurangan stok untuk pembuatan invoice	2025-11-10 00:43:43.991	2025-11-10 00:43:43.991	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhsf5q0z001ik1fnlidoha2g	2025-11-10 00:43:44.004	SALES_OUT	5	127	122	Invoice: cmhsf5q0a001ak1fnj6ugdj7o	Pengurangan stok untuk pembuatan invoice	2025-11-10 00:43:44.004	2025-11-10 00:43:44.004	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhsf72t9001ok1fnradbdmpo	2025-11-10 00:44:47.23	SALES_OUT	8	122	114	Invoice: cmhsf72t1001kk1fnc9rhr8ar	Pengurangan stok untuk pembuatan invoice	2025-11-10 00:44:47.23	2025-11-10 00:44:47.23	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhsf8au30020k1fnygvjlh43	2025-11-10 00:45:44.283	SALES_OUT	15	459	444	Invoice: cmhsf8ats001qk1fnfwj4olh0	Pengurangan stok untuk pembuatan invoice	2025-11-10 00:45:44.283	2025-11-10 00:45:44.283	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhsf8au80022k1fnh0ib5mzz	2025-11-10 00:45:44.288	SALES_OUT	5	114	109	Invoice: cmhsf8ats001qk1fnfwj4olh0	Pengurangan stok untuk pembuatan invoice	2025-11-10 00:45:44.288	2025-11-10 00:45:44.288	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhsf8auc0024k1fngu23wdwo	2025-11-10 00:45:44.292	SALES_OUT	2	4	2	Invoice: cmhsf8ats001qk1fnfwj4olh0	Pengurangan stok untuk pembuatan invoice	2025-11-10 00:45:44.292	2025-11-10 00:45:44.292	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi8autl0012nk1jvfxhlpt9i	2025-11-21 03:27:35.748	PRODUCTION_IN	16	60	76	Productions Log #cmi8autku012jk1jv3a0k8u74	\N	2025-11-21 03:27:35.748	2025-11-21 03:27:35.748	cmgn5psn6000jk1ym0nm9ul1z	warehouse123	\N	\N	\N	cmi8autkx012lk1jvvgalwqi9	\N
cmhsf8aui0026k1fnd88yp6y2	2025-11-10 00:45:44.298	SALES_OUT	2	40	38	Invoice: cmhsf8ats001qk1fnfwj4olh0	Pengurangan stok untuk pembuatan invoice	2025-11-10 00:45:44.298	2025-11-10 00:45:44.298	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhsg5ilp0028k1fnkv8m2szm	2025-11-10 01:11:33.996	ADJUSTMENT_OUT	5	38	33	Credit Note Delete: CN2025110001	Pembatalan credit note - INDANA 1000 ML	2025-11-10 01:11:33.996	2025-11-10 01:11:33.996	cmgn5psn6000jk1ym0nm9ul1z	cmgm48o4n0004k1ymnqg3muxa	\N	\N	\N	\N	\N
cmhtwk3u3004ek1fnl2pxsg0v	2025-11-11 01:38:34.731	SALES_OUT	1	109	108	Invoice: cmhtwk3tt004ak1fnqk91qtji	Pengurangan stok untuk pembuatan invoice	2025-11-11 01:38:34.731	2025-11-11 01:38:34.731	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhtwltky004kk1fn2ahte104	2025-11-11 01:39:54.754	SALES_OUT	1	444	443	Invoice: cmhtwltkp004gk1fnvro6r5to	Pengurangan stok untuk pembuatan invoice	2025-11-11 01:39:54.754	2025-11-11 01:39:54.754	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhtwnsts004qk1fnb5xsac5v	2025-11-11 01:41:27.088	SALES_OUT	5	33	28	Invoice: cmhtwnsto004mk1fn4f8bsuvo	Pengurangan stok untuk pembuatan invoice	2025-11-11 01:41:27.088	2025-11-11 01:41:27.088	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhtwp3e3004wk1fnay12lzlq	2025-11-11 01:42:27.436	SALES_OUT	1	443	442	Invoice: cmhtwp3dx004sk1fnus2vadag	Pengurangan stok untuk pembuatan invoice	2025-11-11 01:42:27.436	2025-11-11 01:42:27.436	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhtwwojd005ek1fn7ppitskb	2025-11-11 01:48:21.433	RETURN_IN	1	441	442	Pembatalan Invoice: cmhtwqenc0058k1fnjebrvpra	Pemulihan stok karena pembatalan invoice	2025-11-11 01:48:21.433	2025-11-11 01:48:21.433	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhtwqeni005ck1fntotu0k4h	2025-11-11 01:43:28.687	SALES_OUT	1	442	442	Invoice: cmhtwqenc0058k1fnjebrvpra	Update stok untuk perubahan invoice	2025-11-11 01:43:28.687	2025-11-11 01:51:53.125	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhtwq4yq0054k1fnkewmokmd	2025-11-11 01:43:16.131	SALES_OUT	1	1	1	Invoice: cmhtwq4yk004yk1fnwmuskmrl	Update stok untuk perubahan invoice	2025-11-11 01:43:16.131	2025-11-11 02:09:31.081	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhtwq4yt0056k1fnlxc2l5ll	2025-11-11 01:43:16.134	SALES_OUT	5	23	23	Invoice: cmhtwq4yk004yk1fnwmuskmrl	Update stok untuk perubahan invoice	2025-11-11 01:43:16.134	2025-11-11 02:09:31.088	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhvcr2mv008jk1fnz1h537lr	2025-11-12 01:59:39.799	SALES_OUT	1	442	441	Invoice: cmhvcr2mo008fk1fncy8fxg1f	Pengurangan stok untuk pembuatan invoice	2025-11-12 01:59:39.799	2025-11-12 01:59:39.799	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhvcsud2008vk1fnzhvy0uc5	2025-11-12 02:01:02.39	SALES_OUT	2	108	106	Invoice: cmhvcsucv008rk1fn3mry6w71	Pengurangan stok untuk pembuatan invoice	2025-11-12 02:01:02.39	2025-11-12 02:01:02.39	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhvcrzrr008pk1fn2tb622g0	2025-11-12 02:00:22.743	SALES_OUT	1	22	22	Invoice: cmhvcrzrn008lk1fn3441kra5	Update stok untuk perubahan invoice	2025-11-12 02:00:22.743	2025-11-12 02:01:22.905	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhvcv2ob0093k1fnnjqw1d8l	2025-11-12 02:02:46.476	SALES_OUT	1	441	440	Invoice: cmhvcv2o6008zk1fncsbu0a9n	Pengurangan stok untuk pembuatan invoice	2025-11-12 02:02:46.476	2025-11-12 02:02:46.476	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhvcva4j0099k1fnztvc8cbd	2025-11-12 02:02:56.132	SALES_OUT	2	440	438	Invoice: cmhvcva4f0095k1fn9uitgwir	Pengurangan stok untuk pembuatan invoice	2025-11-12 02:02:56.132	2025-11-12 02:02:56.132	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhvcvh4w009fk1fngmf8xq3d	2025-11-12 02:03:05.217	SALES_OUT	2	106	104	Invoice: cmhvcvh4s009bk1fnf4964vel	Pengurangan stok untuk pembuatan invoice	2025-11-12 02:03:05.217	2025-11-12 02:03:05.217	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhvcvvde009lk1fn4k4l29n9	2025-11-12 02:03:23.667	SALES_OUT	1	104	103	Invoice: cmhvcvvd8009hk1fn19ty3jmg	Pengurangan stok untuk pembuatan invoice	2025-11-12 02:03:23.667	2025-11-12 02:03:23.667	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhvcwu1c009xk1fnmz8xoexk	2025-11-12 02:04:08.592	SALES_OUT	5	388	383	Invoice: cmhvcwu19009tk1fnybvxva81	Pengurangan stok untuk pembuatan invoice	2025-11-12 02:04:08.592	2025-11-12 02:04:08.592	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi5tjskb00juk1jvw5fr73i3	2025-11-19 09:47:35.387	PRODUCTION_IN	43	2	45	Productions Log #cmi5tjsj500jqk1jvsyig43rq	\N	2025-11-19 09:47:35.387	2025-11-19 09:47:35.387	cmgn5psn6000jk1ym0nm9ul1z	warehouse123	\N	\N	\N	cmi5tjsjp00jsk1jvnncgwwkb	\N
cmhvcwmcs009rk1fnsswaeebi	2025-11-12 02:03:58.637	SALES_OUT	50	383	383	Invoice: cmhvcwmcp009nk1fn27x3wpsw	Update stok untuk perubahan invoice	2025-11-12 02:03:58.637	2025-11-12 02:05:53.788	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhvhxhey000yk1gw8q5jrk2c	2025-11-12 04:24:36.97	PRODUCTION_IN	38	1	39	Productions Log #cmhvhxher000uk1gwd8cwfsj0	\N	2025-11-12 04:24:36.97	2025-11-12 04:24:36.97	cmgn5qru0000lk1ymo5dieyhf	warehouse123	\N	\N	\N	cmhvhxheu000wk1gw2vxf60r7	\N
cmhvhzfe50016k1gwctlma57l	2025-11-12 04:26:07.661	PRODUCTION_IN	39	32	71	Productions Log #cmhvhzfdw0012k1gwg438f367	\N	2025-11-12 04:26:07.661	2025-11-12 04:26:07.661	cmgn5psn6000jk1ym0nm9ul1z	warehouse123	\N	\N	\N	cmhvhzfe10014k1gwmfge39ku	\N
cmhvi13r4001ck1gwzk1fa1tj	2025-11-12 04:27:25.888	PRODUCTION_IN	45	383	428	Productions Log #cmhvi13r00018k1gw5vej1lwv	\N	2025-11-12 04:27:25.888	2025-11-12 04:27:25.888	cmgn5lj74000fk1ymc1j8l0b1	warehouse123	\N	\N	\N	cmhvi13r1001ak1gwzv8z94df	\N
cmhwskfbw003zk1gw23niv6yf	2025-11-13 02:10:09.692	SALES_OUT	3	422	422	Invoice: cmhwskfbh003rk1gw2yd6wqeq	Update stok untuk perubahan invoice	2025-11-13 02:10:09.692	2025-11-13 02:18:56.729	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhwskfce0041k1gwy3wdh9y8	2025-11-13 02:10:09.71	SALES_OUT	2	100	100	Invoice: cmhwskfbh003rk1gw2yd6wqeq	Update stok untuk perubahan invoice	2025-11-13 02:10:09.71	2025-11-13 02:18:56.732	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhwskfch0043k1gwglq3h1gt	2025-11-13 02:10:09.714	SALES_OUT	1	37	37	Invoice: cmhwskfbh003rk1gw2yd6wqeq	Update stok untuk perubahan invoice	2025-11-13 02:10:09.714	2025-11-13 02:18:56.735	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhwslklc0049k1gww0ktrnqb	2025-11-13 02:11:03.169	SALES_OUT	1	70	70	Invoice: cmhwslkl70045k1gwprd9dkox	Update stok untuk perubahan invoice	2025-11-13 02:11:03.169	2025-11-13 02:19:46.154	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi87jchs00wfk1jvt59zd9pq	2025-11-21 01:54:41.537	RETURN_IN	10	14	24	Pembatalan Invoice: cmi87e2dq00w7k1jvshbwo0j2	Pemulihan stok karena pembatalan invoice	2025-11-21 01:54:41.537	2025-11-21 01:54:41.537	cmgn5psn6000jk1ym0nm9ul1z	owner123	\N	\N	\N	\N	\N
cmi87k0sz00whk1jvezfyrlrb	2025-11-21 01:55:13.043	RETURN_IN	2	24	26	Pembatalan Invoice: cmi6rsxka00o4k1jvotasd9gn	Pemulihan stok karena pembatalan invoice	2025-11-21 01:55:13.043	2025-11-21 01:55:13.043	cmgn5psn6000jk1ym0nm9ul1z	owner123	\N	\N	\N	\N	\N
cmi87kue600wjk1jvocw9nyvc	2025-11-21 01:55:51.39	RETURN_IN	1	26	27	Pembatalan Invoice: cmi6rp86z00nak1jvlk2gk0tw	Pemulihan stok karena pembatalan invoice	2025-11-21 01:55:51.39	2025-11-21 01:55:51.39	cmgn5psn6000jk1ym0nm9ul1z	owner123	\N	\N	\N	\N	\N
cmi87laor00wlk1jviepir36i	2025-11-21 01:56:12.508	RETURN_IN	2	27	29	Pembatalan Invoice: cmi6rufhs00oak1jv5kry8h1r	Pemulihan stok karena pembatalan invoice	2025-11-21 01:56:12.508	2025-11-21 01:56:12.508	cmgn5psn6000jk1ym0nm9ul1z	owner123	\N	\N	\N	\N	\N
cmi87lstg00wnk1jvz9hy9333	2025-11-21 01:56:36.004	RETURN_IN	1	7	8	Pembatalan Invoice: cmi6rpk4800ngk1jvv5jfag4w	Pemulihan stok karena pembatalan invoice	2025-11-21 01:56:36.004	2025-11-21 01:56:36.004	cmgn5qru0000lk1ymo5dieyhf	owner123	\N	\N	\N	\N	\N
cmhwsr5ku004rk1gwoubnqjmg	2025-11-13 02:15:23.647	SALES_OUT	2	424	422	Invoice: cmhwsr5ko004lk1gw9d2z8dr5	Pengurangan stok untuk pembuatan invoice	2025-11-13 02:15:23.647	2025-11-13 02:15:23.647	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhwsr5ky004tk1gwvhtzu0t8	2025-11-13 02:15:23.651	SALES_OUT	1	101	100	Invoice: cmhwsr5ko004lk1gw9d2z8dr5	Pengurangan stok untuk pembuatan invoice	2025-11-13 02:15:23.651	2025-11-13 02:15:23.651	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhwspwjo004hk1gwdb6379lv	2025-11-13 02:14:25.284	SALES_OUT	1	37	37	Invoice: cmhwspwjd004bk1gwo2u0vj6x	Update stok untuk perubahan invoice	2025-11-13 02:14:25.284	2025-11-13 02:17:04.465	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhwspwju004jk1gwnhlhp7vx	2025-11-13 02:14:25.291	SALES_OUT	1	422	422	Invoice: cmhwspwjd004bk1gwo2u0vj6x	Update stok untuk perubahan invoice	2025-11-13 02:14:25.291	2025-11-13 02:17:04.469	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhwsy35s005bk1gwjxzinrgu	2025-11-13 02:20:47.105	SALES_OUT	1	37	36	Invoice: cmhwsy35o0057k1gwzt8qrbmy	Pengurangan stok untuk pembuatan invoice	2025-11-13 02:20:47.105	2025-11-13 02:20:47.105	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhwt15v4005hk1gws3k47xwn	2025-11-13 02:23:10.576	SALES_OUT	3	422	419	Invoice: cmhwt15uz005dk1gwyliso9mc	Pengurangan stok untuk pembuatan invoice	2025-11-13 02:23:10.576	2025-11-13 02:23:10.576	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhwt1szv005nk1gw5ehpbigo	2025-11-13 02:23:40.556	SALES_OUT	2	100	98	Invoice: cmhwt1szs005jk1gw1xt4m1s4	Pengurangan stok untuk pembuatan invoice	2025-11-13 02:23:40.556	2025-11-13 02:23:40.556	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi6rggex00lik1jv6uyrgs1g	2025-11-20 01:36:46.616	SALES_OUT	10	45	35	Invoice: cmi6rggen00lek1jvbggbaodt	Pengurangan stok untuk pembuatan invoice	2025-11-20 01:36:46.616	2025-11-20 01:36:46.616	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi6rihmv00lok1jvczopp8bg	2025-11-20 01:38:21.512	SALES_OUT	1	35	34	Invoice: cmi6rihmr00lkk1jvyp7ou4td	Pengurangan stok untuk pembuatan invoice	2025-11-20 01:38:21.512	2025-11-20 01:38:21.512	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi6riwch00lwk1jve2wacgoy	2025-11-20 01:38:40.578	SALES_OUT	1	90	89	Invoice: cmi6riwca00lqk1jvwapta0t7	Pengurangan stok untuk pembuatan invoice	2025-11-20 01:38:40.578	2025-11-20 01:38:40.578	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhwt5nvw0063k1gw2039j8b8	2025-11-13 02:26:40.557	SALES_OUT	35	1	1	Invoice: cmhwt5nvr005vk1gw80v0gi19	Update stok untuk perubahan invoice	2025-11-13 02:26:40.557	2025-11-13 04:37:22.085	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhwt5nvz0065k1gwre1ob7fn	2025-11-13 02:26:40.559	SALES_OUT	30	388	388	Invoice: cmhwt5nvr005vk1gw80v0gi19	Update stok untuk perubahan invoice	2025-11-13 02:26:40.559	2025-11-13 04:37:22.106	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhwt5nw10067k1gw3099haa0	2025-11-13 02:26:40.562	SALES_OUT	30	68	68	Invoice: cmhwt5nvr005vk1gw80v0gi19	Update stok untuk perubahan invoice	2025-11-13 02:26:40.562	2025-11-13 04:37:22.11	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi6riwcl00lyk1jvwt1ounyh	2025-11-20 01:38:40.582	SALES_OUT	5	34	29	Invoice: cmi6riwca00lqk1jvwapta0t7	Pengurangan stok untuk pembuatan invoice	2025-11-20 01:38:40.582	2025-11-20 01:38:40.582	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhy7msq0008zk1gwc9t8jjlm	2025-11-14 01:59:40.776	SALES_OUT	1	70	69	Invoice: cmhy7mspv008vk1gw7vs40ojl	Pengurangan stok untuk pembuatan invoice	2025-11-14 01:59:40.776	2025-11-14 01:59:40.776	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhy7nafe0097k1gwdgwbt8o6	2025-11-14 02:00:03.722	SALES_OUT	15	389	374	Invoice: cmhy7naev0091k1gw4gfc3lje	Pengurangan stok untuk pembuatan invoice	2025-11-14 02:00:03.722	2025-11-14 02:00:03.722	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhy7nafn0099k1gwja7q03ks	2025-11-14 02:00:03.732	SALES_OUT	5	69	64	Invoice: cmhy7naev0091k1gw4gfc3lje	Pengurangan stok untuk pembuatan invoice	2025-11-14 02:00:03.732	2025-11-14 02:00:03.732	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhy7nizj009fk1gwcjprl4mq	2025-11-14 02:00:14.815	SALES_OUT	1	64	63	Invoice: cmhy7nizd009bk1gwgw7hhcoi	Pengurangan stok untuk pembuatan invoice	2025-11-14 02:00:14.815	2025-11-14 02:00:14.815	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhy7nuoh009nk1gweync0tnc	2025-11-14 02:00:29.969	SALES_OUT	10	68	58	Invoice: cmhy7nuoa009hk1gwzkeg810a	Pengurangan stok untuk pembuatan invoice	2025-11-14 02:00:29.969	2025-11-14 02:00:29.969	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhy7nuon009pk1gwzzc3muu1	2025-11-14 02:00:29.975	SALES_OUT	1	63	62	Invoice: cmhy7nuoa009hk1gwzkeg810a	Pengurangan stok untuk pembuatan invoice	2025-11-14 02:00:29.975	2025-11-14 02:00:29.975	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi6rk1oj00m4k1jvi1wcdr00	2025-11-20 01:39:34.148	SALES_OUT	15	29	14	Invoice: cmi6rk1of00m0k1jvv8t2x1w7	Pengurangan stok untuk pembuatan invoice	2025-11-20 01:39:34.148	2025-11-20 01:39:34.148	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhzkpc3r00cak1gwwuwknmn8	2025-11-15 00:53:20.391	PRODUCTION_IN	15	1	16	Productions Log #cmhzkpc3k00c6k1gwrql8xu0d	\N	2025-11-15 00:53:20.391	2025-11-15 00:53:20.391	cmgn5qru0000lk1ymo5dieyhf	warehouse123	\N	\N	\N	cmhzkpc3o00c8k1gw17clqxf2	\N
cmhzmwao400d5k1gwtqn1pile	2025-11-15 01:54:44.355	SALES_OUT	1	16	15	Invoice: cmhzmwani00d1k1gw0sjx787z	Pengurangan stok untuk pembuatan invoice	2025-11-15 01:54:44.355	2025-11-15 01:54:44.355	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhzmwp3q00dbk1gwyuasre0j	2025-11-15 01:55:03.063	SALES_OUT	1	62	61	Invoice: cmhzmwp3m00d7k1gw1t1gjbbk	Pengurangan stok untuk pembuatan invoice	2025-11-15 01:55:03.063	2025-11-15 01:55:03.063	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhzmx2vg00dhk1gwwdblzi8c	2025-11-15 01:55:20.908	SALES_OUT	1	15	14	Invoice: cmhzmx2vb00ddk1gwmxprnjj0	Pengurangan stok untuk pembuatan invoice	2025-11-15 01:55:20.908	2025-11-15 01:55:20.908	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhzmxsfn00dtk1gw2iy0we4a	2025-11-15 01:55:54.036	SALES_OUT	1	51	50	Invoice: cmhzmxsfj00dpk1gwij6eqgt5	Pengurangan stok untuk pembuatan invoice	2025-11-15 01:55:54.036	2025-11-15 01:55:54.036	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi8g55er018bk1jv9x2vjf1m	2025-11-21 05:55:35.715	SALES_OUT	3	30	27	Invoice: cmi8g55em0187k1jvficbnp9a	Pengurangan stok untuk pembuatan invoice	2025-11-21 05:55:35.715	2025-11-21 05:55:35.715	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi8g5c4p018hk1jvnqv94i9z	2025-11-21 05:55:44.425	SALES_OUT	1	262	261	Invoice: cmi8g5c4i018dk1jv11wr22b6	Pengurangan stok untuk pembuatan invoice	2025-11-21 05:55:44.425	2025-11-21 05:55:44.425	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi8g5k3i018nk1jvhpfupidj	2025-11-21 05:55:54.75	SALES_OUT	2	6	4	Invoice: cmi8g5k3e018jk1jv4jisozsb	Pengurangan stok untuk pembuatan invoice	2025-11-21 05:55:54.75	2025-11-21 05:55:54.75	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiaziadk004mk1py4yq8uh4q	2025-11-23 00:33:13.733	SALES_OUT	2	231	229	Invoice: cmiaziad6004ik1pyw3e35wfp	Pengurangan stok untuk pembuatan invoice	2025-11-23 00:33:13.733	2025-11-23 00:33:13.733	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi7fis7q00snk1jv07kiypfc	2025-11-20 12:50:26.006	PRODUCTION_IN	8	7	15	Productions Log #cmi7fis7k00sjk1jvyxgb4arc	\N	2025-11-20 12:50:26.006	2025-11-20 12:50:26.006	cmgn5psn6000jk1ym0nm9ul1z	warehouse123	\N	\N	\N	cmi7fis7n00slk1jv8jc23q63	\N
cmhzmy1s200dzk1gwcid99r78	2025-11-15 01:56:06.146	SALES_OUT	10	14	4	Invoice: cmhzmy1rw00dvk1gw6wp9pvnm	Pengurangan stok untuk pembuatan invoice	2025-11-15 01:56:06.146	2025-11-15 01:56:06.146	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhzmycc300e5k1gwuqt3lwd8	2025-11-15 01:56:19.827	SALES_OUT	5	374	369	Invoice: cmhzmycbx00e1k1gwm59pgpok	Pengurangan stok untuk pembuatan invoice	2025-11-15 01:56:19.827	2025-11-15 01:56:19.827	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhzmylx400edk1gwprbqkb9b	2025-11-15 01:56:32.248	SALES_OUT	1	50	49	Invoice: cmhzmylwy00e7k1gwlhn36ym3	Pengurangan stok untuk pembuatan invoice	2025-11-15 01:56:32.248	2025-11-15 01:56:32.248	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhzmylx600efk1gwe6nspwev	2025-11-15 01:56:32.251	SALES_OUT	1	369	368	Invoice: cmhzmylwy00e7k1gwlhn36ym3	Pengurangan stok untuk pembuatan invoice	2025-11-15 01:56:32.251	2025-11-15 01:56:32.251	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhzmyykk00epk1gwyv4bg16t	2025-11-15 01:56:48.644	SALES_OUT	2	4	2	Invoice: cmhzmyykf00ehk1gwct7x591v	Pengurangan stok untuk pembuatan invoice	2025-11-15 01:56:48.644	2025-11-15 01:56:48.644	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhzmyyko00erk1gwrn58r7zv	2025-11-15 01:56:48.648	SALES_OUT	5	368	363	Invoice: cmhzmyykf00ehk1gwct7x591v	Pengurangan stok untuk pembuatan invoice	2025-11-15 01:56:48.648	2025-11-15 01:56:48.648	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhzmyykr00etk1gwh73nndub	2025-11-15 01:56:48.651	SALES_OUT	3	58	55	Invoice: cmhzmyykf00ehk1gwct7x591v	Pengurangan stok untuk pembuatan invoice	2025-11-15 01:56:48.651	2025-11-15 01:56:48.651	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhzmz66y00ezk1gw0rmo03uu	2025-11-15 01:56:58.522	SALES_OUT	1	55	54	Invoice: cmhzmz66u00evk1gw5wrotryk	Pengurangan stok untuk pembuatan invoice	2025-11-15 01:56:58.522	2025-11-15 01:56:58.522	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmhzmzje000f5k1gwqh77u5dc	2025-11-15 01:57:15.625	SALES_OUT	1	363	362	Invoice: cmhzmzjdx00f1k1gw3kuec1cv	Pengurangan stok untuk pembuatan invoice	2025-11-15 01:57:15.625	2025-11-15 01:57:15.625	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi05ddar00h8k1gw6u38gzzx	2025-11-15 10:31:54.002	PRODUCTION_IN	45	2	47	Productions Log #cmi05dd9m00h4k1gw22iic7z0	\N	2025-11-15 10:31:54.002	2025-11-15 10:31:54.002	cmgn5qru0000lk1ymo5dieyhf	warehouse123	\N	\N	\N	cmi05dda900h6k1gws7q5le6t	\N
cmi2ft68200hlk1gwfzucuvd6	2025-11-17 00:59:39.842	SALES_OUT	10	47	37	Invoice: cmi2ft67f00hfk1gw8uw0xdfk	Pengurangan stok untuk pembuatan invoice	2025-11-17 00:59:39.842	2025-11-17 00:59:39.842	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi2ft68l00hnk1gwvm0e6hii	2025-11-17 00:59:39.862	SALES_OUT	40	49	9	Invoice: cmi2ft67f00hfk1gw8uw0xdfk	Pengurangan stok untuk pembuatan invoice	2025-11-17 00:59:39.862	2025-11-17 00:59:39.862	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi2fue1900htk1gwjdrr87vt	2025-11-17 01:00:36.621	SALES_OUT	1	362	361	Invoice: cmi2fue1300hpk1gw4xasz560	Pengurangan stok untuk pembuatan invoice	2025-11-17 01:00:36.621	2025-11-17 01:00:36.621	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi2fwbhe00hvk1gw7si6sq4y	2025-11-17 01:02:06.626	RETURN_IN	10	37	47	Pembatalan Invoice: cmi2ft67f00hfk1gw8uw0xdfk	Pemulihan stok karena pembatalan invoice	2025-11-17 01:02:06.626	2025-11-17 01:02:06.626	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi2fwbhh00hxk1gwfctyxt4r	2025-11-17 01:02:06.63	RETURN_IN	40	9	49	Pembatalan Invoice: cmi2ft67f00hfk1gw8uw0xdfk	Pemulihan stok karena pembatalan invoice	2025-11-17 01:02:06.63	2025-11-17 01:02:06.63	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi2fyprl00i5k1gwgqylarq9	2025-11-17 01:03:58.45	SALES_OUT	10	47	37	Invoice: cmi2fyprd00hzk1gw2xuty0hw	Pengurangan stok untuk pembuatan invoice	2025-11-17 01:03:58.45	2025-11-17 01:03:58.45	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi2fyprq00i7k1gwsbejda6k	2025-11-17 01:03:58.455	SALES_OUT	10	49	39	Invoice: cmi2fyprd00hzk1gw2xuty0hw	Pengurangan stok untuk pembuatan invoice	2025-11-17 01:03:58.455	2025-11-17 01:03:58.455	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi2fzc0000idk1gwxg8fyiza	2025-11-17 01:04:27.265	SALES_OUT	10	37	27	Invoice: cmi2fzbzu00i9k1gwi02k6qn5	Pengurangan stok untuk pembuatan invoice	2025-11-17 01:04:27.265	2025-11-17 01:04:27.265	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi2g773q00j1k1gwombk251u	2025-11-17 01:10:34.167	SALES_OUT	2	54	52	Invoice: cmi2g773l00ixk1gw77fl31jh	Pengurangan stok untuk pembuatan invoice	2025-11-17 01:10:34.167	2025-11-17 01:10:34.167	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi2g8jvm00j7k1gwvvngjiuc	2025-11-17 01:11:37.378	SALES_OUT	25	27	2	Invoice: cmi2g8jvh00j3k1gw3mem5fjv	Pengurangan stok untuk pembuatan invoice	2025-11-17 01:11:37.378	2025-11-17 01:11:37.378	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi2g9fva00jdk1gw7ersaufl	2025-11-17 01:12:18.839	PRODUCTION_IN	67	2	69	Productions Log #cmi2g9fv300j9k1gwnurmfimz	\N	2025-11-17 01:12:18.839	2025-11-17 01:12:18.839	cmgn5qru0000lk1ymo5dieyhf	warehouse123	\N	\N	\N	cmi2g9fv700jbk1gwk4gh4hfd	\N
cmi2gbmr200jjk1gwkdrrar4z	2025-11-17 01:14:01.071	SALES_OUT	11	361	350	Invoice: cmi2gbmqv00jfk1gw79apjnig	Pengurangan stok untuk pembuatan invoice	2025-11-17 01:14:01.071	2025-11-17 01:14:01.071	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi2gc1iv00jpk1gwp82bu62a	2025-11-17 01:14:20.216	SALES_OUT	11	69	58	Invoice: cmi2gc1iq00jlk1gwn2kbgkxw	Pengurangan stok untuk pembuatan invoice	2025-11-17 01:14:20.216	2025-11-17 01:14:20.216	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi2gdlh100jvk1gwxraaedkb	2025-11-17 01:15:32.725	SALES_OUT	1	39	38	Invoice: cmi2gdlgx00jrk1gwku1eqxdu	Pengurangan stok untuk pembuatan invoice	2025-11-17 01:15:32.725	2025-11-17 01:15:32.725	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi2gedmg00k1k1gw8te230fp	2025-11-17 01:16:09.209	SALES_OUT	1	350	349	Invoice: cmi2gedmb00jxk1gwm1fhyota	Pengurangan stok untuk pembuatan invoice	2025-11-17 01:16:09.209	2025-11-17 01:16:09.209	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi2ig2n600knk1gwkrzqv1ox	2025-11-17 02:13:27.523	PRODUCTION_IN	15	38	53	Productions Log #cmi2ig2n000kjk1gw9dch38dp	\N	2025-11-17 02:13:27.523	2025-11-17 02:13:27.523	cmgn5psn6000jk1ym0nm9ul1z	warehouse123	\N	\N	\N	cmi2ig2n300klk1gwp273kvg0	\N
cmi2ihg4j00kzk1gw515c530t	2025-11-17 02:14:31.651	SALES_OUT	50	53	3	Invoice: cmi2ihg4a00ktk1gwhrdco0np	Pengurangan stok untuk pembuatan invoice	2025-11-17 02:14:31.651	2025-11-17 02:14:31.651	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi2ihg4o00l1k1gwjcm8wgh2	2025-11-17 02:14:31.656	SALES_OUT	10	58	48	Invoice: cmi2ihg4a00ktk1gwhrdco0np	Pengurangan stok untuk pembuatan invoice	2025-11-17 02:14:31.656	2025-11-17 02:14:31.656	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi2iicfq00l9k1gwykrrr87q	2025-11-17 02:15:13.527	SALES_OUT	2	48	46	Invoice: cmi2iicfk00l3k1gwfrwpoqv4	Pengurangan stok untuk pembuatan invoice	2025-11-17 02:15:13.527	2025-11-17 02:15:13.527	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi2iicfw00lbk1gwjlg20mqo	2025-11-17 02:15:13.533	SALES_OUT	3	3	0	Invoice: cmi2iicfk00l3k1gwfrwpoqv4	Pengurangan stok untuk pembuatan invoice	2025-11-17 02:15:13.533	2025-11-17 02:15:13.533	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi2iizw500ljk1gwaqnnk3o9	2025-11-17 02:15:43.925	SALES_OUT	5	349	344	Invoice: cmi2iizw100ldk1gw6qf5j469	Pengurangan stok untuk pembuatan invoice	2025-11-17 02:15:43.925	2025-11-17 02:15:43.925	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi2iizw800llk1gwt3rjmrv9	2025-11-17 02:15:43.928	SALES_OUT	2	46	44	Invoice: cmi2iizw100ldk1gw6qf5j469	Pengurangan stok untuk pembuatan invoice	2025-11-17 02:15:43.928	2025-11-17 02:15:43.928	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi2kkfbd00lwk1gwekfim0ag	2025-11-17 03:12:49.8	PRODUCTION_IN	1	0	1	Productions Log #cmi2kkfas00lsk1gwvvddep20	\N	2025-11-17 03:12:49.8	2025-11-17 03:12:49.8	cmgn5psn6000jk1ym0nm9ul1z	warehouse123	\N	\N	\N	cmi2kkfb000luk1gwjoge3f99	\N
cmi6rm7q300mgk1jvh34aj5ym	2025-11-20 01:41:15.291	SALES_OUT	1	89	88	Invoice: cmi6rm7ps00m6k1jv0u3u4qo4	Pengurangan stok untuk pembuatan invoice	2025-11-20 01:41:15.291	2025-11-20 01:41:15.291	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi6rm7q700mik1jvyxbyktd6	2025-11-20 01:41:15.296	SALES_OUT	1	14	13	Invoice: cmi6rm7ps00m6k1jv0u3u4qo4	Pengurangan stok untuk pembuatan invoice	2025-11-20 01:41:15.296	2025-11-20 01:41:15.296	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi6rm7qa00mkk1jvzkumrupv	2025-11-20 01:41:15.299	SALES_OUT	1	271	270	Invoice: cmi6rm7ps00m6k1jv0u3u4qo4	Pengurangan stok untuk pembuatan invoice	2025-11-20 01:41:15.299	2025-11-20 01:41:15.299	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi2u5xfu00phk1gw1o8aqfl7	2025-11-17 07:41:29.61	PRODUCTION_IN	39	1	40	Productions Log #cmi2u5xfl00pdk1gwxb4ortta	\N	2025-11-17 07:41:29.61	2025-11-17 07:41:29.61	cmgn5psn6000jk1ym0nm9ul1z	warehouse123	\N	\N	\N	cmi2u5xfp00pfk1gwbakjy3k6	\N
cmi2u6ypi00ptk1gwzrm35occ	2025-11-17 07:42:17.91	SALES_OUT	40	40	0	Invoice: cmi2u6ypa00pnk1gwjlzsyr4r	Pengurangan stok untuk pembuatan invoice	2025-11-17 07:42:17.91	2025-11-17 07:42:17.91	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi2u6ypm00pvk1gws0vvmvia	2025-11-17 07:42:17.915	SALES_OUT	10	44	34	Invoice: cmi2u6ypa00pnk1gwjlzsyr4r	Pengurangan stok untuk pembuatan invoice	2025-11-17 07:42:17.915	2025-11-17 07:42:17.915	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi2uubj000q3k1gwnlmkxjjt	2025-11-17 08:00:27.612	PRODUCTION_IN	1	0	1	Productions Log #cmi2uubis00pzk1gwi4sn3050	\N	2025-11-17 08:00:27.612	2025-11-17 08:00:27.612	cmgn5psn6000jk1ym0nm9ul1z	warehouse123	\N	\N	\N	cmi2uubiv00q1k1gw7utlxfgq	\N
cmi3w7zf700rek1gwz70j725h	2025-11-18 01:26:50.899	PRODUCTION_IN	57	1	58	Productions Log #cmi3w7zev00rak1gw1aq8dpt9	\N	2025-11-18 01:26:50.899	2025-11-18 01:26:50.899	cmgn5psn6000jk1ym0nm9ul1z	warehouse123	\N	\N	\N	cmi3w7zf000rck1gwd82aviwg	\N
cmi3w9ia100rkk1gwdebgw6t6	2025-11-18 01:28:01.993	PRODUCTION_IN	10	344	354	Productions Log #cmi3w9i9x00rgk1gwt8bycjee	\N	2025-11-18 01:28:01.993	2025-11-18 01:28:01.993	cmgn5lj74000fk1ymc1j8l0b1	warehouse123	\N	\N	\N	cmi3w9i9z00rik1gwsx3xm8pk	\N
cmi3waa5z00rqk1gwwxi3v00y	2025-11-18 01:28:38.136	PRODUCTION_IN	3	52	55	Productions Log #cmi3waa5t00rmk1gwups8gb6z	\N	2025-11-18 01:28:38.136	2025-11-18 01:28:38.136	cmgn5k1ih000dk1ymqh1dgf3w	warehouse123	\N	\N	\N	cmi3waa5w00rok1gw56r1nxs8	\N
cmi3wjyb800t5k1gwad52g8px	2025-11-18 01:36:09.333	SALES_OUT	3	34	31	Invoice: cmi3wjyaz00szk1gw4tkz91q2	Pengurangan stok untuk pembuatan invoice	2025-11-18 01:36:09.333	2025-11-18 01:36:09.333	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi3wjybd00t7k1gw9mvwq0h3	2025-11-18 01:36:09.338	SALES_OUT	2	68	66	Invoice: cmi3wjyaz00szk1gw4tkz91q2	Pengurangan stok untuk pembuatan invoice	2025-11-18 01:36:09.338	2025-11-18 01:36:09.338	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi3wk6t600tfk1gw2ay5aijm	2025-11-18 01:36:20.346	SALES_OUT	1	31	30	Invoice: cmi3wk6t100t9k1gwhq4h1cj1	Pengurangan stok untuk pembuatan invoice	2025-11-18 01:36:20.346	2025-11-18 01:36:20.346	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi3wk6t800thk1gwnmrtuon5	2025-11-18 01:36:20.349	SALES_OUT	4	66	62	Invoice: cmi3wk6t100t9k1gwhq4h1cj1	Pengurangan stok untuk pembuatan invoice	2025-11-18 01:36:20.349	2025-11-18 01:36:20.349	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi3wkc8300tnk1gwxjb2j7o8	2025-11-18 01:36:27.364	SALES_OUT	1	62	61	Invoice: cmi3wkc8000tjk1gwn0uslp5r	Pengurangan stok untuk pembuatan invoice	2025-11-18 01:36:27.364	2025-11-18 01:36:27.364	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi3wki7m00ttk1gwb5c77px9	2025-11-18 01:36:35.122	SALES_OUT	2	354	352	Invoice: cmi3wki7g00tpk1gwli7nvxig	Pengurangan stok untuk pembuatan invoice	2025-11-18 01:36:35.122	2025-11-18 01:36:35.122	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi3wknpq00tzk1gw26i27ekd	2025-11-18 01:36:42.255	SALES_OUT	2	30	28	Invoice: cmi3wknpl00tvk1gwy7s3v4nu	Pengurangan stok untuk pembuatan invoice	2025-11-18 01:36:42.255	2025-11-18 01:36:42.255	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi3wksr500u7k1gwf54suxoi	2025-11-18 01:36:48.786	SALES_OUT	1	28	27	Invoice: cmi3wksr100u1k1gwcsebjdow	Pengurangan stok untuk pembuatan invoice	2025-11-18 01:36:48.786	2025-11-18 01:36:48.786	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi3wksr800u9k1gwp60ahtv8	2025-11-18 01:36:48.788	SALES_OUT	1	61	60	Invoice: cmi3wksr100u1k1gwcsebjdow	Pengurangan stok untuk pembuatan invoice	2025-11-18 01:36:48.788	2025-11-18 01:36:48.788	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi3wkwio00ufk1gwezhyfp60	2025-11-18 01:36:53.664	SALES_OUT	30	352	322	Invoice: cmi3wkwil00ubk1gwdfriv8pz	Pengurangan stok untuk pembuatan invoice	2025-11-18 01:36:53.664	2025-11-18 01:36:53.664	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi3wl02v00upk1gwnz3614s8	2025-11-18 01:36:58.279	SALES_OUT	3	60	57	Invoice: cmi3wl02o00uhk1gwmkoj3f4k	Pengurangan stok untuk pembuatan invoice	2025-11-18 01:36:58.279	2025-11-18 01:36:58.279	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi3wl02y00urk1gw669dvdyg	2025-11-18 01:36:58.283	SALES_OUT	3	322	319	Invoice: cmi3wl02o00uhk1gwmkoj3f4k	Pengurangan stok untuk pembuatan invoice	2025-11-18 01:36:58.283	2025-11-18 01:36:58.283	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi3wl03200utk1gwdifie5lf	2025-11-18 01:36:58.287	SALES_OUT	1	55	54	Invoice: cmi3wl02o00uhk1gwmkoj3f4k	Pengurangan stok untuk pembuatan invoice	2025-11-18 01:36:58.287	2025-11-18 01:36:58.287	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi3wl5r900v3k1gwkix2rc15	2025-11-18 01:37:05.637	SALES_OUT	2	27	25	Invoice: cmi3wl5r400uvk1gwsu4q2i4a	Pengurangan stok untuk pembuatan invoice	2025-11-18 01:37:05.637	2025-11-18 01:37:05.637	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi3wl5rd00v5k1gwxa06awuv	2025-11-18 01:37:05.642	SALES_OUT	5	319	314	Invoice: cmi3wl5r400uvk1gwsu4q2i4a	Pengurangan stok untuk pembuatan invoice	2025-11-18 01:37:05.642	2025-11-18 01:37:05.642	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi3wl5rg00v7k1gwygwnrrgx	2025-11-18 01:37:05.645	SALES_OUT	5	54	49	Invoice: cmi3wl5r400uvk1gwsu4q2i4a	Pengurangan stok untuk pembuatan invoice	2025-11-18 01:37:05.645	2025-11-18 01:37:05.645	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi3wl95z00vdk1gw4e8uqwlm	2025-11-18 01:37:10.056	SALES_OUT	4	25	21	Invoice: cmi3wl95t00v9k1gwbez7lz8r	Pengurangan stok untuk pembuatan invoice	2025-11-18 01:37:10.056	2025-11-18 01:37:10.056	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi3wle0900vpk1gwcspca817	2025-11-18 01:37:16.33	SALES_OUT	1	21	20	Invoice: cmi3wle0400vfk1gwyudx90ib	Pengurangan stok untuk pembuatan invoice	2025-11-18 01:37:16.33	2025-11-18 01:37:16.33	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi3wle0c00vrk1gw0ix0sckf	2025-11-18 01:37:16.332	SALES_OUT	1	57	56	Invoice: cmi3wle0400vfk1gwyudx90ib	Pengurangan stok untuk pembuatan invoice	2025-11-18 01:37:16.332	2025-11-18 01:37:16.332	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi3wle0e00vtk1gw9kwruqug	2025-11-18 01:37:16.334	SALES_OUT	1	314	313	Invoice: cmi3wle0400vfk1gwyudx90ib	Pengurangan stok untuk pembuatan invoice	2025-11-18 01:37:16.334	2025-11-18 01:37:16.334	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi3wle0g00vvk1gwphmpul6n	2025-11-18 01:37:16.337	SALES_OUT	1	49	48	Invoice: cmi3wle0400vfk1gwyudx90ib	Pengurangan stok untuk pembuatan invoice	2025-11-18 01:37:16.337	2025-11-18 01:37:16.337	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi3wlhem00w7k1gw11aanmm4	2025-11-18 01:37:20.734	SALES_OUT	1	20	19	Invoice: cmi3wlheg00vxk1gwc006rc39	Pengurangan stok untuk pembuatan invoice	2025-11-18 01:37:20.734	2025-11-18 01:37:20.734	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi3wlheq00w9k1gwt4tm9q0f	2025-11-18 01:37:20.738	SALES_OUT	1	56	55	Invoice: cmi3wlheg00vxk1gwc006rc39	Pengurangan stok untuk pembuatan invoice	2025-11-18 01:37:20.738	2025-11-18 01:37:20.738	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi3wlhes00wbk1gwmiu63dnm	2025-11-18 01:37:20.74	SALES_OUT	1	313	312	Invoice: cmi3wlheg00vxk1gwc006rc39	Pengurangan stok untuk pembuatan invoice	2025-11-18 01:37:20.74	2025-11-18 01:37:20.74	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi3wlheu00wdk1gw6k7jkv4z	2025-11-18 01:37:20.743	SALES_OUT	1	48	47	Invoice: cmi3wlheg00vxk1gwc006rc39	Pengurangan stok untuk pembuatan invoice	2025-11-18 01:37:20.743	2025-11-18 01:37:20.743	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi3wllwq00wjk1gwo7yyp62f	2025-11-18 01:37:26.57	SALES_OUT	10	19	9	Invoice: cmi3wllwn00wfk1gwqv6rbvz7	Pengurangan stok untuk pembuatan invoice	2025-11-18 01:37:26.57	2025-11-18 01:37:26.57	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi6rm7qd00mmk1jvq09bg1z9	2025-11-20 01:41:15.302	SALES_OUT	1	47	46	Invoice: cmi6rm7ps00m6k1jv0u3u4qo4	Pengurangan stok untuk pembuatan invoice	2025-11-20 01:41:15.302	2025-11-20 01:41:15.302	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi9l4y4j0016k1pyimd5axly	2025-11-22 01:03:10.531	PRODUCTION_IN	33	27	60	Productions Log #cmi9l4y4b0012k1py1cv6fhxv	\N	2025-11-22 01:03:10.531	2025-11-22 01:03:10.531	cmgn5psn6000jk1ym0nm9ul1z	warehouse123	\N	\N	\N	cmi9l4y4e0014k1pyuoqhtbvb	\N
cmi6rnb5600n0k1jv48kped69	2025-11-20 01:42:06.378	SALES_OUT	1	88	87	Invoice: cmi6rnb5000muk1jvg2aq9uc0	Pengurangan stok untuk pembuatan invoice	2025-11-20 01:42:06.378	2025-11-20 01:42:06.378	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi6rnb5b00n2k1jv3vzp46ws	2025-11-20 01:42:06.383	SALES_OUT	4	43	39	Invoice: cmi6rnb5000muk1jvg2aq9uc0	Pengurangan stok untuk pembuatan invoice	2025-11-20 01:42:06.383	2025-11-20 01:42:06.383	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi6ro7p600n8k1jvg355qcdf	2025-11-20 01:42:48.57	SALES_OUT	1	87	86	Invoice: cmi6ro7p300n4k1jvesuqurbf	Pengurangan stok untuk pembuatan invoice	2025-11-20 01:42:48.57	2025-11-20 01:42:48.57	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi6rp87200nek1jvrtthepfz	2025-11-20 01:43:35.871	SALES_OUT	1	39	38	Invoice: cmi6rp86z00nak1jvlk2gk0tw	Pengurangan stok untuk pembuatan invoice	2025-11-20 01:43:35.871	2025-11-20 01:43:35.871	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi6rpk4b00nkk1jvhf450604	2025-11-20 01:43:51.324	SALES_OUT	1	86	85	Invoice: cmi6rpk4800ngk1jvv5jfag4w	Pengurangan stok untuk pembuatan invoice	2025-11-20 01:43:51.324	2025-11-20 01:43:51.324	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi6rqtrl00nqk1jvh1u49rg1	2025-11-20 01:44:50.482	SALES_OUT	1	38	37	Invoice: cmi6rqtrg00nmk1jv6s3v8yqm	Pengurangan stok untuk pembuatan invoice	2025-11-20 01:44:50.482	2025-11-20 01:44:50.482	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi6rrar100nwk1jvpmd9zybi	2025-11-20 01:45:12.494	SALES_OUT	1	37	36	Invoice: cmi6rraqy00nsk1jvrgydte7b	Pengurangan stok untuk pembuatan invoice	2025-11-20 01:45:12.494	2025-11-20 01:45:12.494	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi86649y00thk1jvi6sx4a7y	2025-11-21 01:16:24.742	SALES_OUT	1	15	14	Invoice: cmi86649l00tbk1jv29wa7kcb	Pengurangan stok untuk pembuatan invoice	2025-11-21 01:16:24.742	2025-11-21 01:16:24.742	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi8664ag00tjk1jv1emn3nst	2025-11-21 01:16:24.761	SALES_OUT	1	241	240	Invoice: cmi86649l00tbk1jv29wa7kcb	Pengurangan stok untuk pembuatan invoice	2025-11-21 01:16:24.761	2025-11-21 01:16:24.761	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi866ln500tpk1jv6jbms8j8	2025-11-21 01:16:47.25	SALES_OUT	2	240	238	Invoice: cmi866ln000tlk1jve3uh3uic	Pengurangan stok untuk pembuatan invoice	2025-11-21 01:16:47.25	2025-11-21 01:16:47.25	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi868rku00tzk1jvl0nibf8i	2025-11-21 01:18:28.254	SALES_OUT	1	6	5	Invoice: cmi868rkp00trk1jvpnr3fwkt	Pengurangan stok untuk pembuatan invoice	2025-11-21 01:18:28.254	2025-11-21 01:18:28.254	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi868rkx00u1k1jv1wbkpnjm	2025-11-21 01:18:28.257	SALES_OUT	2	238	236	Invoice: cmi868rkp00trk1jvpnr3fwkt	Pengurangan stok untuk pembuatan invoice	2025-11-21 01:18:28.257	2025-11-21 01:18:28.257	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi868rl000u3k1jvd8qp1z12	2025-11-21 01:18:28.26	SALES_OUT	2	14	12	Invoice: cmi868rkp00trk1jvpnr3fwkt	Pengurangan stok untuk pembuatan invoice	2025-11-21 01:18:28.26	2025-11-21 01:18:28.26	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi86945800u9k1jvdasp45zh	2025-11-21 01:18:44.54	SALES_OUT	1	236	235	Invoice: cmi86945500u5k1jv48vtx6bt	Pengurangan stok untuk pembuatan invoice	2025-11-21 01:18:44.54	2025-11-21 01:18:44.54	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi9l6gww001fk1pyz0drcpxi	2025-11-22 01:04:21.536	SALES_OUT	60	60	0	Invoice: cmi9l6gwo001bk1py7uajebq2	Pengurangan stok untuk pembuatan invoice	2025-11-22 01:04:21.536	2025-11-22 01:04:21.536	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi87mjv000wpk1jvzpukfb2j	2025-11-21 01:57:11.052	RETURN_IN	2	29	31	Pembatalan Invoice: cmi5cjcmq009tk1jvafuieyhy	Pemulihan stok karena pembatalan invoice	2025-11-21 01:57:11.052	2025-11-21 01:57:11.052	cmgn5psn6000jk1ym0nm9ul1z	owner123	\N	\N	\N	\N	\N
cmi87n08d00wrk1jv56mcdshh	2025-11-21 01:57:32.269	RETURN_IN	5	8	13	Pembatalan Invoice: cmi6rvldy00ogk1jvomf90efp	Pemulihan stok karena pembatalan invoice	2025-11-21 01:57:32.269	2025-11-21 01:57:32.269	cmgn5qru0000lk1ymo5dieyhf	owner123	\N	\N	\N	\N	\N
cmi5chl0m008dk1jvv271b582	2025-11-19 01:49:58.822	SALES_OUT	1	7	6	Invoice: cmi5chl0f0089k1jviagoikdt	Pengurangan stok untuk pembuatan invoice	2025-11-19 01:49:58.822	2025-11-19 01:49:58.822	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi5chsrp008lk1jv88pjsqk0	2025-11-19 01:50:08.869	SALES_OUT	3	6	3	Invoice: cmi5chsri008fk1jv9t6i6dq3	Pengurangan stok untuk pembuatan invoice	2025-11-19 01:50:08.869	2025-11-19 01:50:08.869	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi5chsrs008nk1jv94xbtf2n	2025-11-19 01:50:08.872	SALES_OUT	3	87	84	Invoice: cmi5chsri008fk1jv9t6i6dq3	Pengurangan stok untuk pembuatan invoice	2025-11-19 01:50:08.872	2025-11-19 01:50:08.872	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi5chxtv008tk1jvlmn9kswf	2025-11-19 01:50:15.428	SALES_OUT	2	52	50	Invoice: cmi5chxts008pk1jvvjt1r5l9	Pengurangan stok untuk pembuatan invoice	2025-11-19 01:50:15.428	2025-11-19 01:50:15.428	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi5ci3cp0091k1jv8jrnluc0	2025-11-19 01:50:22.585	SALES_OUT	1	3	2	Invoice: cmi5ci3ck008vk1jvwfq9wy06	Pengurangan stok untuk pembuatan invoice	2025-11-19 01:50:22.585	2025-11-19 01:50:22.585	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi5ci3cr0093k1jvawjtutrd	2025-11-19 01:50:22.588	SALES_OUT	1	84	83	Invoice: cmi5ci3ck008vk1jvwfq9wy06	Pengurangan stok untuk pembuatan invoice	2025-11-19 01:50:22.588	2025-11-19 01:50:22.588	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi5ci8tl0099k1jvvc0kzfeb	2025-11-19 01:50:29.673	SALES_OUT	1	50	49	Invoice: cmi5ci8th0095k1jv9i0dh39x	Pengurangan stok untuk pembuatan invoice	2025-11-19 01:50:29.673	2025-11-19 01:50:29.673	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi5citaf009fk1jvgyceb7y3	2025-11-19 01:50:56.199	SALES_OUT	1	83	82	Invoice: cmi5citac009bk1jvudykwjxo	Pengurangan stok untuk pembuatan invoice	2025-11-19 01:50:56.199	2025-11-19 01:50:56.199	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi5cizcq009lk1jv7rrrss0d	2025-11-19 01:51:04.058	SALES_OUT	1	49	48	Invoice: cmi5cizcn009hk1jvl2p4rt9n	Pengurangan stok untuk pembuatan invoice	2025-11-19 01:51:04.058	2025-11-19 01:51:04.058	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi5cj5qe009rk1jvrw5kzxkh	2025-11-19 01:51:12.327	SALES_OUT	1	48	47	Invoice: cmi5cj5qa009nk1jvj1k5z92v	Pengurangan stok untuk pembuatan invoice	2025-11-19 01:51:12.327	2025-11-19 01:51:12.327	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi5cjcmt009xk1jvih2cq7ys	2025-11-19 01:51:21.27	SALES_OUT	2	47	45	Invoice: cmi5cjcmq009tk1jvafuieyhy	Pengurangan stok untuk pembuatan invoice	2025-11-19 01:51:21.27	2025-11-19 01:51:21.27	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi5cjztb00a3k1jvv5tv2i3m	2025-11-19 01:51:51.311	SALES_OUT	11	299	288	Invoice: cmi5cjzt7009zk1jvuru6onwr	Pengurangan stok untuk pembuatan invoice	2025-11-19 01:51:51.311	2025-11-19 01:51:51.311	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi6rs6h600o2k1jv1qsbnb5c	2025-11-20 01:45:53.61	SALES_OUT	1	85	84	Invoice: cmi6rs6h000nyk1jvsln4h8rt	Pengurangan stok untuk pembuatan invoice	2025-11-20 01:45:53.61	2025-11-20 01:45:53.61	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi6rsxke00o8k1jv1qkam7gt	2025-11-20 01:46:28.719	SALES_OUT	2	36	34	Invoice: cmi6rsxka00o4k1jvotasd9gn	Pengurangan stok untuk pembuatan invoice	2025-11-20 01:46:28.719	2025-11-20 01:46:28.719	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi86hjf100ulk1jvtm4h7pct	2025-11-21 01:25:17.582	SALES_OUT	1	235	234	Invoice: cmi86hjev00uhk1jveq9iv66v	Pengurangan stok untuk pembuatan invoice	2025-11-21 01:25:17.582	2025-11-21 01:25:17.582	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi9l6uyh001hk1py0sf8ciw4	2025-11-22 01:04:39.738	RETURN_IN	60	0	60	Pembatalan Invoice: cmi9l6gwo001bk1py7uajebq2	Pemulihan stok karena pembatalan invoice	2025-11-22 01:04:39.738	2025-11-22 01:04:39.738	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi87n08f00wtk1jvmpv1wk4b	2025-11-21 01:57:32.272	RETURN_IN	15	31	46	Pembatalan Invoice: cmi6rvldy00ogk1jvomf90efp	Pemulihan stok karena pembatalan invoice	2025-11-21 01:57:32.272	2025-11-21 01:57:32.272	cmgn5psn6000jk1ym0nm9ul1z	owner123	\N	\N	\N	\N	\N
cmi5cltwp00atk1jvaaeavev5	2025-11-19 01:53:16.969	SALES_OUT	15	82	67	Invoice: cmi5cltwl00apk1jvrdp9zunt	Pengurangan stok untuk pembuatan invoice	2025-11-19 01:53:16.969	2025-11-19 01:53:16.969	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi5cm0y800b1k1jvhf26keru	2025-11-19 01:53:26.096	SALES_OUT	20	67	47	Invoice: cmi5cm0y300avk1jv5d6gvnmc	Pengurangan stok untuk pembuatan invoice	2025-11-19 01:53:26.096	2025-11-19 01:53:26.096	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi5cm0ya00b3k1jvygavo2i0	2025-11-19 01:53:26.098	SALES_OUT	2	45	43	Invoice: cmi5cm0y300avk1jv5d6gvnmc	Pengurangan stok untuk pembuatan invoice	2025-11-19 01:53:26.098	2025-11-19 01:53:26.098	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi5cmvxq00b9k1jv669n4iq3	2025-11-19 01:54:06.255	SALES_OUT	2	288	286	Invoice: cmi5cmvxn00b5k1jvbr1za6o0	Pengurangan stok untuk pembuatan invoice	2025-11-19 01:54:06.255	2025-11-19 01:54:06.255	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi9l7742001vk1pyi5s7grge	2025-11-22 01:04:55.49	SALES_OUT	3	4	1	Invoice: cmi9l773u001jk1pyni2tzrtf	Pengurangan stok untuk pembuatan invoice	2025-11-22 01:04:55.49	2025-11-22 01:04:55.49	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi9l7745001xk1pyguc9ax6e	2025-11-22 01:04:55.493	SALES_OUT	5	60	55	Invoice: cmi9l773u001jk1pyni2tzrtf	Pengurangan stok untuk pembuatan invoice	2025-11-22 01:04:55.493	2025-11-22 01:04:55.493	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi9l7748001zk1pypb9ral1t	2025-11-22 01:04:55.496	SALES_OUT	30	261	231	Invoice: cmi9l773u001jk1pyni2tzrtf	Pengurangan stok untuk pembuatan invoice	2025-11-22 01:04:55.496	2025-11-22 01:04:55.496	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi9l774b0021k1py125n3v6w	2025-11-22 01:04:55.499	SALES_OUT	10	37	27	Invoice: cmi9l773u001jk1pyni2tzrtf	Pengurangan stok untuk pembuatan invoice	2025-11-22 01:04:55.499	2025-11-22 01:04:55.499	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi9l774d0023k1pyqsn2ewer	2025-11-22 01:04:55.502	SALES_OUT	5	23	18	Invoice: cmi9l773u001jk1pyni2tzrtf	Pengurangan stok untuk pembuatan invoice	2025-11-22 01:04:55.502	2025-11-22 01:04:55.502	cmgn5ikqi000bk1ymn8dmgore	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiaziqiw004sk1py2k9nnsns	2025-11-23 00:33:34.664	SALES_OUT	4	229	225	Invoice: cmiaziqis004ok1pyzu894yyj	Pengurangan stok untuk pembuatan invoice	2025-11-23 00:33:34.664	2025-11-23 00:33:34.664	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiazj0560050k1pyw1xoaqd0	2025-11-23 00:33:47.13	SALES_OUT	5	55	50	Invoice: cmiazj04z004uk1pynbuhm7ck	Pengurangan stok untuk pembuatan invoice	2025-11-23 00:33:47.13	2025-11-23 00:33:47.13	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiazj0590052k1pyd5pnxqv8	2025-11-23 00:33:47.133	SALES_OUT	5	22	17	Invoice: cmiazj04z004uk1pynbuhm7ck	Pengurangan stok untuk pembuatan invoice	2025-11-23 00:33:47.133	2025-11-23 00:33:47.133	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmib090l2005yk1pyvgawki7e	2025-11-23 00:54:00.758	SALES_OUT	1	39	38	Invoice: cmib090ks005uk1pylhm5po2n	Pengurangan stok untuk pembuatan invoice	2025-11-23 00:54:00.758	2025-11-23 00:54:00.758	cmgn5psn6000jk1ym0nm9ul1z	owner123	\N	\N	\N	\N	\N
cmidwt0i2009rk1pytcx4urxb	2025-11-25 01:40:53.834	SALES_OUT	1	175	174	Invoice: cmidwt0hs009jk1pyky9k6yd4	Pengurangan stok untuk pembuatan invoice	2025-11-25 01:40:53.834	2025-11-25 01:40:53.834	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi8ah0pn012bk1jv256zsfw1	2025-11-21 03:16:51.803	PRODUCTION_IN	40	-9	31	Productions Log #cmi869gbc00ubk1jvrm1lfamk	\N	2025-11-21 03:16:51.803	2025-11-21 03:16:51.803	cmgn5qru0000lk1ymo5dieyhf	cmgm49o7d0005k1ym45qi2n13	\N	\N	\N	cmi8ah0pl0129k1jv7zjfxrwo	\N
cmi5cqrlh00cvk1jvq41tbmwd	2025-11-19 01:57:07.254	SALES_OUT	5	100	95	Invoice: cmi5cqrla00clk1jvc9tv977z	Pengurangan stok untuk pembuatan invoice	2025-11-19 01:57:07.254	2025-11-19 01:57:07.254	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi5cqrlk00cxk1jvzg4a71an	2025-11-19 01:57:07.256	SALES_OUT	25	33	8	Invoice: cmi5cqrla00clk1jvc9tv977z	Pengurangan stok untuk pembuatan invoice	2025-11-19 01:57:07.256	2025-11-19 01:57:07.256	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi5cqrlm00czk1jv7rzsautq	2025-11-19 01:57:07.259	SALES_OUT	10	286	276	Invoice: cmi5cqrla00clk1jvc9tv977z	Pengurangan stok untuk pembuatan invoice	2025-11-19 01:57:07.259	2025-11-19 01:57:07.259	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi5cqrlp00d1k1jvo0627821	2025-11-19 01:57:07.261	SALES_OUT	5	29	24	Invoice: cmi5cqrla00clk1jvc9tv977z	Pengurangan stok untuk pembuatan invoice	2025-11-19 01:57:07.261	2025-11-19 01:57:07.261	cmgn5ikqi000bk1ymn8dmgore	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmidwt0ie009tk1pyhp7lae2l	2025-11-25 01:40:53.846	SALES_OUT	1	47	46	Invoice: cmidwt0hs009jk1pyky9k6yd4	Pengurangan stok untuk pembuatan invoice	2025-11-25 01:40:53.846	2025-11-25 01:40:53.846	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmidwt0ih009vk1pybdr82hu9	2025-11-25 01:40:53.849	SALES_OUT	1	18	17	Invoice: cmidwt0hs009jk1pyky9k6yd4	Pengurangan stok untuk pembuatan invoice	2025-11-25 01:40:53.849	2025-11-25 01:40:53.849	cmgn5ikqi000bk1ymn8dmgore	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmidwtzik00a1k1pyav7rna1d	2025-11-25 01:41:39.212	SALES_OUT	5	174	169	Invoice: cmidwtzif009xk1pyntze15s2	Pengurangan stok untuk pembuatan invoice	2025-11-25 01:41:39.212	2025-11-25 01:41:39.212	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi5ct4fs00dxk1jvwcldm624	2025-11-19 01:58:57.208	SALES_OUT	5	95	90	Invoice: cmi5ct4fl00dnk1jvynevbf1m	Pengurangan stok untuk pembuatan invoice	2025-11-19 01:58:57.208	2025-11-19 01:58:57.208	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi5ct4fw00dzk1jvau3yxcwr	2025-11-19 01:58:57.212	SALES_OUT	5	276	271	Invoice: cmi5ct4fl00dnk1jvynevbf1m	Pengurangan stok untuk pembuatan invoice	2025-11-19 01:58:57.212	2025-11-19 01:58:57.212	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi5ct4g000e1k1jvdx89m780	2025-11-19 01:58:57.216	SALES_OUT	20	66	46	Invoice: cmi5ct4fl00dnk1jvynevbf1m	Pengurangan stok untuk pembuatan invoice	2025-11-19 01:58:57.216	2025-11-19 01:58:57.216	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi5ct4g400e3k1jvpizyuwsv	2025-11-19 01:58:57.221	SALES_OUT	1	24	23	Invoice: cmi5ct4fl00dnk1jvynevbf1m	Pengurangan stok untuk pembuatan invoice	2025-11-19 01:58:57.221	2025-11-19 01:58:57.221	cmgn5ikqi000bk1ymn8dmgore	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi6rufhw00oek1jvx724524k	2025-11-20 01:47:38.612	SALES_OUT	2	34	32	Invoice: cmi6rufhs00oak1jv5kry8h1r	Pengurangan stok untuk pembuatan invoice	2025-11-20 01:47:38.612	2025-11-20 01:47:38.612	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi6rvle300omk1jvuhz6o090	2025-11-20 01:48:32.907	SALES_OUT	5	84	79	Invoice: cmi6rvldy00ogk1jvomf90efp	Pengurangan stok untuk pembuatan invoice	2025-11-20 01:48:32.907	2025-11-20 01:48:32.907	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi6rvle600ook1jvpwsynh0o	2025-11-20 01:48:32.911	SALES_OUT	15	32	17	Invoice: cmi6rvldy00ogk1jvomf90efp	Pengurangan stok untuk pembuatan invoice	2025-11-20 01:48:32.911	2025-11-20 01:48:32.911	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi6rwabd00ouk1jvazy51meu	2025-11-20 01:49:05.21	SALES_OUT	50	79	29	Invoice: cmi6rwab900oqk1jv0tvjgte0	Pengurangan stok untuk pembuatan invoice	2025-11-20 01:49:05.21	2025-11-20 01:49:05.21	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi9lai8p0029k1pys4bshs55	2025-11-22 01:07:29.882	SALES_OUT	5	27	22	Invoice: cmi9lai8i0025k1pyeruyqe7z	Pengurangan stok untuk pembuatan invoice	2025-11-22 01:07:29.882	2025-11-22 01:07:29.882	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiazk4p8005ak1pykxum1bf2	2025-11-23 00:34:39.692	SALES_OUT	50	50	0	Invoice: cmiazk4p00054k1pyv8aaooyn	Pengurangan stok untuk pembuatan invoice	2025-11-23 00:34:39.692	2025-11-23 00:34:39.692	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiazk4pc005ck1py7ts5vtmq	2025-11-23 00:34:39.696	SALES_OUT	20	225	205	Invoice: cmiazk4p00054k1pyv8aaooyn	Pengurangan stok untuk pembuatan invoice	2025-11-23 00:34:39.696	2025-11-23 00:34:39.696	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiazkgqx005ik1pycil0nwhi	2025-11-23 00:34:55.305	SALES_OUT	30	205	175	Invoice: cmiazkgqs005ek1pyilc95571	Pengurangan stok untuk pembuatan invoice	2025-11-23 00:34:55.305	2025-11-23 00:34:55.305	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmicskpln007qk1pyifhggfwz	2025-11-24 06:54:41.819	PRODUCTION_IN	60	0	60	Productions Log #cmicskpl2007mk1pyxlbkelqw	\N	2025-11-24 06:54:41.819	2025-11-24 06:54:41.819	cmgn5qru0000lk1ymo5dieyhf	warehouse123	\N	\N	\N	cmicskpl8007ok1py27xdbnjt	\N
cmidwug5w00a7k1pynzfjaxxn	2025-11-25 01:42:00.788	SALES_OUT	10	169	159	Invoice: cmidwug5q00a3k1py8tylyy8t	Pengurangan stok untuk pembuatan invoice	2025-11-25 01:42:00.788	2025-11-25 01:42:00.788	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi86qc1s00vdk1jvuzl5csk7	2025-11-21 01:32:07.936	SALES_OUT	12	20	8	Invoice: cmi86qc1k00v7k1jvt6ytz3c4	Pengurangan stok untuk pembuatan invoice	2025-11-21 01:32:07.936	2025-11-21 01:32:07.936	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi86qc1v00vfk1jvohbsvefv	2025-11-21 01:32:07.94	SALES_OUT	2	12	10	Invoice: cmi86qc1k00v7k1jvt6ytz3c4	Pengurangan stok untuk pembuatan invoice	2025-11-21 01:32:07.94	2025-11-21 01:32:07.94	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi86rkpa00vxk1jvd74puhdp	2025-11-21 01:33:05.806	SALES_OUT	1	8	7	Invoice: cmi86rkp500vnk1jvrjhs03bk	Pengurangan stok untuk pembuatan invoice	2025-11-21 01:33:05.806	2025-11-21 01:33:05.806	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi86rkpc00vzk1jvapi642up	2025-11-21 01:33:05.808	SALES_OUT	1	10	9	Invoice: cmi86rkp500vnk1jvrjhs03bk	Pengurangan stok untuk pembuatan invoice	2025-11-21 01:33:05.808	2025-11-21 01:33:05.808	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi86rkpe00w1k1jva90dkhp8	2025-11-21 01:33:05.81	SALES_OUT	1	234	233	Invoice: cmi86rkp500vnk1jvrjhs03bk	Pengurangan stok untuk pembuatan invoice	2025-11-21 01:33:05.81	2025-11-21 01:33:05.81	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi86rkpg00w3k1jvbtcm5pf7	2025-11-21 01:33:05.812	SALES_OUT	1	1	0	Invoice: cmi86rkp500vnk1jvrjhs03bk	Pengurangan stok untuk pembuatan invoice	2025-11-21 01:33:05.812	2025-11-21 01:33:05.812	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmidwv9n900adk1pyyjp0u41z	2025-11-25 01:42:38.997	SALES_OUT	25	46	21	Invoice: cmidwv9n500a9k1pyqc76on6r	Pengurangan stok untuk pembuatan invoice	2025-11-25 01:42:38.997	2025-11-25 01:42:38.997	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmidwz1pq00b7k1pywsd97zv3	2025-11-25 01:45:35.342	SALES_OUT	5	132	127	Invoice: cmidwz1pi00b1k1pymv3zoy9s	Pengurangan stok untuk pembuatan invoice	2025-11-25 01:45:35.342	2025-11-25 01:45:35.342	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmidwz1pt00b9k1pyz1f10xlb	2025-11-25 01:45:35.346	SALES_OUT	10	149	139	Invoice: cmidwz1pi00b1k1pymv3zoy9s	Pengurangan stok untuk pembuatan invoice	2025-11-25 01:45:35.346	2025-11-25 01:45:35.346	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmidwzaq200bhk1py62d0uii3	2025-11-25 01:45:47.019	SALES_OUT	1	127	126	Invoice: cmidwzapy00bbk1pyhhj3tu1v	Pengurangan stok untuk pembuatan invoice	2025-11-25 01:45:47.019	2025-11-25 01:45:47.019	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmidwzaq600bjk1pyewiy1n9y	2025-11-25 01:45:47.022	SALES_OUT	2	139	137	Invoice: cmidwzapy00bbk1pyhhj3tu1v	Pengurangan stok untuk pembuatan invoice	2025-11-25 01:45:47.022	2025-11-25 01:45:47.022	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmidx09g400bpk1pyh0lr0mne	2025-11-25 01:46:32.02	SALES_OUT	3	126	123	Invoice: cmidx09fy00blk1pyfne6jjjb	Pengurangan stok untuk pembuatan invoice	2025-11-25 01:46:32.02	2025-11-25 01:46:32.02	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmifbh2sp00f6k1pybhjhv9cj	2025-11-26 01:19:17.353	SALES_OUT	1	110	109	Invoice: cmifbh2se00f2k1pyltc43ied	Pengurangan stok untuk pembuatan invoice	2025-11-26 01:19:17.353	2025-11-26 01:19:17.353	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmifbhi4900fek1pyilsci0ej	2025-11-26 01:19:37.209	SALES_OUT	2	137	135	Invoice: cmifbhi4300f8k1pyrd3wdb76	Pengurangan stok untuk pembuatan invoice	2025-11-26 01:19:37.209	2025-11-26 01:19:37.209	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmifbhi4c00fgk1py1xzzm580	2025-11-26 01:19:37.212	SALES_OUT	3	59	56	Invoice: cmifbhi4300f8k1pyrd3wdb76	Pengurangan stok untuk pembuatan invoice	2025-11-26 01:19:37.212	2025-11-26 01:19:37.212	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmifbk7rd00fmk1pyrg1okn6b	2025-11-26 01:21:43.754	SALES_OUT	5	109	104	Invoice: cmifbk7ra00fik1py1p5dfrem	Pengurangan stok untuk pembuatan invoice	2025-11-26 01:21:43.754	2025-11-26 01:21:43.754	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmifbl5ms00fwk1py1i85j2kc	2025-11-26 01:22:27.653	SALES_OUT	4	123	119	Invoice: cmifbl5mk00fok1pynn6nuw66	Pengurangan stok untuk pembuatan invoice	2025-11-26 01:22:27.653	2025-11-26 01:22:27.653	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmifbl5mw00fyk1pywzmwls35	2025-11-26 01:22:27.657	SALES_OUT	10	135	125	Invoice: cmifbl5mk00fok1pynn6nuw66	Pengurangan stok untuk pembuatan invoice	2025-11-26 01:22:27.657	2025-11-26 01:22:27.657	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmi8akl70012hk1jvm1e0k1jt	2025-11-21 03:19:38.317	PRODUCTION_IN	30	30	60	Productions Log #cmi8akl6s012dk1jvn51imp6f	\N	2025-11-21 03:19:38.317	2025-11-21 03:19:38.317	cmgn5psn6000jk1ym0nm9ul1z	warehouse123	\N	\N	\N	cmi8akl6w012fk1jv0nf4zqhf	\N
cmifbm0us00gak1py1x1z76o1	2025-11-26 01:23:08.116	SALES_OUT	1	119	118	Invoice: cmifbm0ul00g2k1pyal0oc9yd	Pengurangan stok untuk pembuatan invoice	2025-11-26 01:23:08.116	2025-11-26 01:23:08.116	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmifbm0uw00gck1pyuoibt7mj	2025-11-26 01:23:08.12	SALES_OUT	4	104	100	Invoice: cmifbm0ul00g2k1pyal0oc9yd	Pengurangan stok untuk pembuatan invoice	2025-11-26 01:23:08.12	2025-11-26 01:23:08.12	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmifbm0uy00gek1pyd4b0tpm5	2025-11-26 01:23:08.123	SALES_OUT	2	56	54	Invoice: cmifbm0ul00g2k1pyal0oc9yd	Pengurangan stok untuk pembuatan invoice	2025-11-26 01:23:08.123	2025-11-26 01:23:08.123	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmifbmzqx00gmk1py9n3ts89d	2025-11-26 01:23:53.337	SALES_OUT	10	100	90	Invoice: cmifbmzqo00ggk1py62v91vwb	Pengurangan stok untuk pembuatan invoice	2025-11-26 01:23:53.337	2025-11-26 01:23:53.337	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmifbmzr000gok1pyu1ms3zwe	2025-11-26 01:23:53.341	SALES_OUT	1	118	117	Invoice: cmifbmzqo00ggk1py62v91vwb	Pengurangan stok untuk pembuatan invoice	2025-11-26 01:23:53.341	2025-11-26 01:23:53.341	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmifbn87900guk1pyg2txqzql	2025-11-26 01:24:04.293	SALES_OUT	3	117	114	Invoice: cmifbn87500gqk1pyon6jmoiz	Pengurangan stok untuk pembuatan invoice	2025-11-26 01:24:04.293	2025-11-26 01:24:04.293	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmigr29qt00jmk1pylw2b9sev	2025-11-27 01:23:26.549	SALES_OUT	2	114	112	Invoice: cmigr29qk00jik1pysqbaeg8o	Pengurangan stok untuk pembuatan invoice	2025-11-27 01:23:26.549	2025-11-27 01:23:26.549	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmigr3eyt00jsk1pyn7ouht4b	2025-11-27 01:24:19.973	SALES_OUT	2	125	123	Invoice: cmigr3eyp00jok1pyppplu8jp	Pengurangan stok untuk pembuatan invoice	2025-11-27 01:24:19.973	2025-11-27 01:24:19.973	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmigr400k00jyk1py5tdzyvar	2025-11-27 01:24:47.252	SALES_OUT	3	123	120	Invoice: cmigr400h00juk1py2xn2lge9	Pengurangan stok untuk pembuatan invoice	2025-11-27 01:24:47.252	2025-11-27 01:24:47.252	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmigr4cpq00k4k1pyyc9dqjos	2025-11-27 01:25:03.71	SALES_OUT	1	120	119	Invoice: cmigr4cpm00k0k1py7vxssieu	Pengurangan stok untuk pembuatan invoice	2025-11-27 01:25:03.71	2025-11-27 01:25:03.71	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmigr5pjg00kak1pyzn6p88p5	2025-11-27 01:26:06.989	SALES_OUT	2	54	52	Invoice: cmigr5pjd00k6k1pyuat2t197	Pengurangan stok untuk pembuatan invoice	2025-11-27 01:26:06.989	2025-11-27 01:26:06.989	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmigr7igv00kqk1pyns5qzqm7	2025-11-27 01:27:31.136	SALES_OUT	2	90	88	Invoice: cmigr7igp00kik1pydbzxd4xh	Pengurangan stok untuk pembuatan invoice	2025-11-27 01:27:31.136	2025-11-27 01:27:31.136	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmigr7igz00ksk1pyuoyrz45k	2025-11-27 01:27:31.14	SALES_OUT	1	119	118	Invoice: cmigr7igp00kik1pydbzxd4xh	Pengurangan stok untuk pembuatan invoice	2025-11-27 01:27:31.14	2025-11-27 01:27:31.14	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmigr7ih200kuk1pym2bw69w2	2025-11-27 01:27:31.143	SALES_OUT	1	52	51	Invoice: cmigr7igp00kik1pydbzxd4xh	Pengurangan stok untuk pembuatan invoice	2025-11-27 01:27:31.143	2025-11-27 01:27:31.143	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmigr8ajt00l0k1pykrc9ahqm	2025-11-27 01:28:07.529	SALES_OUT	1	118	117	Invoice: cmigr8ajm00kwk1pysc57fa53	Pengurangan stok untuk pembuatan invoice	2025-11-27 01:28:07.529	2025-11-27 01:28:07.529	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmigr9ro500l8k1pyg1zf469j	2025-11-27 01:29:16.373	SALES_OUT	5	88	83	Invoice: cmigr9rns00l2k1pypwmwz7jl	Pengurangan stok untuk pembuatan invoice	2025-11-27 01:29:16.373	2025-11-27 01:29:16.373	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmigr9ro800lak1pyt7fd1pz5	2025-11-27 01:29:16.377	SALES_OUT	20	117	97	Invoice: cmigr9rns00l2k1pypwmwz7jl	Pengurangan stok untuk pembuatan invoice	2025-11-27 01:29:16.377	2025-11-27 01:29:16.377	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmigrag7o00lgk1pymuvxfj3y	2025-11-27 01:29:48.18	SALES_OUT	3	83	80	Invoice: cmigrag7j00lck1py49k17etf	Pengurangan stok untuk pembuatan invoice	2025-11-27 01:29:48.18	2025-11-27 01:29:48.18	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmigrocx300lkk1pybtzhmuk0	2025-11-27 01:40:37.095	ADJUSTMENT_IN	6	96	102	Stock Management #cmi42o04v001xk1jvuz9f6ygd	\N	2025-11-27 01:40:37.095	2025-11-27 01:40:37.095	cmgn5qru0000lk1ymo5dieyhf	cmgm49o7d0005k1ym45qi2n13	\N	cmigrocwy00lik1pyh9peac7q	\N	\N	\N
cmigrocx700lok1pymyvjryt1	2025-11-27 01:40:37.1	ADJUSTMENT_IN	23	-9	14	Stock Management #cmi42o04v001xk1jvuz9f6ygd	\N	2025-11-27 01:40:37.1	2025-11-27 01:40:37.1	cmgn5ikqi000bk1ymn8dmgore	cmgm49o7d0005k1ym45qi2n13	\N	cmigrocx600lmk1py7gf8t0gh	\N	\N	\N
cmigrocxb00lsk1pyi129tmy1	2025-11-27 01:40:37.103	ADJUSTMENT_IN	43	36	79	Stock Management #cmi42o04v001xk1jvuz9f6ygd	\N	2025-11-27 01:40:37.103	2025-11-27 01:40:37.103	cmgn5psn6000jk1ym0nm9ul1z	cmgm49o7d0005k1ym45qi2n13	\N	cmigrocx900lqk1py86xqwlr5	\N	\N	\N
cmigrocxe00lwk1py9f6cm66k	2025-11-27 01:40:37.106	ADJUSTMENT_IN	40	11	51	Stock Management #cmi42o04v001xk1jvuz9f6ygd	\N	2025-11-27 01:40:37.106	2025-11-27 01:40:37.106	cmgn5k1ih000dk1ymqh1dgf3w	cmgm49o7d0005k1ym45qi2n13	\N	cmigrocxc00luk1py8jbtiq83	\N	\N	\N
cmigrq0ez00m0k1py2x3tdeda	2025-11-27 01:41:54.204	ADJUSTMENT_IN	6	8	14	Stock Management #cmi89ttlq00xfk1jv9gtutxlj	\N	2025-11-27 01:41:54.204	2025-11-27 01:41:54.204	cmgn5ikqi000bk1ymn8dmgore	cmgm49o7d0005k1ym45qi2n13	\N	cmigrq0ey00lyk1pyjvf1mg0v	\N	\N	\N
cmigrq0f300m4k1py98nldcol	2025-11-27 01:41:54.207	ADJUSTMENT_IN	39	12	51	Stock Management #cmi89ttlq00xfk1jv9gtutxlj	\N	2025-11-27 01:41:54.207	2025-11-27 01:41:54.207	cmgn5k1ih000dk1ymqh1dgf3w	cmgm49o7d0005k1ym45qi2n13	\N	cmigrq0f100m2k1py4l9iqr6f	\N	\N	\N
cmigrq0f600m8k1pyay1gvm3m	2025-11-27 01:41:54.21	ADJUSTMENT_IN	298	-202	96	Stock Management #cmi89ttlq00xfk1jv9gtutxlj	\N	2025-11-27 01:41:54.21	2025-11-27 01:41:54.21	cmgn5lj74000fk1ymc1j8l0b1	cmgm49o7d0005k1ym45qi2n13	\N	cmigrq0f400m6k1pydrei2y60	\N	\N	\N
cmigxh5t300mwk1pyy3qe20f0	2025-11-27 04:22:58.982	SALES_OUT	1	79	78	Invoice: cmigxh5sr00msk1pyf00u9g1w	Pengurangan stok untuk pembuatan invoice	2025-11-27 04:22:58.982	2025-11-27 04:22:58.982	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmigxhz5500n4k1pybbyje6s1	2025-11-27 04:23:37.002	SALES_OUT	1	102	101	Invoice: cmigxhz4z00myk1py01p01m1f	Pengurangan stok untuk pembuatan invoice	2025-11-27 04:23:37.002	2025-11-27 04:23:37.002	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmigxhz5900n6k1pyt5dvl2u9	2025-11-27 04:23:37.005	SALES_OUT	5	78	73	Invoice: cmigxhz4z00myk1py01p01m1f	Pengurangan stok untuk pembuatan invoice	2025-11-27 04:23:37.005	2025-11-27 04:23:37.005	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmigyvzjj00o7k1pybhoagtkk	2025-11-27 05:02:30.32	SALES_OUT	2	101	99	Invoice: cmigyvzjc00o3k1pytkoso6ar	Pengurangan stok untuk pembuatan invoice	2025-11-27 05:02:30.32	2025-11-27 05:02:30.32	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmigywkqr00ofk1pym959go45	2025-11-27 05:02:57.795	SALES_OUT	1	96	95	Invoice: cmigywkqn00o9k1pyvmrd82yr	Pengurangan stok untuk pembuatan invoice	2025-11-27 05:02:57.795	2025-11-27 05:02:57.795	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmigywkqt00ohk1pyi87ilhue	2025-11-27 05:02:57.798	SALES_OUT	1	73	72	Invoice: cmigywkqn00o9k1pyvmrd82yr	Pengurangan stok untuk pembuatan invoice	2025-11-27 05:02:57.798	2025-11-27 05:02:57.798	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmigyxhc300opk1py498po4cb	2025-11-27 05:03:40.035	SALES_OUT	10	51	41	Invoice: cmigyxhby00ojk1pyh2e0j2da	Pengurangan stok untuk pembuatan invoice	2025-11-27 05:03:40.035	2025-11-27 05:03:40.035	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmigyxhc700ork1pyib8jfuru	2025-11-27 05:03:40.039	SALES_OUT	2	99	97	Invoice: cmigyxhby00ojk1pyh2e0j2da	Pengurangan stok untuk pembuatan invoice	2025-11-27 05:03:40.039	2025-11-27 05:03:40.039	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmih6er6p00q6k1pybs4q20ef	2025-11-27 08:33:03.265	PRODUCTION_IN	38	41	79	Productions Log #cmih6er5y00q2k1pygc9mjmvz	\N	2025-11-27 08:33:03.265	2025-11-27 08:33:03.265	cmgn5k1ih000dk1ymqh1dgf3w	warehouse123	\N	\N	\N	cmih6er6c00q4k1pycyw01qsp	\N
cmih6fmug00qck1pyeuipigs4	2025-11-27 08:33:44.297	PRODUCTION_IN	23	72	95	Productions Log #cmih6fmuc00q8k1py9vzw15x4	\N	2025-11-27 08:33:44.297	2025-11-27 08:33:44.297	cmgn5psn6000jk1ym0nm9ul1z	warehouse123	\N	\N	\N	cmih6fmue00qak1py83sp1xpn	\N
cmih8ikkm00qgk1py81e9tbgt	2025-11-27 09:32:00.55	RETURN_IN	10	97	107	Pembatalan Invoice: cmigr6efj00kck1pyrw8rcvj2	Pemulihan stok karena pembatalan invoice	2025-11-27 09:32:00.55	2025-11-27 09:32:00.55	cmgn5qru0000lk1ymo5dieyhf	owner123	\N	\N	\N	\N	\N
cmii64ybc00rik1py2wd8rq0b	2025-11-28 01:13:12.12	SALES_OUT	1	125	124	Invoice: cmii64yb100rck1pys55xvnkq	Pengurangan stok untuk pembuatan invoice	2025-11-28 01:13:12.12	2025-11-28 01:13:12.12	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmii64ybn00rkk1pygrkap30e	2025-11-28 01:13:12.132	SALES_OUT	1	14	13	Invoice: cmii64yb100rck1pys55xvnkq	Pengurangan stok untuk pembuatan invoice	2025-11-28 01:13:12.132	2025-11-28 01:13:12.132	cmgn5ikqi000bk1ymn8dmgore	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmii6582900rqk1pyf7ulynfy	2025-11-28 01:13:24.753	SALES_OUT	5	95	90	Invoice: cmii6582600rmk1pyf1tixoh2	Pengurangan stok untuk pembuatan invoice	2025-11-28 01:13:24.753	2025-11-28 01:13:24.753	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmii65fuw00rwk1pyvpn1g4zi	2025-11-28 01:13:34.856	SALES_OUT	1	124	123	Invoice: cmii65fut00rsk1pyvz1ehqqn	Pengurangan stok untuk pembuatan invoice	2025-11-28 01:13:34.856	2025-11-28 01:13:34.856	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiibgo1x00u3k1pyk5t0gkkc	2025-11-28 03:42:16.773	SALES_OUT	10	91	101	Invoice: cmiibgo1m00tzk1pyb3rie6b5	Update stok untuk perubahan invoice	2025-11-28 03:42:16.773	2025-11-28 05:21:28.895	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmijm14g600y0k1pye3whi419	2025-11-29 01:25:53.478	SALES_OUT	2	180	178	Invoice: cmijm14fv00xuk1pypgydhvv8	Pengurangan stok untuk pembuatan invoice	2025-11-29 01:25:53.478	2025-11-29 01:25:53.478	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmii7dtz300sjk1pyq9nwdpvq	2025-11-28 01:48:06.015	RETURN_IN	30	93	123	Pembatalan Invoice: cmii66vre00ryk1pyfdw9pzu2	Pemulihan stok karena pembatalan invoice	2025-11-28 01:48:06.015	2025-11-28 01:48:06.015	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmijm14gf00y2k1py66yr1y19	2025-11-29 01:25:53.487	SALES_OUT	2	77	75	Invoice: cmijm14fv00xuk1pypgydhvv8	Pengurangan stok untuk pembuatan invoice	2025-11-29 01:25:53.487	2025-11-29 01:25:53.487	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmijm1p4700y8k1pyguab7cnm	2025-11-29 01:26:20.263	SALES_OUT	5	75	70	Invoice: cmijm1p4300y4k1py9q5tki0w	Pengurangan stok untuk pembuatan invoice	2025-11-29 01:26:20.263	2025-11-29 01:26:20.263	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmijm2a3p00yek1pyhh1il2m2	2025-11-29 01:26:47.461	SALES_OUT	5	178	173	Invoice: cmijm2a3k00yak1py8ebwd3k9	Pengurangan stok untuk pembuatan invoice	2025-11-29 01:26:47.461	2025-11-29 01:26:47.461	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmii8wh5k00t5k1py4rpajhr1	2025-11-28 02:30:35.48	RETURN_IN	30	123	153	Pembatalan Invoice: cmii8w2qz00szk1pymavlkp9l	Pemulihan stok karena pembatalan invoice	2025-11-28 02:30:35.48	2025-11-28 02:30:35.48	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmijm2nc700ymk1pyaxihr0f3	2025-11-29 01:27:04.616	SALES_OUT	5	106	101	Invoice: cmijm2nc200ygk1py4adog8fk	Pengurangan stok untuk pembuatan invoice	2025-11-29 01:27:04.616	2025-11-29 01:27:04.616	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmijm2nca00yok1py4l0n4rai	2025-11-29 01:27:04.619	SALES_OUT	10	173	163	Invoice: cmijm2nc200ygk1py4adog8fk	Pengurangan stok untuk pembuatan invoice	2025-11-29 01:27:04.619	2025-11-29 01:27:04.619	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiibh03q00ubk1py7tl2jbr4	2025-11-28 03:42:32.391	SALES_OUT	10	90	80	Invoice: cmiibh03l00u7k1pygl9v59si	Pengurangan stok untuk pembuatan invoice	2025-11-28 03:42:32.391	2025-11-28 03:42:32.391	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiiblszz00v6k1pywo9v1l9t	2025-11-28 03:46:16.464	SALES_OUT	3	78	75	Invoice: cmiiblszu00v2k1py6m9o4uma	Pengurangan stok untuk pembuatan invoice	2025-11-28 03:46:16.464	2025-11-28 03:46:16.464	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiibm4vf00vek1pywkyxfcqw	2025-11-28 03:46:31.851	SALES_OUT	1	92	91	Invoice: cmiibm4vb00v8k1pysv367p89	Pengurangan stok untuk pembuatan invoice	2025-11-28 03:46:31.851	2025-11-28 03:46:31.851	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiibm4vh00vgk1pyjf0kxktf	2025-11-28 03:46:31.853	SALES_OUT	1	182	181	Invoice: cmiibm4vb00v8k1pysv367p89	Pengurangan stok untuk pembuatan invoice	2025-11-28 03:46:31.853	2025-11-28 03:46:31.853	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiibnv0n00vrk1pyn71y1cpv	2025-11-28 03:47:52.392	SALES_OUT	2	181	179	Invoice: cmiibnv0h00vnk1py9pa4xapw	Pengurangan stok untuk pembuatan invoice	2025-11-28 03:47:52.392	2025-11-28 03:47:52.392	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmijm2wcv00yuk1pye4mcd2rw	2025-11-29 01:27:16.303	SALES_OUT	3	13	10	Invoice: cmijm2wcr00yqk1py4a51fqky	Pengurangan stok untuk pembuatan invoice	2025-11-29 01:27:16.303	2025-11-29 01:27:16.303	cmgn5ikqi000bk1ymn8dmgore	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmijm3au100z4k1py1lur61n3	2025-11-29 01:27:35.065	SALES_OUT	5	101	96	Invoice: cmijm3atw00ywk1py30hqm8jd	Pengurangan stok untuk pembuatan invoice	2025-11-29 01:27:35.065	2025-11-29 01:27:35.065	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmijm3au400z6k1py2kc52qf5	2025-11-29 01:27:35.068	SALES_OUT	2	70	68	Invoice: cmijm3atw00ywk1py30hqm8jd	Pengurangan stok untuk pembuatan invoice	2025-11-29 01:27:35.068	2025-11-29 01:27:35.068	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmijm3au600z8k1pyw212i2ec	2025-11-29 01:27:35.07	SALES_OUT	1	163	162	Invoice: cmijm3atw00ywk1py30hqm8jd	Pengurangan stok untuk pembuatan invoice	2025-11-29 01:27:35.07	2025-11-29 01:27:35.07	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmijsf7uk00zyk1pycz57drl7	2025-11-29 04:24:48.765	RETURN_IN	5	68	73	Pembatalan Invoice: cmii6582600rmk1pyf1tixoh2	Pemulihan stok karena pembatalan invoice	2025-11-29 04:24:48.765	2025-11-29 04:24:48.765	cmgn5lj74000fk1ymc1j8l0b1	owner123	\N	\N	\N	\N	\N
cmijsgem30100k1pydu5w5wy2	2025-11-29 04:25:44.187	RETURN_IN	1	73	74	Pembatalan Invoice: cmi2fue1300hpk1gw4xasz560	Pemulihan stok karena pembatalan invoice	2025-11-29 04:25:44.187	2025-11-29 04:25:44.187	cmgn5lj74000fk1ymc1j8l0b1	owner123	\N	\N	\N	\N	\N
cmilsqgh2012rk1py7jgkofmj	2025-11-30 14:09:05.51	SALES_OUT	20	162	142	Invoice: cmilsqggp012nk1py6i1x65b3	Pengurangan stok untuk pembuatan invoice	2025-11-30 14:09:05.51	2025-11-30 14:09:05.51	cmgn5psn6000jk1ym0nm9ul1z	owner123	\N	\N	\N	\N	\N
cmilsqpvk012zk1pynq8asvvg	2025-11-30 14:09:17.696	SALES_OUT	20	142	122	Invoice: cmilsqpvc012tk1py24v7rlbc	Pengurangan stok untuk pembuatan invoice	2025-11-30 14:09:17.696	2025-11-30 14:09:17.696	cmgn5psn6000jk1ym0nm9ul1z	owner123	\N	\N	\N	\N	\N
cmilsqpvo0131k1pyidgd4ekp	2025-11-30 14:09:17.7	SALES_OUT	20	74	54	Invoice: cmilsqpvc012tk1py24v7rlbc	Pengurangan stok untuk pembuatan invoice	2025-11-30 14:09:17.7	2025-11-30 14:09:17.7	cmgn5lj74000fk1ymc1j8l0b1	owner123	\N	\N	\N	\N	\N
cmilsqvsp013bk1pyoy5nxpxb	2025-11-30 14:09:25.369	SALES_OUT	10	54	44	Invoice: cmilsqvsj0133k1py5nb0ywev	Pengurangan stok untuk pembuatan invoice	2025-11-30 14:09:25.369	2025-11-30 14:09:25.369	cmgn5lj74000fk1ymc1j8l0b1	owner123	\N	\N	\N	\N	\N
cmilsqvsv013dk1pyoqmzal17	2025-11-30 14:09:25.375	SALES_OUT	5	79	74	Invoice: cmilsqvsj0133k1py5nb0ywev	Pengurangan stok untuk pembuatan invoice	2025-11-30 14:09:25.375	2025-11-30 14:09:25.375	cmgn5k1ih000dk1ymqh1dgf3w	owner123	\N	\N	\N	\N	\N
cmilsqvsx013fk1pyn0x3iu6a	2025-11-30 14:09:25.378	SALES_OUT	2	10	8	Invoice: cmilsqvsj0133k1py5nb0ywev	Pengurangan stok untuk pembuatan invoice	2025-11-30 14:09:25.378	2025-11-30 14:09:25.378	cmgn5ikqi000bk1ymn8dmgore	owner123	\N	\N	\N	\N	\N
cmilsr4mw013lk1pyyj93kd2j	2025-11-30 14:09:36.825	SALES_OUT	30	122	92	Invoice: cmilsr4mt013hk1pyaertfv4d	Pengurangan stok untuk pembuatan invoice	2025-11-30 14:09:36.825	2025-11-30 14:09:36.825	cmgn5psn6000jk1ym0nm9ul1z	owner123	\N	\N	\N	\N	\N
cmilsr9fb013rk1pyocagl5t7	2025-11-30 14:09:43.031	SALES_OUT	10	44	34	Invoice: cmilsr9f7013nk1pyv1plgncl	Pengurangan stok untuk pembuatan invoice	2025-11-30 14:09:43.031	2025-11-30 14:09:43.031	cmgn5lj74000fk1ymc1j8l0b1	owner123	\N	\N	\N	\N	\N
cmilsrise013zk1pyv4ukjsvo	2025-11-30 14:09:55.166	SALES_OUT	5	34	29	Invoice: cmilsris9013tk1pyzzyfhbap	Pengurangan stok untuk pembuatan invoice	2025-11-30 14:09:55.166	2025-11-30 14:09:55.166	cmgn5lj74000fk1ymc1j8l0b1	owner123	\N	\N	\N	\N	\N
cmilsrisi0141k1pykb3gpykk	2025-11-30 14:09:55.17	SALES_OUT	10	92	82	Invoice: cmilsris9013tk1pyzzyfhbap	Pengurangan stok untuk pembuatan invoice	2025-11-30 14:09:55.17	2025-11-30 14:09:55.17	cmgn5psn6000jk1ym0nm9ul1z	owner123	\N	\N	\N	\N	\N
cmimdhda1014hk1pyd5lpini9	2025-11-30 23:49:53.401	SALES_OUT	1	82	81	Invoice: cmimdhd9s014bk1pyxs64d6d8	Pengurangan stok untuk pembuatan invoice	2025-11-30 23:49:53.401	2025-11-30 23:49:53.401	cmgn5psn6000jk1ym0nm9ul1z	owner123	\N	\N	\N	\N	\N
cmimdhda8014jk1pyrop7n5hp	2025-11-30 23:49:53.409	SALES_OUT	20	29	9	Invoice: cmimdhd9s014bk1pyxs64d6d8	Pengurangan stok untuk pembuatan invoice	2025-11-30 23:49:53.409	2025-11-30 23:49:53.409	cmgn5lj74000fk1ymc1j8l0b1	owner123	\N	\N	\N	\N	\N
cmimhkd51014sk1pyo48iwkpy	2025-12-01 01:44:11.653	SALES_OUT	5	96	91	Invoice: cmimhkd4o014ok1pyrcopajyb	Pengurangan stok untuk pembuatan invoice	2025-12-01 01:44:11.653	2025-12-01 01:44:11.653	cmgn5qru0000lk1ymo5dieyhf	owner123	\N	\N	\N	\N	\N
cminwm3gc0178k1pya2x2dnxw	2025-12-02 01:33:12.828	SALES_OUT	1	81	80	Invoice: cminwm3g20172k1py0gsgt8x4	Pengurangan stok untuk pembuatan invoice	2025-12-02 01:33:12.828	2025-12-02 01:33:12.828	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cminwm3go017ak1pyoun7saic	2025-12-02 01:33:12.84	SALES_OUT	1	9	8	Invoice: cminwm3g20172k1py0gsgt8x4	Pengurangan stok untuk pembuatan invoice	2025-12-02 01:33:12.84	2025-12-02 01:33:12.84	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cminwmcw7017gk1pyj8no46e7	2025-12-02 01:33:25.063	SALES_OUT	1	80	79	Invoice: cminwmcw0017ck1pys0jkm0li	Pengurangan stok untuk pembuatan invoice	2025-12-02 01:33:25.063	2025-12-02 01:33:25.063	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cminwmr2e017ok1pyhk30dl07	2025-12-02 01:33:43.43	SALES_OUT	5	91	86	Invoice: cminwmr27017ik1pyqwc59nok	Pengurangan stok untuk pembuatan invoice	2025-12-02 01:33:43.43	2025-12-02 01:33:43.43	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cminwmr2i017qk1py7mbz6be0	2025-12-02 01:33:43.434	SALES_OUT	10	79	69	Invoice: cminwmr27017ik1pyqwc59nok	Pengurangan stok untuk pembuatan invoice	2025-12-02 01:33:43.434	2025-12-02 01:33:43.434	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cminwmww9017wk1pyr1yhxw42	2025-12-02 01:33:50.985	SALES_OUT	1	86	85	Invoice: cminwmww6017sk1py5gqknjwr	Pengurangan stok untuk pembuatan invoice	2025-12-02 01:33:50.985	2025-12-02 01:33:50.985	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cminzornh018nk1pya9g3exz0	2025-12-02 02:59:16.349	SALES_OUT	1	85	84	Invoice: cminzorn7018jk1pyjaq7dsza	Pengurangan stok untuk pembuatan invoice	2025-12-02 02:59:16.349	2025-12-02 02:59:16.349	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cminzunww0192k1pycpa7vpmj	2025-12-02 03:03:51.44	SALES_OUT	10	10	0	Invoice: cminzunws018yk1pywqfks3j6	Pengurangan stok untuk pembuatan invoice	2025-12-02 03:03:51.44	2025-12-02 03:03:51.44	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiobichi01ayk1py3q59c4up	2025-12-02 08:30:12.15	PRODUCTION_IN	58	69	127	Productions Log #cmiobicgm01auk1py0m4btj50	\N	2025-12-02 08:30:12.15	2025-12-02 08:30:12.15	cmgn5psn6000jk1ym0nm9ul1z	warehouse123	\N	\N	\N	cmiobich501awk1pyhn3qow63	\N
cmiobo3ln01bak1py6e68qxd9	2025-12-02 08:34:40.571	PRODUCTION_IN	60	-2	58	Productions Log #cmiobo3lg01b6k1py3evc5ow0	\N	2025-12-02 08:34:40.571	2025-12-02 08:34:40.571	cmgn5lj74000fk1ymc1j8l0b1	warehouse123	\N	\N	\N	cmiobo3lj01b8k1pymi0dgthu	\N
cmiovydhv01dak1pypik4lvvq	2025-12-02 18:02:32.275	ADJUSTMENT_OUT	15	84	69	Stock Management #cmiovydhr01d6k1pyvcwrztqw	\N	2025-12-02 18:02:32.275	2025-12-02 18:02:32.275	cmgn5qru0000lk1ymo5dieyhf	warehouse123	\N	cmiovydhu01d8k1pyxo2h8ph6	\N	\N	\N
cmiow0wlj01dgk1pyd2o38d3a	2025-12-02 18:04:30.344	ADJUSTMENT_OUT	93	127	34	Stock Management #cmiow0wld01dck1pyj7xhy3zl	\N	2025-12-02 18:04:30.344	2025-12-02 18:04:30.344	cmgn5psn6000jk1ym0nm9ul1z	warehouse123	\N	cmiow0wlh01dek1pyavxhut7w	\N	\N	\N
cmiow23id01dmk1py45gvta2z	2025-12-02 18:05:25.957	ADJUSTMENT_IN	9	58	67	Stock Management #cmiow23ia01dik1pyu2ibhvfc	\N	2025-12-02 18:05:25.957	2025-12-02 18:05:25.957	cmgn5lj74000fk1ymc1j8l0b1	warehouse123	\N	cmiow23ic01dkk1py02r5vw14	\N	\N	\N
cmipbvuje01e5k1pyslmgkc2e	2025-12-03 01:28:28.249	SALES_OUT	5	69	64	Invoice: cmipbvuiy01dxk1pyvv69v01h	Pengurangan stok untuk pembuatan invoice	2025-12-03 01:28:28.249	2025-12-03 01:28:28.249	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmipbvujp01e7k1pyie7uosqn	2025-12-03 01:28:28.261	SALES_OUT	10	34	24	Invoice: cmipbvuiy01dxk1pyvv69v01h	Pengurangan stok untuk pembuatan invoice	2025-12-03 01:28:28.261	2025-12-03 01:28:28.261	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmipbvujt01e9k1pyh8cs4tbb	2025-12-03 01:28:28.265	SALES_OUT	10	67	57	Invoice: cmipbvuiy01dxk1pyvv69v01h	Pengurangan stok untuk pembuatan invoice	2025-12-03 01:28:28.265	2025-12-03 01:28:28.265	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmipbyjn301efk1pytod687g4	2025-12-03 01:30:34.095	PRODUCTION_IN	50	57	107	Productions Log #cmipbyjmu01ebk1py6tsvltw7	\N	2025-12-03 01:30:34.095	2025-12-03 01:30:34.095	cmgn5lj74000fk1ymc1j8l0b1	warehouse123	\N	\N	\N	cmipbyjmy01edk1pynyq7j7x0	\N
cmipbzfe201enk1py5zrh9s2a	2025-12-03 01:31:15.243	SALES_OUT	60	107	47	Invoice: cmipbzfdx01ehk1pymzcx244s	Pengurangan stok untuk pembuatan invoice	2025-12-03 01:31:15.243	2025-12-03 01:31:15.243	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmipbzfe801epk1py1t52pi61	2025-12-03 01:31:15.248	SALES_OUT	2	64	62	Invoice: cmipbzfdx01ehk1pymzcx244s	Pengurangan stok untuk pembuatan invoice	2025-12-03 01:31:15.248	2025-12-03 01:31:15.248	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmipc20ui01eyk1pyrduezz34	2025-12-03 01:33:16.362	SALES_OUT	1	47	46	Invoice: cmipc20ud01euk1pylhnag4om	Pengurangan stok untuk pembuatan invoice	2025-12-03 01:33:16.362	2025-12-03 01:33:16.362	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiptujlp01g9k1pyom067mkn	2025-12-03 09:51:20.509	PRODUCTION_IN	33	46	79	Productions Log #cmiptujlj01g5k1pyxbilqywo	\N	2025-12-03 09:51:20.509	2025-12-03 09:51:20.509	cmgn5lj74000fk1ymc1j8l0b1	warehouse123	\N	\N	\N	cmiptujln01g7k1pyluzryj6c	\N
cmiptux1001gfk1pyvfowf3h0	2025-12-03 09:51:37.908	PRODUCTION_IN	75	24	99	Productions Log #cmiptux0w01gbk1py3abtwh1y	\N	2025-12-03 09:51:37.908	2025-12-03 09:51:37.908	cmgn5psn6000jk1ym0nm9ul1z	warehouse123	\N	\N	\N	cmiptux0y01gdk1pywwnwhijh	\N
cmipvlrag01grk1pybvpzp8bj	2025-12-03 10:40:29.801	ADJUSTMENT_OUT	12	79	67	Stock Management #cmipvlrab01gnk1pyqp4w61ze	\N	2025-12-03 10:40:29.801	2025-12-03 10:40:29.801	cmgn5lj74000fk1ymc1j8l0b1	warehouse123	\N	cmipvlraf01gpk1pypk46e6jo	\N	\N	\N
cmipvpgjs01h3k1py9ljqco9h	2025-12-03 10:43:22.505	ADJUSTMENT_IN	1	74	75	Stock Management #cmipvpgjo01gzk1pyrela2140	\N	2025-12-03 10:43:22.505	2025-12-03 10:43:22.505	cmgn5k1ih000dk1ymqh1dgf3w	warehouse123	\N	cmipvpgjr01h1k1py1ybjnjqy	\N	\N	\N
cmipvslr701h9k1py6rp8tmhq	2025-12-03 10:45:49.22	ADJUSTMENT_OUT	37	99	62	Stock Management #cmipvslr201h5k1py6hugw21h	\N	2025-12-03 10:45:49.22	2025-12-03 10:45:49.22	cmgn5psn6000jk1ym0nm9ul1z	warehouse123	\N	cmipvslr601h7k1pybz67ton5	\N	\N	\N
cmipvwgzm01hfk1pyqdehyncw	2025-12-03 10:48:49.666	ADJUSTMENT_IN	26	62	88	Stock Management #cmipvwgzh01hbk1pybswlnj7m	\N	2025-12-03 10:48:49.666	2025-12-03 10:48:49.666	cmgn5psn6000jk1ym0nm9ul1z	warehouse123	\N	cmipvwgzl01hdk1py8lby7zmg	\N	\N	\N
cmipvy7ma01hlk1pyx7rumkhk	2025-12-03 10:50:10.835	ADJUSTMENT_IN	2	67	69	Stock Management #cmipvy7m301hhk1pyq0wqcc81	\N	2025-12-03 10:50:10.835	2025-12-03 10:50:10.835	cmgn5lj74000fk1ymc1j8l0b1	warehouse123	\N	cmipvy7m801hjk1pyr54vvue1	\N	\N	\N
cmiqrbnr001jsk1pyevu38czp	2025-12-04 01:28:26.364	SALES_OUT	1	62	61	Invoice: cmiqrbnql01jmk1pyez19prkd	Pengurangan stok untuk pembuatan invoice	2025-12-04 01:28:26.364	2025-12-04 01:28:26.364	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiqrbnrc01juk1pyh86axl17	2025-12-04 01:28:26.376	SALES_OUT	1	75	74	Invoice: cmiqrbnql01jmk1pyez19prkd	Pengurangan stok untuk pembuatan invoice	2025-12-04 01:28:26.376	2025-12-04 01:28:26.376	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiqrc6g401k2k1pymljuera3	2025-12-04 01:28:50.596	SALES_OUT	2	61	59	Invoice: cmiqrc6g001jwk1pyjcvu29iy	Pengurangan stok untuk pembuatan invoice	2025-12-04 01:28:50.596	2025-12-04 01:28:50.596	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiqrc6g801k4k1pyavegguhq	2025-12-04 01:28:50.6	SALES_OUT	20	88	68	Invoice: cmiqrc6g001jwk1pyjcvu29iy	Pengurangan stok untuk pembuatan invoice	2025-12-04 01:28:50.6	2025-12-04 01:28:50.6	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiqrcfn901kak1pyis6ktgr2	2025-12-04 01:29:02.517	SALES_OUT	3	59	56	Invoice: cmiqrcfmr01k6k1py6jg8yjzw	Pengurangan stok untuk pembuatan invoice	2025-12-04 01:29:02.517	2025-12-04 01:29:02.517	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiqrct3w01kmk1pyztyfuhp7	2025-12-04 01:29:19.964	SALES_OUT	2	56	54	Invoice: cmiqrct3o01kck1pynheq0vkm	Pengurangan stok untuk pembuatan invoice	2025-12-04 01:29:19.964	2025-12-04 01:29:19.964	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiqrct3z01kok1pywejzx41j	2025-12-04 01:29:19.967	SALES_OUT	2	68	66	Invoice: cmiqrct3o01kck1pynheq0vkm	Pengurangan stok untuk pembuatan invoice	2025-12-04 01:29:19.967	2025-12-04 01:29:19.967	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiqrct4101kqk1pyxc7gcxp7	2025-12-04 01:29:19.97	SALES_OUT	2	69	67	Invoice: cmiqrct3o01kck1pynheq0vkm	Pengurangan stok untuk pembuatan invoice	2025-12-04 01:29:19.97	2025-12-04 01:29:19.97	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiqrct4401ksk1py5prtyicc	2025-12-04 01:29:19.972	SALES_OUT	4	74	70	Invoice: cmiqrct3o01kck1pynheq0vkm	Pengurangan stok untuk pembuatan invoice	2025-12-04 01:29:19.972	2025-12-04 01:29:19.972	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiqrd4oy01l0k1py6z1gcqu7	2025-12-04 01:29:34.978	SALES_OUT	15	66	51	Invoice: cmiqrd4ot01kuk1pykwcv0vv3	Pengurangan stok untuk pembuatan invoice	2025-12-04 01:29:34.978	2025-12-04 01:29:34.978	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiqrd4p101l2k1pyv6hm481q	2025-12-04 01:29:34.982	SALES_OUT	5	67	62	Invoice: cmiqrd4ot01kuk1pykwcv0vv3	Pengurangan stok untuk pembuatan invoice	2025-12-04 01:29:34.982	2025-12-04 01:29:34.982	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiqrejbu01lck1pywiw1pcrc	2025-12-04 01:30:40.603	SALES_OUT	5	62	57	Invoice: cmiqrejbl01l6k1pynqi3i4zd	Pengurangan stok untuk pembuatan invoice	2025-12-04 01:30:40.603	2025-12-04 01:30:40.603	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiqrejc101lek1pyh2qq1prq	2025-12-04 01:30:40.609	SALES_OUT	5	51	46	Invoice: cmiqrejbl01l6k1pynqi3i4zd	Pengurangan stok untuk pembuatan invoice	2025-12-04 01:30:40.609	2025-12-04 01:30:40.609	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiqretdp01lkk1py0600tezz	2025-12-04 01:30:53.63	SALES_OUT	1	54	53	Invoice: cmiqretdm01lgk1py0p2phmb7	Pengurangan stok untuk pembuatan invoice	2025-12-04 01:30:53.63	2025-12-04 01:30:53.63	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiqrf4d001lqk1pyksmhmzde	2025-12-04 01:31:07.86	SALES_OUT	5	46	41	Invoice: cmiqrf4cx01lmk1pyanl8poos	Pengurangan stok untuk pembuatan invoice	2025-12-04 01:31:07.86	2025-12-04 01:31:07.86	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiqrfewq01lwk1pyjmfdjf5u	2025-12-04 01:31:21.531	SALES_OUT	2	41	39	Invoice: cmiqrfewl01lsk1pylety67xa	Pengurangan stok untuk pembuatan invoice	2025-12-04 01:31:21.531	2025-12-04 01:31:21.531	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiqrfqpz01m2k1pyd4i3gzx5	2025-12-04 01:31:36.839	SALES_OUT	1	39	38	Invoice: cmiqrfqpv01lyk1pyo9hqgokz	Pengurangan stok untuk pembuatan invoice	2025-12-04 01:31:36.839	2025-12-04 01:31:36.839	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiqrg0fp01m8k1pye8x6vp3i	2025-12-04 01:31:49.43	SALES_OUT	1	38	37	Invoice: cmiqrg0fl01m4k1pyn45qcpd0	Pengurangan stok untuk pembuatan invoice	2025-12-04 01:31:49.43	2025-12-04 01:31:49.43	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiqrga1i01mgk1pyt8lr84nb	2025-12-04 01:32:01.878	SALES_OUT	5	37	32	Invoice: cmiqrga1b01mak1pyeok95gbu	Pengurangan stok untuk pembuatan invoice	2025-12-04 01:32:01.878	2025-12-04 01:32:01.878	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiqrga1n01mik1pyeacvuwy4	2025-12-04 01:32:01.883	SALES_OUT	2	70	68	Invoice: cmiqrga1b01mak1pyeok95gbu	Pengurangan stok untuk pembuatan invoice	2025-12-04 01:32:01.883	2025-12-04 01:32:01.883	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiqrgmlt01mok1pys55azfz4	2025-12-04 01:32:18.161	SALES_OUT	3	57	54	Invoice: cmiqrgmlq01mkk1pyacwkojce	Pengurangan stok untuk pembuatan invoice	2025-12-04 01:32:18.161	2025-12-04 01:32:18.161	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiqrh6mi01n0k1pydza0lgdq	2025-12-04 01:32:44.107	SALES_OUT	10	53	43	Invoice: cmiqrh6me01mqk1pytgmqiztc	Pengurangan stok untuk pembuatan invoice	2025-12-04 01:32:44.107	2025-12-04 01:32:44.107	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiqrh6ml01n2k1pyy64wj9z2	2025-12-04 01:32:44.109	SALES_OUT	10	32	22	Invoice: cmiqrh6me01mqk1pytgmqiztc	Pengurangan stok untuk pembuatan invoice	2025-12-04 01:32:44.109	2025-12-04 01:32:44.109	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiqrh6mn01n4k1pyw6m3idgu	2025-12-04 01:32:44.112	SALES_OUT	40	54	14	Invoice: cmiqrh6me01mqk1pytgmqiztc	Pengurangan stok untuk pembuatan invoice	2025-12-04 01:32:44.112	2025-12-04 01:32:44.112	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiqrh6mq01n6k1pyydsd0b7p	2025-12-04 01:32:44.114	SALES_OUT	5	68	63	Invoice: cmiqrh6me01mqk1pytgmqiztc	Pengurangan stok untuk pembuatan invoice	2025-12-04 01:32:44.114	2025-12-04 01:32:44.114	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmir6kh8r01pwk1pybptxh16g	2025-12-04 08:35:12.075	SALES_OUT	3	22	19	Invoice: cmir6kh8i01psk1pykawx0umw	Pengurangan stok untuk pembuatan invoice	2025-12-04 08:35:12.075	2025-12-04 08:35:12.075	cmgn5psn6000jk1ym0nm9ul1z	owner123	\N	\N	\N	\N	\N
cmir6kktq01q2k1py168xzznx	2025-12-04 08:35:16.719	SALES_OUT	2	63	61	Invoice: cmir6kktn01pyk1pyee2pn57w	Pengurangan stok untuk pembuatan invoice	2025-12-04 08:35:16.719	2025-12-04 08:35:16.719	cmgn5k1ih000dk1ymqh1dgf3w	owner123	\N	\N	\N	\N	\N
cmir6ko1h01q8k1pyqzujc6he	2025-12-04 08:35:20.885	SALES_OUT	2	19	17	Invoice: cmir6ko1e01q4k1pyc0nwxr61	Pengurangan stok untuk pembuatan invoice	2025-12-04 08:35:20.885	2025-12-04 08:35:20.885	cmgn5psn6000jk1ym0nm9ul1z	owner123	\N	\N	\N	\N	\N
cmir7obki01r6k1pymf1cx2df	2025-12-04 09:06:10.963	SALES_OUT	10	17	7	Invoice: cmir7obkd01r2k1pyh6lity9z	Pengurangan stok untuk pembuatan invoice	2025-12-04 09:06:10.963	2025-12-04 09:06:10.963	cmgn5psn6000jk1ym0nm9ul1z	owner123	\N	\N	\N	\N	\N
cmir7og8y01rek1pyrmhs7h9m	2025-12-04 09:06:17.026	SALES_OUT	1	8	7	Invoice: cmir7og8t01r8k1pyfb4dc9b1	Pengurangan stok untuk pembuatan invoice	2025-12-04 09:06:17.026	2025-12-04 09:06:17.026	cmgn5ikqi000bk1ymn8dmgore	owner123	\N	\N	\N	\N	\N
cmir7og9001rgk1pymiewjx46	2025-12-04 09:06:17.029	SALES_OUT	2	61	59	Invoice: cmir7og8t01r8k1pyfb4dc9b1	Pengurangan stok untuk pembuatan invoice	2025-12-04 09:06:17.029	2025-12-04 09:06:17.029	cmgn5k1ih000dk1ymqh1dgf3w	owner123	\N	\N	\N	\N	\N
cmir7okju01rmk1py92sdfdl6	2025-12-04 09:06:22.603	SALES_OUT	1	59	58	Invoice: cmir7okjq01rik1pyh49pplsm	Pengurangan stok untuk pembuatan invoice	2025-12-04 09:06:22.603	2025-12-04 09:06:22.603	cmgn5k1ih000dk1ymqh1dgf3w	owner123	\N	\N	\N	\N	\N
cmird53eb01s6k1pyhx3x4vol	2025-12-04 11:39:11.603	ADJUSTMENT_IN	5	58	63	Stock Management #cmird53e801s2k1pyi3b5rk3g	\N	2025-12-04 11:39:11.603	2025-12-04 11:39:11.603	cmgn5k1ih000dk1ymqh1dgf3w	warehouse123	\N	cmird53ea01s4k1pyxynchgt8	\N	\N	\N
cmird6t0b01sck1pyt57iupi6	2025-12-04 11:40:31.452	ADJUSTMENT_IN	1	7	8	Stock Management #cmird6t0201s8k1pydx5uc4wd	\N	2025-12-04 11:40:31.452	2025-12-04 11:40:31.452	cmgn5ikqi000bk1ymn8dmgore	warehouse123	\N	cmird6t0901sak1pyxvd6nkv0	\N	\N	\N
cmird91sx01sik1pynm9nv2n0	2025-12-04 11:42:16.161	ADJUSTMENT_IN	1	8	9	Stock Management #cmird91su01sek1py2q5jx969	\N	2025-12-04 11:42:16.161	2025-12-04 11:42:16.161	cmgn5ikqi000bk1ymn8dmgore	warehouse123	\N	cmird91sw01sgk1py5jpeuu22	\N	\N	\N
cmird9uet01smk1pyctzyiyl4	2025-12-04 11:42:53.237	ADJUSTMENT_IN	3	43	46	Stock Management #cmird2ziz01rwk1pyvhwsssv8	\N	2025-12-04 11:42:53.237	2025-12-04 11:42:53.237	cmgn5qru0000lk1ymo5dieyhf	warehouse123	\N	cmird9uel01skk1pymew6om2z	\N	\N	\N
cmirdcgys01syk1pyyczl34in	2025-12-04 11:44:55.781	ADJUSTMENT_IN	52	14	66	Stock Management #cmirdcgym01suk1py8nmhpmwn	\N	2025-12-04 11:44:55.781	2025-12-04 11:44:55.781	cmgn5lj74000fk1ymc1j8l0b1	warehouse123	\N	cmirdcgyr01swk1pyp9vwnghs	\N	\N	\N
cmirdeade01t4k1pyjrwh6c5u	2025-12-04 11:46:20.546	ADJUSTMENT_IN	1	66	67	Stock Management #cmirdeadb01t0k1pysjgg60vo	\N	2025-12-04 11:46:20.546	2025-12-04 11:46:20.546	cmgn5lj74000fk1ymc1j8l0b1	warehouse123	\N	cmirdeadd01t2k1pyd6p8dls6	\N	\N	\N
cmirdftsi01tak1py7dhnu1ag	2025-12-04 11:47:32.371	ADJUSTMENT_OUT	1	9	8	Stock Management #cmirdftse01t6k1pyqhahkbke	\N	2025-12-04 11:47:32.371	2025-12-04 11:47:32.371	cmgn5ikqi000bk1ymn8dmgore	warehouse123	\N	cmirdftsh01t8k1pysjjxqtwe	\N	\N	\N
cmirdj9iz01tmk1pye0uu7jac	2025-12-04 11:50:12.731	ADJUSTMENT_IN	8	8	16	Stock Management #cmirdavq901sok1py6ef1o3id	\N	2025-12-04 11:50:12.731	2025-12-04 11:50:12.731	cmgn5ikqi000bk1ymn8dmgore	warehouse123	\N	cmirdj9iv01tkk1py9tf1cmv7	\N	\N	\N
cmirdldfm01tsk1pyehzufuqm	2025-12-04 11:51:51.106	ADJUSTMENT_OUT	8	16	8	Stock Management #cmirdldfj01tok1pynd9xk7g6	\N	2025-12-04 11:51:51.106	2025-12-04 11:51:51.106	cmgn5ikqi000bk1ymn8dmgore	warehouse123	\N	cmirdldfl01tqk1py8h5nf9b4	\N	\N	\N
cmirdnr7801tyk1py9s9kxepq	2025-12-04 11:53:42.261	ADJUSTMENT_IN	85	7	92	Stock Management #cmirdnr7401tuk1pyuk7ctfqt	\N	2025-12-04 11:53:42.261	2025-12-04 11:53:42.261	cmgn5psn6000jk1ym0nm9ul1z	warehouse123	\N	cmirdnr7801twk1py19pbtogn	\N	\N	\N
cmis75nql01ukk1py9plfxhgo	2025-12-05 01:39:26.445	PRODUCTION_IN	53	92	145	Productions Log #cmis75nq801ugk1pyacwwhkil	\N	2025-12-05 01:39:26.445	2025-12-05 01:39:26.445	cmgn5psn6000jk1ym0nm9ul1z	warehouse123	\N	\N	\N	cmis75nqe01uik1pymjpzb9b0	\N
cmis75nqt01uok1py0hez43i8	2025-12-05 01:39:26.453	PRODUCTION_IN	50	67	117	Productions Log #cmis75nq801ugk1pyacwwhkil	\N	2025-12-05 01:39:26.453	2025-12-05 01:39:26.453	cmgn5lj74000fk1ymc1j8l0b1	warehouse123	\N	\N	\N	cmis75nqr01umk1pybzomllit	\N
cmis762c701uwk1py2dg6xyoq	2025-12-05 01:39:45.368	SALES_OUT	10	145	135	Invoice: cmis762bx01uqk1pyild9uh31	Pengurangan stok untuk pembuatan invoice	2025-12-05 01:39:45.368	2025-12-05 01:39:45.368	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmis762cb01uyk1pyf7x6jkz9	2025-12-05 01:39:45.371	SALES_OUT	5	117	112	Invoice: cmis762bx01uqk1pyild9uh31	Pengurangan stok untuk pembuatan invoice	2025-12-05 01:39:45.371	2025-12-05 01:39:45.371	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmis76ay301v6k1pyowqb63qr	2025-12-05 01:39:56.523	SALES_OUT	3	46	43	Invoice: cmis76axy01v0k1pyceyi5mw3	Pengurangan stok untuk pembuatan invoice	2025-12-05 01:39:56.523	2025-12-05 01:39:56.523	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmis76ay501v8k1pyxouq6ccw	2025-12-05 01:39:56.526	SALES_OUT	5	135	130	Invoice: cmis76axy01v0k1pyceyi5mw3	Pengurangan stok untuk pembuatan invoice	2025-12-05 01:39:56.526	2025-12-05 01:39:56.526	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmis76g3j01vek1py9oqpr04y	2025-12-05 01:40:03.2	SALES_OUT	20	130	110	Invoice: cmis76g3f01vak1pyhue77jip	Pengurangan stok untuk pembuatan invoice	2025-12-05 01:40:03.2	2025-12-05 01:40:03.2	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmis76lty01vkk1pyyh1h01q1	2025-12-05 01:40:10.631	SALES_OUT	2	63	61	Invoice: cmis76ltv01vgk1pymw4trhv1	Pengurangan stok untuk pembuatan invoice	2025-12-05 01:40:10.631	2025-12-05 01:40:10.631	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmisd09im01vqk1py0f91kqo1	2025-12-05 04:23:12.43	PRODUCTION_IN	35	110	145	Productions Log #cmisd09hk01vmk1pymhzmic3g	\N	2025-12-05 04:23:12.43	2025-12-05 04:23:12.43	cmgn5psn6000jk1ym0nm9ul1z	warehouse123	\N	\N	\N	cmisd09i201vok1pyk8p66fe2	\N
cmiskpyti01vyk1pyxkr14ezs	2025-12-05 07:59:08.933	ADJUSTMENT_OUT	2	43	41	Stock Management #cmiskpysq01vuk1pye72y0gsu	\N	2025-12-05 07:59:08.933	2025-12-05 07:59:08.933	cmgn5qru0000lk1ymo5dieyhf	warehouse123	\N	cmiskpytb01vwk1pyvhm3kucz	\N	\N	\N
cmisks2vn01w4k1pyifddu86r	2025-12-05 08:00:47.507	ADJUSTMENT_OUT	93	145	52	Stock Management #cmisks2vh01w0k1py0b2qaoli	\N	2025-12-05 08:00:47.507	2025-12-05 08:00:47.507	cmgn5psn6000jk1ym0nm9ul1z	warehouse123	\N	cmisks2vm01w2k1py89ho6l5g	\N	\N	\N
cmisktqyx01wak1pyzwxsv57t	2025-12-05 08:02:05.385	ADJUSTMENT_OUT	51	112	61	Stock Management #cmisktqys01w6k1py9xblscvd	\N	2025-12-05 08:02:05.385	2025-12-05 08:02:05.385	cmgn5lj74000fk1ymc1j8l0b1	warehouse123	\N	cmisktqyv01w8k1pylazsi4rx	\N	\N	\N
cmiskuz2w01wgk1pyuy3lyyxs	2025-12-05 08:03:02.552	ADJUSTMENT_OUT	5	61	56	Stock Management #cmiskuz2r01wck1pyc3tijyxz	\N	2025-12-05 08:03:02.552	2025-12-05 08:03:02.552	cmgn5k1ih000dk1ymqh1dgf3w	warehouse123	\N	cmiskuz2u01wek1py0w1u55kn	\N	\N	\N
cmiskw72w01wmk1py694xwlrd	2025-12-05 08:03:59.576	ADJUSTMENT_OUT	1	8	7	Stock Management #cmiskw72s01wik1pyed9znq9w	\N	2025-12-05 08:03:59.576	2025-12-05 08:03:59.576	cmgn5ikqi000bk1ymn8dmgore	warehouse123	\N	cmiskw72v01wkk1py90w5toxq	\N	\N	\N
cmitm2umu000lk1q3g6019dvz	2025-12-06 01:24:55.83	SALES_OUT	50	52	2	Invoice: cmitm2umj000hk1q3t6fyvmf3	Pengurangan stok untuk pembuatan invoice	2025-12-06 01:24:55.83	2025-12-06 01:24:55.83	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmitm415f000nk1q36drb3x3n	2025-12-06 01:25:50.932	RETURN_IN	50	2	52	Pembatalan Invoice: cmitm2umj000hk1q3t6fyvmf3	Pemulihan stok karena pembatalan invoice	2025-12-06 01:25:50.932	2025-12-06 01:25:50.932	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmitm49br0011k1q3bzu9vevo	2025-12-06 01:26:01.528	SALES_OUT	30	61	31	Invoice: cmitm49a1000pk1q3ybh02amb	Pengurangan stok untuk pembuatan invoice	2025-12-06 01:26:01.528	2025-12-06 01:26:01.528	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmitm49bv0013k1q3e1ph2zku	2025-12-06 01:26:01.532	SALES_OUT	7	7	0	Invoice: cmitm49a1000pk1q3ybh02amb	Pengurangan stok untuk pembuatan invoice	2025-12-06 01:26:01.532	2025-12-06 01:26:01.532	cmgn5ikqi000bk1ymn8dmgore	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmitm49bz0015k1q35y77l3ue	2025-12-06 01:26:01.535	SALES_OUT	1	41	40	Invoice: cmitm49a1000pk1q3ybh02amb	Pengurangan stok untuk pembuatan invoice	2025-12-06 01:26:01.535	2025-12-06 01:26:01.535	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmitm49eb0017k1q3w5tyqc22	2025-12-06 01:26:01.619	SALES_OUT	20	52	32	Invoice: cmitm49a1000pk1q3ybh02amb	Pengurangan stok untuk pembuatan invoice	2025-12-06 01:26:01.619	2025-12-06 01:26:01.619	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmitm49em0019k1q3amdal7gl	2025-12-06 01:26:01.63	SALES_OUT	5	56	51	Invoice: cmitm49a1000pk1q3ybh02amb	Pengurangan stok untuk pembuatan invoice	2025-12-06 01:26:01.63	2025-12-06 01:26:01.63	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmitm4p7s001fk1q3a4380f2l	2025-12-06 01:26:22.121	SALES_OUT	30	31	1	Invoice: cmitm4p59001bk1q3yvzjyz3n	Pengurangan stok untuk pembuatan invoice	2025-12-06 01:26:22.121	2025-12-06 01:26:22.121	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmitm5u9s001lk1q3j7h522a8	2025-12-06 01:27:15.329	SALES_OUT	10	40	30	Invoice: cmitm5u9l001hk1q3lahysb50	Pengurangan stok untuk pembuatan invoice	2025-12-06 01:27:15.329	2025-12-06 01:27:15.329	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiwgnmsb0005k17n73cx5s44	2025-12-08 01:16:26.267	ADJUSTMENT_IN	90	1	91	Stock Management #cmiwgnmrg0001k17npebd86eo	\N	2025-12-08 01:16:26.267	2025-12-08 01:16:26.267	cmgn5lj74000fk1ymc1j8l0b1	warehouse123	\N	cmiwgnms70003k17n5x60n7mu	\N	\N	\N
cmiwgp10h000bk17nw2ojjlcz	2025-12-08 01:17:31.361	ADJUSTMENT_OUT	1	32	31	Stock Management #cmiwgp0zf0007k17n0721y99w	\N	2025-12-08 01:17:31.361	2025-12-08 01:17:31.361	cmgn5psn6000jk1ym0nm9ul1z	warehouse123	\N	cmiwgp0zh0009k17nqy20zqzg	\N	\N	\N
cmiwgrmo3000nk17nso93snft	2025-12-08 01:19:32.739	ADJUSTMENT_OUT	90	121	31	Stock Management #cmiwgrmny000jk17no8bcarpa	\N	2025-12-08 01:19:32.739	2025-12-08 01:19:32.739	cmgn5psn6000jk1ym0nm9ul1z	warehouse123	\N	cmiwgrmo1000lk17ndsysyvg9	\N	\N	\N
cmiwgsvzy000tk17natozrutn	2025-12-08 01:20:31.486	ADJUSTMENT_IN	7	30	37	Stock Management #cmiwgsvzv000pk17nntrbensg	\N	2025-12-08 01:20:31.486	2025-12-08 01:20:31.486	cmgn5qru0000lk1ymo5dieyhf	warehouse123	\N	cmiwgsvzx000rk17nqdoxop4o	\N	\N	\N
cmiwgv0pg000zk17nfdv9ek4k	2025-12-08 01:22:10.9	PRODUCTION_IN	8	37	45	Productions Log #cmiwgv0pc000vk17n9cqwfm4o	\N	2025-12-08 01:22:10.9	2025-12-08 01:22:10.9	cmgn5qru0000lk1ymo5dieyhf	warehouse123	\N	\N	\N	cmiwgv0pe000xk17n25ua9kr7	\N
cmiwgvt5s0015k17n881f27i7	2025-12-08 01:22:47.776	ADJUSTMENT_OUT	7	45	38	Stock Management #cmiwgvt5m0011k17n7w23lp4w	\N	2025-12-08 01:22:47.776	2025-12-08 01:22:47.776	cmgn5qru0000lk1ymo5dieyhf	warehouse123	\N	cmiwgvt5p0013k17nhwojx78s	\N	\N	\N
cmiwgylij001hk17nzyeggk0q	2025-12-08 01:24:57.835	PRODUCTION_IN	90	-59	31	Productions Log #cmiwgylif001dk17n27tec3n3	\N	2025-12-08 01:24:57.835	2025-12-08 01:24:57.835	cmgn5psn6000jk1ym0nm9ul1z	warehouse123	\N	\N	\N	cmiwgylih001fk17n7jt40eze	\N
cmiwh9y3h002ek17n8vuoblyt	2025-12-08 01:33:47.357	SALES_OUT	2	31	29	Invoice: cmiwh9y39002ak17nvz4bwlkz	Pengurangan stok untuk pembuatan invoice	2025-12-08 01:33:47.357	2025-12-08 01:33:47.357	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiwharwj002kk17na2yb7luf	2025-12-08 01:34:25.987	SALES_OUT	2	91	89	Invoice: cmiwharwf002gk17n90zpxjxq	Pengurangan stok untuk pembuatan invoice	2025-12-08 01:34:25.987	2025-12-08 01:34:25.987	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiwhb26l002qk17n16pz7wx8	2025-12-08 01:34:39.309	SALES_OUT	2	38	36	Invoice: cmiwhb26g002mk17n017cnf2r	Pengurangan stok untuk pembuatan invoice	2025-12-08 01:34:39.309	2025-12-08 01:34:39.309	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiwhb98a0030k17nonbzvqla	2025-12-08 01:34:48.442	SALES_OUT	5	36	31	Invoice: cmiwhb95t002sk17n97rdcmbt	Pengurangan stok untuk pembuatan invoice	2025-12-08 01:34:48.442	2025-12-08 01:34:48.442	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiwhb98d0032k17npxh9xsxg	2025-12-08 01:34:48.445	SALES_OUT	2	29	27	Invoice: cmiwhb95t002sk17n97rdcmbt	Pengurangan stok untuk pembuatan invoice	2025-12-08 01:34:48.445	2025-12-08 01:34:48.445	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiwhb98f0034k17nwyffvzdt	2025-12-08 01:34:48.447	SALES_OUT	1	51	50	Invoice: cmiwhb95t002sk17n97rdcmbt	Pengurangan stok untuk pembuatan invoice	2025-12-08 01:34:48.447	2025-12-08 01:34:48.447	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiwhbpyg003ak17n9kfyasym	2025-12-08 01:35:10.121	SALES_OUT	10	89	79	Invoice: cmiwhbpyc0036k17ncm63vp32	Pengurangan stok untuk pembuatan invoice	2025-12-08 01:35:10.121	2025-12-08 01:35:10.121	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiwhbwcy003ik17n2nggfnr8	2025-12-08 01:35:18.419	SALES_OUT	5	31	26	Invoice: cmiwhbwcu003ck17nk5lazzwv	Pengurangan stok untuk pembuatan invoice	2025-12-08 01:35:18.419	2025-12-08 01:35:18.419	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiwhbwdk003kk17neo6lc0xm	2025-12-08 01:35:18.44	SALES_OUT	10	79	69	Invoice: cmiwhbwcu003ck17nk5lazzwv	Pengurangan stok untuk pembuatan invoice	2025-12-08 01:35:18.44	2025-12-08 01:35:18.44	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiwhn55j003xk17n0yvoagqk	2025-12-08 01:44:03.032	SALES_OUT	10	26	16	Invoice: cmiwhn55c003tk17njzkubhgg	Pengurangan stok untuk pembuatan invoice	2025-12-08 01:44:03.032	2025-12-08 01:44:03.032	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiwi4hzh0048k17n0b1tg4ce	2025-12-08 01:57:32.813	SALES_OUT	27	27	0	Invoice: cmiwi4hx30044k17n8g8qamsp	Pengurangan stok untuk pembuatan invoice	2025-12-08 01:57:32.813	2025-12-08 01:57:32.813	cmgn5psn6000jk1ym0nm9ul1z	owner123	\N	\N	\N	\N	\N
cmiwiv50q004jk17n606f374e	2025-12-08 02:18:15.723	SALES_OUT	3	16	13	Invoice: cmiwiv50j004fk17npp0toy3w	Pengurangan stok untuk pembuatan invoice	2025-12-08 02:18:15.723	2025-12-08 02:18:15.723	cmgn5qru0000lk1ymo5dieyhf	owner123	\N	\N	\N	\N	\N
cmixw1ips000gk1kvn8xpuml5	2025-12-09 01:14:54.399	SALES_OUT	15	69	54	Invoice: cmixw1i96000ck1kvzss8e50k	Pengurangan stok untuk pembuatan invoice	2025-12-09 01:14:54.399	2025-12-09 01:14:54.399	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmixw218g000mk1kvi4ue3ps5	2025-12-09 01:15:18.592	SALES_OUT	1	54	53	Invoice: cmixw2107000ik1kvtlc004nv	Pengurangan stok untuk pembuatan invoice	2025-12-09 01:15:18.592	2025-12-09 01:15:18.592	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmixw2vhb000sk1kvuqd5u7qm	2025-12-09 01:15:57.792	SALES_OUT	10	50	40	Invoice: cmixw2v0m000ok1kvl5z8q4ej	Pengurangan stok untuk pembuatan invoice	2025-12-09 01:15:57.792	2025-12-09 01:15:57.792	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmixwf9p9000yk1kvrejmbsvl	2025-12-09 01:25:36.094	ADJUSTMENT_IN	3	40	43	Stock Management #cmixwf935000uk1kvailg17bk	\N	2025-12-09 01:25:36.094	2025-12-09 01:25:36.094	cmgn5k1ih000dk1ymqh1dgf3w	warehouse123	\N	cmixwf9mc000wk1kvjw91a30d	\N	\N	\N
cmixwgq8s0019k1kvqt8kb4q4	2025-12-09 01:26:44.188	SALES_OUT	8	43	35	Invoice: cmixwgpxt0015k1kvvca4cbs9	Pengurangan stok untuk pembuatan invoice	2025-12-09 01:26:44.188	2025-12-09 01:26:44.188	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmixwna1r001uk1kv706yz15s	2025-12-09 01:31:49.791	SALES_OUT	1	53	52	Invoice: cmixwn9qo001mk1kv4krvyl7s	Pengurangan stok untuk pembuatan invoice	2025-12-09 01:31:49.791	2025-12-09 01:31:49.791	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmixwna7b001wk1kve69q8epm	2025-12-09 01:31:49.991	SALES_OUT	1	13	12	Invoice: cmixwn9qo001mk1kv4krvyl7s	Pengurangan stok untuk pembuatan invoice	2025-12-09 01:31:49.991	2025-12-09 01:31:49.991	cmgn5qru0000lk1ymo5dieyhf	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmixwnact001yk1kv5eudq75q	2025-12-09 01:31:50.19	SALES_OUT	2	35	33	Invoice: cmixwn9qo001mk1kv4krvyl7s	Pengurangan stok untuk pembuatan invoice	2025-12-09 01:31:50.19	2025-12-09 01:31:50.19	cmgn5k1ih000dk1ymqh1dgf3w	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmiycg8cc003wk1kv3xhmwdpn	2025-12-09 08:54:14.844	PRODUCTION_IN	151	0	151	Productions Log #cmiycg8bp003sk1kv20g0fnrh	\N	2025-12-09 08:54:14.844	2025-12-09 08:54:14.844	cmgn5psn6000jk1ym0nm9ul1z	warehouse123	\N	\N	\N	cmiycg8c4003uk1kvfry6wghq	\N
cmiyci0ne0042k1kvgqj4u9nl	2025-12-09 08:55:38.187	ADJUSTMENT_OUT	1	52	51	Stock Management #cmiyci0n4003yk1kvkvr3b431	\N	2025-12-09 08:55:38.187	2025-12-09 08:55:38.187	cmgn5lj74000fk1ymc1j8l0b1	warehouse123	\N	cmiyci0na0040k1kv7fq6ltbo	\N	\N	\N
cmiyck1570048k1kvzhdrj18j	2025-12-09 08:57:12.139	ADJUSTMENT_OUT	2	33	31	Stock Management #cmiyck1520044k1kv8m0xk3y8	\N	2025-12-09 08:57:12.139	2025-12-09 08:57:12.139	cmgn5k1ih000dk1ymqh1dgf3w	warehouse123	\N	cmiyck1550046k1kvfse4w9hm	\N	\N	\N
cmizg1bdt0005k1a6m9u6fvsv	2025-12-10 03:22:23.586	SALES_OUT	40	151	111	Invoice: cmizg1bdh0001k1a6fhpm4w15	Pengurangan stok untuk pembuatan invoice	2025-12-10 03:22:23.586	2025-12-10 03:22:23.586	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmizg1g1a000bk1a6bkj8w665	2025-12-10 03:22:29.615	SALES_OUT	100	111	11	Invoice: cmizg1g170007k1a6nqqd9xm7	Pengurangan stok untuk pembuatan invoice	2025-12-10 03:22:29.615	2025-12-10 03:22:29.615	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmizg1j4t000jk1a63okgovzv	2025-12-10 03:22:33.629	SALES_OUT	1	11	10	Invoice: cmizg1j4p000dk1a661y352qi	Pengurangan stok untuk pembuatan invoice	2025-12-10 03:22:33.629	2025-12-10 03:22:33.629	cmgn5psn6000jk1ym0nm9ul1z	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmizg1j4v000lk1a6rkqvbik8	2025-12-10 03:22:33.631	SALES_OUT	2	51	49	Invoice: cmizg1j4p000dk1a661y352qi	Pengurangan stok untuk pembuatan invoice	2025-12-10 03:22:33.631	2025-12-10 03:22:33.631	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
cmizg1mqb000rk1a6wo500adx	2025-12-10 03:22:38.292	SALES_OUT	20	49	29	Invoice: cmizg1mq8000nk1a6c66o8neg	Pengurangan stok untuk pembuatan invoice	2025-12-10 03:22:38.292	2025-12-10 03:22:38.292	cmgn5lj74000fk1ymc1j8l0b1	cmgm4ago20006k1ymx544a6mu	\N	\N	\N	\N	\N
\.


--
-- Data for Name: stock_opname_items; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.stock_opname_items (id, "systemStock", "physicalStock", difference, "opnameId", "productId", notes) FROM stdin;
\.


--
-- Data for Name: stock_opnames; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.stock_opnames (id, "opnameDate", status, notes, "conductedById", code) FROM stdin;
\.


--
-- Data for Name: stores; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.stores (id, name, address, city, phone, latitude, longitude, "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: swap_details; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.swap_details (id, "swapId", "oldItemId", "replacementItemId", "oldItemCogs", "replacementItemCogs", "oldItemQuantity", "replacementItemQuantity", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: swaps; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.swaps (id, "invoiceId", "swapDate", status, notes, difference, "baseTotal", "createdAt", "updatedAt", "createdBy", code) FROM stdin;
\.


--
-- Data for Name: taxes; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.taxes (id, nominal, notes, "createdAt", "updatedAt", "isActive") FROM stdin;
cmgn57d2e0007k1ym2c6qcxtd	11	\N	2025-10-12 03:26:31.142	2025-10-12 03:26:31.142	t
\.


--
-- Data for Name: transaction_items; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.transaction_items (id, description, quantity, price, "totalPrice", "transactionId") FROM stdin;
cminx83kv017yk1pyd6m1u34p	bensin box 	1	200000	200000	cminx83kv017xk1pywy3k0wgh
cminx9khx0180k1py1ih1coz5	biaya pengambilan botol ke KMS	1	280000	280000	cminx9khx017zk1pyxqw9a27i
cminxity50184k1pynn3zk9ta	foto & video produk	1	3499999.98	3499999.98	cminxity50183k1py3n4h3gld
cminxk8do0186k1pyu3bmmhaa	bensin box 	1	300000	300000	cminxk8do0185k1pyvywv5cr7
cmio24rwn019uk1pydujry5n6	ongkir HAP	5000	100	500000	cmio24rwn019tk1py482e7zk6
cmiqtr93f01nhk1py5k7njx7j	dana sosial HM Jaya Berkah	1	560000	560000	cmiqtr93f01ngk1pyj612q0a4
cmiwlnasd004zk17ncuoky4kb	bensin box 	1	200000	200000	cmiwlnasd004yk17nox3zygy6
cmiwlo1x30051k17nnmz5j6tt	bensin box 	1	300000	300000	cmiwlo1x30050k17neqk2qk0d
cmiwlqd2h0053k17n7jmyoobr	biaya pembaruan izin edar refill 900ml	1	3000000	3000000	cmiwlqd2h0052k17ny5g92r8p
cmiwlsfnp0055k17nxk7nev1g	biaya bensin sales 	4	100000	400000	cmiwlsfnp0054k17nz9odl3s2
cmiwlu56v0057k17nfplpic9c	las meja dan pagar	1	100000	100000	cmiwlu56u0056k17n6hnhn4c6
cmiwlv5aj0059k17nisldxx6y	Etoll pengambilan sticker 	1	49999.98	49999.98	cmiwlv5aj0058k17nnbmbnu4a
cmiwlwaba005bk17nutg5o269	fotocopy berkas untuk ke polres sampang	1	21999.99	21999.99	cmiwlwaba005ak17nhmnmir6a
cmiwlxj9u005dk17nln600u06	cleaning tangki dan mesin	3	35000	105000	cmiwlxj9u005ck17n4asp8ib6
cmiwlyipg005fk17ngnd2vgtq	upah rifki pengganti makin 2 hr	2	50000	100000	cmiwlyipg005ek17nkehv4khn
\.


--
-- Data for Name: transactions; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.transactions (id, "transactionDate", type, amount, description, category, reference, "createdAt", "updatedAt", "userId") FROM stdin;
cmhvhto95000sk1gw1n5hppoq	2025-11-12 00:00:00	EXPENSE	1480000	ganti ban dan spooring	Transport	\N	2025-11-12 04:21:39.21	2025-11-12 04:21:39.21	\N
cmhyiwm2w00awk1gw44jygpvw	2025-11-14 00:00:00	EXPENSE	200000	bensin box	Operasional	\N	2025-11-14 07:15:14.504	2025-11-14 07:15:14.504	\N
cmhyiy6zb00axk1gwppmavbko	2025-11-14 00:00:00	EXPENSE	6200000	ongkir dan biaya pembelian jerigen	Bahan Baku	\N	2025-11-14 07:16:28.247	2025-11-14 07:16:28.247	\N
cmhyiywn900ayk1gwwxeelgd0	2025-11-14 00:00:00	EXPENSE	8250000	angsuran bank jatim KUR	Lain-lain	\N	2025-11-14 07:17:01.509	2025-11-14 07:17:01.509	\N
cmhyizlbk00azk1gwb1ko42tg	2025-11-14 00:00:00	EXPENSE	1000000	Ridok cashbon 	Lain-lain	\N	2025-11-14 07:17:33.488	2025-11-14 07:17:33.488	\N
cmiil4ju600x4k1pyn06i47dc	2025-11-28 00:00:00	EXPENSE	200000	bensin box	Transport	\N	2025-11-28 08:12:47.598	2025-11-28 08:12:47.598	\N
cminx83kv017xk1pywy3k0wgh	2025-12-01 00:00:00	EXPENSE	200000	bensin box 	Transport	5460106	2025-12-02 01:50:19.423	2025-12-02 01:50:19.423	\N
cminx9khx017zk1pyxqw9a27i	2025-12-01 00:00:00	EXPENSE	280000	biaya pengambilan botol ke KMS	Operasional	\N	2025-12-02 01:51:28.005	2025-12-02 01:51:28.005	\N
cminxity50183k1py3n4h3gld	2025-12-01 00:00:00	EXPENSE	3499999.98	Biaya foto dan video produk	Lain-lain	\N	2025-12-02 01:58:40.157	2025-12-02 01:58:40.157	\N
cminxk8do0185k1pyvywv5cr7	2025-12-02 00:00:00	EXPENSE	300000	biaya bensin box untuk negefulin 	Transport	\N	2025-12-02 01:59:45.516	2025-12-02 01:59:45.516	\N
cmio24rwn019tk1py482e7zk6	2025-12-01 00:00:00	EXPENSE	500000	ongkir HAP	Lain-lain	\N	2025-12-02 04:07:42.407	2025-12-02 04:07:42.407	\N
cmiqtr93f01ngk1pyj612q0a4	2025-12-04 00:00:00	EXPENSE	560000	dana sosial HM Jaya Berkah	Lain-lain	\N	2025-12-04 02:36:33.099	2025-12-04 02:36:33.099	\N
cmiwlnasd004yk17nox3zygy6	2025-12-05 00:00:00	EXPENSE	200000	bensin box	Transport	\N	2025-12-08 03:36:08.796	2025-12-08 03:36:08.796	\N
cmiwlo1x30050k17neqk2qk0d	2025-12-06 00:00:00	EXPENSE	300000	bensin box	Transport	\N	2025-12-08 03:36:43.959	2025-12-08 03:36:43.959	\N
cmiwlqd2h0052k17ny5g92r8p	2025-12-04 00:00:00	EXPENSE	3000000	biaya pembaruan izin edar refill 900 ml	Lain-lain	\N	2025-12-08 03:38:31.648	2025-12-08 03:38:31.648	\N
cmiwlsfnp0054k17nz9odl3s2	2025-12-08 00:00:00	EXPENSE	400000	biaya bensin sales 	Gaji & Tunjangan	\N	2025-12-08 03:40:08.389	2025-12-08 03:40:08.389	\N
cmiwlu56u0056k17n6hnhn4c6	2025-12-06 00:00:00	EXPENSE	100000	las meja dan pagar	Lain-lain	\N	2025-12-08 03:41:28.134	2025-12-08 03:41:28.134	\N
cmiwlv5aj0058k17nnbmbnu4a	2025-12-06 00:00:00	EXPENSE	49999.98	Etoll pdengambilan sticker	Operasional	\N	2025-12-08 03:42:14.923	2025-12-08 03:42:14.923	\N
cmiwlwaba005ak17nhmnmir6a	2025-12-08 00:00:00	EXPENSE	21999.99	Fotocopy berkah untuk ke polres sampang	Lain-lain	\N	2025-12-08 03:43:08.086	2025-12-08 03:43:08.086	\N
cmiwlxj9u005ck17n4asp8ib6	2025-12-07 00:00:00	EXPENSE	105000	cleaning tangki dan mesin	Lain-lain	\N	2025-12-08 03:44:06.354	2025-12-08 03:44:06.354	\N
cmiwlyipg005ek17nkehv4khn	2025-12-08 00:00:00	EXPENSE	100000	upah rifki pengganti makin 2 hari	Gaji & Tunjangan	\N	2025-12-08 03:44:52.275	2025-12-08 03:44:52.275	\N
\.


--
-- Data for Name: user_notifications; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.user_notifications (id, "isRead", "readAt", "createdAt", "userId", "notificationId") FROM stdin;
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: indana
--

COPY public.users (id, email, name, password, role, phone, address, "isActive", "createdAt", "updatedAt") FROM stdin;
owner123	owner@indana.com	Owner User	password123	OWNER	+62812345678	Jakarta	t	2025-10-11 10:04:21.737	2025-10-11 10:04:21.734
admin123	admin@indana.com	Admin User	password123	ADMIN	+62812345679	Jakarta	t	2025-10-11 10:04:21.743	2025-10-11 10:04:21.734
warehouse123	warehouse@indana.com	Warehouse User	password123	WAREHOUSE	+62812345680	Jakarta	t	2025-10-11 10:04:21.746	2025-10-11 10:04:21.734
sales123	sales@indana.com	Sales User	password123	SALES	+62812345681	Jakarta	t	2025-10-11 10:04:21.748	2025-10-11 10:04:21.734
helper123	helper@indana.com	Helper User	password123	HELPER	+62812345682	Jakarta	t	2025-10-11 10:04:21.752	2025-10-11 10:04:21.734
keuangan123	keuangan@indana.com	Keuangan User	password123	KEUANGAN	+62812345683	Jakarta	t	2025-10-11 10:04:21.756	2025-10-11 10:04:21.734
cmgm469pa0000k1ymivr9ihpj	faisal@gmail.com	 Faisal	sales123	SALES	\N	\N	t	2025-10-11 10:09:54.335	2025-10-11 10:09:54.335
cmgm46vmj0001k1ymlswtaj4j	apriadi@gmail.com	Apriadi	sales123	SALES	\N	\N	t	2025-10-11 10:10:22.747	2025-10-11 10:10:22.747
cmgm4ago20006k1ymx544a6mu	aka@gmail.com	Aka	admin123	ADMIN	\N	\N	t	2025-10-11 10:13:09.986	2025-10-11 10:13:09.986
cmgm48o4n0004k1ymnqg3muxa	makin@gmail.com	Makin	helper123	HELPER	\N	\N	t	2025-10-11 10:11:46.343	2025-10-16 02:23:07.211
cmgm49o7d0005k1ym45qi2n13	ridhoi@gmail.com	Ridhoi	gudang123	WAREHOUSE	\N	\N	t	2025-10-11 10:12:33.097	2025-11-15 00:32:47.008
\.


--
-- Name: _prisma_migrations _prisma_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public._prisma_migrations
    ADD CONSTRAINT _prisma_migrations_pkey PRIMARY KEY (id);


--
-- Name: categories categories_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_pkey PRIMARY KEY (id);


--
-- Name: company_profiles company_profiles_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.company_profiles
    ADD CONSTRAINT company_profiles_pkey PRIMARY KEY (id);


--
-- Name: company_targets company_targets_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.company_targets
    ADD CONSTRAINT company_targets_pkey PRIMARY KEY (id);


--
-- Name: credit_note_lines credit_note_lines_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.credit_note_lines
    ADD CONSTRAINT credit_note_lines_pkey PRIMARY KEY (id);


--
-- Name: credit_notes credit_notes_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.credit_notes
    ADD CONSTRAINT credit_notes_pkey PRIMARY KEY (id);


--
-- Name: customer_visits customer_visits_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.customer_visits
    ADD CONSTRAINT customer_visits_pkey PRIMARY KEY (id);


--
-- Name: customers customers_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.customers
    ADD CONSTRAINT customers_pkey PRIMARY KEY (id);


--
-- Name: deliveries deliveries_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.deliveries
    ADD CONSTRAINT deliveries_pkey PRIMARY KEY (id);


--
-- Name: delivery_items delivery_items_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.delivery_items
    ADD CONSTRAINT delivery_items_pkey PRIMARY KEY (id);


--
-- Name: delivery_notes delivery_notes_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.delivery_notes
    ADD CONSTRAINT delivery_notes_pkey PRIMARY KEY (id);


--
-- Name: expense_items expense_items_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.expense_items
    ADD CONSTRAINT expense_items_pkey PRIMARY KEY (id);


--
-- Name: expenses expenses_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.expenses
    ADD CONSTRAINT expenses_pkey PRIMARY KEY (id);


--
-- Name: field_visits field_visits_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.field_visits
    ADD CONSTRAINT field_visits_pkey PRIMARY KEY (id);


--
-- Name: invoice_items invoice_items_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.invoice_items
    ADD CONSTRAINT invoice_items_pkey PRIMARY KEY (id);


--
-- Name: invoices invoices_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.invoices
    ADD CONSTRAINT invoices_pkey PRIMARY KEY (id);


--
-- Name: management_stock_items management_stock_items_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.management_stock_items
    ADD CONSTRAINT management_stock_items_pkey PRIMARY KEY (id);


--
-- Name: management_stocks management_stocks_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.management_stocks
    ADD CONSTRAINT management_stocks_pkey PRIMARY KEY (id);


--
-- Name: notifications notifications_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.notifications
    ADD CONSTRAINT notifications_pkey PRIMARY KEY (id);


--
-- Name: order_items order_items_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_pkey PRIMARY KEY (id);


--
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (id);


--
-- Name: payments payments_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_pkey PRIMARY KEY (id);


--
-- Name: production_log_items production_log_items_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.production_log_items
    ADD CONSTRAINT production_log_items_pkey PRIMARY KEY (id);


--
-- Name: production_logs production_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.production_logs
    ADD CONSTRAINT production_logs_pkey PRIMARY KEY (id);


--
-- Name: products products_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY (id);


--
-- Name: purchase_order_items purchase_order_items_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.purchase_order_items
    ADD CONSTRAINT purchase_order_items_pkey PRIMARY KEY (id);


--
-- Name: purchase_orders purchase_orders_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.purchase_orders
    ADD CONSTRAINT purchase_orders_pkey PRIMARY KEY (id);


--
-- Name: sales_return_items sales_return_items_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.sales_return_items
    ADD CONSTRAINT sales_return_items_pkey PRIMARY KEY (id);


--
-- Name: sales_returns sales_returns_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.sales_returns
    ADD CONSTRAINT sales_returns_pkey PRIMARY KEY (id);


--
-- Name: sales_targets sales_targets_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.sales_targets
    ADD CONSTRAINT sales_targets_pkey PRIMARY KEY (id);


--
-- Name: settings settings_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.settings
    ADD CONSTRAINT settings_pkey PRIMARY KEY (id);


--
-- Name: stock_movements stock_movements_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.stock_movements
    ADD CONSTRAINT stock_movements_pkey PRIMARY KEY (id);


--
-- Name: stock_opname_items stock_opname_items_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.stock_opname_items
    ADD CONSTRAINT stock_opname_items_pkey PRIMARY KEY (id);


--
-- Name: stock_opnames stock_opnames_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.stock_opnames
    ADD CONSTRAINT stock_opnames_pkey PRIMARY KEY (id);


--
-- Name: stores stores_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.stores
    ADD CONSTRAINT stores_pkey PRIMARY KEY (id);


--
-- Name: swap_details swap_details_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.swap_details
    ADD CONSTRAINT swap_details_pkey PRIMARY KEY (id);


--
-- Name: swaps swaps_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.swaps
    ADD CONSTRAINT swaps_pkey PRIMARY KEY (id);


--
-- Name: taxes taxes_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.taxes
    ADD CONSTRAINT taxes_pkey PRIMARY KEY (id);


--
-- Name: transaction_items transaction_items_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.transaction_items
    ADD CONSTRAINT transaction_items_pkey PRIMARY KEY (id);


--
-- Name: transactions transactions_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.transactions
    ADD CONSTRAINT transactions_pkey PRIMARY KEY (id);


--
-- Name: user_notifications user_notifications_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.user_notifications
    ADD CONSTRAINT user_notifications_pkey PRIMARY KEY (id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: categories_code_key; Type: INDEX; Schema: public; Owner: indana
--

CREATE UNIQUE INDEX categories_code_key ON public.categories USING btree (code);


--
-- Name: company_profiles_code_key; Type: INDEX; Schema: public; Owner: indana
--

CREATE UNIQUE INDEX company_profiles_code_key ON public.company_profiles USING btree (code);


--
-- Name: company_targets_targetPeriod_targetType_key; Type: INDEX; Schema: public; Owner: indana
--

CREATE UNIQUE INDEX "company_targets_targetPeriod_targetType_key" ON public.company_targets USING btree ("targetPeriod", "targetType");


--
-- Name: credit_notes_creditNoteNo_key; Type: INDEX; Schema: public; Owner: indana
--

CREATE UNIQUE INDEX "credit_notes_creditNoteNo_key" ON public.credit_notes USING btree ("creditNoteNo");


--
-- Name: customers_code_key; Type: INDEX; Schema: public; Owner: indana
--

CREATE UNIQUE INDEX customers_code_key ON public.customers USING btree (code);


--
-- Name: deliveries_code_key; Type: INDEX; Schema: public; Owner: indana
--

CREATE UNIQUE INDEX deliveries_code_key ON public.deliveries USING btree (code);


--
-- Name: delivery_items_deliveryId_invoiceItemId_key; Type: INDEX; Schema: public; Owner: indana
--

CREATE UNIQUE INDEX "delivery_items_deliveryId_invoiceItemId_key" ON public.delivery_items USING btree ("deliveryId", "invoiceItemId");


--
-- Name: delivery_notes_code_key; Type: INDEX; Schema: public; Owner: indana
--

CREATE UNIQUE INDEX delivery_notes_code_key ON public.delivery_notes USING btree (code);


--
-- Name: delivery_notes_invoiceId_key; Type: INDEX; Schema: public; Owner: indana
--

CREATE UNIQUE INDEX "delivery_notes_invoiceId_key" ON public.delivery_notes USING btree ("invoiceId");


--
-- Name: expenses_code_key; Type: INDEX; Schema: public; Owner: indana
--

CREATE UNIQUE INDEX expenses_code_key ON public.expenses USING btree (code);


--
-- Name: invoices_code_key; Type: INDEX; Schema: public; Owner: indana
--

CREATE UNIQUE INDEX invoices_code_key ON public.invoices USING btree (code);


--
-- Name: invoices_purchaseOrderId_key; Type: INDEX; Schema: public; Owner: indana
--

CREATE UNIQUE INDEX "invoices_purchaseOrderId_key" ON public.invoices USING btree ("purchaseOrderId");


--
-- Name: management_stocks_code_key; Type: INDEX; Schema: public; Owner: indana
--

CREATE UNIQUE INDEX management_stocks_code_key ON public.management_stocks USING btree (code);


--
-- Name: orders_orderNumber_key; Type: INDEX; Schema: public; Owner: indana
--

CREATE UNIQUE INDEX "orders_orderNumber_key" ON public.orders USING btree ("orderNumber");


--
-- Name: payments_paymentCode_key; Type: INDEX; Schema: public; Owner: indana
--

CREATE UNIQUE INDEX "payments_paymentCode_key" ON public.payments USING btree ("paymentCode");


--
-- Name: production_logs_code_key; Type: INDEX; Schema: public; Owner: indana
--

CREATE UNIQUE INDEX production_logs_code_key ON public.production_logs USING btree (code);


--
-- Name: products_code_key; Type: INDEX; Schema: public; Owner: indana
--

CREATE UNIQUE INDEX products_code_key ON public.products USING btree (code);


--
-- Name: purchase_orders_code_key; Type: INDEX; Schema: public; Owner: indana
--

CREATE UNIQUE INDEX purchase_orders_code_key ON public.purchase_orders USING btree (code);


--
-- Name: sales_targets_userId_targetPeriod_key; Type: INDEX; Schema: public; Owner: indana
--

CREATE UNIQUE INDEX "sales_targets_userId_targetPeriod_key" ON public.sales_targets USING btree ("userId", "targetPeriod");


--
-- Name: settings_key_key; Type: INDEX; Schema: public; Owner: indana
--

CREATE UNIQUE INDEX settings_key_key ON public.settings USING btree (key);


--
-- Name: stock_opnames_code_key; Type: INDEX; Schema: public; Owner: indana
--

CREATE UNIQUE INDEX stock_opnames_code_key ON public.stock_opnames USING btree (code);


--
-- Name: swaps_code_key; Type: INDEX; Schema: public; Owner: indana
--

CREATE UNIQUE INDEX swaps_code_key ON public.swaps USING btree (code);


--
-- Name: user_notifications_userId_notificationId_key; Type: INDEX; Schema: public; Owner: indana
--

CREATE UNIQUE INDEX "user_notifications_userId_notificationId_key" ON public.user_notifications USING btree ("userId", "notificationId");


--
-- Name: users_email_key; Type: INDEX; Schema: public; Owner: indana
--

CREATE UNIQUE INDEX users_email_key ON public.users USING btree (email);


--
-- Name: credit_note_lines credit_note_lines_creditNoteId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.credit_note_lines
    ADD CONSTRAINT "credit_note_lines_creditNoteId_fkey" FOREIGN KEY ("creditNoteId") REFERENCES public.credit_notes(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: credit_note_lines credit_note_lines_invoiceLineId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.credit_note_lines
    ADD CONSTRAINT "credit_note_lines_invoiceLineId_fkey" FOREIGN KEY ("invoiceLineId") REFERENCES public.invoice_items(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: credit_note_lines credit_note_lines_productId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.credit_note_lines
    ADD CONSTRAINT "credit_note_lines_productId_fkey" FOREIGN KEY ("productId") REFERENCES public.products(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: credit_notes credit_notes_customerId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.credit_notes
    ADD CONSTRAINT "credit_notes_customerId_fkey" FOREIGN KEY ("customerId") REFERENCES public.customers(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: credit_notes credit_notes_invoiceId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.credit_notes
    ADD CONSTRAINT "credit_notes_invoiceId_fkey" FOREIGN KEY ("invoiceId") REFERENCES public.invoices(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: customer_visits customer_visits_customerId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.customer_visits
    ADD CONSTRAINT "customer_visits_customerId_fkey" FOREIGN KEY ("customerId") REFERENCES public.customers(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: customer_visits customer_visits_salesId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.customer_visits
    ADD CONSTRAINT "customer_visits_salesId_fkey" FOREIGN KEY ("salesId") REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: deliveries deliveries_helperId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.deliveries
    ADD CONSTRAINT "deliveries_helperId_fkey" FOREIGN KEY ("helperId") REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: deliveries deliveries_invoiceId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.deliveries
    ADD CONSTRAINT "deliveries_invoiceId_fkey" FOREIGN KEY ("invoiceId") REFERENCES public.invoices(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: deliveries deliveries_swapId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.deliveries
    ADD CONSTRAINT "deliveries_swapId_fkey" FOREIGN KEY ("swapId") REFERENCES public.swaps(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: delivery_items delivery_items_deliveryId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.delivery_items
    ADD CONSTRAINT "delivery_items_deliveryId_fkey" FOREIGN KEY ("deliveryId") REFERENCES public.deliveries(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: delivery_items delivery_items_invoiceItemId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.delivery_items
    ADD CONSTRAINT "delivery_items_invoiceItemId_fkey" FOREIGN KEY ("invoiceItemId") REFERENCES public.invoice_items(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: delivery_notes delivery_notes_customerId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.delivery_notes
    ADD CONSTRAINT "delivery_notes_customerId_fkey" FOREIGN KEY ("customerId") REFERENCES public.customers(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: delivery_notes delivery_notes_invoiceId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.delivery_notes
    ADD CONSTRAINT "delivery_notes_invoiceId_fkey" FOREIGN KEY ("invoiceId") REFERENCES public.invoices(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: delivery_notes delivery_notes_warehouseUserId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.delivery_notes
    ADD CONSTRAINT "delivery_notes_warehouseUserId_fkey" FOREIGN KEY ("warehouseUserId") REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: expense_items expense_items_expenseId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.expense_items
    ADD CONSTRAINT "expense_items_expenseId_fkey" FOREIGN KEY ("expenseId") REFERENCES public.expenses(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: expenses expenses_createdBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.expenses
    ADD CONSTRAINT "expenses_createdBy_fkey" FOREIGN KEY ("createdBy") REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: expenses expenses_updatedBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.expenses
    ADD CONSTRAINT "expenses_updatedBy_fkey" FOREIGN KEY ("updatedBy") REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: field_visits field_visits_customerId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.field_visits
    ADD CONSTRAINT "field_visits_customerId_fkey" FOREIGN KEY ("customerId") REFERENCES public.customers(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: field_visits field_visits_salesId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.field_visits
    ADD CONSTRAINT "field_visits_salesId_fkey" FOREIGN KEY ("salesId") REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: field_visits field_visits_storeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.field_visits
    ADD CONSTRAINT "field_visits_storeId_fkey" FOREIGN KEY ("storeId") REFERENCES public.stores(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: invoice_items invoice_items_invoiceId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.invoice_items
    ADD CONSTRAINT "invoice_items_invoiceId_fkey" FOREIGN KEY ("invoiceId") REFERENCES public.invoices(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: invoice_items invoice_items_productId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.invoice_items
    ADD CONSTRAINT "invoice_items_productId_fkey" FOREIGN KEY ("productId") REFERENCES public.products(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: invoices invoices_canceledBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.invoices
    ADD CONSTRAINT "invoices_canceledBy_fkey" FOREIGN KEY ("canceledBy") REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: invoices invoices_createdBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.invoices
    ADD CONSTRAINT "invoices_createdBy_fkey" FOREIGN KEY ("createdBy") REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: invoices invoices_customerId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.invoices
    ADD CONSTRAINT "invoices_customerId_fkey" FOREIGN KEY ("customerId") REFERENCES public.customers(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: invoices invoices_purchaseOrderId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.invoices
    ADD CONSTRAINT "invoices_purchaseOrderId_fkey" FOREIGN KEY ("purchaseOrderId") REFERENCES public.purchase_orders(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: invoices invoices_updatedBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.invoices
    ADD CONSTRAINT "invoices_updatedBy_fkey" FOREIGN KEY ("updatedBy") REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: management_stock_items management_stock_items_managementStockId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.management_stock_items
    ADD CONSTRAINT "management_stock_items_managementStockId_fkey" FOREIGN KEY ("managementStockId") REFERENCES public.management_stocks(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: management_stock_items management_stock_items_productId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.management_stock_items
    ADD CONSTRAINT "management_stock_items_productId_fkey" FOREIGN KEY ("productId") REFERENCES public.products(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: management_stocks management_stocks_producedById_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.management_stocks
    ADD CONSTRAINT "management_stocks_producedById_fkey" FOREIGN KEY ("producedById") REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: management_stocks management_stocks_stockOpnameId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.management_stocks
    ADD CONSTRAINT "management_stocks_stockOpnameId_fkey" FOREIGN KEY ("stockOpnameId") REFERENCES public.stock_opnames(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: order_items order_items_orderId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT "order_items_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES public.orders(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: order_items order_items_productId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT "order_items_productId_fkey" FOREIGN KEY ("productId") REFERENCES public.products(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: orders orders_customerId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT "orders_customerId_fkey" FOREIGN KEY ("customerId") REFERENCES public.customers(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: orders orders_salesId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT "orders_salesId_fkey" FOREIGN KEY ("salesId") REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: payments payments_invoiceId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT "payments_invoiceId_fkey" FOREIGN KEY ("invoiceId") REFERENCES public.invoices(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: payments payments_userId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT "payments_userId_fkey" FOREIGN KEY ("userId") REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: production_log_items production_log_items_productId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.production_log_items
    ADD CONSTRAINT "production_log_items_productId_fkey" FOREIGN KEY ("productId") REFERENCES public.products(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: production_log_items production_log_items_productionLogId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.production_log_items
    ADD CONSTRAINT "production_log_items_productionLogId_fkey" FOREIGN KEY ("productionLogId") REFERENCES public.production_logs(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: production_logs production_logs_producedById_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.production_logs
    ADD CONSTRAINT "production_logs_producedById_fkey" FOREIGN KEY ("producedById") REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: products products_categoryId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT "products_categoryId_fkey" FOREIGN KEY ("categoryId") REFERENCES public.categories(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: products products_taxId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT "products_taxId_fkey" FOREIGN KEY ("taxId") REFERENCES public.taxes(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: purchase_order_items purchase_order_items_productId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.purchase_order_items
    ADD CONSTRAINT "purchase_order_items_productId_fkey" FOREIGN KEY ("productId") REFERENCES public.products(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: purchase_order_items purchase_order_items_purchaseOrderId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.purchase_order_items
    ADD CONSTRAINT "purchase_order_items_purchaseOrderId_fkey" FOREIGN KEY ("purchaseOrderId") REFERENCES public.purchase_orders(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: purchase_orders purchase_orders_creatorId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.purchase_orders
    ADD CONSTRAINT "purchase_orders_creatorId_fkey" FOREIGN KEY ("creatorId") REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: purchase_orders purchase_orders_orderId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.purchase_orders
    ADD CONSTRAINT "purchase_orders_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES public.orders(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: purchase_orders purchase_orders_userStockConfirmationId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.purchase_orders
    ADD CONSTRAINT "purchase_orders_userStockConfirmationId_fkey" FOREIGN KEY ("userStockConfirmationId") REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: sales_return_items sales_return_items_productId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.sales_return_items
    ADD CONSTRAINT "sales_return_items_productId_fkey" FOREIGN KEY ("productId") REFERENCES public.products(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: sales_return_items sales_return_items_returnId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.sales_return_items
    ADD CONSTRAINT "sales_return_items_returnId_fkey" FOREIGN KEY ("returnId") REFERENCES public.sales_returns(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: sales_returns sales_returns_invoiceId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.sales_returns
    ADD CONSTRAINT "sales_returns_invoiceId_fkey" FOREIGN KEY ("invoiceId") REFERENCES public.invoices(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: sales_returns sales_returns_orderId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.sales_returns
    ADD CONSTRAINT "sales_returns_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES public.orders(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: sales_returns sales_returns_processorId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.sales_returns
    ADD CONSTRAINT "sales_returns_processorId_fkey" FOREIGN KEY ("processorId") REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: sales_returns sales_returns_requesterId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.sales_returns
    ADD CONSTRAINT "sales_returns_requesterId_fkey" FOREIGN KEY ("requesterId") REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: sales_targets sales_targets_userId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.sales_targets
    ADD CONSTRAINT "sales_targets_userId_fkey" FOREIGN KEY ("userId") REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: stock_movements stock_movements_ManagementStockItemsId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.stock_movements
    ADD CONSTRAINT "stock_movements_ManagementStockItemsId_fkey" FOREIGN KEY ("ManagementStockItemsId") REFERENCES public.management_stock_items(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: stock_movements stock_movements_ordersId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.stock_movements
    ADD CONSTRAINT "stock_movements_ordersId_fkey" FOREIGN KEY ("ordersId") REFERENCES public.orders(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: stock_movements stock_movements_productId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.stock_movements
    ADD CONSTRAINT "stock_movements_productId_fkey" FOREIGN KEY ("productId") REFERENCES public.products(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: stock_movements stock_movements_productionItemsId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.stock_movements
    ADD CONSTRAINT "stock_movements_productionItemsId_fkey" FOREIGN KEY ("productionItemsId") REFERENCES public.production_log_items(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: stock_movements stock_movements_stockOpnameItemId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.stock_movements
    ADD CONSTRAINT "stock_movements_stockOpnameItemId_fkey" FOREIGN KEY ("stockOpnameItemId") REFERENCES public.stock_opname_items(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: stock_movements stock_movements_swapId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.stock_movements
    ADD CONSTRAINT "stock_movements_swapId_fkey" FOREIGN KEY ("swapId") REFERENCES public.swaps(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: stock_movements stock_movements_userId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.stock_movements
    ADD CONSTRAINT "stock_movements_userId_fkey" FOREIGN KEY ("userId") REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: stock_opname_items stock_opname_items_opnameId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.stock_opname_items
    ADD CONSTRAINT "stock_opname_items_opnameId_fkey" FOREIGN KEY ("opnameId") REFERENCES public.stock_opnames(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: stock_opname_items stock_opname_items_productId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.stock_opname_items
    ADD CONSTRAINT "stock_opname_items_productId_fkey" FOREIGN KEY ("productId") REFERENCES public.products(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: stock_opnames stock_opnames_conductedById_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.stock_opnames
    ADD CONSTRAINT "stock_opnames_conductedById_fkey" FOREIGN KEY ("conductedById") REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: swap_details swap_details_oldItemId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.swap_details
    ADD CONSTRAINT "swap_details_oldItemId_fkey" FOREIGN KEY ("oldItemId") REFERENCES public.products(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: swap_details swap_details_replacementItemId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.swap_details
    ADD CONSTRAINT "swap_details_replacementItemId_fkey" FOREIGN KEY ("replacementItemId") REFERENCES public.products(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: swap_details swap_details_swapId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.swap_details
    ADD CONSTRAINT "swap_details_swapId_fkey" FOREIGN KEY ("swapId") REFERENCES public.swaps(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: swaps swaps_createdBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.swaps
    ADD CONSTRAINT "swaps_createdBy_fkey" FOREIGN KEY ("createdBy") REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: swaps swaps_invoiceId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.swaps
    ADD CONSTRAINT "swaps_invoiceId_fkey" FOREIGN KEY ("invoiceId") REFERENCES public.invoices(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: transaction_items transaction_items_transactionId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.transaction_items
    ADD CONSTRAINT "transaction_items_transactionId_fkey" FOREIGN KEY ("transactionId") REFERENCES public.transactions(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: transactions transactions_userId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.transactions
    ADD CONSTRAINT "transactions_userId_fkey" FOREIGN KEY ("userId") REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: user_notifications user_notifications_notificationId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.user_notifications
    ADD CONSTRAINT "user_notifications_notificationId_fkey" FOREIGN KEY ("notificationId") REFERENCES public.notifications(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: user_notifications user_notifications_userId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: indana
--

ALTER TABLE ONLY public.user_notifications
    ADD CONSTRAINT "user_notifications_userId_fkey" FOREIGN KEY ("userId") REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: pg_database_owner
--

GRANT ALL ON SCHEMA public TO indana;


--
-- PostgreSQL database dump complete
--

\unrestrict IcYcUfrNzMspFWmpTy2I2NAUqjwE2QUDmVAQsxo4R8oQtxZcFrWYUPLFeOcm8WA


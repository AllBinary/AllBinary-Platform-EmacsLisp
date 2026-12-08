;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.logic.visual.transform.info

(defclass BasicViewData (JObject)
  ((f_GENERICDIR :initform nil)
   (f_USERDIR :initform nil)
   (f_ADDRESSDIR :initform nil)
   (f_BILLINGADDRESSDIR :initform nil)
   (f_SHIPPINGADDRESSDIR :initform nil)
   (f_COMMERCEDIR :initform nil)
   (f_INVENTORYDIR :initform nil)
   (f_BASKETDIR :initform nil)
   (f_ITEMDIR :initform nil)
   (f_MONEYDIR :initform nil)
   (f_SHIPPINGDIR :initform nil)
   (f_ORDERDIR :initform nil)
   (f_ORDEREMAILDIR :initform nil)
   (f_ORDERHISTORYDIR :initform nil)
   (f_ORDERREVIEWDIR :initform nil)
   (f_PAYMENTDIR :initform nil)
   (f_GENERATIONDIR :initform nil)
   (f_PRODUCTSDIR :initform nil)
   (f_IGNOREXMLXSL :initform nil)
   (f_REVIEWORDERVIEWXSL :initform nil)
   (f_ORDERVIEWXSL :initform nil)
   (f_INVENTORYXSL :initform nil)
   (f_BASKETXSL :initform nil)
   (f_CHECKOUTBASKETXSL :initform nil)
   (f_MINIBASKETXSL :initform nil)
   (f_BILLINGADDRESSCHANGEFORMXSL :initform nil)
   (f_BILLINGADDRESSINPUTFORMXSL :initform nil)
   (f_BILLINGADDRESSVIEWXSL :initform nil)
   (f_SHIPPINGADDRESSCHANGEFORMXSL :initform nil)
   (f_SHIPPINGADDRESSINPUTFORMXSL :initform nil)
   (f_SHIPPINGADDRESSVIEWXSL :initform nil)
   (f_NEWTAXADDRESSXSL :initform nil)
   (f_EDITTAXADDRESSXSL :initform nil)
   (f_SHIPPINGMETHODSXSL :initform nil)
   (f_ORDERCUSTOMEREMAILVIEWXSL :initform nil)
   (f_ORDERMANAGEREMAILVIEWXSL :initform nil)
   (f_EDITCUSTOMERXSL :initform nil)
   (f_ORDERHISTORYXSL :initform nil)
   (f_PAYMENTVIEWXSL :initform nil)
   (f_SUMMARYXSL :initform nil)
   (f_PAYMENTGATEWAYOPTIONSXSL :initform nil)
   (f_MAKEPAYMENTVIEWXSL :initform nil)))

(defvar BasicViewData.jcell_instance :jnone)
(defun BasicViewData.jstatic_instance ()
  (when (eq BasicViewData.jcell_instance :jnone) (setq BasicViewData.jcell_instance nil) (setq BasicViewData.jcell_instance (BasicViewData.jnew_0)))
  BasicViewData.jcell_instance)
(defun BasicViewData.jset_instance (value) (setq BasicViewData.jcell_instance value))
(gv-define-simple-setter BasicViewData.jstatic_instance BasicViewData.jset_instance)

    
(defun BasicViewData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BasicViewData.jstatic_instance)))))

    
(defun BasicViewData.jnew_0 ()
  (let ((this (make-instance 'BasicViewData)))
    (BasicViewData.jinit_0 this)
    this))

(defun BasicViewData.jinit_0 (this)
    (setf (slot-value this 'f_GENERICDIR) "generic/")
    (setf (slot-value this 'f_USERDIR) (JR.concat (JR.lexicalField this 'f_GENERICDIR) "user/"))
    (setf (slot-value this 'f_ADDRESSDIR) (JR.concat (JR.lexicalField this 'f_USERDIR) "address/"))
    (setf (slot-value this 'f_BILLINGADDRESSDIR) (JR.concat (JR.lexicalField this 'f_ADDRESSDIR) "billing/"))
    (setf (slot-value this 'f_SHIPPINGADDRESSDIR) (JR.concat (JR.lexicalField this 'f_ADDRESSDIR) "shipping/"))
    (setf (slot-value this 'f_COMMERCEDIR) (JR.concat (JR.lexicalField this 'f_USERDIR) "commerce/"))
    (setf (slot-value this 'f_INVENTORYDIR) (JR.concat (JR.lexicalField this 'f_COMMERCEDIR) "inventory/"))
    (setf (slot-value this 'f_BASKETDIR) (JR.concat (JR.lexicalField this 'f_INVENTORYDIR) "basket/"))
    (setf (slot-value this 'f_ITEMDIR) (JR.concat (JR.lexicalField this 'f_INVENTORYDIR) "item/"))
    (setf (slot-value this 'f_MONEYDIR) (JR.concat (JR.lexicalField this 'f_COMMERCEDIR) "money/"))
    (setf (slot-value this 'f_SHIPPINGDIR) (JR.concat (JR.lexicalField this 'f_COMMERCEDIR) "shipping/"))
    (setf (slot-value this 'f_ORDERDIR) (JR.concat (JR.lexicalField this 'f_INVENTORYDIR) "order/"))
    (setf (slot-value this 'f_ORDEREMAILDIR) (JR.concat (JR.lexicalField this 'f_ORDERDIR) "email/"))
    (setf (slot-value this 'f_ORDERHISTORYDIR) (JR.concat (JR.lexicalField this 'f_ORDERDIR) "history/"))
    (setf (slot-value this 'f_ORDERREVIEWDIR) (JR.concat (JR.lexicalField this 'f_ORDERDIR) "review/"))
    (setf (slot-value this 'f_PAYMENTDIR) (JR.concat (JR.lexicalField this 'f_MONEYDIR) "payment/"))
    (setf (slot-value this 'f_GENERATIONDIR) (JR.concat (JR.lexicalField this 'f_GENERICDIR) "generation/"))
    (setf (slot-value this 'f_PRODUCTSDIR) (JR.concat (JR.lexicalField this 'f_GENERICDIR) "products/"))
    (setf (slot-value this 'f_IGNOREXMLXSL) (JR.concat (JR.lexicalField this 'f_GENERICDIR) "ignoreXmlView.xsl"))
    (setf (slot-value this 'f_REVIEWORDERVIEWXSL) (JR.concat (JR.lexicalField this 'f_ORDERREVIEWDIR) "reviewOrderView.xsl"))
    (setf (slot-value this 'f_ORDERVIEWXSL) (JR.lexicalField this 'f_REVIEWORDERVIEWXSL))
    (setf (slot-value this 'f_INVENTORYXSL) (JR.concat (JR.lexicalField this 'f_INVENTORYDIR) "inventory.xsl"))
    (setf (slot-value this 'f_BASKETXSL) (JR.concat (JR.lexicalField this 'f_BASKETDIR) "basket.xsl"))
    (setf (slot-value this 'f_CHECKOUTBASKETXSL) (JR.concat (JR.lexicalField this 'f_BASKETDIR) "staticBasket.xsl"))
    (setf (slot-value this 'f_MINIBASKETXSL) (JR.concat (JR.lexicalField this 'f_BASKETDIR) "miniBasket.xsl"))
    (setf (slot-value this 'f_BILLINGADDRESSCHANGEFORMXSL) (JR.concat (JR.lexicalField this 'f_BILLINGADDRESSDIR) "billingAddressChangeForm.xsl"))
    (setf (slot-value this 'f_BILLINGADDRESSINPUTFORMXSL) (JR.concat (JR.lexicalField this 'f_BILLINGADDRESSDIR) "billingAddressInputForm.xsl"))
    (setf (slot-value this 'f_BILLINGADDRESSVIEWXSL) (JR.concat (JR.lexicalField this 'f_BILLINGADDRESSDIR) "billingAddressView.xsl"))
    (setf (slot-value this 'f_SHIPPINGADDRESSCHANGEFORMXSL) (JR.concat (JR.lexicalField this 'f_SHIPPINGADDRESSDIR) "shippingAddressChangeForm.xsl"))
    (setf (slot-value this 'f_SHIPPINGADDRESSINPUTFORMXSL) (JR.concat (JR.lexicalField this 'f_SHIPPINGADDRESSDIR) "shippingAddressInputForm.xsl"))
    (setf (slot-value this 'f_SHIPPINGADDRESSVIEWXSL) (JR.concat (JR.lexicalField this 'f_SHIPPINGADDRESSDIR) "shippingAddressView.xsl"))
    (setf (slot-value this 'f_NEWTAXADDRESSXSL) (JR.concat (JR.lexicalField this 'f_SHIPPINGADDRESSDIR) "newTaxAddressView.xsl"))
    (setf (slot-value this 'f_EDITTAXADDRESSXSL) (JR.concat (JR.lexicalField this 'f_SHIPPINGADDRESSDIR) "editTaxAddressView.xsl"))
    (setf (slot-value this 'f_SHIPPINGMETHODSXSL) (JR.concat (JR.lexicalField this 'f_SHIPPINGDIR) "shippingMethods.xsl"))
    (setf (slot-value this 'f_ORDERCUSTOMEREMAILVIEWXSL) (JR.concat (JR.lexicalField this 'f_ORDEREMAILDIR) "orderCustomerEmailView.xsl"))
    (setf (slot-value this 'f_ORDERMANAGEREMAILVIEWXSL) (JR.concat (JR.lexicalField this 'f_ORDEREMAILDIR) "orderManagerEmailView.xsl"))
    (setf (slot-value this 'f_EDITCUSTOMERXSL) (JR.concat (JR.lexicalField this 'f_USERDIR) "editCustomerInputForm.xsl"))
    (setf (slot-value this 'f_ORDERHISTORYXSL) (JR.concat (JR.lexicalField this 'f_ORDERHISTORYDIR) "orderHistory.xsl"))
    (setf (slot-value this 'f_PAYMENTVIEWXSL) (JR.concat (JR.lexicalField this 'f_PAYMENTDIR) "paymentView.xsl"))
    (setf (slot-value this 'f_SUMMARYXSL) (JR.concat (JR.lexicalField this 'f_ITEMDIR) "summary/summary.xsl"))
    (setf (slot-value this 'f_PAYMENTGATEWAYOPTIONSXSL) (JR.concat (JR.lexicalField this 'f_PAYMENTDIR) "paymentGatewayOptions.xsl"))
    (setf (slot-value this 'f_MAKEPAYMENTVIEWXSL) (JR.concat (JR.concat (JR.lexicalField this 'f_PAYMENTDIR) "invoice/") "makePayment.xsl"))
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "BasicViewData" "org.allbinary.logic.visual.transform.info")


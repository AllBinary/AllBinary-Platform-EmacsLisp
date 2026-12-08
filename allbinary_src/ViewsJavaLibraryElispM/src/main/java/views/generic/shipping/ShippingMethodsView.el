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
;;;; package views.generic.shipping

(defclass ShippingMethodsView (HttpStoreComponentView)
  ((f_logUtil :initform nil)
   (f_shippingMethods :initform nil)
   (f_storeFrontInterface :initform nil)))

(JR.registerInterfaces (quote ShippingMethodsView) (quote (DomNodeInterface )))

    
(defun ShippingMethodsView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'ShippingMethodsView)))
    (ShippingMethodsView.jinit_1 this l_transformInfoInterface)
    this))

(defun ShippingMethodsView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "HttpStoreComponentView" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
     nil)
        (setf (JR.lexicalField this 'f_storeFrontInterface) (StoreFrontFactory.jm_getInstance_1 (jm_getStoreName_0 (jm_getTransformInfoInterface_0 this))))
        (setf (JR.lexicalField this 'f_shippingMethods) (ShippingMethods.jnew_2 (JR.lexicalField this 'f_abeClientInformation) (JR.lexicalField this 'f_storeFrontInterface)))))
  this)

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this ShippingMethodsView) l_document)
  (let (l_shippingMethodsNode l_order l_basket l_shippingAddressesEntityInterface l_streetAddress l_shippingVector l_size l_shippingMethodNode l_shipping l_shippingView l_shippingCost l_subTotal l_taxRate l_tax l_total l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_shippingMethodsNode (jm_createElement_1 l_document (ShippingMethodsData.jstatic_SHIPPINGMETHODSORDERSUMMARIES)))
            (setf l_order (jm_getOrder_0 (jm_getWeblisketSession_0 this)))
            (setf l_basket (jm_getBasket_0 (jm_getOrder_0 (jm_getWeblisketSession_0 this))))
            (setf l_shippingAddressesEntityInterface (jm_getInstance_1 (ShippingAddressesEntityFactory.jm_getInstance_0) (jm_getUserName_0 (jm_getWeblisketSession_0 this))))
            (setf l_streetAddress (jm_getDefault_0 l_shippingAddressesEntityInterface))
            (setf l_shippingVector (jm_get_0 (JR.lexicalField this 'f_shippingMethods)))
            (setf l_size (jm_size_0 l_shippingVector))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_shippingMethodNode (jm_createElement_1 l_document (ShippingMethodsData.jstatic_SHIPPINGMETHODORDERSUMMARY)))
                (setf l_shipping (jm_get_1 l_shippingVector l_index))
                (setf l_shippingView l_shipping)
                (jm_appendChild_1 l_shippingMethodNode (jm_toXmlNode_1 l_shippingView l_document))
                (setf l_shippingCost (jm_getCost_1 l_shipping l_order))
                (setf l_subTotal (jm_getSubTotal_0 l_basket))
                (setf l_taxRate (jm_getTaxRate_2 (jm_getInstance_2 (TaxFactory.jm_getInstance_0) (JR.lexicalField this 'f_abeClientInformation) (JR.lexicalField this 'f_storeFrontInterface)) l_streetAddress (JR.lexicalField this 'f_storeFrontInterface)))
                (setf l_tax (Money.jnew_0))
                (setf l_total (Money.jnew_0))
                (jm_add_1 l_total (jm_toString_0 l_shippingCost))
                (jm_add_1 l_total (jm_toString_0 l_subTotal))
                (jm_add_1 l_tax (jm_toString_0 l_total))
                (jm_multiply_1 l_tax l_taxRate)
                (jm_add_1 l_total (jm_toString_0 l_tax))
                (jm_appendChild_1 l_shippingMethodNode (ModDomHelper.jm_createNameValueNodes_3 l_document (ShippingMethodsData.jstatic_SHIPPINGCOST) (jm_toString_0 l_shippingCost)))
                (jm_appendChild_1 l_shippingMethodNode (ModDomHelper.jm_createNameValueNodes_3 l_document (ShippingMethodsData.jstatic_TAXRATE) (jm_toString_0 l_taxRate)))
                (jm_appendChild_1 l_shippingMethodNode (ModDomHelper.jm_createNameValueNodes_3 l_document (ShippingMethodsData.jstatic_SUBTOTAL) (jm_toString_0 l_subTotal)))
                (jm_appendChild_1 l_shippingMethodNode (ModDomHelper.jm_createNameValueNodes_3 l_document (ShippingMethodsData.jstatic_TAX) (jm_toString_0 l_tax)))
                (jm_appendChild_1 l_shippingMethodNode (ModDomHelper.jm_createNameValueNodes_3 l_document (ShippingMethodsData.jstatic_TOTAL) (jm_toString_0 l_total)))
                (jm_appendChild_1 l_shippingMethodNode (ModDomHelper.jm_createNameValueNodes_3 l_document (slot-value (EntryData.jm_getInstance_0) 'f_DEFAULT) (jm_getName_0 (jm_getDefault_0 (JR.lexicalField this 'f_shippingMethods)))))
                (jm_appendChild_1 l_shippingMethodsNode l_shippingMethodNode))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (cl-return-from jreturn l_shippingMethodsNode)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_XSLLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "toXmlNode" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_addDomNodeInterfaces_0) (cl-defgeneric jm_addDomNodeInterfaces_0 (this)))
(cl-defmethod jm_addDomNodeInterfaces_0 ((this ShippingMethodsView))
  (let ()
    (cl-block jreturn
        (jm_addDomNodeInterface_1 this this))))

    
(unless (fboundp 'jm_view_0) (cl-defgeneric jm_view_0 (this)))
(cl-defmethod jm_view_0 ((this ShippingMethodsView))
  (let (l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_addDomNodeInterfaces_0 this)
            (cl-return-from jreturn (JR.superCall (quote HttpStoreComponentView) (function jm_view_0) this))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to view ShippingMethods")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "view()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "ShippingMethodsView" "HttpStoreComponentView")
(JR.inheritStatics "ShippingMethodsView" "DomNodeInterface")


(JR.classPackage "ShippingMethodsView" "views.generic.shipping")


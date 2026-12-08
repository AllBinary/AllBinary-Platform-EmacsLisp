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
;;;; package views.generic.address.shipping

(defclass ShippingAddressesView (HttpStoreComponentView)
  ((f_logUtil :initform nil)
   (f_request :initform nil)
   (f_streetAddressList :initform nil)))

(JR.registerInterfaces (quote ShippingAddressesView) (quote (DomNodeInterface )))

    
(defun ShippingAddressesView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'ShippingAddressesView)))
    (ShippingAddressesView.jinit_1 this l_transformInfoInterface)
    this))

(defun ShippingAddressesView.jinit_1 (this l_transformInfoInterface)
  (let (l_httpTransformInfoInterface)
    (cl-block jreturn
        (progn (JR.superInit "HttpStoreComponentView" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
     nil)
        (setf l_httpTransformInfoInterface (jm_getTransformInfoInterface_0 this))
        (setf (JR.lexicalField this 'f_request) (jm_getRequest_0 (jm_getPageContext_0 l_httpTransformInfoInterface)))))
  this)

    
(unless (fboundp 'jm_getRequest_0) (cl-defgeneric jm_getRequest_0 (this)))
(cl-defmethod jm_getRequest_0 ((this ShippingAddressesView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_request)))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this ShippingAddressesView) l_document)
  (let (l_billingAddressesNode l_size l_streetAddress l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_billingAddressesNode (jm_createElement_1 l_document (ShippingAddressData.jstatic_MULTIPLE)))
            (setf l_size (jm_size_0 (JR.lexicalField this 'f_streetAddressList)))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_streetAddress (jm_get_1 (JR.lexicalField this 'f_streetAddressList) l_index))
                (jm_appendChild_1 l_billingAddressesNode (jm_toXmlNode_1 l_streetAddress l_document)))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (jm_appendChild_1 l_billingAddressesNode (ModDomHelper.jm_createNameValueNodes_3 l_document (StreetAddressData.jstatic_NUMBEROFADDRESSES) (jm_toString_0 (jm_size_0 (JR.lexicalField this 'f_streetAddressList)))))
            (cl-return-from jreturn l_billingAddressesNode)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_XSLLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "toXmlNode" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_addDomNodeInterfaces_0) (cl-defgeneric jm_addDomNodeInterfaces_0 (this)))
(cl-defmethod jm_addDomNodeInterfaces_0 ((this ShippingAddressesView))
  (let ()
    (cl-block jreturn
        (jm_addDomNodeInterface_1 this this))))

    
(unless (fboundp 'jm_view_0) (cl-defgeneric jm_view_0 (this)))
(cl-defmethod jm_view_0 ((this ShippingAddressesView))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_addDomNodeInterfaces_0 this)
            (cl-return-from jreturn (JR.superCall (quote HttpStoreComponentView) (function jm_view_0) this))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "view()" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "ShippingAddressesView" "HttpStoreComponentView")
(JR.inheritStatics "ShippingAddressesView" "DomNodeInterface")


(JR.classPackage "ShippingAddressesView" "views.generic.address.shipping")


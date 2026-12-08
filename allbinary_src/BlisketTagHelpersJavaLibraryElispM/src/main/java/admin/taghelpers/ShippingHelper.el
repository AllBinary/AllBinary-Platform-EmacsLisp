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
;;;; package admin.taghelpers

(defclass ShippingHelper (TagHelper)
  ((f_logUtil :initform nil)
   (f_weblisketSession :initform nil)
   (f_storeFrontInterface :initform nil)
   (f_propertiesHashMap :initform nil)
   (f_pageContext :initform nil)
   (f_request :initform nil)
   (f_shippingType :initform nil)))

    
(defun ShippingHelper.jnew_2 (l_hashMap l_pageContext)
  (let ((this (make-instance 'ShippingHelper)))
    (ShippingHelper.jinit_2 this l_hashMap l_pageContext)
    this))

(defun ShippingHelper.jinit_2 (this l_hashMap l_pageContext)
  (JR.superInit "TagHelper" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
  (let (l_storeName)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_pageContext) l_pageContext)
        (setf (JR.lexicalField this 'f_request) (jm_getRequest_0 l_pageContext))
        (setf l_storeName (jm_get_1 l_hashMap (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME)))
        (if (not (null l_storeName))
            (progn
            (setf (JR.lexicalField this 'f_storeFrontInterface) (StoreFrontFactory.jm_getInstance_1 l_storeName))))
        (setf (JR.lexicalField this 'f_weblisketSession) (WeblisketSession.jnew_2 l_hashMap l_pageContext))
        (jm_getFormData_0 this)))
  this)

    
(unless (fboundp 'jm_getFormData_0) (cl-defgeneric jm_getFormData_0 (this)))
(cl-defmethod jm_getFormData_0 ((this ShippingHelper))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_shippingType) (jm_getParameter_1 (JR.lexicalField this 'f_request) (ShippingMethodData.jstatic_NAME))))))

    
(unless (fboundp 'jm_setShippingType_0) (cl-defgeneric jm_setShippingType_0 (this)))
(cl-defmethod jm_setShippingType_0 ((this ShippingHelper))
  (let (l_success l_order l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success "Successfully Set Shipping Type")
            (setf l_order (jm_getOrder_0 (JR.lexicalField this 'f_weblisketSession)))
            (jm_setShippingMethod_1 l_order (JR.lexicalField this 'f_shippingType))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "setShippingType()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to view Shipping Type")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "setShippingType()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "ShippingHelper" "TagHelper")


(JR.classPackage "ShippingHelper" "admin.taghelpers")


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
;;;; package org.allbinary.business.user.commerce.shipping.modules

(defclass BasicWeightShippingModuleView (BasicWeightShippingModule)
  ((f_logUtil :initform nil)))

(JR.registerInterfaces (quote BasicWeightShippingModuleView) (quote (DomNodeInterface )))

    
(defun BasicWeightShippingModuleView.jnew_0 ()
  (let ((this (make-instance 'BasicWeightShippingModuleView)))
    (BasicWeightShippingModuleView.jinit_0 this)
    this))

(defun BasicWeightShippingModuleView.jinit_0 (this)
  (JR.superInit "BasicWeightShippingModule" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this BasicWeightShippingModuleView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this BasicWeightShippingModuleView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this BasicWeightShippingModuleView) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this BasicWeightShippingModuleView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this BasicWeightShippingModuleView) l_document)
  (let (l_shippingMethodNode)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_shippingMethodNode (jm_createElement_1 l_document (ShippingMethodData.jstatic_NAME)))
            (jm_appendChild_1 l_shippingMethodNode (ModDomHelper.jm_createNameValueNodes_3 l_document (ShippingMethodData.jstatic_NAME) (jm_getName_0 this)))
            (jm_appendChild_1 l_shippingMethodNode (ModDomHelper.jm_createNameValueNodes_3 l_document (ShippingMethodData.jstatic_DESCRIPTION) (jm_getDescription_0 this)))
            (cl-return-from jreturn l_shippingMethodNode)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "toXmlNode" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toXmlDoc_0) (cl-defgeneric jm_toXmlDoc_0 (this)))
(cl-defmethod jm_toXmlDoc_0 ((this BasicWeightShippingModuleView))
  (let (l_document)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_document (DomDocumentHelper.jm_create_0))
            (cl-return-from jreturn l_document)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "toXmlDoc" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_view_0) (cl-defgeneric jm_view_0 (this)))
(cl-defmethod jm_view_0 ((this BasicWeightShippingModuleView))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "view" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "BasicWeightShippingModuleView" "BasicWeightShippingModule")
(JR.inheritStatics "BasicWeightShippingModuleView" "DomNodeInterface")


(JR.classPackage "BasicWeightShippingModuleView" "org.allbinary.business.user.commerce.shipping.modules")


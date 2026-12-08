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
;;;; package views.business.context.modules.storefront.customizer.hedges.header

(defclass InsertHeaderValidationView (TopBarView)
  ((f_logUtil :initform nil)
   (f_LOGOPATH :initform nil)))

(JR.registerInterfaces (quote InsertHeaderValidationView) (quote (ValidationComponentInterface )))

    
(defun InsertHeaderValidationView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'InsertHeaderValidationView)))
    (InsertHeaderValidationView.jinit_1 this l_transformInfoInterface)
    this))

(defun InsertHeaderValidationView.jinit_1 (this l_transformInfoInterface)
  (let (l_multipartRequestHashMap l_storeFrontInterface l_fullPath)
    (cl-block jreturn
        (progn (JR.superInit "TopBarView" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_LOGOPATH) "logo/") nil)
        (setf l_multipartRequestHashMap (jm_toHashMap_0 (MultipartRequestParams.jnew_1 (jm_getPageContext_0 this))))
        (setf l_storeFrontInterface (StoreFrontFactory.jm_getInstance_1 (jm_getStoreName_0 (jm_getWeblisketSession_0 this))))
        (setf l_fullPath (JR.concat (JR.concat (URLGLOBALS.jm_getWebappPath_0) (jm_getCurrentHostNamePath_0 l_storeFrontInterface)) (JR.lexicalField this 'f_LOGOPATH)))
        (jm_put_2 l_multipartRequestHashMap (slot-value (LogoData.jm_getInstance_0) 'f_IMAGEPATH) l_fullPath)
        (setf (JR.lexicalField this 'f_heading) (HeadingValidation.jnew_1 l_multipartRequestHashMap))))
  this)

    
(unless (fboundp 'jm_toXmlDoc_0) (cl-defgeneric jm_toXmlDoc_0 (this)))
(cl-defmethod jm_toXmlDoc_0 ((this InsertHeaderValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this InsertHeaderValidationView))
  (let (l_isValid)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "topbarValidation" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
            (setf l_isValid (jm_isValid_0 (JR.lexicalField this 'f_heading)))
            (if (eq l_isValid t)
                (progn
                (jm_insert_2 (CustomizerUtil.jm_getInstance_0) (jm_getTransformInfoInterface_0 this) this)))
            (cl-return-from jreturn l_isValid)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to validate" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this InsertHeaderValidationView))
  (let (l_stringBuffer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer (jm_validationInfo_0 (JR.lexicalField this 'f_heading)))
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to generate validation error info" this "validationInfo()" l_e)))
            (cl-return-from jreturn "Error Getting Validation Info"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this InsertHeaderValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this InsertHeaderValidationView) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getTransformInfoInterface_0) (cl-defgeneric jm_getTransformInfoInterface_0 (this)))
(cl-defmethod jm_getTransformInfoInterface_0 ((this InsertHeaderValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote TopBarView) (function jm_getTransformInfoInterface_0) this)))))
(JR.inheritStatics "InsertHeaderValidationView" "TopBarView")
(JR.inheritStatics "InsertHeaderValidationView" "ValidationComponentInterface")


(JR.classPackage "InsertHeaderValidationView" "views.business.context.modules.storefront.customizer.hedges.header")

